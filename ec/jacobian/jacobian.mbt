// Translated from upstream EC/jacobian.ml; edit this file directly.

///|
/// jacobian_point
fn step_1() -> Unit raise {
  jacobian_point_c.set(@define.define_(@term_syntax.parse_term("(jacobian_point : (Ring[_], (_, _, _)) -> Bool)((f : Ring[_]), ((x : _), (y : _), (z : _))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(z, ring_carrier(f)))")))
}

///|
let jacobian_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_point")

///|
/// `jacobian_point`
pub fn jacobian_point() -> @kernel.Thm {
  jacobian_point_c.get()
}

///|
/// jacobian_curve
fn step_2() -> Unit raise {
  jacobian_curve_c.set(@define.define_(@term_syntax.parse_term("(jacobian_curve : ((Ring[A], A, A), (A, A, A)) -> Bool)(((f : Ring[A]), (a : A), (b : A)), ((x : A), (y : A), (z : A))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && IN(z, ring_carrier(f)) && ring_pow(f, y, 2) == ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, a, ring_mul(f, x, ring_pow(f, z, 4))), ring_mul(f, b, ring_pow(f, z, 6)))))")))
}

///|
let jacobian_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_curve")

///|
/// `jacobian_curve`
pub fn jacobian_curve() -> @kernel.Thm {
  jacobian_curve_c.get()
}

///|
/// weierstrass_of_jacobian
fn step_3() -> Unit raise {
  weierstrass_of_jacobian_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_of_jacobian : (Ring[A], (A, A, A)) -> Option[(A, A)])((f : Ring[A]), ((x : A), (y : A), (z : A))) == (if z == ring_0(f) { NONE } else { SOME((ring_div(f, x, ring_pow(f, z, 2)), ring_div(f, y, ring_pow(f, z, 3)))) })")))
}

///|
let weierstrass_of_jacobian_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_of_jacobian")

///|
/// `weierstrass_of_jacobian`
pub fn weierstrass_of_jacobian() -> @kernel.Thm {
  weierstrass_of_jacobian_c.get()
}

///|
/// jacobian_of_weierstrass
fn step_4() -> Unit raise {
  jacobian_of_weierstrass_c.set(@define.define_(@term_syntax.parse_term("(jacobian_of_weierstrass : (Ring[A], Option[(A, A)]) -> (A, A, A))((f : Ring[A]), NONE) == (ring_1(f), ring_1(f), ring_0(f)) && jacobian_of_weierstrass(f, SOME(((x : A), (y : A)))) == (x, y, ring_1(f))")))
}

///|
let jacobian_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_of_weierstrass")

///|
/// `jacobian_of_weierstrass`
pub fn jacobian_of_weierstrass() -> @kernel.Thm {
  jacobian_of_weierstrass_c.get()
}

///|
/// jacobian_eq
fn step_5() -> Unit raise {
  jacobian_eq_c.set(@define.define_(@term_syntax.parse_term("(jacobian_eq : (Ring[A], (A, A, A), (A, A, A)) -> Bool)((f : Ring[A]), ((x : A), (y : A), (z : A)), ((x' : A), (y' : A), (z' : A))) == ((z == ring_0(f)) == (z' == ring_0(f)) && ring_mul(f, x, ring_pow(f, z', 2)) == ring_mul(f, x', ring_pow(f, z, 2)) && ring_mul(f, y, ring_pow(f, z', 3)) == ring_mul(f, y', ring_pow(f, z, 3)))")))
}

///|
let jacobian_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_eq")

///|
/// `jacobian_eq`
pub fn jacobian_eq() -> @kernel.Thm {
  jacobian_eq_c.get()
}

///|
/// jacobian_0
fn step_6() -> Unit raise {
  jacobian_0_c.set(@pair.new_definition(@term_syntax.parse_term("(jacobian_0 : ((Ring[A], A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A))) == (ring_1(f), ring_1(f), ring_0(f))")))
}

///|
let jacobian_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_0")

///|
/// `jacobian_0`
pub fn jacobian_0() -> @kernel.Thm {
  jacobian_0_c.get()
}

///|
/// jacobian_neg
fn step_7() -> Unit raise {
  jacobian_neg_c.set(@pair.new_definition(@term_syntax.parse_term("(jacobian_neg : ((Ring[A], A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A)), ((x : A), (y : A), (z : A))) == (x, ring_neg(f, y), z)")))
}

///|
let jacobian_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_neg")

///|
/// `jacobian_neg`
pub fn jacobian_neg() -> @kernel.Thm {
  jacobian_neg_c.get()
}

