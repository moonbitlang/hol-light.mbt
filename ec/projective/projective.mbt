// Translated from upstream EC/projective.ml; edit this file directly.

///|
/// projective_point
fn step_1() -> Unit raise {
  projective_point_c.set(@define.define_(@term_syntax.parse_term("(projective_point : (Ring[_], (_, _, _)) -> Bool)((f : Ring[_]), ((x : _), (y : _), (z : _))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(z, ring_carrier(f)))")))
}

///|
let projective_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_point")

///|
/// `projective_point`
pub fn projective_point() -> @kernel.Thm {
  projective_point_c.get()
}

///|
/// projective_curve
fn step_2() -> Unit raise {
  projective_curve_c.set(@define.define_(@term_syntax.parse_term("(projective_curve : ((Ring[A], A, A), (A, A, A)) -> Bool)(((f : Ring[A]), (a : A), (b : A)), ((x : A), (y : A), (z : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(z, ring_carrier(f)) && ring_mul(f, ring_pow(f, y, 2), z) == ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, a, ring_mul(f, x, ring_pow(f, z, 2))), ring_mul(f, b, ring_pow(f, z, 3)))))")))
}

///|
let projective_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_curve")

///|
/// `projective_curve`
pub fn projective_curve() -> @kernel.Thm {
  projective_curve_c.get()
}

///|
/// weierstrass_of_projective
fn step_3() -> Unit raise {
  weierstrass_of_projective_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_of_projective : (Ring[A], (A, A, A)) -> Option[(A, A)])((f : Ring[A]), ((x : A), (y : A), (z : A))) == (if z == ring_0(f) { NONE } else { SOME((ring_div(f, x, z), ring_div(f, y, z))) })")))
}

///|
let weierstrass_of_projective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_of_projective")

///|
/// `weierstrass_of_projective`
pub fn weierstrass_of_projective() -> @kernel.Thm {
  weierstrass_of_projective_c.get()
}

///|
/// projective_of_weierstrass
fn step_4() -> Unit raise {
  projective_of_weierstrass_c.set(@define.define_(@term_syntax.parse_term("(projective_of_weierstrass : (Ring[A], Option[(A, A)]) -> (A, A, A))((f : Ring[A]), NONE) == (ring_0(f), ring_1(f), ring_0(f)) && projective_of_weierstrass(f, SOME(((x : A), (y : A)))) == (x, y, ring_1(f))")))
}

///|
let projective_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_of_weierstrass")

///|
/// `projective_of_weierstrass`
pub fn projective_of_weierstrass() -> @kernel.Thm {
  projective_of_weierstrass_c.get()
}

///|
/// projective_eq
fn step_5() -> Unit raise {
  projective_eq_c.set(@define.define_(@term_syntax.parse_term("(projective_eq : (Ring[A], (A, A, A), (A, A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A), (z : A)), ((x' : A), (y' : A), (z' : A))) == ((z == ring_0(f)) == (z' == ring_0(f)) && ring_mul(f, x, z') == ring_mul(f, x', z) && ring_mul(f, y, z') == ring_mul(f, y', z))")))
}

///|
let projective_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_eq")

///|
/// `projective_eq`
pub fn projective_eq() -> @kernel.Thm {
  projective_eq_c.get()
}

///|
/// projective_0
fn step_6() -> Unit raise {
  projective_0_c.set(@pair.new_definition(@term_syntax.parse_term("(projective_0 : ((Ring[A], A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A))) == (ring_0(f), ring_1(f), ring_0(f))")))
}

///|
let projective_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_0")

///|
/// `projective_0`
pub fn projective_0() -> @kernel.Thm {
  projective_0_c.get()
}

///|
/// projective_neg
fn step_7() -> Unit raise {
  projective_neg_c.set(@pair.new_definition(@term_syntax.parse_term("(projective_neg : ((Ring[A], A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A)), ((x : A), (y : A), (z : A))) == (x, ring_neg(f, y), z)")))
}

///|
let projective_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_neg")

///|
/// `projective_neg`
pub fn projective_neg() -> @kernel.Thm {
  projective_neg_c.get()
}

///|
/// projective_add
fn step_8() -> Unit raise {
  projective_add_c.set(@pair.new_definition(@term_syntax.parse_term("(projective_add : ((Ring[_], _, _), (_, _, _), (_, _, _)) -> (_, _, _))(((f : Ring[_]), (a : _), (b : _)), ((x1 : _), (y1 : _), (z1 : _)), ((x2 : _), (y2 : _), (z2 : _))) == (if z1 == ring_0(f) { (x2, y2, z2) } else { if z2 == ring_0(f) { (x1, y1, z1) } else { if projective_eq(f, (x1, y1, z1), (x2, y2, z2)) { LET((t : _) => (u : _) => LET_END(LET((v : _) => LET_END(LET((w : _) => LET_END((ring_mul(f, ring_of_num(f, 2), ring_mul(f, u, w)), ring_sub(f, ring_mul(f, t, ring_sub(f, ring_mul(f, ring_of_num(f, 4), v), w)), ring_mul(f, ring_of_num(f, 8), ring_mul(f, ring_pow(f, y1, 2), ring_pow(f, u, 2)))), ring_mul(f, ring_of_num(f, 8), ring_pow(f, u, 3)))), ring_sub(f, ring_pow(f, t, 2), ring_mul(f, ring_of_num(f, 8), v)))), ring_mul(f, u, ring_mul(f, x1, y1)))), ring_add(f, ring_mul(f, a, ring_pow(f, z1, 2)), ring_mul(f, ring_of_num(f, 3), ring_pow(f, x1, 2))), ring_mul(f, y1, z1)) } else { if projective_eq(f, projective_neg((f, a, b), (x1, y1, z1)), (x2, y2, z2)) { projective_0((f, a, b)) } else { LET((u : _) => (v : _) => LET_END(LET((w : _) => LET_END((ring_mul(f, v, w), ring_sub(f, ring_mul(f, u, ring_sub(f, ring_mul(f, ring_pow(f, v, 2), ring_mul(f, x1, z2)), w)), ring_mul(f, ring_pow(f, v, 3), ring_mul(f, y1, z2))), ring_mul(f, ring_pow(f, v, 3), ring_mul(f, z1, z2)))), ring_sub(f, ring_sub(f, ring_mul(f, ring_pow(f, u, 2), ring_mul(f, z1, z2)), ring_pow(f, v, 3)), ring_mul(f, ring_of_num(f, 2), ring_mul(f, ring_pow(f, v, 2), ring_mul(f, x1, z2)))))), ring_sub(f, ring_mul(f, y2, z1), ring_mul(f, y1, z2)), ring_sub(f, ring_mul(f, x2, z1), ring_mul(f, x1, z2))) } } } })")))
}

///|
let projective_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("projective_add")

///|
/// `projective_add`
pub fn projective_add() -> @kernel.Thm {
  projective_add_c.get()
}

///|
/// PROJECTIVE_CURVE_IMP_POINT
fn step_9() -> Unit raise {
  let t1 = @simp.simp_tac(@list.List([projective_curve(), projective_point()]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t1)
  projective_curve_imp_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ b : _, ∀ p : (_, _, _), projective_curve((f, a, b), p) → projective_point(f, p)"), t2))
}

///|
let projective_curve_imp_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_CURVE_IMP_POINT")

///|
/// `PROJECTIVE_CURVE_IMP_POINT`
pub fn projective_curve_imp_point() -> @kernel.Thm {
  projective_curve_imp_point_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_POINT_EQ
fn step_10() -> Unit raise {
  let t4 = @simp.simp_tac(@list.List([projective_point(), @ringtheory.ring_0_v1(), @ringtheory.ring_1_v1()]))
  let t3 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_point(), projective_of_weierstrass()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t3), t4)
  projective_of_weierstrass_point_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], projective_point(f, projective_of_weierstrass(f, p)) == weierstrass_point(f, p)"), t5))
}