///|
/// jacobian_add
fn step_8() -> Unit raise {
  jacobian_add_c.set(@pair.new_definition(@term_syntax.parse_term("(jacobian_add : ((Ring[A], A, A), (A, A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A)), ((x1 : A), (y1 : A), (z1 : A)), ((x2 : A), (y2 : A), (z2 : A))) == (if z1 == ring_0(f) { (x2, y2, z2) } else { if z2 == ring_0(f) { (x1, y1, z1) } else { if jacobian_eq(f, (x1, y1, z1), (x2, y2, z2)) { LET((v : A) => (w : A) => LET_END(LET((x3 : A) => LET_END((x3, ring_add(f, ring_mul(f, ring_neg(f, ring_of_num(f, 8)), ring_pow(f, y1, 4)), ring_mul(f, ring_sub(f, v, x3), w)), ring_mul(f, ring_of_num(f, 2), ring_mul(f, y1, z1)))), ring_add(f, ring_mul(f, ring_neg(f, ring_of_num(f, 2)), v), ring_pow(f, w, 2)))), ring_mul(f, ring_of_num(f, 4), ring_mul(f, x1, ring_pow(f, y1, 2))), ring_add(f, ring_mul(f, ring_of_num(f, 3), ring_pow(f, x1, 2)), ring_mul(f, a, ring_pow(f, z1, 4)))) } else { if jacobian_eq(f, jacobian_neg((f, a, b), (x1, y1, z1)), (x2, y2, z2)) { jacobian_0((f, a, b)) } else { LET((r : A) => (s : A) => (t : A) => (u : A) => LET_END(LET((v : A) => (w : A) => LET_END(LET((x3 : A) => LET_END((x3, ring_add(f, ring_mul(f, ring_neg(f, t), ring_pow(f, v, 3)), ring_mul(f, ring_sub(f, ring_mul(f, r, ring_pow(f, v, 2)), x3), w)), ring_mul(f, v, ring_mul(f, z1, z2)))), ring_add(f, ring_sub(f, ring_neg(f, ring_pow(f, v, 3)), ring_mul(f, ring_of_num(f, 2), ring_mul(f, r, ring_pow(f, v, 2)))), ring_pow(f, w, 2)))), ring_sub(f, s, r), ring_sub(f, u, t))), ring_mul(f, x1, ring_pow(f, z2, 2)), ring_mul(f, x2, ring_pow(f, z1, 2)), ring_mul(f, y1, ring_pow(f, z2, 3)), ring_mul(f, y2, ring_pow(f, z1, 3))) } } } })")))
}

///|
let jacobian_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_add")

///|
/// `jacobian_add`
pub fn jacobian_add() -> @kernel.Thm {
  jacobian_add_c.get()
}

///|
/// JACOBIAN_CURVE_IMP_POINT
fn step_9() -> Unit raise {
  let t1 = @simp.simp_tac(@list.List([jacobian_curve(), jacobian_point()]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t1)
  jacobian_curve_imp_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ b : _, ∀ p : (_, _, _), jacobian_curve((f, a, b), p) → jacobian_point(f, p)"), t2))
}

///|
let jacobian_curve_imp_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_CURVE_IMP_POINT")

///|
/// `JACOBIAN_CURVE_IMP_POINT`
pub fn jacobian_curve_imp_point() -> @kernel.Thm {
  jacobian_curve_imp_point_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_POINT_EQ
fn step_10() -> Unit raise {
  let t4 = @simp.simp_tac(@list.List([jacobian_point(), @ringtheory.ring_0_v1(), @ringtheory.ring_1_v1()]))
  let t3 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_point(), jacobian_of_weierstrass()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t3), t4)
  jacobian_of_weierstrass_point_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], jacobian_point(f, jacobian_of_weierstrass(f, p)) == weierstrass_point(f, p)"), t5))
}

///|
let jacobian_of_weierstrass_point_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_POINT_EQ")

///|
/// `JACOBIAN_OF_WEIERSTRASS_POINT_EQ`
pub fn jacobian_of_weierstrass_point_eq() -> @kernel.Thm {
  jacobian_of_weierstrass_point_eq_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_POINT
fn step_11() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([jacobian_of_weierstrass_point_eq()]))
  jacobian_of_weierstrass_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], weierstrass_point(f, p) → jacobian_point(f, jacobian_of_weierstrass(f, p))"), t6))
}

///|
let jacobian_of_weierstrass_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_POINT")

///|
/// `JACOBIAN_OF_WEIERSTRASS_POINT`
pub fn jacobian_of_weierstrass_point() -> @kernel.Thm {
  jacobian_of_weierstrass_point_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_POINT
fn step_12() -> Unit raise {
  let t8 = @simp.asm_simp_tac(@list.List([@weierstrass.weierstrass_point(), @ringtheory.ring_div_v1(), @ringtheory.ring_pow_v1()]))
  let t7 = @tactics.repeat_tac(@tactics.gen_tac)
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@pair.forall_pair_thm(), weierstrass_of_jacobian(), jacobian_point()])), t7), @class.cond_cases_tac), t8)
  weierstrass_of_jacobian_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : (A, A, A), jacobian_point(f, p) → weierstrass_point(f, weierstrass_of_jacobian(f, p))"), t9))
}