///|
let projective_of_weierstrass_point_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_POINT_EQ")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_POINT_EQ`
pub fn projective_of_weierstrass_point_eq() -> @kernel.Thm {
  projective_of_weierstrass_point_eq_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_POINT
fn step_11() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([projective_of_weierstrass_point_eq()]))
  projective_of_weierstrass_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], weierstrass_point(f, p) → projective_point(f, projective_of_weierstrass(f, p))"), t6))
}

///|
let projective_of_weierstrass_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_POINT")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_POINT`
pub fn projective_of_weierstrass_point() -> @kernel.Thm {
  projective_of_weierstrass_point_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_POINT
fn step_12() -> Unit raise {
  let t8 = @simp.asm_simp_tac(@list.List([@weierstrass.weierstrass_point(), @ringtheory.ring_div_v1()]))
  let t7 = @tactics.repeat_tac(@tactics.gen_tac)
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@pair.forall_pair_thm(), weierstrass_of_projective(), projective_point()])), t7), @class.cond_cases_tac), t8)
  weierstrass_of_projective_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : (A, A, A), projective_point(f, p) → weierstrass_point(f, weierstrass_of_projective(f, p))"), t9))
}

///|
let weierstrass_of_projective_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_POINT")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_POINT`
pub fn weierstrass_of_projective_point() -> @kernel.Thm {
  weierstrass_of_projective_point_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_EQ
fn step_13() -> Unit raise {
  let t11 = @simp.simp_tac(@list.List([@pair.pair_eq()]))
  let t10 = @simp.rewrite_tac(@list.List([projective_of_weierstrass(), @ind_types.option_distinct(), @ind_types.option_inj()]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.field()])), t10), t11)
  projective_of_weierstrass_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) → (projective_of_weierstrass(f, p) == projective_of_weierstrass(f, q)) == (p == q)"), t12))
}

///|
let projective_of_weierstrass_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_EQ")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_EQ`
pub fn projective_of_weierstrass_eq() -> @kernel.Thm {
  projective_of_weierstrass_eq_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_EQ
fn step_14() -> Unit raise {
  let t29 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_inv_v1(), @ringtheory.field_imp_integral_domain()]))
  let t24 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_div()]))
  let t20 = @simp.rewrite_rule(@list.List([@theorems.conj_assoc()]))(@ringtheory.field_mul_linv())
  let t21 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(t20))
  let t23 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s18 = @tactics.mp_tac(x17)
      fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s18(x19)
      }
    })(t21(x22))
  }))
  let t16 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_mul_rzero(), @pair.pair_eq()]))
  let t15 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@ind_types.option_inj(), @ind_types.option_distinct()]))))
  let t14 = @tactics.repeat_tac(@tactics.strip_tac)
  let t13 = @simp.rewrite_tac(@list.List([weierstrass_of_projective(), projective_eq()]))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective_point()])), t13), t14), t15), t16), t23), t24), fn(x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x25 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x25))
      })((fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x26.1
      })(x27))
    })(x28)(x28)
  }), t29)
  weierstrass_of_projective_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && projective_point(f, p) && projective_point(f, q) → (weierstrass_of_projective(f, p) == weierstrass_of_projective(f, q)) == projective_eq(f, p, q)"), t30))
}

///|
let weierstrass_of_projective_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_EQ")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_EQ`
pub fn weierstrass_of_projective_eq() -> @kernel.Thm {
  weierstrass_of_projective_eq_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_OF_WEIERSTRASS
fn step_15() -> Unit raise {
  let t31 = @simp.simp_tac(@list.List([weierstrass_of_projective(), projective_of_weierstrass(), @weierstrass.weierstrass_point(), @ringtheory.ring_div_1()]))
  let t32 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.field()])), t31)
  weierstrass_of_projective_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], field(f) && weierstrass_point(f, p) → weierstrass_of_projective(f, projective_of_weierstrass(f, p)) == p"), t32))
}