///|
let weierstrass_of_jacobian_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_POINT")

///|
/// `WEIERSTRASS_OF_JACOBIAN_POINT`
pub fn weierstrass_of_jacobian_point() -> @kernel.Thm {
  weierstrass_of_jacobian_point_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_EQ
fn step_13() -> Unit raise {
  let t11 = @simp.simp_tac(@list.List([@pair.pair_eq()]))
  let t10 = @simp.rewrite_tac(@list.List([jacobian_of_weierstrass(), @ind_types.option_distinct(), @ind_types.option_inj()]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.field()])), t10), t11)
  jacobian_of_weierstrass_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) → (jacobian_of_weierstrass(f, p) == jacobian_of_weierstrass(f, q)) == (p == q)"), t12))
}

///|
let jacobian_of_weierstrass_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_EQ")

///|
/// `JACOBIAN_OF_WEIERSTRASS_EQ`
pub fn jacobian_of_weierstrass_eq() -> @kernel.Thm {
  jacobian_of_weierstrass_eq_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_EQ
fn step_14() -> Unit raise {
  let t16 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_mul_rzero(), @pair.pair_eq()]))
  let t15 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@ind_types.option_inj(), @ind_types.option_distinct()]))))
  let t14 = @tactics.repeat_tac(@tactics.strip_tac)
  let t13 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian(), jacobian_eq()]))
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), jacobian_point()])), t13), t14), t15), t16), @ringtheory.field_tac)
  weierstrass_of_jacobian_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && jacobian_point(f, p) && jacobian_point(f, q) → (weierstrass_of_jacobian(f, p) == weierstrass_of_jacobian(f, q)) == jacobian_eq(f, p, q)"), t17))
}

///|
let weierstrass_of_jacobian_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_EQ")

///|
/// `WEIERSTRASS_OF_JACOBIAN_EQ`
pub fn weierstrass_of_jacobian_eq() -> @kernel.Thm {
  weierstrass_of_jacobian_eq_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_OF_WEIERSTRASS
fn step_15() -> Unit raise {
  let t18 = @simp.simp_tac(@list.List([weierstrass_of_jacobian(), jacobian_of_weierstrass(), @weierstrass.weierstrass_point(), @ringtheory.ring_pow_one(), @ringtheory.ring_div_1()]))
  let t19 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.field()])), t18)
  weierstrass_of_jacobian_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : Option[(A, A)], field(f) && weierstrass_point(f, p) → weierstrass_of_jacobian(f, jacobian_of_weierstrass(f, p)) == p"), t19))
}