///|
let weierstrass_of_projective_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_OF_WEIERSTRASS`
pub fn weierstrass_of_projective_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_projective_of_weierstrass_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_OF_PROJECTIVE
fn step_16() -> Unit raise {
  let t33 = @simp.simp_tac(@list.List([@equal.gsym(weierstrass_of_projective_eq()), weierstrass_of_projective_of_weierstrass(), projective_of_weierstrass_point_eq(), weierstrass_of_projective_point()]))
  projective_of_weierstrass_of_projective_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : (A, A, A), field(f) && projective_point(f, p) → projective_eq(f, projective_of_weierstrass(f, weierstrass_of_projective(f, p)), p)"), t33))
}

///|
let projective_of_weierstrass_of_projective_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_OF_PROJECTIVE")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_OF_PROJECTIVE`
pub fn projective_of_weierstrass_of_projective() -> @kernel.Thm {
  projective_of_weierstrass_of_projective_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_CURVE_EQ
fn step_17() -> Unit raise {
  let t46 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t41 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s38 = @tactics.mp_tac(x37)
      fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s38(x39)
      }
    })(@equal.sym(x40))
  }))
  let t36 = @tactics.repeat_tac(@tactics.strip_tac)
  let t35 = @simp.simp_tac(@list.List([projective_curve(), @ringtheory.ring_0_v1(), @ringtheory.ring_1_v1()]))
  let t34 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_curve(), projective_of_weierstrass()]))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @weierstrass.weierstrass_point()])), t34), t35), t36), t41), fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x42 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x42))
      })((fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x43.1
      })(x44))
    })(x45)(x45)
  }), t46)
  projective_of_weierstrass_curve_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) → projective_curve((f, a, b), projective_of_weierstrass(f, p)) == weierstrass_curve((f, a, b), p)"), t47))
}

///|
let projective_of_weierstrass_curve_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_CURVE_EQ")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_CURVE_EQ`
pub fn projective_of_weierstrass_curve_eq() -> @kernel.Thm {
  projective_of_weierstrass_curve_eq_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_CURVE
fn step_18() -> Unit raise {
  let t48 = @meson.meson_tac(@list.List([projective_of_weierstrass_curve_eq(), @weierstrass.weierstrass_curve_imp_point()]))
  projective_of_weierstrass_curve_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) → projective_curve((f, a, b), projective_of_weierstrass(f, p))"), t48))
}

///|
let projective_of_weierstrass_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_CURVE")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_CURVE`
pub fn projective_of_weierstrass_curve() -> @kernel.Thm {
  projective_of_weierstrass_curve_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_CURVE
fn step_19() -> Unit raise {
  let t68 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_inv_v1(), @ringtheory.field_imp_integral_domain()]))
  let t63 = @simp.asm_rewrite_tac(@list.List([@ringtheory.ring_div()]))
  let t59 = @simp.rewrite_rule(@list.List([@theorems.conj_assoc()]))(@ringtheory.field_mul_linv())
  let t60 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(t59))
  let t62 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s57 = @tactics.mp_tac(x56)
      fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s57(x58)
      }
    })(t60(x61))
  }))
  let t55 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s52 = @tactics.mp_tac(x51)
      fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s52(x53)
      }
    })(@equal.sym(x54))
  }))
  let t50 = @simp.asm_simp_tac(@list.List([@weierstrass.weierstrass_curve(), @ringtheory.ring_div_v1()]))
  let t49 = @tactics.repeat_tac(@tactics.strip_tac)
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@pair.forall_pair_thm(), weierstrass_of_projective(), projective_curve()])), t49), @class.cond_cases_tac), t50), t55), t62), t63), fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x66 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x64 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x64))
      })((fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x65.1
      })(x66))
    })(x67)(x67)
  }), t68)
  weierstrass_of_projective_curve_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_curve((f, a, b), p) → weierstrass_curve((f, a, b), weierstrass_of_projective(f, p))"), t69))
}

///|
let weierstrass_of_projective_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_CURVE")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_CURVE`
pub fn weierstrass_of_projective_curve() -> @kernel.Thm {
  weierstrass_of_projective_curve_c.get()
}

///|
/// PROJECTIVE_POINT_NEG
fn step_20() -> Unit raise {
  let t81 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t76 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s73 = @tactics.mp_tac(x72)
      fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s73(x74)
      }
    })(@equal.sym(x75))
  }))
  let t71 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t70 = @tactics.repeat_tac(@tactics.strip_tac)
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective_neg(), projective_point()])), t70), t71), t76), fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x77 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x77))
      })((fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x78.1
      })(x79))
    })(x80)(x80)
  }), t81)
  projective_point_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_point(f, p) → projective_point(f, projective_neg((f, a, b), p))"), t82))
}

///|
let projective_point_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_POINT_NEG")

///|
/// `PROJECTIVE_POINT_NEG`
pub fn projective_point_neg() -> @kernel.Thm {
  projective_point_neg_c.get()
}

///|
/// PROJECTIVE_CURVE_NEG
fn step_21() -> Unit raise {
  let t94 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t89 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s86 = @tactics.mp_tac(x85)
      fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s86(x87)
      }
    })(@equal.sym(x88))
  }))
  let t84 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t83 = @tactics.repeat_tac(@tactics.strip_tac)
  let t95 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective_neg(), projective_curve()])), t83), t84), t89), fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x90 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x90))
      })((fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x91.1
      })(x92))
    })(x93)(x93)
  }), t94)
  projective_curve_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_curve((f, a, b), p) → projective_curve((f, a, b), projective_neg((f, a, b), p))"), t95))
}

///|
let projective_curve_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_CURVE_NEG")

///|
/// `PROJECTIVE_CURVE_NEG`
pub fn projective_curve_neg() -> @kernel.Thm {
  projective_curve_neg_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_NEG
fn step_22() -> Unit raise {
  let t97 = @simp.asm_rewrite_tac(@list.List([@weierstrass.weierstrass_neg(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t96 = @tactics.repeat_tac(@tactics.strip_tac)
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective_neg(), weierstrass_of_projective(), projective_point()])), t96), @class.cond_cases_tac), t97), @ringtheory.field_tac)
  weierstrass_of_projective_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_point(f, p) → weierstrass_of_projective(f, projective_neg((f, a, b), p)) == weierstrass_neg((f, a, b), weierstrass_of_projective(f, p))"), t98))
}

///|
let weierstrass_of_projective_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_NEG")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_NEG`
pub fn weierstrass_of_projective_neg() -> @kernel.Thm {
  weierstrass_of_projective_neg_c.get()
}

///|
/// PROJECTIVE_EQ_NEG
fn step_23() -> Unit raise {
  let t107 = @simp.asm_simp_tac(@list.List([weierstrass_of_projective_neg()]))
  let t106 = @simp.asm_simp_tac(@list.List([@equal.gsym(weierstrass_of_projective_eq()), projective_point_neg()]))
  let t105 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s100 = @tactics.assume_tac(x99)
    fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s100(x101)
    }
  }, fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s103 = @tactics.mp_tac(x102)
    fn(x104 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s103(x104)
    }
  })))
  let t108 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t105), t106), t107)
  projective_eq_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ p' : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_point(f, p) && projective_point(f, p') && projective_eq(f, p, p') → projective_eq(f, projective_neg((f, a, b), p), projective_neg((f, a, b), p'))"), t108))
}

///|
let projective_eq_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_EQ_NEG")

///|
/// `PROJECTIVE_EQ_NEG`
pub fn projective_eq_neg() -> @kernel.Thm {
  projective_eq_neg_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_NEG_OF_WEIERSTRASS
fn step_24() -> Unit raise {
  let t109 = @simp.simp_tac(@list.List([weierstrass_of_projective_neg(), projective_of_weierstrass_point(), weierstrass_of_projective_of_weierstrass()]))
  weierstrass_of_projective_neg_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) → weierstrass_of_projective(f, projective_neg((f, a, b), projective_of_weierstrass(f, p))) == weierstrass_neg((f, a, b), p)"), t109))
}