///|
let weierstrass_of_jacobian_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_JACOBIAN_OF_WEIERSTRASS`
pub fn weierstrass_of_jacobian_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_jacobian_of_weierstrass_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_OF_JACOBIAN
fn step_16() -> Unit raise {
  let t20 = @simp.simp_tac(@list.List([@equal.gsym(weierstrass_of_jacobian_eq()), weierstrass_of_jacobian_of_weierstrass(), jacobian_of_weierstrass_point_eq(), weierstrass_of_jacobian_point()]))
  jacobian_of_weierstrass_of_jacobian_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ p : (A, A, A), field(f) && jacobian_point(f, p) → jacobian_eq(f, jacobian_of_weierstrass(f, weierstrass_of_jacobian(f, p)), p)"), t20))
}

///|
let jacobian_of_weierstrass_of_jacobian_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_OF_JACOBIAN")

///|
/// `JACOBIAN_OF_WEIERSTRASS_OF_JACOBIAN`
pub fn jacobian_of_weierstrass_of_jacobian() -> @kernel.Thm {
  jacobian_of_weierstrass_of_jacobian_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_CURVE_EQ
fn step_17() -> Unit raise {
  let t33 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t28 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s25 = @tactics.mp_tac(x24)
      fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s25(x26)
      }
    })(@equal.sym(x27))
  }))
  let t23 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @simp.simp_tac(@list.List([jacobian_curve(), @ringtheory.ring_0_v1(), @ringtheory.ring_1_v1()]))
  let t21 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_curve(), jacobian_of_weierstrass()]))
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @weierstrass.weierstrass_point()])), t21), t22), t23), t28), fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x29 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x29))
      })((fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x30.1
      })(x31))
    })(x32)(x32)
  }), t33)
  jacobian_of_weierstrass_curve_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) → jacobian_curve((f, a, b), jacobian_of_weierstrass(f, p)) == weierstrass_curve((f, a, b), p)"), t34))
}

///|
let jacobian_of_weierstrass_curve_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_CURVE_EQ")

///|
/// `JACOBIAN_OF_WEIERSTRASS_CURVE_EQ`
pub fn jacobian_of_weierstrass_curve_eq() -> @kernel.Thm {
  jacobian_of_weierstrass_curve_eq_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_CURVE
fn step_18() -> Unit raise {
  let t35 = @meson.meson_tac(@list.List([jacobian_of_weierstrass_curve_eq(), @weierstrass.weierstrass_curve_imp_point()]))
  jacobian_of_weierstrass_curve_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) → jacobian_curve((f, a, b), jacobian_of_weierstrass(f, p))"), t35))
}

///|
let jacobian_of_weierstrass_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_CURVE")

///|
/// `JACOBIAN_OF_WEIERSTRASS_CURVE`
pub fn jacobian_of_weierstrass_curve() -> @kernel.Thm {
  jacobian_of_weierstrass_curve_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_CURVE
fn step_19() -> Unit raise {
  let t37 = @simp.asm_simp_tac(@list.List([@weierstrass.weierstrass_curve(), @ringtheory.ring_div_v1(), @ringtheory.ring_pow_v1()]))
  let t36 = @tactics.repeat_tac(@tactics.strip_tac)
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@pair.forall_pair_thm(), weierstrass_of_jacobian(), jacobian_curve()])), t36), @class.cond_cases_tac), t37), @ringtheory.field_tac)
  weierstrass_of_jacobian_curve_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_curve((f, a, b), p) → weierstrass_curve((f, a, b), weierstrass_of_jacobian(f, p))"), t38))
}

///|
let weierstrass_of_jacobian_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_CURVE")

///|
/// `WEIERSTRASS_OF_JACOBIAN_CURVE`
pub fn weierstrass_of_jacobian_curve() -> @kernel.Thm {
  weierstrass_of_jacobian_curve_c.get()
}

///|
/// JACOBIAN_POINT_NEG
fn step_20() -> Unit raise {
  let t50 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t45 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s42 = @tactics.mp_tac(x41)
      fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s42(x43)
      }
    })(@equal.sym(x44))
  }))
  let t40 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t39 = @tactics.repeat_tac(@tactics.strip_tac)
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), jacobian_neg(), jacobian_point()])), t39), t40), t45), fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x46 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x46))
      })((fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x47.1
      })(x48))
    })(x49)(x49)
  }), t50)
  jacobian_point_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) → jacobian_point(f, jacobian_neg((f, a, b), p))"), t51))
}

///|
let jacobian_point_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_POINT_NEG")

///|
/// `JACOBIAN_POINT_NEG`
pub fn jacobian_point_neg() -> @kernel.Thm {
  jacobian_point_neg_c.get()
}

///|
/// JACOBIAN_CURVE_NEG
fn step_21() -> Unit raise {
  let t63 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t58 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s55 = @tactics.mp_tac(x54)
      fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s55(x56)
      }
    })(@equal.sym(x57))
  }))
  let t53 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t52 = @tactics.repeat_tac(@tactics.strip_tac)
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), jacobian_neg(), jacobian_curve()])), t52), t53), t58), fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x59 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x59))
      })((fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x60.1
      })(x61))
    })(x62)(x62)
  }), t63)
  jacobian_curve_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_curve((f, a, b), p) → jacobian_curve((f, a, b), jacobian_neg((f, a, b), p))"), t64))
}

///|
let jacobian_curve_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_CURVE_NEG")

///|
/// `JACOBIAN_CURVE_NEG`
pub fn jacobian_curve_neg() -> @kernel.Thm {
  jacobian_curve_neg_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_NEG
fn step_22() -> Unit raise {
  let t66 = @simp.asm_rewrite_tac(@list.List([@weierstrass.weierstrass_neg(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t65 = @tactics.repeat_tac(@tactics.strip_tac)
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), jacobian_neg(), weierstrass_of_jacobian(), jacobian_point()])), t65), @class.cond_cases_tac), t66), @ringtheory.field_tac)
  weierstrass_of_jacobian_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) → weierstrass_of_jacobian(f, jacobian_neg((f, a, b), p)) == weierstrass_neg((f, a, b), weierstrass_of_jacobian(f, p))"), t67))
}

///|
let weierstrass_of_jacobian_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_NEG")

///|
/// `WEIERSTRASS_OF_JACOBIAN_NEG`
pub fn weierstrass_of_jacobian_neg() -> @kernel.Thm {
  weierstrass_of_jacobian_neg_c.get()
}

///|
/// JACOBIAN_EQ_NEG
fn step_23() -> Unit raise {
  let t76 = @simp.asm_simp_tac(@list.List([weierstrass_of_jacobian_neg()]))
  let t75 = @simp.asm_simp_tac(@list.List([@equal.gsym(weierstrass_of_jacobian_eq()), jacobian_point_neg()]))
  let t74 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s69 = @tactics.assume_tac(x68)
    fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s69(x70)
    }
  }, fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s72 = @tactics.mp_tac(x71)
    fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s72(x73)
    }
  })))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t74), t75), t76)
  jacobian_eq_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ p' : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) && jacobian_point(f, p') && jacobian_eq(f, p, p') → jacobian_eq(f, jacobian_neg((f, a, b), p), jacobian_neg((f, a, b), p'))"), t77))
}

///|
let jacobian_eq_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_EQ_NEG")

///|
/// `JACOBIAN_EQ_NEG`
pub fn jacobian_eq_neg() -> @kernel.Thm {
  jacobian_eq_neg_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_NEG_OF_WEIERSTRASS
fn step_24() -> Unit raise {
  let t78 = @simp.simp_tac(@list.List([weierstrass_of_jacobian_neg(), jacobian_of_weierstrass_point(), weierstrass_of_jacobian_of_weierstrass()]))
  weierstrass_of_jacobian_neg_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) → weierstrass_of_jacobian(f, jacobian_neg((f, a, b), jacobian_of_weierstrass(f, p))) == weierstrass_neg((f, a, b), p)"), t78))
}

///|
let weierstrass_of_jacobian_neg_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_NEG_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_JACOBIAN_NEG_OF_WEIERSTRASS`
pub fn weierstrass_of_jacobian_neg_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_jacobian_neg_of_weierstrass_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_NEG
fn step_25() -> Unit raise {
  let t79 = @simp.simp_tac(@list.List([@equal.gsym(weierstrass_of_jacobian_eq()), jacobian_of_weierstrass_point(), jacobian_point_neg(), @weierstrass.weierstrass_point_neg(), weierstrass_of_jacobian_neg(), weierstrass_of_jacobian_of_weierstrass()]))
  jacobian_of_weierstrass_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) → jacobian_eq(f, jacobian_of_weierstrass(f, weierstrass_neg((f, a, b), p)), jacobian_neg((f, a, b), jacobian_of_weierstrass(f, p)))"), t79))
}

///|
let jacobian_of_weierstrass_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_NEG")

///|
/// `JACOBIAN_OF_WEIERSTRASS_NEG`
pub fn jacobian_of_weierstrass_neg() -> @kernel.Thm {
  jacobian_of_weierstrass_neg_c.get()
}

///|
/// JACOBIAN_POINT_ADD
fn step_26() -> Unit raise {
  let t83 = @tactics.repeat_tac(@tactics.strip_tac)
  let t82 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([jacobian_add(), jacobian_point(), jacobian_eq(), @pair.let_def(), @pair.let_end_def()]))))
  let t81 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t80 = @tactics.repeat_tac(@tactics.strip_tac)
  let t84 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), jacobian_add(), jacobian_point(), jacobian_0(), jacobian_eq(), @pair.let_def(), @pair.let_end_def()])), t80), t81), t82), t83), @ringtheory.ring_carrier_tac)
  jacobian_point_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) && jacobian_point(f, q) → jacobian_point(f, jacobian_add((f, a, b), p, q))"), t84))
}

///|
let jacobian_point_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_POINT_ADD")

///|
/// `JACOBIAN_POINT_ADD`
pub fn jacobian_point_add() -> @kernel.Thm {
  jacobian_point_add_c.get()
}

///|
/// JACOBIAN_CURVE_ADD
fn step_27() -> Unit raise {
  let t99 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t94 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s91 = @tactics.mp_tac(x90)
      fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s91(x92)
      }
    })(@equal.sym(x93))
  }))
  let t89 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t88 = @tactics.repeat_tac(@tactics.strip_tac)
  let t87 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([jacobian_add(), jacobian_curve(), jacobian_eq(), @pair.let_def(), @pair.let_end_def()]))))
  let t86 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t85 = @tactics.repeat_tac(@tactics.strip_tac)
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), jacobian_add(), jacobian_curve(), jacobian_0(), jacobian_eq(), @pair.let_def(), @pair.let_end_def()])), t85), t86), t87), t88), t89), t94), fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x95 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(@ringtheory.integral_domain_rule(x95))
      })((fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x96.1
      })(x97))
    })(x98)(x98)
  }), t99)
  jacobian_curve_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_curve((f, a, b), p) && jacobian_curve((f, a, b), q) → jacobian_curve((f, a, b), jacobian_add((f, a, b), p, q))"), t100))
}

///|
let jacobian_curve_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_CURVE_ADD")