///|
let weierstrass_of_projective_neg_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_NEG_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_NEG_OF_WEIERSTRASS`
pub fn weierstrass_of_projective_neg_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_projective_neg_of_weierstrass_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_NEG
fn step_25() -> Unit raise {
  let t110 = @simp.simp_tac(@list.List([@equal.gsym(weierstrass_of_projective_eq()), projective_of_weierstrass_point(), projective_point_neg(), @weierstrass.weierstrass_point_neg(), weierstrass_of_projective_neg(), weierstrass_of_projective_of_weierstrass()]))
  projective_of_weierstrass_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) → projective_eq(f, projective_of_weierstrass(f, weierstrass_neg((f, a, b), p)), projective_neg((f, a, b), projective_of_weierstrass(f, p)))"), t110))
}

///|
let projective_of_weierstrass_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_NEG")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_NEG`
pub fn projective_of_weierstrass_neg() -> @kernel.Thm {
  projective_of_weierstrass_neg_c.get()
}

///|
/// PROJECTIVE_POINT_ADD
fn step_26() -> Unit raise {
  let t114 = @tactics.repeat_tac(@tactics.strip_tac)
  let t113 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([projective_add(), projective_point(), projective_eq(), @pair.let_def(), @pair.let_end_def()]))))
  let t112 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t111 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective_add(), projective_point(), projective_0(), projective_eq(), @pair.let_def(), @pair.let_end_def()])), t111), t112), t113), t114), @ringtheory.ring_carrier_tac)
  projective_point_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_point(f, p) && projective_point(f, q) → projective_point(f, projective_add((f, a, b), p, q))"), t115))
}

///|
let projective_point_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_POINT_ADD")

///|
/// `PROJECTIVE_POINT_ADD`
pub fn projective_point_add() -> @kernel.Thm {
  projective_point_add_c.get()
}

///|
/// PROJECTIVE_CURVE_ADD
fn step_27() -> Unit raise {
  let t130 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t125 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s122 = @tactics.mp_tac(x121)
      fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s122(x123)
      }
    })(@equal.sym(x124))
  }))
  let t120 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t119 = @tactics.repeat_tac(@tactics.strip_tac)
  let t118 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([projective_add(), projective_curve(), projective_eq(), @pair.let_def(), @pair.let_end_def()]))))
  let t117 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t131 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), projective_add(), projective_curve(), projective_0(), projective_eq(), @pair.let_def(), @pair.let_end_def()])), t116), t117), t118), t119), t120), t125), fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x126 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x126))
      })((fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x127.1
      })(x128))
    })(x129)(x129)
  }), t130)
  projective_curve_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_curve((f, a, b), p) && projective_curve((f, a, b), q) → projective_curve((f, a, b), projective_add((f, a, b), p, q))"), t131))
}

///|
let projective_curve_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_CURVE_ADD")

///|
/// `PROJECTIVE_CURVE_ADD`
pub fn projective_curve_add() -> @kernel.Thm {
  projective_curve_add_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_ADD
fn step_28() -> Unit raise {
  let t156 = @tactics.first_x_assum(@tactics.conjuncts_then(fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s154 = @tactics.assume_tac(x153)
    fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s154(x155)
    }
  }))
  let t157 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.first_x_assum(@tactics.disj_cases_tac), t156))
  let t152 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t151 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t150 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t149 = @simp.rewrite_tac(@list.List([weierstrass_of_projective()]))
  let t148 = @tactics.repeat_tac(@pair.let_tac)
  let t147 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t146 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t145 = @simp.asm_rewrite_tac(@list.List([projective_eq(), projective_neg(), projective_0()]))
  let t144 = @simp.asm_rewrite_tac(@list.List([weierstrass_of_projective(), @weierstrass.weierstrass_add()]))
  let t142 = @term_syntax.parse_term("(z2 : A) == ring_0((f : Ring[A]))")
  let t143 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(z1 : A) == ring_0((f : Ring[A]))"), t142]))
  let t141 = @simp.rewrite_tac(@list.List([weierstrass_of_projective(), projective_add()]))
  let t132 = @term_syntax.parse_term("(z2 : A)")
  let t133 = @term_syntax.parse_term("(y2 : A)")
  let t134 = @term_syntax.parse_term("(x2 : A)")
  let t135 = @term_syntax.parse_term("(z1 : A)")
  let t136 = @term_syntax.parse_term("(y1 : A)")
  let t137 = @term_syntax.parse_term("(x1 : A)")
  let t138 = @term_syntax.parse_term("(b : A)")
  let t139 = @term_syntax.parse_term("(a : A)")
  let t140 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t139, t138, t137, t136, t135, t134, t133, t132]))
  let t158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not23(), @pair.forall_pair_thm(), projective_point()])), t140), @tactics.strip_tac), t141), t143), t144), t145), t146), t147), t148), t149), t150), t151), t152), t157), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_projective_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_point(f, p) && projective_point(f, q) → weierstrass_of_projective(f, projective_add((f, a, b), p, q)) == weierstrass_add((f, a, b), weierstrass_of_projective(f, p), weierstrass_of_projective(f, q))"), t158))
}