///|
/// `JACOBIAN_CURVE_ADD`
pub fn jacobian_curve_add() -> @kernel.Thm {
  jacobian_curve_add_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_ADD
fn step_28() -> Unit raise {
  let t126 = @tactics.first_x_assum(@tactics.conjuncts_then(fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s124 = @tactics.assume_tac(x123)
    fn(x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s124(x125)
    }
  }))
  let t127 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.first_x_assum(@tactics.disj_cases_tac), t126))
  let t122 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t121 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t120 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t119 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian()]))
  let t118 = @tactics.repeat_tac(@pair.let_tac)
  let t117 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t116 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t115 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_div(), @ringtheory.ring_inv_pow()]))
  let t114 = @simp.asm_rewrite_tac(@list.List([jacobian_eq(), jacobian_neg(), jacobian_0()]))
  let t113 = @simp.asm_rewrite_tac(@list.List([weierstrass_of_jacobian(), @weierstrass.weierstrass_add()]))
  let t111 = @term_syntax.parse_term("(z2 : A) == ring_0((f : Ring[A]))")
  let t112 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(z1 : A) == ring_0((f : Ring[A]))"), t111]))
  let t110 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian(), jacobian_add()]))
  let t101 = @term_syntax.parse_term("(z2 : A)")
  let t102 = @term_syntax.parse_term("(y2 : A)")
  let t103 = @term_syntax.parse_term("(x2 : A)")
  let t104 = @term_syntax.parse_term("(z1 : A)")
  let t105 = @term_syntax.parse_term("(y1 : A)")
  let t106 = @term_syntax.parse_term("(x1 : A)")
  let t107 = @term_syntax.parse_term("(b : A)")
  let t108 = @term_syntax.parse_term("(a : A)")
  let t109 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t108, t107, t106, t105, t104, t103, t102, t101]))
  let t128 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not23(), @pair.forall_pair_thm(), jacobian_point()])), t109), @tactics.strip_tac), t110), t112), t113), t114), t115), t116), t117), t118), t119), t120), t121), t122), t127), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_jacobian_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) && jacobian_point(f, q) → weierstrass_of_jacobian(f, jacobian_add((f, a, b), p, q)) == weierstrass_add((f, a, b), weierstrass_of_jacobian(f, p), weierstrass_of_jacobian(f, q))"), t128))
}

///|
let weierstrass_of_jacobian_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_ADD")

///|
/// `WEIERSTRASS_OF_JACOBIAN_ADD`
pub fn weierstrass_of_jacobian_add() -> @kernel.Thm {
  weierstrass_of_jacobian_add_c.get()
}

///|
/// JACOBIAN_EQ_ADD
fn step_29() -> Unit raise {
  let t137 = @simp.asm_simp_tac(@list.List([weierstrass_of_jacobian_add()]))
  let t136 = @simp.asm_simp_tac(@list.List([@equal.gsym(weierstrass_of_jacobian_eq()), jacobian_point_add()]))
  let t135 = @tactics.replicate_tac(9, @tactics.disch_then(@tactics.conjuncts_then2(fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s130 = @tactics.assume_tac(x129)
    fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s130(x131)
    }
  }, fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s133 = @tactics.mp_tac(x132)
    fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s133(x134)
    }
  })))
  let t138 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t135), t136), t137)
  jacobian_eq_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ p' : (A, A, A), ∀ q : (A, A, A), ∀ q' : (A, A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) && jacobian_point(f, p') && jacobian_point(f, q) && jacobian_point(f, q') && jacobian_eq(f, p, p') && jacobian_eq(f, q, q') → jacobian_eq(f, jacobian_add((f, a, b), p, q), jacobian_add((f, a, b), p', q'))"), t138))
}

///|
let jacobian_eq_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_EQ_ADD")

///|
/// `JACOBIAN_EQ_ADD`
pub fn jacobian_eq_add() -> @kernel.Thm {
  jacobian_eq_add_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_ADD_OF_WEIERSTRASS
fn step_30() -> Unit raise {
  let t139 = @simp.simp_tac(@list.List([weierstrass_of_jacobian_add(), jacobian_of_weierstrass_point(), weierstrass_of_jacobian_of_weierstrass()]))
  weierstrass_of_jacobian_add_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) && weierstrass_point(f, q) → weierstrass_of_jacobian(f, jacobian_add((f, a, b), jacobian_of_weierstrass(f, p), jacobian_of_weierstrass(f, q))) == weierstrass_add((f, a, b), p, q)"), t139))
}

///|
let weierstrass_of_jacobian_add_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_ADD_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_JACOBIAN_ADD_OF_WEIERSTRASS`
pub fn weierstrass_of_jacobian_add_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_jacobian_add_of_weierstrass_c.get()
}

///|
/// JACOBIAN_OF_WEIERSTRASS_ADD
fn step_31() -> Unit raise {
  let t140 = @simp.simp_tac(@list.List([@equal.gsym(weierstrass_of_jacobian_eq()), jacobian_of_weierstrass_point(), jacobian_point_add(), @weierstrass.weierstrass_point_add(), weierstrass_of_jacobian_add(), weierstrass_of_jacobian_of_weierstrass()]))
  jacobian_of_weierstrass_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) && weierstrass_point(f, q) → jacobian_eq(f, jacobian_of_weierstrass(f, weierstrass_add((f, a, b), p, q)), jacobian_add((f, a, b), jacobian_of_weierstrass(f, p), jacobian_of_weierstrass(f, q)))"), t140))
}

///|
let jacobian_of_weierstrass_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JACOBIAN_OF_WEIERSTRASS_ADD")

///|
/// `JACOBIAN_OF_WEIERSTRASS_ADD`
pub fn jacobian_of_weierstrass_add() -> @kernel.Thm {
  jacobian_of_weierstrass_add_c.get()
}

///|
/// jacobian_add_unexceptional
fn step_32() -> Unit raise {
  jacobian_add_unexceptional_c.set(@pair.new_definition(@term_syntax.parse_term("(jacobian_add_unexceptional : ((Ring[A], A, A), (A, A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A)), ((x1 : A), (y1 : A), (z1 : A)), ((x2 : A), (y2 : A), (z2 : A))) == (if z1 == ring_0(f) { (x2, y2, z2) } else { if z2 == ring_0(f) { (x1, y1, z1) } else { LET((r : A) => (s : A) => (t : A) => (u : A) => LET_END(LET((v : A) => (w : A) => LET_END(LET((x3 : A) => LET_END((x3, ring_add(f, ring_mul(f, ring_neg(f, t), ring_pow(f, v, 3)), ring_mul(f, ring_sub(f, ring_mul(f, r, ring_pow(f, v, 2)), x3), w)), ring_mul(f, v, ring_mul(f, z1, z2)))), ring_add(f, ring_sub(f, ring_neg(f, ring_pow(f, v, 3)), ring_mul(f, ring_of_num(f, 2), ring_mul(f, r, ring_pow(f, v, 2)))), ring_pow(f, w, 2)))), ring_sub(f, s, r), ring_sub(f, u, t))), ring_mul(f, x1, ring_pow(f, z2, 2)), ring_mul(f, x2, ring_pow(f, z1, 2)), ring_mul(f, y1, ring_pow(f, z2, 3)), ring_mul(f, y2, ring_pow(f, z1, 3))) } })")))
}

///|
let jacobian_add_unexceptional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_add_unexceptional")

///|
/// `jacobian_add_unexceptional`
pub fn jacobian_add_unexceptional() -> @kernel.Thm {
  jacobian_add_unexceptional_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_ADD_UNEXCEPTIONAL
fn step_33() -> Unit raise {
  let t167 = @tactics.first_x_assum(@tactics.conjuncts_then(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s165 = @tactics.assume_tac(x164)
    fn(x166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s165(x166)
    }
  }))
  let t168 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.first_x_assum(@tactics.disj_cases_tac), t167))
  let t163 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t162 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t161 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t160 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian()]))
  let t159 = @tactics.repeat_tac(@pair.let_tac)
  let t158 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t157 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t156 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_div(), @ringtheory.ring_inv_pow()]))
  let t155 = @simp.asm_rewrite_tac(@list.List([jacobian_neg(), jacobian_0()]))
  let t154 = @simp.asm_rewrite_tac(@list.List([weierstrass_of_jacobian(), @weierstrass.weierstrass_add()]))
  let t152 = @term_syntax.parse_term("(z2 : A) == ring_0((f : Ring[A]))")
  let t153 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(z1 : A) == ring_0((f : Ring[A]))"), t152]))
  let t151 = @simp.rewrite_tac(@list.List([jacobian_eq()]))
  let t150 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian(), jacobian_add_unexceptional()]))
  let t141 = @term_syntax.parse_term("(z2 : A)")
  let t142 = @term_syntax.parse_term("(y2 : A)")
  let t143 = @term_syntax.parse_term("(x2 : A)")
  let t144 = @term_syntax.parse_term("(z1 : A)")
  let t145 = @term_syntax.parse_term("(y1 : A)")
  let t146 = @term_syntax.parse_term("(x1 : A)")
  let t147 = @term_syntax.parse_term("(b : A)")
  let t148 = @term_syntax.parse_term("(a : A)")
  let t149 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t148, t147, t146, t145, t144, t143, t142, t141]))
  let t169 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not23(), @pair.forall_pair_thm(), jacobian_point()])), t149), t150), t151), t153), t154), @tactics.strip_tac), t155), t156), t157), t158), t159), t160), t161), t162), t163), t168), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_jacobian_add_unexceptional_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), ∀ q : (A, A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) && jacobian_point(f, q) && !jacobian_eq(f, p, q) → weierstrass_of_jacobian(f, jacobian_add_unexceptional((f, a, b), p, q)) == weierstrass_add((f, a, b), weierstrass_of_jacobian(f, p), weierstrass_of_jacobian(f, q))"), t169))
}

///|
let weierstrass_of_jacobian_add_unexceptional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_ADD_UNEXCEPTIONAL")

///|
/// `WEIERSTRASS_OF_JACOBIAN_ADD_UNEXCEPTIONAL`
pub fn weierstrass_of_jacobian_add_unexceptional() -> @kernel.Thm {
  weierstrass_of_jacobian_add_unexceptional_c.get()
}

///|
/// jacobian_double_unexceptional
fn step_34() -> Unit raise {
  jacobian_double_unexceptional_c.set(@pair.new_definition(@term_syntax.parse_term("(jacobian_double_unexceptional : ((Ring[A], A, A), (A, A, A)) -> (A, A, A))(((f : Ring[A]), (a : A), (b : A)), ((x1 : A), (y1 : A), (z1 : A))) == LET((v : A) => (w : A) => LET_END(LET((x3 : A) => LET_END((x3, ring_add(f, ring_mul(f, ring_neg(f, ring_of_num(f, 8)), ring_pow(f, y1, 4)), ring_mul(f, ring_sub(f, v, x3), w)), ring_mul(f, ring_of_num(f, 2), ring_mul(f, y1, z1)))), ring_add(f, ring_mul(f, ring_neg(f, ring_of_num(f, 2)), v), ring_pow(f, w, 2)))), ring_mul(f, ring_of_num(f, 4), ring_mul(f, x1, ring_pow(f, y1, 2))), ring_add(f, ring_mul(f, ring_of_num(f, 3), ring_pow(f, x1, 2)), ring_mul(f, a, ring_pow(f, z1, 4))))")))
}

///|
let jacobian_double_unexceptional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jacobian_double_unexceptional")

///|
/// `jacobian_double_unexceptional`
pub fn jacobian_double_unexceptional() -> @kernel.Thm {
  jacobian_double_unexceptional_c.get()
}

///|
/// WEIERSTRASS_OF_JACOBIAN_DOUBLE_UNEXCEPTIONAL
fn step_35() -> Unit raise {
  let t191 = @tactics.first_x_assum(@tactics.conjuncts_then(fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s189 = @tactics.assume_tac(x188)
    fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s189(x190)
    }
  }))
  let t192 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.first_x_assum(@tactics.disj_cases_tac), t191))
  let t187 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t186 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t185 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t184 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian()]))
  let t183 = @tactics.repeat_tac(@pair.let_tac)
  let t182 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t181 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t180 = @simp.asm_simp_tac(@list.List([@ringtheory.ring_div(), @ringtheory.ring_inv_pow()]))
  let t179 = @simp.asm_rewrite_tac(@list.List([jacobian_neg(), jacobian_0()]))
  let t178 = @simp.asm_rewrite_tac(@list.List([weierstrass_of_jacobian(), @weierstrass.weierstrass_add()]))
  let t177 = @class.asm_cases_tac(@term_syntax.parse_term("(z1 : A) == ring_0((f : Ring[A]))"))
  let t176 = @simp.rewrite_tac(@list.List([weierstrass_of_jacobian(), jacobian_double_unexceptional()]))
  let t170 = @term_syntax.parse_term("(z1 : A)")
  let t171 = @term_syntax.parse_term("(y1 : A)")
  let t172 = @term_syntax.parse_term("(x1 : A)")
  let t173 = @term_syntax.parse_term("(b : A)")
  let t174 = @term_syntax.parse_term("(a : A)")
  let t175 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Ring[A])"), t174, t173, t172, t171, t170]))
  let t193 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not23(), @pair.forall_pair_thm(), jacobian_point()])), t175), t176), t177), t178), @tactics.strip_tac), t179), t180), t181), t182), t183), t184), t185), t186), t187), t192), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_jacobian_double_unexceptional_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : (A, A, A), field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && jacobian_point(f, p) → weierstrass_of_jacobian(f, jacobian_double_unexceptional((f, a, b), p)) == weierstrass_add((f, a, b), weierstrass_of_jacobian(f, p), weierstrass_of_jacobian(f, p))"), t193))
}

///|
let weierstrass_of_jacobian_double_unexceptional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_JACOBIAN_DOUBLE_UNEXCEPTIONAL")

///|
/// `WEIERSTRASS_OF_JACOBIAN_DOUBLE_UNEXCEPTIONAL`
pub fn weierstrass_of_jacobian_double_unexceptional() -> @kernel.Thm {
  weierstrass_of_jacobian_double_unexceptional_c.get()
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
}