///|
let weierstrass_of_projective_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_ADD")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_ADD`
pub fn weierstrass_of_projective_add() -> @kernel.Thm {
  weierstrass_of_projective_add_c.get()
}

///|
/// PROJECTIVE_EQ_ADD
fn step_29() -> Unit raise {
  let t167 = @simp.asm_simp_tac(@list.List([weierstrass_of_projective_add()]))
  let t166 = @simp.asm_simp_tac(@list.List([@equal.gsym(weierstrass_of_projective_eq()), projective_point_add()]))
  let t165 = @tactics.replicate_tac(9, @tactics.disch_then(@tactics.conjuncts_then2(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s160 = @tactics.assume_tac(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  }, fn(x162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s163 = @tactics.mp_tac(x162)
    fn(x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s163(x164)
    }
  })))
  let t168 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t165), t166), t167)
  projective_eq_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ p' : (A, A, A), ∀ q : (A, A, A), ∀ q' : (A, A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && projective_point(f, p) && projective_point(f, p') && projective_point(f, q) && projective_point(f, q') && projective_eq(f, p, p') && projective_eq(f, q, q') → projective_eq(f, projective_add((f, a, b), p, q), projective_add((f, a, b), p', q'))"), t168))
}

///|
let projective_eq_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_EQ_ADD")

///|
/// `PROJECTIVE_EQ_ADD`
pub fn projective_eq_add() -> @kernel.Thm {
  projective_eq_add_c.get()
}

///|
/// WEIERSTRASS_OF_PROJECTIVE_ADD_OF_WEIERSTRASS
fn step_30() -> Unit raise {
  let t169 = @simp.simp_tac(@list.List([weierstrass_of_projective_add(), projective_of_weierstrass_point(), weierstrass_of_projective_of_weierstrass()]))
  weierstrass_of_projective_add_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) && weierstrass_point(f, q) → weierstrass_of_projective(f, projective_add((f, a, b), projective_of_weierstrass(f, p), projective_of_weierstrass(f, q))) == weierstrass_add((f, a, b), p, q)"), t169))
}

///|
let weierstrass_of_projective_add_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_PROJECTIVE_ADD_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_PROJECTIVE_ADD_OF_WEIERSTRASS`
pub fn weierstrass_of_projective_add_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_projective_add_of_weierstrass_c.get()
}

///|
/// PROJECTIVE_OF_WEIERSTRASS_ADD
fn step_31() -> Unit raise {
  let t170 = @simp.simp_tac(@list.List([@equal.gsym(weierstrass_of_projective_eq()), projective_of_weierstrass_point(), projective_point_add(), @weierstrass.weierstrass_point_add(), weierstrass_of_projective_add(), weierstrass_of_projective_of_weierstrass()]))
  projective_of_weierstrass_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) && weierstrass_point(f, q) → projective_eq(f, projective_of_weierstrass(f, weierstrass_add((f, a, b), p, q)), projective_add((f, a, b), projective_of_weierstrass(f, p), projective_of_weierstrass(f, q)))"), t170))
}

///|
let projective_of_weierstrass_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROJECTIVE_OF_WEIERSTRASS_ADD")

///|
/// `PROJECTIVE_OF_WEIERSTRASS_ADD`
pub fn projective_of_weierstrass_add() -> @kernel.Thm {
  projective_of_weierstrass_add_c.get()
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
}
