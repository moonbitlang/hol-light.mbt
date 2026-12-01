// Translated from upstream 100/buffon.ml; edit this file directly.

///|
/// 100/buffon.ml:32
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// uniform_rv
fn step_2() -> Unit raise {
  uniform_rv_c.set(@pair.new_definition(@term_syntax.parse_term("(uniform_rv : (Prob_space[A], (A) -> Real, Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (a : Real), (b : Real)) == (random_variable(p, X) && a < b && (∀ t : Real, distribution_fn(p, X, t) == (if t < a { real_of_num(0) } else { if b <= t { real_of_num(1) } else { (t - a) / (b - a) } })))")))
}

///|
let uniform_rv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("uniform_rv")

///|
/// `uniform_rv`
pub fn uniform_rv() -> @kernel.Thm {
  uniform_rv_c.get()
}

///|
/// UNIFORM_RV_IMP_RV
fn step_3() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([uniform_rv()])), t1)
  uniform_rv_imp_rv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, uniform_rv(p, X, a, b) → random_variable(p, X)"), t2))
}

///|
let uniform_rv_imp_rv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RV_IMP_RV")

///|
/// `UNIFORM_RV_IMP_RV`
pub fn uniform_rv_imp_rv() -> @kernel.Thm {
  uniform_rv_imp_rv_c.get()
}

///|
/// UNIFORM_RV_BOUNDS
fn step_4() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([]))
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([uniform_rv()])), t3)
  uniform_rv_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, uniform_rv(p, X, a, b) → a < b"), t4))
}

///|
let uniform_rv_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RV_BOUNDS")

///|
/// `UNIFORM_RV_BOUNDS`
pub fn uniform_rv_bounds() -> @kernel.Thm {
  uniform_rv_bounds_c.get()
}

///|
/// UNIFORM_RV_CDF_MID
fn step_5() -> Unit raise {
  let t6 = @simp.asm_rewrite_tac(@list.List([]))
  let t5 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uniform_rv()])), t5), t6), @class.cond_cases_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), @class.cond_cases_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), @tactics.refl_tac)
  uniform_rv_cdf_mid_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, ∀ t : Real, uniform_rv(p, X, a, b) && a <= t && t < b → distribution_fn(p, X, t) == (t - a) / (b - a)"), t7))
}

///|
let uniform_rv_cdf_mid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RV_CDF_MID")

///|
/// `UNIFORM_RV_CDF_MID`
pub fn uniform_rv_cdf_mid() -> @kernel.Thm {
  uniform_rv_cdf_mid_c.get()
}

///|
/// UNIFORM_RV_CDF_HIGH
fn step_6() -> Unit raise {
  let t9 = @simp.asm_rewrite_tac(@list.List([]))
  let t8 = @tactics.repeat_tac(@tactics.strip_tac)
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uniform_rv()])), t8), t9), @class.cond_cases_tac), @calc_rat.asm_real_arith_tac)
  uniform_rv_cdf_high_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, ∀ t : Real, uniform_rv(p, X, a, b) && b <= t → distribution_fn(p, X, t) == real_of_num(1)"), t10))
}

///|
let uniform_rv_cdf_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RV_CDF_HIGH")

///|
/// `UNIFORM_RV_CDF_HIGH`
pub fn uniform_rv_cdf_high() -> @kernel.Thm {
  uniform_rv_cdf_high_c.get()
}

///|
/// UNIFORM_RV_CDF_LOW
fn step_7() -> Unit raise {
  let t12 = @simp.asm_rewrite_tac(@list.List([]))
  let t11 = @tactics.repeat_tac(@tactics.strip_tac)
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uniform_rv()])), t11), t12), @class.cond_cases_tac), @calc_rat.asm_real_arith_tac)
  uniform_rv_cdf_low_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, ∀ t : Real, uniform_rv(p, X, a, b) && t < a → distribution_fn(p, X, t) == real_of_num(0)"), t13))
}

///|
let uniform_rv_cdf_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RV_CDF_LOW")

///|
/// `UNIFORM_RV_CDF_LOW`
pub fn uniform_rv_cdf_low() -> @kernel.Thm {
  uniform_rv_cdf_low_c.get()
}

///|
/// UNIFORM_RV_CDF_ZERO
fn step_8() -> Unit raise {
  let t25 = @simp.simp_tac(@list.List([@real.real_sub_rzero()]))
  let t24 = @list.List([@meson.asm_meson_tac(@list.List([uniform_rv_bounds()])), @tactics.all_tac])
  let t23 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real)"), fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s21 = @tactics.assume_tac(x20)
    fn(x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s21(x22)
    }
  })
  let t19 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @term_syntax.parse_term("(t : Real)")
  let t15 = @term_syntax.parse_term("(b : Real)")
  let t16 = @term_syntax.parse_term("real_of_num(0)")
  let t17 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t18 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t17, t16, t15, t14]), uniform_rv_cdf_mid()))
  let t26 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t18), t19), t23), t24), t25)
  uniform_rv_cdf_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ b : Real, ∀ t : Real, uniform_rv(p, X, real_of_num(0), b) && real_of_num(0) <= t && t < b → distribution_fn(p, X, t) == t / b"), t26))
}

///|
let uniform_rv_cdf_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RV_CDF_ZERO")

///|
/// `UNIFORM_RV_CDF_ZERO`
pub fn uniform_rv_cdf_zero() -> @kernel.Thm {
  uniform_rv_cdf_zero_c.get()
}

///|
/// UNIFORM_ZERO_CDF_RANGE
fn step_9() -> Unit raise {
  let t45 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t44 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real)"))
  let t43 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t42 = @tactics.match_mp_tac(uniform_rv_cdf_high())
  let t41 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_div_refl(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (b : Real) → !(b == real_of_num(0))"))])), @tactics.all_tac])
  let t40 = @tactics.subgoal_then(@term_syntax.parse_term("(b : Real) / b == real_of_num(1)"), fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x38
    @simp.rewrite_tac(@list.List([th]))
  })
  let t37 = @list.List([@meson.asm_meson_tac(@list.List([uniform_rv_bounds()])), @tactics.all_tac])
  let t36 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real)"), fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s34 = @tactics.assume_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  })
  let t32 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Real) == (b : Real)"), fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s30 = @tactics.subst1_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t28 = @list.List([@meson.asm_meson_tac(@list.List([uniform_rv_cdf_zero()])), @tactics.all_tac])
  let t27 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) < (b : Real)"))
  let t46 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t27), t28), t32), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t36), t37), t40), t41), t42), t43), t44), t45)
  uniform_zero_cdf_range_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ b : Real, ∀ c : Real, uniform_rv(p, X, real_of_num(0), b) && real_of_num(0) <= c && c <= b → distribution_fn(p, X, c) == c / b"), t46))
}

///|
let uniform_zero_cdf_range_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_ZERO_CDF_RANGE")

///|
/// `UNIFORM_ZERO_CDF_RANGE`
pub fn uniform_zero_cdf_range() -> @kernel.Thm {
  uniform_zero_cdf_range_c.get()
}

///|
/// HAS_REAL_INTEGRAL_SIN_0_PI
fn step_10() -> Unit raise {
  let t62 = @simp.rewrite_tac(@list.List([@calc_int.real_neg_neg()]))
  let t59 = @drule.match_mp(@realanalysis.has_real_derivative_neg())
  let t61 = @tactics.disch_then(fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s57 = @tactics.mp_tac(x56)
      fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s57(x58)
      }
    })(t59(x60))
  })
  let t55 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @realanalysis.has_real_derivative_cos()))
  let t54 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t53 = @tactics.repeat_tac(@tactics.strip_tac)
  let t52 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos()), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t51 = @tactics.match_mp_tac(@realanalysis.real_fundamental_theorem_of_calculus())
  let t50 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.cos_0(), @transcendentals.cos_pi()])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) == -cos(pi) - -cos(real_of_num(0))"), fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s48 = @tactics.subst1_tac(x47)
    fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s48(x49)
    }
  }), t50), t51), @tactics.conj_tac), t52), t53), t54), t55), t61), t62)
  has_real_integral_sin_0_pi_c.set(@tactics.prove(@term_syntax.parse_term("has_real_integral(sin, real_of_num(2), real_interval([(real_of_num(0), pi)]))"), t63))
}

///|
let has_real_integral_sin_0_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_REAL_INTEGRAL_SIN_0_PI")

///|
/// `HAS_REAL_INTEGRAL_SIN_0_PI`
pub fn has_real_integral_sin_0_pi() -> @kernel.Thm {
  has_real_integral_sin_0_pi_c.get()
}

///|
/// HAS_REAL_INTEGRAL_CMUL_SIN_0_PI
fn step_11() -> Unit raise {
  let t73 = @simp.rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t70 = @drule.match_mp(@realanalysis.has_real_integral_lmul())
  let t67 = @term_syntax.parse_term("(c : Real)")
  let t72 = @tactics.disch_then(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s65 = @tactics.mp_tac(x64)
        fn(x66 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s65(x66)
        }
      })(((x68 : @kernel.Thm) => @bool.spec(t67, x68))(x69))
    })(t70(x71))
  })
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(has_real_integral_sin_0_pi())), t72), t73)
  has_real_integral_cmul_sin_0_pi_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, has_real_integral((t : Real) => c * sin(t), real_of_num(2) * c, real_interval([(real_of_num(0), pi)]))"), t74))
}

///|
let has_real_integral_cmul_sin_0_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_REAL_INTEGRAL_CMUL_SIN_0_PI")

///|
/// `HAS_REAL_INTEGRAL_CMUL_SIN_0_PI`
pub fn has_real_integral_cmul_sin_0_pi() -> @kernel.Thm {
  has_real_integral_cmul_sin_0_pi_c.get()
}

///|
/// SIN_LIPSCHITZ
fn step_12() -> Unit raise {
  let t108 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @transcendentals.cos_bound())), @calc_rat.real_arith_tac), @calc_rat.real_arith_tac])
  let t107 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t106 = @simp.gen_rewrite_tac(fn(x103 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s104 = @equal.rand_conv(x103)
    fn(x105 : @kernel.Term) -> @kernel.Thm raise {
      s104(x105)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t102 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t101 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t99 = @simp.rewrite_tac(@list.List([@realanalysis.has_real_derivative_sin()]))
  let t98 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t97 = @tactics.repeat_tac(@tactics.strip_tac)
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t97), t98), t99), @tactics.all_tac])
  let t93 = @term_syntax.parse_term("(a : Real)")
  let t94 = @term_syntax.parse_term("(b : Real)")
  let t95 = @term_syntax.parse_term("cos")
  let t96 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sin"), t95, t94, t93]), @realanalysis.real_mvt_very_simple()))
  let t109 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - (y : Real)) == abs(y - x)"))])), t96), @tactics.ants_tac), t100), t101), t102), t106), t107), @tactics.conj_tac), t108)
  let t92 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @transcendentals.cos_bound())), @calc_rat.real_arith_tac), @calc_rat.real_arith_tac])
  let t91 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t90 = @simp.gen_rewrite_tac(fn(x87 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s88 = @equal.rand_conv(x87)
    fn(x89 : @kernel.Term) -> @kernel.Thm raise {
      s88(x89)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t86 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t85 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t83 = @simp.rewrite_tac(@list.List([@realanalysis.has_real_derivative_sin()]))
  let t82 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t81 = @tactics.repeat_tac(@tactics.strip_tac)
  let t84 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t81), t82), t83), @tactics.all_tac])
  let t78 = @term_syntax.parse_term("(b : Real)")
  let t79 = @term_syntax.parse_term("(a : Real)")
  let t80 = @term_syntax.parse_term("cos")
  let t110 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sin"), t80, t79, t78]), @realanalysis.real_mvt_very_simple())), @tactics.ants_tac), t84), t85), t86), t90), t91), @tactics.conj_tac), t92), t109])
  let t77 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) < (b : Real)"))
  let t76 = @list.List([@simp.asm_rewrite_tac(@list.List([@real.real_sub_refl(), @real.real_abs_0(), @realax.real_le_refl()])), @tactics.all_tac])
  let t75 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) == (b : Real)"))
  let t111 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t75), t76), t77), t110)
  sin_lipschitz_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, abs(sin(b) - sin(a)) <= abs(b - a)"), t111))
}

///|
let sin_lipschitz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_LIPSCHITZ")

///|
/// `SIN_LIPSCHITZ`
pub fn sin_lipschitz() -> @kernel.Thm {
  sin_lipschitz_c.get()
}

///|
/// REAL_EQ_EPSILON
fn step_13() -> Unit raise {
  let t120 = @simp.asm_rewrite_tac(@list.List([@realarith.real_lt_refl()]))
  let t116 = @term_syntax.parse_term("abs((x : Real) - (y : Real))")
  let t119 = @tactics.first_x_assum(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s114 = @tactics.mp_tac(x113)
      fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s114(x115)
      }
    })(((x117 : @kernel.Thm) => @bool.spec(t116, x117))(x118))
  })
  let t112 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < abs((x : Real) - (y : Real))) → x == y")))
  let t121 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t112), @tactics.disch_tac), t119), t120)
  real_eq_epsilon_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (∀ e : Real, real_of_num(0) < e → abs(x - y) < e) → x == y"), t121))
}

///|
let real_eq_epsilon_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_EQ_EPSILON")

///|
/// `REAL_EQ_EPSILON`
pub fn real_eq_epsilon() -> @kernel.Thm {
  real_eq_epsilon_c.get()
}

///|
/// SANDWICH_ABS_BOUND
fn step_14() -> Unit raise {
  sandwich_abs_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ l : Real, ∀ r : Real, l <= a && a <= r && l <= b && b <= r → abs(a - b) <= r - l"), @calc_rat.real_arith_tac))
}

///|
let sandwich_abs_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SANDWICH_ABS_BOUND")

///|
/// `SANDWICH_ABS_BOUND`
pub fn sandwich_abs_bound() -> @kernel.Thm {
  sandwich_abs_bound_c.get()
}

///|
/// INDEP_JOINT_CDF
fn step_15() -> Unit raise {
  let t122 = @meson.meson_tac(@list.List([]))
  let t123 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@expectation.indep_rv(), @expectation.distribution_fn()])), t122)
  indep_joint_cdf_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Y : (A) -> Real, ∀ a : Real, ∀ b : Real, indep_rv(p, X, Y) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= a && Y(x) <= b}) == distribution_fn(p, X, a) * distribution_fn(p, Y, b)"), t123))
}

///|
let indep_joint_cdf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_JOINT_CDF")

///|
/// `INDEP_JOINT_CDF`
pub fn indep_joint_cdf() -> @kernel.Thm {
  indep_joint_cdf_c.get()
}

///|
/// PROB_SUBSET_DIFF
fn step_16() -> Unit raise {
  let t132 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t131 = @tactics.disch_then(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s129 = @tactics.subst1_tac(x128)
    fn(x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s129(x130)
    }
  })
  let t127 = @simp.asm_rewrite_tac(@list.List([]))
  let t124 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t125 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t126 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t125, t124]), @probability_measure.prob_diff()))
  let t133 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t126), t127), t131), @tactics.ap_term_tac), @tactics.ap_term_tac), t132)
  prob_subset_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && SUBSET(b, a) → prob(p, DIFF(a, b)) == prob(p, a) - prob(p, b)"), t133))
}

///|
let prob_subset_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SUBSET_DIFF")

///|
/// `PROB_SUBSET_DIFF`
pub fn prob_subset_diff() -> @kernel.Thm {
  prob_subset_diff_c.get()
}

///|
/// INDEP_RECT_PROB
fn step_17() -> Unit raise {
  let t171 = @simp.asm_rewrite_tac(@list.List([]))
  let t170 = @simp.asm_simp_tac(@list.List([prob_subset_diff()]))
  let t167 = @simp.asm_simp_tac(@list.List([indep_joint_cdf()]))
  let t166 = @meson.meson_tac(@list.List([]))
  let t168 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm()])), t166), t167])
  let t169 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("INTER({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (c : Real)}, {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= (t : Real)}) == {(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && Theta(x) <= t}"), fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s164 = @tactics.subst1_tac(x163)
    fn(x165 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s164(x165)
    }
  })), t168), @tactics.all_tac])
  let t162 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, prob((p : Prob_space[A]), INTER({(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (c : Real)}, {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= t})) == distribution_fn(p, X, c) * distribution_fn(p, Theta, t)"), fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s160 = @tactics.assume_tac(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  })
  let t157 = @simp.asm_rewrite_tac(@list.List([]))
  let t158 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()])), @tactics.gen_tac), @tactics.strip_tac), t157), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t156 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (c : Real) && (Theta : (A) -> Real)(x) <= (a' : Real)}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && Theta(x) <= (b' : Real)})"), fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s154 = @tactics.assume_tac(x153)
    fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s154(x155)
    }
  })
  let t151 = @simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()]))
  let t150 = @tactics.match_mp_tac(@probability_measure.prob_inter_in_events())
  let t152 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t150), t151), @tactics.all_tac])
  let t149 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (c : Real) && (Theta : (A) -> Real)(x) <= (b' : Real)}, prob_events(p)) && IN({(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && Theta(x) <= (a' : Real)}, prob_events(p))"), @tactics.strip_assume_tac)
  let t147 = @meson.meson_tac(@list.List([]))
  let t148 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm()]))), t147), @tactics.all_tac])
  let t146 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (c : Real) && (Theta : (A) -> Real)(x) <= t} == INTER({(x : A) | IN(x, prob_carrier(p)) && X(x) <= c}, {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= t})"), fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s144 = @tactics.assume_tac(x143)
    fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s144(x145)
    }
  })
  let t141 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t142 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm(), @equal.gsym(@real.real_not_le()), @class.de_morgan_thm()])), @tactics.gen_tac), t140), t141), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t139 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (c : Real) && (a' : Real) < (Theta : (A) -> Real)(x) && Theta(x) <= (b' : Real)} == DIFF({(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && Theta(x) <= b'}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && Theta(x) <= a'})"), fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s137 = @tactics.subst1_tac(x136)
    fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s137(x138)
    }
  })
  let t135 = @list.List([@meson.asm_meson_tac(@list.List([@expectation.indep_rv()])), @tactics.all_tac])
  let t134 = @tactics.subgoal_then(@term_syntax.parse_term("random_variable((p : Prob_space[A]), (X : (A) -> Real)) && random_variable(p, (Theta : (A) -> Real))"), @tactics.strip_assume_tac)
  let t172 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t134), t135), t139), t142), t146), t148), t149), t152), t156), t158), t162), t169), t170), t171), @calc_rat.real_arith_tac)
  indep_rect_prob_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ c : Real, ∀ a' : Real, ∀ b' : Real, indep_rv(p, X, Theta) && a' <= b' → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && a' < Theta(x) && Theta(x) <= b'}) == distribution_fn(p, X, c) * (distribution_fn(p, Theta, b') - distribution_fn(p, Theta, a'))"), t172))
}

///|
let indep_rect_prob_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDEP_RECT_PROB")

///|
/// `INDEP_RECT_PROB`
pub fn indep_rect_prob() -> @kernel.Thm {
  indep_rect_prob_c.get()
}

///|
/// UNIFORM_RECT_PROB
fn step_18() -> Unit raise {
  let t207 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((p : Real) == real_of_num(0)) → (b : Real) / p - (a : Real) / p == (b - a) / p"))]))
  let t206 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos()), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t205 = @tactics.subgoal_then(@term_syntax.parse_term("!(pi == real_of_num(0))"), fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s203 = @tactics.assume_tac(x202)
    fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s203(x204)
    }
  })
  let t200 = @simp.asm_rewrite_tac(@list.List([]))
  let t201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(uniform_zero_cdf_range()), t200), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t199 = @tactics.subgoal_then(@term_syntax.parse_term("distribution_fn((p : Prob_space[A]), (Theta : (A) -> Real), (a' : Real)) == a' / pi"), fn(x196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s197 = @tactics.subst1_tac(x196)
    fn(x198 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s197(x198)
    }
  })
  let t194 = @simp.asm_rewrite_tac(@list.List([]))
  let t195 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(uniform_zero_cdf_range()), t194), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t193 = @tactics.subgoal_then(@term_syntax.parse_term("distribution_fn((p : Prob_space[A]), (Theta : (A) -> Real), (b' : Real)) == b' / pi"), fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s191 = @tactics.subst1_tac(x190)
    fn(x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s191(x192)
    }
  })
  let t188 = @simp.asm_rewrite_tac(@list.List([]))
  let t189 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(uniform_zero_cdf_range()), t188), @tactics.all_tac])
  let t187 = @tactics.subgoal_then(@term_syntax.parse_term("distribution_fn((p : Prob_space[A]), (X : (A) -> Real), (c : Real)) == c / ((d : Real) / real_of_num(2))"), fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s185 = @tactics.subst1_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  })
  let t183 = @tactics.disch_then(fn(x180 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s181 = @tactics.subst1_tac(x180)
    fn(x182 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s181(x182)
    }
  })
  let t179 = @simp.asm_simp_tac(@list.List([@realax.real_le_trans()]))
  let t173 = @term_syntax.parse_term("(b' : Real)")
  let t174 = @term_syntax.parse_term("(a' : Real)")
  let t175 = @term_syntax.parse_term("(c : Real)")
  let t176 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t177 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t178 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t177, t176, t175, t174, t173]), indep_rect_prob()))
  let t208 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t178), t179), t183), t187), t189), t193), t195), t199), t201), t205), t206), t207)
  uniform_rect_prob_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ d : Real, ∀ c : Real, ∀ a' : Real, ∀ b' : Real, uniform_rv(p, X, real_of_num(0), d / real_of_num(2)) && uniform_rv(p, Theta, real_of_num(0), pi) && indep_rv(p, X, Theta) && real_of_num(0) <= c && c <= d / real_of_num(2) && real_of_num(0) <= a' && a' <= b' && b' <= pi → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= c && a' < Theta(x) && Theta(x) <= b'}) == c / (d / real_of_num(2)) * ((b' - a') / pi)"), t208))
}

///|
let uniform_rect_prob_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORM_RECT_PROB")

///|
/// `UNIFORM_RECT_PROB`
pub fn uniform_rect_prob() -> @kernel.Thm {
  uniform_rect_prob_c.get()
}

///|
/// PROB_FINITE_ADDITIVE
fn step_19() -> Unit raise {
  let t279 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t280 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t279), @int.asm_arith_tac)
  let t278 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t281 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t278), @int.asm_arith_tac), t280])
  let t277 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t276 = @tactics.disch_then(fn(x273 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s274 = @tactics.subst1_tac(x273)
    fn(x275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s274(x275)
    }
  })
  let t272 = @simp.asm_rewrite_tac(@list.List([]))
  let t269 = @term_syntax.parse_term("(A : (Num, A) -> Bool)(SUC((n : Num)))")
  let t270 = @term_syntax.parse_term("UNIONS(IMAGE((A : (Num, A) -> Bool), op_dot_dot(0, (n : Num))))")
  let t271 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t270, t269]), @probability_measure.prob_additive()))
  let t268 = @tactics.disch_then(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s266 = @tactics.subst1_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  })
  let t264 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @iterate.in_numseg(), @sets.in_sing(), @sets.not_in_empty()])), @int.arith_tac), @tactics.all_tac])
  let t263 = @simp.simp_tac(@list.List([@iterate.finite_numseg(), @sets.finite_sing(), @iterate.sum_sing()]))
  let t260 = @term_syntax.parse_term("{SUC((n : Num))}")
  let t261 = @term_syntax.parse_term("op_dot_dot(0, (n : Num))")
  let t262 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => prob((p : Prob_space[A]), (A : (Num, A) -> Bool)(k))"), t261, t260]), @iterate.sum_union()))
  let t259 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(((x257 : @kernel.Thm) => @lib.check(fn(x256 : @kernel.Thm) -> Bool raise {
      (fn(x254 : @kernel.Term) -> Bool raise {
        @basics.is_forall(x254)
      })((fn(x255 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x255)
      })(x256))
    }, x257))(x258))
  }), @int.arith_tac), @tactics.all_tac])
  let t253 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (Num, A) -> Bool)(SUC((n : Num))), prob_events((p : Prob_space[A])))"), fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s251 = @tactics.assume_tac(x250)
    fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s251(x252)
    }
  })
  let t248 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t247 = @tactics.repeat_tac(@tactics.strip_tac)
  let t246 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @iterate.in_numseg()]))
  let t245 = @simp.simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg()]))
  let t249 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_finite_union_in_events()), t245), t246), t247), t248), @int.asm_arith_tac), @tactics.all_tac])
  let t244 = @tactics.subgoal_then(@term_syntax.parse_term("IN(UNIONS(IMAGE((A : (Num, A) -> Bool), op_dot_dot(0, (n : Num)))), prob_events((p : Prob_space[A])))"), fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s242 = @tactics.assume_tac(x241)
    fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s242(x243)
    }
  })
  let t239 = @simp.asm_rewrite_tac(@list.List([]))
  let t235 = @term_syntax.parse_term("(w : A)")
  let t238 = @tactics.disch_then(fn(x237 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s233 = @tactics.mp_tac(x232)
      fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s233(x234)
      }
    })(((x236 : @kernel.Thm) => @bool.spec(t235, x236))(x237))
  })
  let t231 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty()]))
  let t226 = @term_syntax.parse_term("SUC((n : Num))")
  let t227 = @list.List([@term_syntax.parse_term("(j : Num)"), t226])
  let t230 = @tactics.first_x_assum(fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s224 = @tactics.mp_tac(x223)
      fn(x225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s224(x225)
      }
    })(((x228 : @kernel.Thm) => @bool.specl(t227, x228))(x229))
  })
  let t222 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(@tactics.strip_assume_tac))
  let t221 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (a → !b)"))]))
  let t220 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : A)"))
  let t240 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.in_unions(), @sets.exists_in_image(), @iterate.in_numseg()])), t220), t221), t222), t230), t231), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t238), t239), @tactics.all_tac])
  let t219 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(UNIONS(IMAGE((A : (Num, A) -> Bool), op_dot_dot(0, (n : Num)))), A(SUC(n)))"), fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s217 = @tactics.assume_tac(x216)
    fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s217(x218)
    }
  })
  let t215 = @simp.rewrite_tac(@list.List([@sets.image_union(), @sets.image_clauses(), @sets.unions_union(), @sets.unions_1()]))
  let t214 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_union(), @iterate.in_numseg(), @sets.in_sing()])), @int.arith_tac), @tactics.all_tac])
  let t213 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(0, SUC((n : Num))) == UNION(op_dot_dot(0, n), {SUC(n)})"), fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s211 = @tactics.subst1_tac(x210)
    fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s211(x212)
    }
  })
  let t209 = @list.List([@tactics.then_tac(@tactics.strip_tac, @simp.rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses(), @sets.unions_1(), @iterate.sum_sing_numseg()]))), @tactics.all_tac])
  let t282 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t209), @tactics.strip_tac), t213), t214), t215), t219), t240), t244), t249), t253), t259), t262), t263), @tactics.ants_tac), t264), t268), t271), t272), t276), @tactics.ap_thm_tac), @tactics.ap_term_tac), t277), @tactics.conj_tac), t281)
  prob_finite_additive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, ∀ n : Num, (∀ k : Num, k <= n → IN(A(k), prob_events(p))) && (∀ i : Num, ∀ j : Num, i <= n && j <= n && !(i == j) → DISJOINT(A(i), A(j))) → prob(p, UNIONS(IMAGE(A, op_dot_dot(0, n)))) == sum(op_dot_dot(0, n), (k : Num) => prob(p, A(k)))"), t282))
}

///|
let prob_finite_additive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_FINITE_ADDITIVE")

///|
/// `PROB_FINITE_ADDITIVE`
pub fn prob_finite_additive() -> @kernel.Thm {
  prob_finite_additive_c.get()
}

///|
/// SKOLEM_PAIR
fn step_20() -> Unit raise {
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @tactics.exists_tac(@term_syntax.parse_term("(g : (A) -> C)((x : A))"))
  let t309 = @tactics.exists_tac(@term_syntax.parse_term("(f : (A) -> B)((x : A))"))
  let t312 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.gen_tac), t309), t310), t311)
  let t308 = @simp.simp_tac(@list.List([]))
  let t304 = @term_syntax.parse_term("(x : A)")
  let t307 = @tactics.first_x_assum(fn(x306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s302 = @tactics.mp_tac(x301)
      fn(x303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s302(x303)
      }
    })(((x305 : @kernel.Thm) => @bool.spec(t304, x305))(x306))
  })
  let t300 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => SND((h : (A) -> (B, C))(x))"))
  let t299 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => FST((h : (A) -> (B, C))(x))"))
  let t296 = @term_syntax.parse_term("(h : (A) -> (B, C))")
  let t298 = @tactics.disch_then((x297 : @kernel.Thm) => @tactics.x_choose_tac(t296, x297))
  let t295 = @simp.rewrite_tac(@list.List([@class.skolem_thm()]))
  let t293 = @simp.asm_rewrite_tac(@list.List([@pair.fst(), @pair.snd()]))
  let t292 = @tactics.exists_tac(@term_syntax.parse_term("((a : B), (b : C))"))
  let t289 = @term_syntax.parse_term("(x : A)")
  let t294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.first_x_assum(fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s287 = @tactics.mp_tac(x286)
      fn(x288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s287(x288)
      }
    })(((x290 : @kernel.Thm) => @bool.spec(t289, x290))(x291))
  })), @tactics.strip_tac), t292), t293), @tactics.all_tac])
  let t313 = @tactics.thenl(@tactics.eq_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, ∃ p : (B, C), (P : (A, B, C) -> Bool)(x, FST(p), SND(p))"), fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s284 = @tactics.mp_tac(x283)
    fn(x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s284(x285)
    }
  })), t294), t295), t298), t299), t300), @tactics.gen_tac), t307), t308), t312]))
  skolem_pair_c.set(@tactics.prove(@term_syntax.parse_term("(∀ x : A, ∃ a : B, ∃ b : C, (P : (A, B, C) -> Bool)(x, a, b)) == (∃ f : (A) -> B, ∃ g : (A) -> C, ∀ x : A, P(x, f(x), g(x)))"), t313))
}

///|
let skolem_pair_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEM_PAIR")

///|
/// `SKOLEM_PAIR`
pub fn skolem_pair() -> @kernel.Thm {
  skolem_pair_c.get()
}

///|
/// MIN_CONTRACTION
fn step_21() -> Unit raise {
  let t315 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t314 = @simp.rewrite_tac(@list.List([@realax.real_min()]))
  let t316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t314), t315), @calc_rat.asm_real_arith_tac)
  min_contraction_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, ∀ y : Real, x <= y → min(c, y) - min(c, x) <= y - x"), t316))
}

///|
let min_contraction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MIN_CONTRACTION")

///|
/// `MIN_CONTRACTION`
pub fn min_contraction() -> @kernel.Thm {
  min_contraction_c.get()
}

///|
/// MIN_ABS_LIPSCHITZ
fn step_22() -> Unit raise {
  let t326 = @term_syntax.parse_term("(y : Real)")
  let t327 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c : Real)"), t326]), @real.real_min_min()))
  let t325 = @simp.asm_rewrite_tac(@list.List([]))
  let t323 = @term_syntax.parse_term("(x : Real)")
  let t324 = @term_syntax.parse_term("(y : Real)")
  let t328 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c : Real)"), t324, t323]), min_contraction())), t325), t327), @calc_rat.real_arith_tac)
  let t321 = @term_syntax.parse_term("(x : Real)")
  let t322 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c : Real)"), t321]), @real.real_min_min()))
  let t320 = @simp.asm_rewrite_tac(@list.List([]))
  let t318 = @term_syntax.parse_term("(y : Real)")
  let t319 = @term_syntax.parse_term("(x : Real)")
  let t329 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c : Real)"), t319, t318]), min_contraction())), t320), t322), @calc_rat.real_arith_tac), t328])
  let t317 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) || y <= x")))
  let t330 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t317), t329)
  min_abs_lipschitz_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, ∀ y : Real, abs(min(c, x) - min(c, y)) <= abs(x - y)"), t330))
}

///|
let min_abs_lipschitz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MIN_ABS_LIPSCHITZ")

///|
/// `MIN_ABS_LIPSCHITZ`
pub fn min_abs_lipschitz() -> @kernel.Thm {
  min_abs_lipschitz_c.get()
}

///|
/// MIN_SIN_OSCILLATION
fn step_23() -> Unit raise {
  let t374 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_min_le()])), @tactics.disj1_tac), @calc_rat.real_arith_tac)
  let t375 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_min_le()])), @tactics.disj1_tac), @calc_rat.real_arith_tac)
  let t373 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t372 = @tactics.undisch_tac(@term_syntax.parse_term("IN((t_min : Real), real_interval([((a : Real), (b : Real))]))"))
  let t371 = @tactics.match_mp_tac(@transcendentals.sin_pos_pi_le())
  let t370 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t376 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_le_min()])), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t370), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t371), t372), t373), @calc_rat.asm_real_arith_tac)
  let t369 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t368 = @tactics.undisch_tac(@term_syntax.parse_term("IN((t_max : Real), real_interval([((a : Real), (b : Real))]))"))
  let t367 = @tactics.undisch_tac(@term_syntax.parse_term("IN((t_min : Real), real_interval([((a : Real), (b : Real))]))"))
  let t366 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t365 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t364 = @tactics.subgoal_then(@term_syntax.parse_term("abs((l : Real) / real_of_num(2)) == l / real_of_num(2)"), fn(x361 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s362 = @tactics.subst1_tac(x361)
    fn(x363 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s362(x363)
    }
  })
  let t359 = @simp.rewrite_tac(@list.List([@real.real_abs_pos(), sin_lipschitz()]))
  let t360 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), t359), @tactics.all_tac])
  let t358 = @tactics.exists_tac(@term_syntax.parse_term("abs((l : Real) / real_of_num(2)) * abs((t_max : Real) - (t_min : Real))"))
  let t357 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t356 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_sub_ldistrib()), @real.real_abs_mul()]))
  let t355 = @list.List([@simp.rewrite_tac(@list.List([min_abs_lipschitz()])), @tactics.all_tac])
  let t354 = @tactics.exists_tac(@term_syntax.parse_term("abs((l : Real) / real_of_num(2) * sin((t_max : Real)) - l / real_of_num(2) * sin((t_min : Real)))"))
  let t353 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t352 = @tactics.exists_tac(@term_syntax.parse_term("abs(min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin((t_max : Real))) - min(d / real_of_num(2), l / real_of_num(2) * sin((t_min : Real))))"))
  let t377 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t352), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t353), t354), @tactics.conj_tac), t355), t356), t357), t358), @tactics.conj_tac), t360), t364), t365), t366), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t367), t368), t369), @calc_rat.real_arith_tac)
  let t378 = @list.List([@meson.asm_meson_tac(@list.List([])), t377, t376, t375, t374])
  let t351 = @tactics.repeat_tac(@tactics.conj_tac)
  let t350 = @tactics.exists_tac(@term_syntax.parse_term("min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin((t_max : Real)))"))
  let t349 = @tactics.exists_tac(@term_syntax.parse_term("min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin((t_min : Real)))"))
  let t348 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t_min : Real)"))(@tactics.strip_assume_tac))
  let t346 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t345 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t344 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()]))
  let t347 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_continuous_on_min()), t344), t345), t346), @tactics.all_tac])
  let t343 = @simp.asm_rewrite_tac(@list.List([@misc.real_interval_ne_empty()]))
  let t342 = @simp.rewrite_tac(@list.List([@realanalysis.real_compact(), @topology.image_lift_real_interval(), @topology.compact_interval()]))
  let t340 = @term_syntax.parse_term("real_interval([((a : Real), (b : Real))])")
  let t341 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))"), t340]), @realanalysis.real_continuous_attains_inf()))
  let t339 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t_max : Real)"))(@tactics.strip_assume_tac))
  let t337 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t336 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t335 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()]))
  let t338 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_continuous_on_min()), t335), t336), t337), @tactics.all_tac])
  let t334 = @simp.asm_rewrite_tac(@list.List([@misc.real_interval_ne_empty()]))
  let t333 = @simp.rewrite_tac(@list.List([@realanalysis.real_compact(), @topology.image_lift_real_interval(), @topology.compact_interval()]))
  let t331 = @term_syntax.parse_term("real_interval([((a : Real), (b : Real))])")
  let t332 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))"), t331]), @realanalysis.real_continuous_attains_sup()))
  let t379 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t332), t333), t334), @tactics.ants_tac), t338), t339), t341), t342), t343), @tactics.ants_tac), t347), t348), t349), t350), t351), t378)
  min_sin_oscillation_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ d : Real, ∀ a : Real, ∀ b : Real, real_of_num(0) < l && real_of_num(0) < d && a <= b && real_of_num(0) <= a && b <= pi → (∃ m : Real, ∃ M : Real, (∀ t : Real, IN(t, real_interval([(a, b)])) → m <= min(d / real_of_num(2), l / real_of_num(2) * sin(t)) && min(d / real_of_num(2), l / real_of_num(2) * sin(t)) <= M) && M - m <= l / real_of_num(2) * (b - a) && real_of_num(0) <= m && m <= d / real_of_num(2) && M <= d / real_of_num(2))"), t379))
}

///|
let min_sin_oscillation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MIN_SIN_OSCILLATION")

///|
/// `MIN_SIN_OSCILLATION`
pub fn min_sin_oscillation() -> @kernel.Thm {
  min_sin_oscillation_c.get()
}

///|
/// `SUBADDITIVE_TAC`
pub fn subadditive_tac(x380 : @list.List[(String, @kernel.Thm)], x381 : @kernel.Term) -> @tactics.Goalstate raise {
  let (asl, w) = (x380, x381)
  let lhs = @equal.lhand(w)
  let prob_p = @kernel.rator(lhs)
  let union_set = @kernel.rand(lhs)
  let a_set = @equal.lhand(union_set)
  let b_set = @kernel.rand(union_set)
  let p_tm = @kernel.rand(prob_p)
  let ith = @bool.ispecl(@list.List([p_tm, a_set, b_set]), @probability_measure.prob_subadditive())
  let ant = @basics.dest_imp(@kernel.concl(ith)).0
  (@tactics.null_meta, @list.List([(asl, ant)]), fn(x382 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x383 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
    let i = x382
    match x383 {
      More(pth, tail=Empty) => {
        let ith_p = @drule.instantiate_all(i, ith)
        let th = @bool.mp(ith_p, pth)
        if (@kernel.concl(th) == w) {
          th
        } else {
          let t384 = @kernel.rand(w)
          let rhs_eq = @equal.alpha_rule(@kernel.rand(@kernel.concl(th)), t384)
          @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(th)), rhs_eq), th)
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:504")
    }
  })
}

///|
/// `PROB_ZERO_TAC`
pub fn prob_zero_tac(x385 : @list.List[(String, @kernel.Thm)], x386 : @kernel.Term) -> @tactics.Goalstate raise {
  let (asl, w) = (x385, x386)
  let prob_y = @kernel.rand(@equal.lhand(w))
  let target_eq = @basics.mk_eq(prob_y, @term_syntax.parse_term("real_of_num(0)"))
  let (_, asm_th) = @lib.find(fn(x387 : (String, @kernel.Thm)) -> Bool raise {
    let (_, th) = x387
    try {
      let (l, r) = @kernel.dest_eq(@kernel.concl(th))
      (@basics.aconv(l, prob_y) && (r == @term_syntax.parse_term("real_of_num(0)")))
    } catch {
      _ => false
    }
  }, asl)
  let bridge = if (@kernel.concl(asm_th) == target_eq) {
    asm_th
  } else {
    @kernel.eq_mp(@equal.alpha_rule(@kernel.concl(asm_th), target_eq), asm_th)
  }
  let t388 = @simp.rewrite_tac(@list.List([@calc_int.real_add_rid()]))
  @tactics.then_tac(@tactics.subst1_tac(bridge), t388)((asl, w))
}

///|
/// BUFFON_GENERAL_CORE_BOUND
fn step_24() -> Unit raise {
  let t1442 = @tactics.conv_tac(@calc_rat.real_field)
  let t1441 = @tactics.undisch_tac(@term_syntax.parse_term("!((d : Real) == real_of_num(0))"))
  let t1440 = @tactics.undisch_tac(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0))"))
  let t1439 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b")))
  let t1438 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)")), @int.arith_tac), @tactics.all_tac])
  let t1437 = @tactics.subgoal_then(@term_syntax.parse_term("(N : Num) - 1 + 1 == N"), fn(x1434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1435 = @tactics.subst1_tac(x1434)
    fn(x1436 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1435(x1436)
    }
  })
  let t1443 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_const_numseg(), @arith.sub_0()])), t1437), t1438), t1439), t1440), t1441), t1442)
  let t1430 = @simp.simp_tac(@list.List([]))
  let t1429 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)"))
  let t1431 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(k : Num) <= (N : Num) - 1")), t1429), @int.arith_tac), t1430])
  let t1420 = @term_syntax.parse_term("(k : Num)")
  let t1428 = @tactics.first_x_assum(fn(x1427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1417 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1418 = @tactics.mp_tac(x1417)
        fn(x1419 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1418(x1419)
        }
      })(((x1421 : @kernel.Thm) => @bool.spec(t1420, x1421))(x1422))
    })(((x1426 : @kernel.Thm) => @lib.check(fn(x1423 : @kernel.Thm) -> Bool raise {
      let th_17 = x1423
      let t1424 = @kernel.concl(th_17)
      if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t1424) {
        let t1425 = @kernel.concl(th_17)
        @basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t1425)
      } else {
        false
      }
    }, x1426))(x1427))
  })
  let t1416 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1432 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_le_numseg()), t1416), @tactics.strip_tac), t1428), @tactics.ants_tac), t1431)
  let t1414 = @simp.asm_simp_tac(@list.List([@real.real_lt_mul()]))
  let t1415 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t1414)])
  let t1433 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_div()), @tactics.conj_tac), t1415), t1432])
  let t1444 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), @tactics.conj_tac), t1433), t1443])
  let t1413 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) / ((d : Real) * real_of_num((N : Num))) * sum(op_dot_dot(0, N - 1), (k : Num) => (l : Real) / real_of_num(2) * (pi / real_of_num(N)))"))
  let t1412 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1411 = @simp.rewrite_tac(@list.List([@iterate.sum_lmul()]))
  let t1410 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) - a * (c : Real) == a * (b - c)"))]))
  let t1445 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_sub_numseg())])), t1410), t1411), t1412), t1413), @tactics.conj_tac), t1444)
  let t1401 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t1399 = @simp.simp_tac(@list.List([]))
  let t1398 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)"))
  let t1400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(k : Num) <= (N : Num) - 1")), t1398), @int.arith_tac), t1399])
  let t1389 = @term_syntax.parse_term("(k : Num)")
  let t1397 = @tactics.first_x_assum(fn(x1396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1386 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1387 = @tactics.mp_tac(x1386)
        fn(x1388 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1387(x1388)
        }
      })(((x1390 : @kernel.Thm) => @bool.spec(t1389, x1390))(x1391))
    })(((x1395 : @kernel.Thm) => @lib.check(fn(x1392 : @kernel.Thm) -> Bool raise {
      let th_16 = x1392
      let t1393 = @kernel.concl(th_16)
      if @basics.free_in(@term_syntax.parse_term("real_integral"), t1393) {
        let t1394 = @kernel.concl(th_16)
        @basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t1394)
      } else {
        false
      }
    }, x1395))(x1396))
  })
  let t1402 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())])), t1397), @tactics.ants_tac), t1400), t1401])
  let t1385 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1383 = @tactics.conv_tac(@calc_rat.real_field)
  let t1382 = @tactics.undisch_tac(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0))"))
  let t1384 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(pi == real_of_num(0))")), t1382), t1383), @tactics.all_tac])
  let t1381 = @tactics.subgoal_then(@term_syntax.parse_term("(M : (Num) -> Real)((k : Num)) * inv(real_of_num((N : Num))) == M(k) * (pi * inv(real_of_num(N))) * inv(pi)"), fn(x1378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1379 = @tactics.subst1_tac(x1378)
    fn(x1380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1379(x1380)
    }
  })
  let t1377 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1403 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_le_numseg()), t1377), @tactics.strip_tac), @tactics.beta_tac), t1381), t1384), t1385), @tactics.conj_tac), t1402)
  let t1375 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t1374 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0)) → real_of_num(N) * (pi / real_of_num(N)) == pi"))]))
  let t1373 = @tactics.disch_then(fn(x1370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1371 = @tactics.subst1_tac(x1370)
    fn(x1372 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1371(x1372)
    }
  })
  let t1369 = @simp.asm_rewrite_tac(@list.List([@arith.le_refl()]))
  let t1361 = @term_syntax.parse_term("(N : Num) - 1")
  let t1368 = @tactics.first_x_assum(fn(x1367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1359 = @tactics.mp_tac(x1358)
        fn(x1360 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1359(x1360)
        }
      })(((x1362 : @kernel.Thm) => @bool.spec(t1361, x1362))(x1363))
    })(((x1366 : @kernel.Thm) => @lib.check(fn(x1364 : @kernel.Thm) -> Bool raise {
      let th_15 = x1364
      let t1365 = @kernel.concl(th_15)
      @basics.free_in(@term_syntax.parse_term("SUC"), t1365)
    }, x1366))(x1367))
  })
  let t1357 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)")), @int.arith_tac), @tactics.all_tac])
  let t1356 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((N : Num) - 1) == N"), fn(x1353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1354 = @tactics.assume_tac(x1353)
    fn(x1355 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1354(x1355)
    }
  })
  let t1352 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → b <= a"))), t1352), t1356), t1357), t1368), t1369), t1373), t1374), t1375])
  let t1351 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1404 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_rmul()])), t1351), @tactics.conj_tac), t1376), t1403])
  let t1349 = @term_syntax.parse_term("sum(op_dot_dot(0, (N : Num) - 1), (k : Num) => real_integral(real_interval([(real_of_num(k) * (pi / real_of_num(N)), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) * inv(real_of_num(2)), (l : Real) * inv(real_of_num(2)) * sin(t))) * inv(pi))")
  let t1350 = @tactics.trans_tac(@realax.real_le_trans())(t1349)
  let t1348 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@iterate.sum_rmul())]))
  let t1347 = @simp.asm_simp_tac(@list.List([@real.real_le_lmul_eq()]))
  let t1345 = @calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(pi == real_of_num(0)) → real_of_num(2) / (d * pi) * (i : Real) == real_of_num(2) / d * (i / pi)"))
  let t1346 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(real_of_num((N : Num)) == real_of_num(0)) → real_of_num(2) / (d * real_of_num(N)) * (s : Real) == real_of_num(2) / d * (s / real_of_num(N))")), t1345]))
  let t1343 = @simp.asm_rewrite_tac(@list.List([]))
  let t1344 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_div()), t1343), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1342 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) / (d : Real)"), fn(x1339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1340 = @tactics.assume_tac(x1339)
    fn(x1341 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1340(x1341)
    }
  })
  let t1405 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_lmul()])), t1342), t1344), t1346), t1347), t1348), t1350), @tactics.conj_tac), t1404)
  let t1335 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t1334 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0)) → real_of_num(N) * (pi / real_of_num(N)) == pi"))]))
  let t1333 = @tactics.disch_then(fn(x1330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1331 = @tactics.subst1_tac(x1330)
    fn(x1332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1331(x1332)
    }
  })
  let t1329 = @simp.asm_rewrite_tac(@list.List([@arith.le_refl()]))
  let t1321 = @term_syntax.parse_term("(N : Num) - 1")
  let t1328 = @tactics.first_x_assum(fn(x1327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1319 = @tactics.mp_tac(x1318)
        fn(x1320 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1319(x1320)
        }
      })(((x1322 : @kernel.Thm) => @bool.spec(t1321, x1322))(x1323))
    })(((x1326 : @kernel.Thm) => @lib.check(fn(x1324 : @kernel.Thm) -> Bool raise {
      let th_14 = x1324
      let t1325 = @kernel.concl(th_14)
      @basics.free_in(@term_syntax.parse_term("SUC"), t1325)
    }, x1326))(x1327))
  })
  let t1317 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)")), @int.arith_tac), @tactics.all_tac])
  let t1316 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((N : Num) - 1) == N"), fn(x1313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1314 = @tactics.assume_tac(x1313)
    fn(x1315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1314(x1315)
    }
  })
  let t1312 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1336 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b"))), t1312), t1316), t1317), t1328), t1329), t1333), t1334), t1335])
  let t1311 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1337 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_rmul()])), t1311), @tactics.conj_tac), t1336)
  let t1309 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t1307 = @simp.simp_tac(@list.List([]))
  let t1306 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)"))
  let t1308 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(k : Num) <= (N : Num) - 1")), t1306), @int.arith_tac), t1307])
  let t1296 = @term_syntax.parse_term("(k : Num)")
  let t1305 = @tactics.first_x_assum(fn(x1304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1294 = @tactics.mp_tac(x1293)
        fn(x1295 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1294(x1295)
        }
      })(((x1297 : @kernel.Thm) => @bool.spec(t1296, x1297))(x1298))
    })(((x1303 : @kernel.Thm) => @lib.check(fn(x1299 : @kernel.Thm) -> Bool raise {
      let th_13 = x1299
      let t1300 = @kernel.concl(th_13)
      if @basics.free_in(@term_syntax.parse_term("real_integral"), t1300) {
        let t1301 = @kernel.concl(th_13)
        if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t1301) {
          let t1302 = @kernel.concl(th_13)
          !@basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t1302)
        } else {
          false
        }
      } else {
        false
      }
    }, x1303))(x1304))
  })
  let t1310 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())])), t1305), @tactics.ants_tac), t1308), t1309])
  let t1292 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1290 = @tactics.conv_tac(@calc_rat.real_field)
  let t1289 = @tactics.undisch_tac(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0))"))
  let t1291 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(pi == real_of_num(0))")), t1289), t1290), @tactics.all_tac])
  let t1288 = @tactics.subgoal_then(@term_syntax.parse_term("(m : (Num) -> Real)((k : Num)) * inv(real_of_num((N : Num))) == m(k) * (pi * inv(real_of_num(N))) * inv(pi)"), fn(x1285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1286 = @tactics.subst1_tac(x1285)
    fn(x1287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1286(x1287)
    }
  })
  let t1284 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1338 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_le_numseg()), t1284), @tactics.strip_tac), @tactics.beta_tac), t1288), t1291), t1292), @tactics.conj_tac), t1310), t1337])
  let t1282 = @term_syntax.parse_term("sum(op_dot_dot(0, (N : Num) - 1), (k : Num) => real_integral(real_interval([(real_of_num(k) * (pi / real_of_num(N)), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) * inv(real_of_num(2)), (l : Real) * inv(real_of_num(2)) * sin(t))) * inv(pi))")
  let t1283 = @tactics.trans_tac(@realax.real_le_trans())(t1282)
  let t1281 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@iterate.sum_rmul())]))
  let t1280 = @simp.asm_simp_tac(@list.List([@real.real_le_lmul_eq()]))
  let t1278 = @calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(pi == real_of_num(0)) → real_of_num(2) / (d * pi) * (i : Real) == real_of_num(2) / d * (i / pi)"))
  let t1279 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(real_of_num((N : Num)) == real_of_num(0)) → real_of_num(2) / (d * real_of_num(N)) * (s : Real) == real_of_num(2) / d * (s / real_of_num(N))")), t1278]))
  let t1276 = @simp.asm_rewrite_tac(@list.List([]))
  let t1277 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_div()), t1276), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1275 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) / (d : Real)"), fn(x1272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1273 = @tactics.assume_tac(x1272)
    fn(x1274 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1273(x1274)
    }
  })
  let t1406 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_lmul()])), t1275), t1277), t1279), t1280), t1281), t1283), @tactics.conj_tac), t1338), t1405])
  let t1407 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1406)
  let t1263 = @simp.rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t1264 = @tactics.then_tac(@tactics.then_tac(fn(x1257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    prob_zero_tac(x1257.0, x1257.1)
  }, @tactics.first_x_assum(fn(x1258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_12 = x1258
    @simp.gen_rewrite_tac(fn(x1260 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1261 = @equal.land_conv(x1260)
      fn(x1262 : @kernel.Term) -> @kernel.Thm raise {
        s1261(x1262)
      }
    }, @list.List([th_12]))
  })), t1263)
  let t1265 = @list.List([@tactics.then_tac(fn(x1256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    subadditive_tac(x1256.0, x1256.1)
  }, @simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()]))), t1264])
  let t1255 = @term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1)))) + prob(p, {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= real_of_num(0)})")
  let t1266 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(fn(x1254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    prob_zero_tac(x1254.0, x1254.1)
  }, @tactics.trans_tac(@realax.real_le_trans())(t1255)), @tactics.conj_tac), t1265)
  let t1253 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_union_in_events(), @probability_measure.prob_compl_in_events(), @expectation.dist_fn_in_events()]))
  let t1267 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.union_assoc())])), fn(x1252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    subadditive_tac(x1252.0, x1252.1)
  }), t1253), t1266])
  let t1251 = @term_syntax.parse_term("prob((p : Prob_space[A]), UNION(UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1))), {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= real_of_num(0)})) + prob(p, DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= pi}))")
  let t1268 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(fn(x1250 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    prob_zero_tac(x1250.0, x1250.1)
  }, @tactics.trans_tac(@realax.real_le_trans())(t1251)), @tactics.conj_tac), t1267)
  let t1249 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_union_in_events(), @probability_measure.prob_compl_in_events(), @expectation.dist_fn_in_events()]))
  let t1269 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.union_assoc())])), fn(x1248 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    subadditive_tac(x1248.0, x1248.1)
  }), t1249), t1268])
  let t1247 = @term_syntax.parse_term("prob((p : Prob_space[A]), UNION(UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1))), UNION({(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= real_of_num(0)}, DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= pi})))) + prob(p, DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) <= (d : Real) / real_of_num(2)}))")
  let t1270 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@realax.real_le_trans())(t1247), @tactics.conj_tac), t1269)
  let t1239 = @term_syntax.parse_term("(Theta : (A) -> Real)((w : A))")
  let t1242 = @tactics.disch_then(fn(x1241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1237 = @tactics.mp_tac(x1236)
      fn(x1238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1237(x1238)
      }
    })(((x1240 : @kernel.Thm) => @bool.spec(t1239, x1240))(x1241))
  })
  let t1235 = @tactics.disch_then(fn(x1234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1231 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1232 = @tactics.mp_tac(x1231)
      fn(x1233 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1232(x1233)
      }
    })(@bool.conjunct1(x1234))
  })
  let t1230 = @simp.asm_rewrite_tac(@list.List([]))
  let t1222 = @term_syntax.parse_term("(k : Num)")
  let t1243 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1220 = @tactics.mp_tac(x1219)
        fn(x1221 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1220(x1221)
        }
      })(((x1223 : @kernel.Thm) => @bool.spec(t1222, x1223))(x1224))
    })(((x1228 : @kernel.Thm) => @lib.check(fn(x1225 : @kernel.Thm) -> Bool raise {
      let th_11 = x1225
      let t1226 = @kernel.concl(th_11)
      if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t1226) {
        let t1227 = @kernel.concl(th_11)
        @basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t1227)
      } else {
        false
      }
    }, x1228))(x1229))
  }), t1230), t1235), t1242), @calc_rat.asm_real_arith_tac)
  let t1218 = @simp.asm_rewrite_tac(@list.List([]))
  let t1244 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_le_min()])), t1218), t1243])
  let t1216 = @term_syntax.parse_term("min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin((Theta : (A) -> Real)((w : A))))")
  let t1217 = @tactics.trans_tac(@realax.real_le_trans())(t1216)
  let t1215 = @simp.asm_rewrite_tac(@list.List([]))
  let t1213 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)"))
  let t1214 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < (N : Num)")), t1213), @int.arith_tac), @tactics.all_tac])
  let t1212 = @simp.asm_rewrite_tac(@list.List([]))
  let t1211 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))
  let t1209 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.undisch_tac(@term_syntax.parse_term("!((j : Num) == 0)"))), @int.arith_tac), @tactics.all_tac])
  let t1208 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((j : Num) - 1 + 1) == real_of_num(j)"), fn(x1205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1206 = @tactics.subst_all_tac(x1205)
    fn(x1207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1206(x1207)
    }
  })
  let t1203 = @tactics.undisch_tac(@term_syntax.parse_term("!((j : Num) == 0)"))
  let t1202 = @tactics.undisch_tac(@term_syntax.parse_term("(j : Num) < (N : Num)"))
  let t1204 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(j : Num) - 1 < (N : Num)"), fn(x1199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_10 = x1199
    let t1201 = @simp.rewrite_tac(@list.List([th_10]))
    @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((j : Num) - 1 < (N : Num))")), t1201)
  }), t1202), t1203), @int.arith_tac), @tactics.all_tac])
  let t1198 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t1197 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((j : Num) == 0)")), @int.arith_tac), @tactics.all_tac])
  let t1196 = @simp.asm_rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t1192 = @term_syntax.parse_term("(j : Num) - 1")
  let t1195 = @tactics.first_x_assum(fn(x1194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1189 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1190 = @tactics.mp_tac(x1189)
      fn(x1191 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1190(x1191)
      }
    })(((x1193 : @kernel.Thm) => @bool.spec(t1192, x1193))(x1194))
  })
  let t1187 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (t : Real) → real_of_num(0) / (n : Real) < t"))]))
  let t1188 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_lzero()])), t1187), @tactics.all_tac])
  let t1186 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 0"))
  let t1185 = @simp.asm_rewrite_tac(@list.List([]))
  let t1184 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num)"))
  let t1183 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(@tactics.strip_assume_tac))
  let t1181 = @simp.asm_rewrite_tac(@list.List([]))
  let t1182 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(k : Num)")), t1181), @tactics.all_tac])
  let t1180 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.ispec(@term_syntax.parse_term("(k : Num) => k < (N : Num) && (Theta : (A) -> Real)((w : A)) <= real_of_num(k + 1) * (pi / real_of_num(N))"), @arith.num_wop())).0))
  let t1178 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0)) → real_of_num(N) * (pi / real_of_num(N)) == pi"))]))
  let t1177 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)"))), @int.arith_tac), @tactics.all_tac])
  let t1176 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((N : Num) - 1 + 1) == real_of_num(N)"), fn(x1173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1174 = @tactics.subst1_tac(x1173)
    fn(x1175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1174(x1175)
    }
  })
  let t1172 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)")), @int.arith_tac), @tactics.all_tac])
  let t1179 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(N : Num) - 1")), @tactics.conj_tac), t1172), t1176), t1177), t1178), @tactics.all_tac])
  let t1210 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, k < (N : Num) && (Theta : (A) -> Real)((w : A)) <= real_of_num(k + 1) * (pi / real_of_num(N))"), @tactics.strip_assume_tac), t1179), t1180), @tactics.ants_tac), t1182), t1183), t1184), t1185), t1186), t1188), t1195), t1196), @tactics.ants_tac), t1197), t1198), t1204), t1208), t1209), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1171 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, k < (N : Num) && real_of_num(k) * (pi / real_of_num(N)) < (Theta : (A) -> Real)((w : A)) && Theta(w) <= real_of_num(k + 1) * (pi / real_of_num(N))"), @tactics.strip_assume_tac)
  let t1170 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (Theta : (A) -> Real)((w : A))"), fn(x1167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1168 = @tactics.assume_tac(x1167)
    fn(x1169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1168(x1169)
    }
  })
  let t1165 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1166 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.disj2_tac), @tactics.disj2_tac), t1165), @calc_rat.asm_real_arith_tac)])
  let t1164 = @class.asm_cases_tac(@term_syntax.parse_term("(X : (A) -> Real)((w : A)) <= (d : Real) / real_of_num(2)"))
  let t1162 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1163 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.disj2_tac), @tactics.disj1_tac), t1162), @calc_rat.asm_real_arith_tac)])
  let t1161 = @class.asm_cases_tac(@term_syntax.parse_term("(Theta : (A) -> Real)((w : A)) <= pi"))
  let t1159 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.disj1_tac), t1159), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1158 = @class.asm_cases_tac(@term_syntax.parse_term("(Theta : (A) -> Real)((w : A)) <= real_of_num(0)"))
  let t1157 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : A)"))
  let t1245 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_union(), @sets.in_unions(), @sets.exists_in_image(), @iterate.in_numseg(), @sets.in_elim_thm(), @sets.in_diff()])), t1157), @tactics.strip_tac), t1158), t1160), t1161), t1163), t1164), t1166), @tactics.disj1_tac), t1170), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1171), t1210), t1211), t1212), @tactics.conj_tac), t1214), t1215), t1217), @tactics.conj_tac), t1244)
  let t1151 = @simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events(), @expectation.dist_fn_in_events()]))
  let t1152 = @list.List([@simp.asm_simp_tac(@list.List([@probability_measure.prob_compl_in_events(), @expectation.dist_fn_in_events()])), t1151])
  let t1153 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_union_in_events()), @tactics.conj_tac), t1152)
  let t1154 = @list.List([@simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()])), t1153])
  let t1155 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_union_in_events()), @tactics.conj_tac), t1154)
  let t1156 = @list.List([@tactics.first_x_assum(fn(x1148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1149 = @tactics.accept_tac(x1148)
    fn(x1150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1149(x1150)
    }
  }), t1155])
  let t1246 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_union_in_events()), @tactics.conj_tac), t1156), t1245])
  let t1147 = @simp.asm_rewrite_tac(@list.List([]))
  let t1271 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_mono()), t1147), @tactics.conj_tac), t1246), t1270])
  let t1145 = @term_syntax.parse_term("prob((p : Prob_space[A]), UNION(UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1))), UNION({(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= real_of_num(0)}, UNION(DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= pi}), DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) <= (d : Real) / real_of_num(2)})))))")
  let t1146 = @tactics.trans_tac(@realax.real_le_trans())(t1145)
  let t1143 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t1142 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real) / real_of_num(2)"))
  let t1141 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1140 = @tactics.match_mp_tac(uniform_rv_cdf_high())
  let t1139 = @list.List([@simp.rewrite_tac(@list.List([@expectation.distribution_fn()])), @tactics.all_tac])
  let t1138 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (d : Real) / real_of_num(2)}) == distribution_fn(p, X, d / real_of_num(2))"), fn(x1135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1136 = @tactics.subst1_tac(x1135)
    fn(x1137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1136(x1137)
    }
  })
  let t1134 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (d : Real) / real_of_num(2)}) == real_of_num(1)"), fn(x1132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_9 = x1132
    @tactics.then_tac(@simp.rewrite_tac(@list.List([th_9])), @calc_rat.real_arith_tac)
  })
  let t1131 = @tactics.disch_then(fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1129 = @tactics.subst1_tac(x1128)
    fn(x1130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1129(x1130)
    }
  })
  let t1127 = @list.List([@simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()])), @tactics.all_tac])
  let t1126 = @term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (d : Real) / real_of_num(2)}")
  let t1144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1126]), @probability_measure.prob_compl())), @tactics.ants_tac), t1127), t1131), t1134), t1138), t1139), t1140), t1141), t1142), t1143), @tactics.all_tac])
  let t1125 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (d : Real) / real_of_num(2)})) == real_of_num(0)"), fn(x1122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1123 = @tactics.assume_tac(x1122)
    fn(x1124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1123(x1124)
    }
  })
  let t1120 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t1119 = @tactics.exists_tac(@term_syntax.parse_term("pi"))
  let t1118 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1117 = @tactics.match_mp_tac(uniform_rv_cdf_high())
  let t1116 = @list.List([@simp.rewrite_tac(@list.List([@expectation.distribution_fn()])), @tactics.all_tac])
  let t1115 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= pi}) == distribution_fn(p, Theta, pi)"), fn(x1112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1113 = @tactics.subst1_tac(x1112)
    fn(x1114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1113(x1114)
    }
  })
  let t1111 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= pi}) == real_of_num(1)"), fn(x1109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x1109
    @tactics.then_tac(@simp.rewrite_tac(@list.List([th_8])), @calc_rat.real_arith_tac)
  })
  let t1108 = @tactics.disch_then(fn(x1105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1106 = @tactics.subst1_tac(x1105)
    fn(x1107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1106(x1107)
    }
  })
  let t1104 = @list.List([@simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()])), @tactics.all_tac])
  let t1103 = @term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (Theta : (A) -> Real)(x) <= pi}")
  let t1121 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1103]), @probability_measure.prob_compl())), @tactics.ants_tac), t1104), t1108), t1111), t1115), t1116), t1117), t1118), t1119), t1120), @tactics.all_tac])
  let t1102 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= pi})) == real_of_num(0)"), fn(x1099 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1100 = @tactics.assume_tac(x1099)
    fn(x1101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1100(x1101)
    }
  })
  let t1097 = @simp.simp_tac(@list.List([@realax.real_div(), @calc_int.real_mul_lzero()]))
  let t1096 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t1092 = @term_syntax.parse_term("real_of_num(0)")
  let t1093 = @term_syntax.parse_term("pi")
  let t1094 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t1095 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1094, t1093, t1092]), uniform_zero_cdf_range()))
  let t1091 = @list.List([@simp.rewrite_tac(@list.List([@expectation.distribution_fn()])), @tactics.all_tac])
  let t1098 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= real_of_num(0)}) == distribution_fn(p, Theta, real_of_num(0))"), fn(x1088 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1089 = @tactics.subst1_tac(x1088)
    fn(x1090 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1089(x1090)
    }
  }), t1091), t1095), t1096), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1097), @tactics.all_tac])
  let t1087 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (Theta : (A) -> Real)(x) <= real_of_num(0)}) == real_of_num(0)"), fn(x1084 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1085 = @tactics.assume_tac(x1084)
    fn(x1086 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1085(x1086)
    }
  })
  let t1082 = @simp.asm_simp_tac(@list.List([]))
  let t1081 = @simp.rewrite_tac(@list.List([]))
  let t1080 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1079 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t1078 = @tactics.disch_then(fn(x1075 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1076 = @tactics.subst1_tac(x1075)
    fn(x1077 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1076(x1077)
    }
  })
  let t1074 = @simp.asm_rewrite_tac(@list.List([]))
  let t1072 = @term_syntax.parse_term("(N : Num) - 1")
  let t1073 = @term_syntax.parse_term("(k : Num) => {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}")
  let t1083 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1073, t1072]), prob_finite_additive())), t1074), t1078), t1079), t1080), t1081), t1082), @tactics.all_tac])
  let t1071 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1)))) == sum(op_dot_dot(0, N - 1), (k : Num) => real_of_num(2) / ((d : Real) * real_of_num(N)) * M(k))"), fn(x1068 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1069 = @tactics.assume_tac(x1068)
    fn(x1070 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1069(x1070)
    }
  })
  let t1064 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(pi == real_of_num(0)) && !(real_of_num((N : Num)) == real_of_num(0)) → (mk : Real) / (d / real_of_num(2)) * (pi / real_of_num(N) / pi) == real_of_num(2) / (d * real_of_num(N)) * mk"))]))
  let t1063 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1062 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num))) - real_of_num(k) * (pi / real_of_num(N)) == pi / real_of_num(N)"), fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1060 = @tactics.subst1_tac(x1059)
    fn(x1061 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1060(x1061)
    }
  })
  let t1065 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(fn(x1056 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1057 = @tactics.subst1_tac(x1056)
    fn(x1058 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1057(x1058)
    }
  }), t1062), t1063), t1064)
  let t1066 = @list.List([@simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le()])), t1065])
  let t1055 = @simp.asm_rewrite_tac(@list.List([]))
  let t1048 = @term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num)))")
  let t1049 = @term_syntax.parse_term("real_of_num((k : Num)) * (pi / real_of_num((N : Num)))")
  let t1050 = @term_syntax.parse_term("(M : (Num) -> Real)((k : Num))")
  let t1051 = @term_syntax.parse_term("(d : Real)")
  let t1052 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t1053 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t1054 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1053, t1052, t1051, t1050, t1049, t1048]), uniform_rect_prob()))
  let t1046 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1045 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (m : (Num) -> Real)((k : Num))"), fn(x1042 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1043 = @tactics.mp_tac(x1042)
    fn(x1044 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1043(x1044)
    }
  })
  let t1040 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.real_arith_tac, @simp.asm_simp_tac(@list.List([]))])), @tactics.all_tac])
  let t1036 = @term_syntax.parse_term("real_of_num((k : Num)) * (pi / real_of_num((N : Num)))")
  let t1039 = @tactics.disch_then(fn(x1038 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1034 = @tactics.mp_tac(x1033)
      fn(x1035 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1034(x1035)
      }
    })(((x1037 : @kernel.Thm) => @bool.spec(t1036, x1037))(x1038))
  })
  let t1032 = @tactics.disch_then(fn(x1031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1028 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1029 = @tactics.mp_tac(x1028)
      fn(x1030 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1029(x1030)
      }
    })(@bool.conjunct1(x1031))
  })
  let t1027 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(k : Num) < (N : Num)"))]))
  let t1019 = @term_syntax.parse_term("(k : Num)")
  let t1041 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x1026 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1017 = @tactics.mp_tac(x1016)
        fn(x1018 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1017(x1018)
        }
      })(((x1020 : @kernel.Thm) => @bool.spec(t1019, x1020))(x1021))
    })(((x1025 : @kernel.Thm) => @lib.check(fn(x1022 : @kernel.Thm) -> Bool raise {
      let th_7 = x1022
      let t1023 = @kernel.concl(th_7)
      if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t1023) {
        let t1024 = @kernel.concl(th_7)
        (@basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t1024) && @basics.is_forall(@kernel.concl(th_7)))
      } else {
        false
      }
    }, x1025))(x1026))
  }), t1027), t1032), t1039), @tactics.ants_tac), t1040), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1047 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(m : (Num) -> Real)((k : Num)) <= (M : (Num) -> Real)(k)"), fn(x1013 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1014 = @tactics.mp_tac(x1013)
    fn(x1015 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1014(x1015)
    }
  }), t1041), t1045), t1046), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1012 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (M : (Num) -> Real)((k : Num))"), fn(x1009 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1010 = @tactics.assume_tac(x1009)
    fn(x1011 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1010(x1011)
    }
  })
  let t1008 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1007 = @tactics.subgoal_then(@term_syntax.parse_term("(M : (Num) -> Real)((k : Num)) <= (d : Real) / real_of_num(2)"), fn(x1004 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1005 = @tactics.assume_tac(x1004)
    fn(x1006 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1005(x1006)
    }
  })
  let t1002 = @simp.asm_rewrite_tac(@list.List([]))
  let t1003 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (N : Num) && (k : Num) <= N - 1 → k < N"))), t1002), @tactics.all_tac])
  let t1001 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) < (N : Num)"), fn(x998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s999 = @tactics.assume_tac(x998)
    fn(x1000 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s999(x1000)
    }
  })
  let t1067 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t1001), t1003), t1007), t1008), t1012), t1047), t1054), t1055), @tactics.ants_tac), t1066), @tactics.all_tac])
  let t997 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k <= (N : Num) - 1 → prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}) == real_of_num(2) / ((d : Real) * real_of_num(N)) * M(k)"), fn(x994 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s995 = @tactics.assume_tac(x994)
    fn(x996 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s995(x996)
    }
  })
  let t989 = @simp.asm_rewrite_tac(@list.List([]))
  let t988 = @tactics.match_mp_tac(@real.real_lt_div())
  let t990 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t988), t989)])
  let t987 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t986 = @simp.rewrite_tac(@list.List([@realarith.real_not_lt()]))
  let t985 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x981 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s982 = @tactics.mp_tac(x981)
    fn(x983 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s982(x983)
    }
  }, fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }))
  let t980 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t978 = @tactics.undisch_tac(@term_syntax.parse_term("!((i : Num) == (j : Num))"))
  let t977 = @tactics.undisch_tac(@term_syntax.parse_term("!((i : Num) < (j : Num))"))
  let t979 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t977), t978), @int.arith_tac), @tactics.all_tac])
  let t991 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((j : Num) + 1) <= real_of_num((i : Num))"), fn(x974 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s975 = @tactics.mp_tac(x974)
    fn(x976 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s975(x976)
    }
  }), t979), t980), @tactics.disch_tac), t985), t986), t987), @tactics.conj_tac), t990)
  let t972 = @simp.asm_rewrite_tac(@list.List([]))
  let t971 = @tactics.match_mp_tac(@real.real_lt_div())
  let t973 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t971), t972)])
  let t970 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t969 = @simp.rewrite_tac(@list.List([@realarith.real_not_lt()]))
  let t968 = @tactics.disch_then(@tactics.conjuncts_then2(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }, fn(x965 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s966 = @tactics.mp_tac(x965)
    fn(x967 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s966(x967)
    }
  }))
  let t963 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t961 = @tactics.undisch_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t962 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t961), @int.arith_tac), @tactics.all_tac])
  let t992 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((i : Num) + 1) <= real_of_num((j : Num))"), fn(x958 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s959 = @tactics.mp_tac(x958)
    fn(x960 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s959(x960)
    }
  }), t962), t963), @tactics.disch_tac), t968), t969), t970), @tactics.conj_tac), t973), t991])
  let t957 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t955 = @calc_rat.real_arith(@term_syntax.parse_term("((c : Real) * ((x : Real) / (y : Real)) < (d : Real) * (x / y)) == ((c - d) * (x / y) < real_of_num(0))"))
  let t956 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * ((x : Real) / (y : Real)) < (b : Real) * (x / y)) == ((a - b) * (x / y) < real_of_num(0))")), t955]))
  let t954 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t953 = @tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) == (j : Num))"), fn(x950 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s951 = @tactics.mp_tac(x950)
    fn(x952 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s951(x952)
    }
  })
  let t949 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((i : Num)) * (pi / real_of_num((N : Num))) < real_of_num((j : Num) + 1) * (pi / real_of_num(N)) && real_of_num(j) * (pi / real_of_num(N)) < real_of_num(i + 1) * (pi / real_of_num(N))"), fn(x946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s947 = @tactics.mp_tac(x946)
    fn(x948 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s947(x948)
    }
  })
  let t945 = @simp.asm_rewrite_tac(@list.List([]))
  let t944 = @class.asm_cases_tac(@term_syntax.parse_term("IN((w : A), prob_carrier((p : Prob_space[A])))"))
  let t943 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : A)"))
  let t942 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t993 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t942), t943), t944), t945), @tactics.strip_tac), t949), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t953), t954), t956), @tactics.disch_tac), t957), t992), @tactics.all_tac])
  let t941 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, i <= (N : Num) - 1 && j <= N - 1 && !(i == j) → DISJOINT({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(i) && real_of_num(i) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(i + 1) * (pi / real_of_num(N))}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= M(j) && real_of_num(j) * (pi / real_of_num(N)) < Theta(x) && Theta(x) <= real_of_num(j + 1) * (pi / real_of_num(N))})"), fn(x938 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s939 = @tactics.assume_tac(x938)
    fn(x940 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s939(x940)
    }
  })
  let t936 = @meson.asm_meson_tac(@list.List([]))
  let t935 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @iterate.in_numseg()]))
  let t934 = @simp.simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg()]))
  let t937 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_finite_union_in_events()), t934), t935), t936), @tactics.all_tac])
  let t933 = @tactics.subgoal_then(@term_syntax.parse_term("IN(UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1))), prob_events(p))"), fn(x930 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s931 = @tactics.assume_tac(x930)
    fn(x932 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s931(x932)
    }
  })
  let t923 = @simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()]))
  let t924 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_inter_in_events()), t923)
  let t922 = @meson.meson_tac(@list.List([]))
  let t925 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm()]))), t922), t924])
  let t926 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)((k : Num)) && (Theta : (A) -> Real)(x) <= t} == INTER({(x : A) | IN(x, prob_carrier(p)) && X(x) <= M(k)}, {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= t})"), fn(x920 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x920
    @simp.once_rewrite_tac(@list.List([th_6]))
  }), t925)
  let t927 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_diff_in_events()), @tactics.conj_tac), t926)
  let t919 = @simp.asm_rewrite_tac(@list.List([]))
  let t918 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t928 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm(), @equal.gsym(@real.real_not_le()), @class.de_morgan_thm()])), @tactics.gen_tac), t918), t919), @calc_rat.real_arith_tac), t927])
  let t917 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)((k : Num)) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))} == DIFF({(x : A) | IN(x, prob_carrier(p)) && X(x) <= M(k) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= M(k) && Theta(x) <= real_of_num(k) * (pi / real_of_num(N))})"), fn(x914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s915 = @tactics.subst1_tac(x914)
    fn(x916 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s915(x916)
    }
  })
  let t929 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t917), t928), @tactics.all_tac])
  let t1408 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k <= (N : Num) - 1 → IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (M : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, prob_events(p))"), fn(x911 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s912 = @tactics.assume_tac(x911)
    fn(x913 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s912(x913)
    }
  }), t929), t933), t937), t941), t993), t997), t1067), t1071), t1083), t1087), t1098), t1102), t1121), t1125), t1144), t1146), @tactics.conj_tac), t1271), t1407]))
  let t905 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_min_le()])), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t901 = @term_syntax.parse_term("(Theta : (A) -> Real)((w : A))")
  let t904 = @tactics.disch_then(fn(x903 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x898 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s899 = @tactics.mp_tac(x898)
      fn(x900 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s899(x900)
      }
    })(((x902 : @kernel.Thm) => @bool.spec(t901, x902))(x903))
  })
  let t897 = @tactics.disch_then(fn(x896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x893 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s894 = @tactics.mp_tac(x893)
      fn(x895 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s894(x895)
      }
    })(@bool.conjunct1(x896))
  })
  let t891 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)"))
  let t892 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(k : Num) <= (N : Num) - 1")), t891), @int.arith_tac), @tactics.all_tac])
  let t883 = @term_syntax.parse_term("(k : Num)")
  let t906 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x890 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s881 = @tactics.mp_tac(x880)
        fn(x882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s881(x882)
        }
      })(((x884 : @kernel.Thm) => @bool.spec(t883, x884))(x885))
    })(((x889 : @kernel.Thm) => @lib.check(fn(x886 : @kernel.Thm) -> Bool raise {
      let th_5 = x886
      let t887 = @kernel.concl(th_5)
      if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t887) {
        let t888 = @kernel.concl(th_5)
        @basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t888)
      } else {
        false
      }
    }, x889))(x890))
  }), @tactics.ants_tac), t892), t897), t904), @calc_rat.asm_real_arith_tac), t905])
  let t879 = @tactics.exists_tac(@term_syntax.parse_term("min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin((Theta : (A) -> Real)((w : A))))"))
  let t878 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t877 = @simp.asm_rewrite_tac(@list.List([]))
  let t876 = @tactics.exists_tac(@term_syntax.parse_term("(m : (Num) -> Real)((k : Num))"))
  let t875 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t874 = @simp.asm_rewrite_tac(@list.List([]))
  let t873 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t872 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : A)"))
  let t907 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.exists_in_image(), @iterate.in_numseg(), @sets.in_elim_thm()])), t872), t873), t874), t875), t876), t877), t878), t879), @tactics.conj_tac), t906)
  let t871 = @simp.asm_rewrite_tac(@list.List([]))
  let t862 = @term_syntax.parse_term("(x : Num)")
  let t870 = @tactics.first_x_assum(fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s860 = @tactics.mp_tac(x859)
        fn(x861 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s860(x861)
        }
      })(((x863 : @kernel.Thm) => @bool.spec(t862, x863))(x864))
    })(((x868 : @kernel.Thm) => @lib.check(fn(x865 : @kernel.Thm) -> Bool raise {
      let th_4 = x865
      @lib.can((x867 : @kernel.Term) => @basics.find_term(fn(x866 : @kernel.Term) -> Bool raise {
        let t = x866
        (@kernel.is_const(t) && (@kernel.dest_const(t).0 == "prob_events"))
      }, x867), @kernel.concl(th_4))
    }, x868))(x869))
  })
  let t858 = @tactics.repeat_tac(@tactics.strip_tac)
  let t857 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image(), @iterate.in_numseg()]))
  let t856 = @simp.simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg()]))
  let t908 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_finite_union_in_events()), t856), t857), t858), t870), t871), t907])
  let t855 = @simp.asm_rewrite_tac(@list.List([]))
  let t854 = @tactics.match_mp_tac(@probability_measure.prob_mono())
  let t847 = @simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()]))
  let t848 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_inter_in_events()), t847)
  let t846 = @meson.meson_tac(@list.List([]))
  let t849 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm()]))), t846), t848])
  let t850 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)((k : Num)) && (Theta : (A) -> Real)(x) <= t} == INTER({(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(k)}, {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= t})"), fn(x844 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x844
    @simp.once_rewrite_tac(@list.List([th_3]))
  }), t849)
  let t851 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_diff_in_events()), @tactics.conj_tac), t850)
  let t843 = @simp.asm_rewrite_tac(@list.List([]))
  let t842 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t852 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm(), @equal.gsym(@real.real_not_le()), @class.de_morgan_thm()])), @tactics.gen_tac), t842), t843), @calc_rat.real_arith_tac), t851])
  let t841 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)((k : Num)) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))} == DIFF({(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(k) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(k) && Theta(x) <= real_of_num(k) * (pi / real_of_num(N))})"), fn(x838 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s839 = @tactics.subst1_tac(x838)
    fn(x840 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s839(x840)
    }
  })
  let t853 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t841), t852), @tactics.all_tac])
  let t909 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k <= (N : Num) - 1 → IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, prob_events(p))"), fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s836 = @tactics.assume_tac(x835)
    fn(x837 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s836(x837)
    }
  }), t853), t854), t855), @tactics.conj_tac), t908)
  let t834 = @simp.asm_simp_tac(@list.List([]))
  let t833 = @tactics.conv_tac(@equal.sym_conv)
  let t832 = @simp.rewrite_tac(@list.List([]))
  let t831 = @tactics.repeat_tac(@tactics.strip_tac)
  let t830 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t829 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b")))
  let t828 = @tactics.disch_then(fn(x825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s826 = @tactics.subst1_tac(x825)
    fn(x827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s826(x827)
    }
  })
  let t824 = @simp.asm_rewrite_tac(@list.List([]))
  let t821 = @term_syntax.parse_term("(N : Num) - 1")
  let t822 = @term_syntax.parse_term("(k : Num) => {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}")
  let t823 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t822, t821]), prob_finite_additive()))
  let t816 = @simp.asm_rewrite_tac(@list.List([]))
  let t815 = @tactics.match_mp_tac(@real.real_lt_div())
  let t817 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t815), t816)])
  let t814 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t813 = @simp.rewrite_tac(@list.List([@realarith.real_not_lt()]))
  let t812 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x808 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s809 = @tactics.mp_tac(x808)
    fn(x810 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s809(x810)
    }
  }, fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }))
  let t807 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t805 = @tactics.undisch_tac(@term_syntax.parse_term("!((i : Num) == (j : Num))"))
  let t804 = @tactics.undisch_tac(@term_syntax.parse_term("!((i : Num) < (j : Num))"))
  let t806 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t804), t805), @int.arith_tac), @tactics.all_tac])
  let t818 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((j : Num) + 1) <= real_of_num((i : Num))"), fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s802 = @tactics.mp_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  }), t806), t807), @tactics.disch_tac), t812), t813), t814), @tactics.conj_tac), t817)
  let t799 = @simp.asm_rewrite_tac(@list.List([]))
  let t798 = @tactics.match_mp_tac(@real.real_lt_div())
  let t800 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t798), t799)])
  let t797 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t796 = @simp.rewrite_tac(@list.List([@realarith.real_not_lt()]))
  let t795 = @tactics.disch_then(@tactics.conjuncts_then2(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }, fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s793 = @tactics.mp_tac(x792)
    fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s793(x794)
    }
  }))
  let t790 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t788 = @tactics.undisch_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t789 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t788), @int.arith_tac), @tactics.all_tac])
  let t819 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((i : Num) + 1) <= real_of_num((j : Num))"), fn(x785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s786 = @tactics.mp_tac(x785)
    fn(x787 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s786(x787)
    }
  }), t789), t790), @tactics.disch_tac), t795), t796), t797), @tactics.conj_tac), t800), t818])
  let t784 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t782 = @calc_rat.real_arith(@term_syntax.parse_term("((c : Real) * ((x : Real) / (y : Real)) < (d : Real) * (x / y)) == ((c - d) * (x / y) < real_of_num(0))"))
  let t783 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * ((x : Real) / (y : Real)) < (b : Real) * (x / y)) == ((a - b) * (x / y) < real_of_num(0))")), t782]))
  let t781 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t780 = @tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) == (j : Num))"), fn(x777 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s778 = @tactics.mp_tac(x777)
    fn(x779 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s778(x779)
    }
  })
  let t776 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((i : Num)) * (pi / real_of_num((N : Num))) < real_of_num((j : Num) + 1) * (pi / real_of_num(N)) && real_of_num(j) * (pi / real_of_num(N)) < real_of_num(i + 1) * (pi / real_of_num(N))"), fn(x773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s774 = @tactics.mp_tac(x773)
    fn(x775 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s774(x775)
    }
  })
  let t772 = @simp.asm_rewrite_tac(@list.List([]))
  let t771 = @class.asm_cases_tac(@term_syntax.parse_term("IN((w : A), prob_carrier((p : Prob_space[A])))"))
  let t770 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : A)"))
  let t769 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t820 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t769), t770), t771), t772), @tactics.strip_tac), t776), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t780), t781), t783), @tactics.disch_tac), t784), t819), @tactics.all_tac])
  let t768 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, i <= (N : Num) - 1 && j <= N - 1 && !(i == j) → DISJOINT({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)(i) && real_of_num(i) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(i + 1) * (pi / real_of_num(N))}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(j) && real_of_num(j) * (pi / real_of_num(N)) < Theta(x) && Theta(x) <= real_of_num(j + 1) * (pi / real_of_num(N))})"), fn(x765 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s766 = @tactics.assume_tac(x765)
    fn(x767 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s766(x767)
    }
  })
  let t758 = @simp.asm_simp_tac(@list.List([@expectation.dist_fn_in_events()]))
  let t759 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_inter_in_events()), t758)
  let t757 = @meson.meson_tac(@list.List([]))
  let t760 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_elim_thm()]))), t757), t759])
  let t761 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)((k : Num)) && (Theta : (A) -> Real)(x) <= t} == INTER({(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(k)}, {(x : A) | IN(x, prob_carrier(p)) && Theta(x) <= t})"), fn(x755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x755
    @simp.once_rewrite_tac(@list.List([th_2]))
  }), t760)
  let t762 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.prob_diff_in_events()), @tactics.conj_tac), t761)
  let t754 = @simp.asm_rewrite_tac(@list.List([]))
  let t753 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t763 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_elim_thm(), @equal.gsym(@real.real_not_le()), @class.de_morgan_thm()])), @tactics.gen_tac), t753), t754), @calc_rat.real_arith_tac), t762])
  let t752 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)((k : Num)) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))} == DIFF({(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(k) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= m(k) && Theta(x) <= real_of_num(k) * (pi / real_of_num(N))})"), fn(x749 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s750 = @tactics.subst1_tac(x749)
    fn(x751 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s750(x751)
    }
  })
  let t764 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t752), t763), @tactics.all_tac])
  let t748 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k <= (N : Num) - 1 → IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, prob_events(p))"), fn(x745 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s746 = @tactics.assume_tac(x745)
    fn(x747 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s746(x747)
    }
  })
  let t741 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(pi == real_of_num(0)) && !(real_of_num((N : Num)) == real_of_num(0)) → (mk : Real) / (d / real_of_num(2)) * (pi / real_of_num(N) / pi) == real_of_num(2) / (d * real_of_num(N)) * mk"))]))
  let t740 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t739 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num))) - real_of_num(k) * (pi / real_of_num(N)) == pi / real_of_num(N)"), fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s737 = @tactics.subst1_tac(x736)
    fn(x738 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s737(x738)
    }
  })
  let t742 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(fn(x733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s734 = @tactics.subst1_tac(x733)
    fn(x735 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s734(x735)
    }
  }), t739), t740), t741)
  let t728 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le()]))
  let t729 = @simp.asm_simp_tac(@list.List([]))
  let t730 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le()]))
  let t731 = @meson.asm_meson_tac(@list.List([]))
  let t732 = @list.List([@meson.asm_meson_tac(@list.List([])), t731, t730, t729, t728])
  let t743 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t732), t742])
  let t727 = @simp.asm_rewrite_tac(@list.List([]))
  let t720 = @term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num)))")
  let t721 = @term_syntax.parse_term("real_of_num((k : Num)) * (pi / real_of_num((N : Num)))")
  let t722 = @term_syntax.parse_term("(m : (Num) -> Real)((k : Num))")
  let t723 = @term_syntax.parse_term("(d : Real)")
  let t724 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t725 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t726 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t725, t724, t723, t722, t721, t720]), uniform_rect_prob()))
  let t718 = @simp.asm_rewrite_tac(@list.List([]))
  let t719 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (N : Num) && (k : Num) <= N - 1 → k < N"))), t718), @tactics.all_tac])
  let t717 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) < (N : Num)"), fn(x714 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s715 = @tactics.assume_tac(x714)
    fn(x716 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s715(x716)
    }
  })
  let t744 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t717), t719), t726), t727), @tactics.ants_tac), t743), @tactics.all_tac])
  let t910 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k <= (N : Num) - 1 → prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num(N)) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}) == real_of_num(2) / ((d : Real) * real_of_num(N)) * m(k)"), fn(x711 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s712 = @tactics.assume_tac(x711)
    fn(x713 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s712(x713)
    }
  }), t744), t748), t764), t768), t820), t823), t824), t828), t829), t830), t831), t832), t833), t834), t909])
  let t710 = @tactics.exists_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), UNIONS(IMAGE((k : Num) => {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) <= (m : (Num) -> Real)(k) && real_of_num(k) * (pi / real_of_num((N : Num))) < (Theta : (A) -> Real)(x) && Theta(x) <= real_of_num(k + 1) * (pi / real_of_num(N))}, op_dot_dot(0, N - 1))))"))
  let t1409 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t710), @tactics.conj_tac), t910), t1408])
  let t1446 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(sandwich_abs_bound()), @tactics.conj_tac), t1409), t1445])
  let t709 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (N : Num) - 1), (k : Num) => real_of_num(2) / ((d : Real) * real_of_num(N)) * (M : (Num) -> Real)(k)) - sum(op_dot_dot(0, N - 1), (k : Num) => real_of_num(2) / (d * real_of_num(N)) * (m : (Num) -> Real)(k))"))
  let t708 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t704 = @simp.simp_tac(@list.List([]))
  let t701 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t700 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t699 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()]))
  let t698 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_min())
  let t702 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integrable_continuous()), t698), t699), t700), t701)
  let t696 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t695 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), @int.arith_tac), @calc_rat.asm_real_arith_tac])
  let t697 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_rmul()), @tactics.conj_tac), t695), t696])
  let t694 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t703 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()])), t694), @tactics.conj_tac), t697), t702]))
  let t693 = @tactics.match_mp_tac(@real.real_le_div())
  let t692 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t705 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_mul()), t692), t693), @calc_rat.asm_real_arith_tac), t703])), t704])
  let t688 = @term_syntax.parse_term("real_of_num(SUC((n : Num))) * (pi / real_of_num((N : Num)))")
  let t689 = @term_syntax.parse_term("real_of_num(SUC(SUC((n : Num)))) * (pi / real_of_num((N : Num)))")
  let t690 = @term_syntax.parse_term("real_of_num(0)")
  let t691 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))"), t690, t689, t688]), @realanalysis.real_integral_combine()))
  let t687 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((n : Num)) + 1 == SUC(SUC(n))"), fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s685 = @tactics.subst1_tac(x684)
    fn(x686 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s685(x686)
    }
  })
  let t683 = @simp.asm_rewrite_tac(@list.List([]))
  let t682 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @arith.le_0()]))
  let t681 = @simp.asm_rewrite_tac(@list.List([]))
  let t680 = @tactics.first_x_assum(fn(x679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s673 = @tactics.mp_tac(x672)
      fn(x674 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s673(x674)
      }
    })(((x678 : @kernel.Thm) => @lib.check(fn(x677 : @kernel.Thm) -> Bool raise {
      (fn(x675 : @kernel.Term) -> Bool raise {
        @basics.is_imp(x675)
      })((fn(x676 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x676)
      })(x677))
    }, x678))(x679))
  })
  let t671 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("SUC(SUC((n : Num))) <= (N : Num)")), @int.arith_tac), @tactics.all_tac])
  let t706 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("SUC((n : Num)) <= (N : Num)"), fn(x668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s669 = @tactics.assume_tac(x668)
    fn(x670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s669(x670)
    }
  })), t671), t680), t681), @tactics.disch_tac), t682), t683), t687), @list.List([@int.arith_tac, @tactics.all_tac])), t691), @tactics.ants_tac), t705)
  let t667 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t666 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t665 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @realax.real_add_lid(), @int.arith_rule(@term_syntax.parse_term("0 + 1 == 1"))]))
  let t707 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.rewrite_tac(@list.List([@iterate.sum_sing_numseg()]))), t665), t666), t667), t706])), @tactics.all_tac])
  let t664 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUC(n) <= (N : Num) → sum(op_dot_dot(0, n), (k : Num) => real_integral(real_interval([(real_of_num(k) * (pi / real_of_num(N)), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)))) == real_integral(real_interval([(real_of_num(0), real_of_num(SUC(n)) * (pi / real_of_num(N)))]), (t : Real) => min(d / real_of_num(2), l / real_of_num(2) * sin(t)))"), fn(x661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s662 = @tactics.assume_tac(x661)
    fn(x663 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s662(x663)
    }
  })
  let t658 = @simp.simp_tac(@list.List([]))
  let t655 = @simp.simp_tac(@list.List([]))
  let t654 = @simp.asm_rewrite_tac(@list.List([]))
  let t650 = @term_syntax.parse_term("(x : Real)")
  let t653 = @tactics.disch_then(fn(x652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s648 = @tactics.mp_tac(x647)
      fn(x649 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s648(x649)
      }
    })(((x651 : @kernel.Thm) => @bool.spec(t650, x651))(x652))
  })
  let t646 = @tactics.disch_then(fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s643 = @tactics.mp_tac(x642)
      fn(x644 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s643(x644)
      }
    })(@bool.conjunct1(x645))
  })
  let t641 = @simp.asm_rewrite_tac(@list.List([]))
  let t632 = @term_syntax.parse_term("(k : Num)")
  let t640 = @tactics.first_x_assum(fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s630 = @tactics.mp_tac(x629)
        fn(x631 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s630(x631)
        }
      })(((x633 : @kernel.Thm) => @bool.spec(t632, x633))(x634))
    })(((x638 : @kernel.Thm) => @lib.check(fn(x635 : @kernel.Thm) -> Bool raise {
      let th_1 = x635
      let t636 = @kernel.concl(th_1)
      if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t636) {
        let t637 = @kernel.concl(th_1)
        @basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t637)
      } else {
        false
      }
    }, x638))(x639))
  })
  let t628 = @tactics.repeat_tac(@tactics.strip_tac)
  let t656 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.in_real_interval()])), t628), t640), t641), t646), t653), t654), t655)
  let t627 = @simp.asm_simp_tac(@list.List([]))
  let t626 = @tactics.match_mp_tac(@realanalysis.has_real_integral_const())
  let t657 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t626), t627), t656]))
  let t625 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t624 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t623 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()]))
  let t622 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_min())
  let t621 = @tactics.match_mp_tac(@realanalysis.real_integrable_continuous())
  let t659 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integrable_integral()), t621), t622), t623), t624), t625), t657])), t658])
  let t616 = @term_syntax.parse_term("(M : (Num) -> Real)((k : Num)) * (real_of_num(k + 1) * (pi / real_of_num((N : Num))) - real_of_num(k) * (pi / real_of_num(N)))")
  let t617 = @term_syntax.parse_term("real_integral(real_interval([(real_of_num((k : Num)) * (pi / real_of_num((N : Num))), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)))")
  let t618 = @term_syntax.parse_term("real_interval([(real_of_num((k : Num)) * (pi / real_of_num((N : Num))), real_of_num(k + 1) * (pi / real_of_num(N)))])")
  let t619 = @term_syntax.parse_term("(t : Real) => (M : (Num) -> Real)((k : Num))")
  let t620 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))"), t619, t618, t617, t616]), @realanalysis.has_real_integral_le()))
  let t615 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @simp.asm_simp_tac(@list.List([]))), @tactics.all_tac])
  let t614 = @tactics.subgoal_then(@term_syntax.parse_term("(M : (Num) -> Real)((k : Num)) * (pi / real_of_num((N : Num))) == M(k) * (real_of_num(k + 1) * (pi / real_of_num(N)) - real_of_num(k) * (pi / real_of_num(N)))"), fn(x611 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s612 = @tactics.subst1_tac(x611)
    fn(x613 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s612(x613)
    }
  })
  let t660 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t614), t615), t620), @tactics.ants_tac), t659), @tactics.all_tac])
  let t610 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k < (N : Num) → real_integral(real_interval([(real_of_num(k) * (pi / real_of_num(N)), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))) <= (M : (Num) -> Real)(k) * (pi / real_of_num(N))"), fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s608 = @tactics.assume_tac(x607)
    fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s608(x609)
    }
  })
  let t604 = @simp.simp_tac(@list.List([]))
  let t601 = @simp.simp_tac(@list.List([]))
  let t600 = @simp.asm_rewrite_tac(@list.List([]))
  let t596 = @term_syntax.parse_term("(x : Real)")
  let t599 = @tactics.disch_then(fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s594 = @tactics.mp_tac(x593)
      fn(x595 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s594(x595)
      }
    })(((x597 : @kernel.Thm) => @bool.spec(t596, x597))(x598))
  })
  let t592 = @tactics.disch_then(fn(x591 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s589 = @tactics.mp_tac(x588)
      fn(x590 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s589(x590)
      }
    })(@bool.conjunct1(x591))
  })
  let t587 = @simp.asm_rewrite_tac(@list.List([]))
  let t578 = @term_syntax.parse_term("(k : Num)")
  let t586 = @tactics.first_x_assum(fn(x585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s576 = @tactics.mp_tac(x575)
        fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s576(x577)
        }
      })(((x579 : @kernel.Thm) => @bool.spec(t578, x579))(x580))
    })(((x584 : @kernel.Thm) => @lib.check(fn(x581 : @kernel.Thm) -> Bool raise {
      let th = x581
      let t582 = @kernel.concl(th)
      if @basics.free_in(@term_syntax.parse_term("(m : (Num) -> Real)"), t582) {
        let t583 = @kernel.concl(th)
        @basics.free_in(@term_syntax.parse_term("(M : (Num) -> Real)"), t583)
      } else {
        false
      }
    }, x584))(x585))
  })
  let t574 = @tactics.repeat_tac(@tactics.strip_tac)
  let t602 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.in_real_interval()])), t574), t586), t587), t592), t599), t600), t601)
  let t573 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t572 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t571 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()]))
  let t570 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_min())
  let t569 = @tactics.match_mp_tac(@realanalysis.real_integrable_continuous())
  let t603 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integrable_integral()), t569), t570), t571), t572), t573), t602]))
  let t568 = @simp.asm_simp_tac(@list.List([]))
  let t567 = @tactics.match_mp_tac(@realanalysis.has_real_integral_const())
  let t605 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t567), t568), t603])), t604])
  let t562 = @term_syntax.parse_term("real_integral(real_interval([(real_of_num((k : Num)) * (pi / real_of_num((N : Num))), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)))")
  let t563 = @term_syntax.parse_term("(m : (Num) -> Real)((k : Num)) * (real_of_num(k + 1) * (pi / real_of_num((N : Num))) - real_of_num(k) * (pi / real_of_num(N)))")
  let t564 = @term_syntax.parse_term("real_interval([(real_of_num((k : Num)) * (pi / real_of_num((N : Num))), real_of_num(k + 1) * (pi / real_of_num(N)))])")
  let t565 = @term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))")
  let t566 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => (m : (Num) -> Real)((k : Num))"), t565, t564, t563, t562]), @realanalysis.has_real_integral_le()))
  let t561 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @simp.asm_simp_tac(@list.List([]))), @tactics.all_tac])
  let t560 = @tactics.subgoal_then(@term_syntax.parse_term("(m : (Num) -> Real)((k : Num)) * (pi / real_of_num((N : Num))) == m(k) * (real_of_num(k + 1) * (pi / real_of_num(N)) - real_of_num(k) * (pi / real_of_num(N)))"), fn(x557 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s558 = @tactics.subst1_tac(x557)
    fn(x559 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s558(x559)
    }
  })
  let t606 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t560), t561), t566), @tactics.ants_tac), t605), @tactics.all_tac])
  let t556 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k < (N : Num) → (m : (Num) -> Real)(k) * (pi / real_of_num(N)) <= real_integral(real_interval([(real_of_num(k) * (pi / real_of_num(N)), real_of_num(k + 1) * (pi / real_of_num(N)))]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)))"), fn(x553 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s554 = @tactics.assume_tac(x553)
    fn(x555 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s554(x555)
    }
  })
  let t551 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t550 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t549 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()]))
  let t548 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_min())
  let t552 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integrable_continuous()), t548), t549), t550), t551), @tactics.all_tac])
  let t547 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)), real_interval([(real_of_num(0), pi)]))"), fn(x544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s545 = @tactics.assume_tac(x544)
    fn(x546 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s545(x546)
    }
  })
  let t541 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < (N : Num)"))
  let t540 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @realax.real_of_num_le()]))
  let t542 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq()])), t540), t541), @int.arith_tac), @calc_rat.asm_real_arith_tac])
  let t539 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t538 = @simp.gen_rewrite_tac(fn(x535 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s536 = @equal.rand_conv(x535)
    fn(x537 : @kernel.Term) -> @kernel.Thm raise {
      s536(x537)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t534 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_mul_ac()])), @tactics.all_tac])
  let t533 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num))) == real_of_num(k + 1) / real_of_num(N) * pi"), fn(x530 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s531 = @tactics.subst1_tac(x530)
    fn(x532 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s531(x532)
    }
  })
  let t543 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t533), t534), t538), t539), @tactics.conj_tac), t542), @tactics.all_tac])
  let t529 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k < (N : Num) → real_of_num(k + 1) * (pi / real_of_num(N)) <= pi"), fn(x526 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s527 = @tactics.assume_tac(x526)
    fn(x528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s527(x528)
    }
  })
  let t524 = @tactics.match_mp_tac(@real.real_le_div())
  let t523 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t522 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t525 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t522), t523), t524), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac])), @tactics.all_tac])
  let t521 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k < (N : Num) → real_of_num(0) <= real_of_num(k) * (pi / real_of_num(N))"), fn(x518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s519 = @tactics.assume_tac(x518)
    fn(x520 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s519(x520)
    }
  })
  let t516 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t517 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t516), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t515 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k < (N : Num) → real_of_num(k + 1) * (pi / real_of_num(N)) - real_of_num(k) * (pi / real_of_num(N)) == pi / real_of_num(N)"), fn(x512 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s513 = @tactics.assume_tac(x512)
    fn(x514 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s513(x514)
    }
  })
  let t509 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t508 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), @int.arith_tac), @calc_rat.asm_real_arith_tac])
  let t510 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_rmul()), @tactics.conj_tac), t508), t509])
  let t507 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t506 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()]))
  let t511 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t506), t507), @tactics.conj_tac), t510), @tactics.all_tac])
  let t505 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, k < (N : Num) → real_of_num(k) * (pi / real_of_num(N)) <= real_of_num(k + 1) * (pi / real_of_num(N))"), fn(x502 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s503 = @tactics.assume_tac(x502)
    fn(x504 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s503(x504)
    }
  })
  let t499 = @simp.rewrite_tac(@list.List([skolem_pair()]))
  let t496 = @simp.asm_rewrite_tac(@list.List([]))
  let t495 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t497 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t495), t496)
  let t491 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t492 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b"))), t491), @calc_rat.real_arith_tac)])
  let t490 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t489 = @simp.asm_rewrite_tac(@list.List([]))
  let t488 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) / real_of_num(2) * (real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num))) - real_of_num(k) * (pi / real_of_num(N)))"))
  let t493 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t488), t489), t490), @tactics.conj_tac), t492)
  let t487 = @simp.simp_tac(@list.List([]))
  let t486 = @simp.asm_rewrite_tac(@list.List([]))
  let t485 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t481 = @term_syntax.parse_term("(t : Real)")
  let t484 = @tactics.first_x_assum(fn(x483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x478 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s479 = @tactics.mp_tac(x478)
      fn(x480 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s479(x480)
      }
    })(((x482 : @kernel.Thm) => @bool.spec(t481, x482))(x483))
  })
  let t494 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t484), t485), t486), t487), t493])
  let t477 = @simp.asm_rewrite_tac(@list.List([]))
  let t476 = @tactics.exists_tac(@term_syntax.parse_term("(M0 : Real)"))
  let t475 = @tactics.exists_tac(@term_syntax.parse_term("(m0 : Real)"))
  let t473 = @tactics.x_choose_then(@term_syntax.parse_term("(M0 : Real)"))(@tactics.strip_assume_tac)
  let t474 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m0 : Real)"))(t473))
  let t472 = @simp.asm_rewrite_tac(@list.List([]))
  let t468 = @term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num)))")
  let t469 = @term_syntax.parse_term("real_of_num((k : Num)) * (pi / real_of_num((N : Num)))")
  let t470 = @term_syntax.parse_term("(d : Real)")
  let t471 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(l : Real)"), t470, t469, t468]), min_sin_oscillation()))
  let t465 = @tactics.undisch_tac(@term_syntax.parse_term("(k : Num) < (N : Num)"))
  let t464 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @realax.real_of_num_le()]))
  let t466 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq()])), t464), t465), @int.arith_tac), @calc_rat.asm_real_arith_tac])
  let t463 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t462 = @simp.gen_rewrite_tac(fn(x459 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s460 = @equal.rand_conv(x459)
    fn(x461 : @kernel.Term) -> @kernel.Thm raise {
      s460(x461)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t458 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_mul_ac()])), @tactics.all_tac])
  let t467 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num))) == real_of_num(k + 1) / real_of_num(N) * pi"), fn(x455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s456 = @tactics.subst1_tac(x455)
    fn(x457 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s456(x457)
    }
  }), t458), t462), t463), @tactics.conj_tac), t466), @tactics.all_tac])
  let t454 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num) + 1) * (pi / real_of_num((N : Num))) <= pi"), fn(x451 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s452 = @tactics.assume_tac(x451)
    fn(x453 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s452(x453)
    }
  })
  let t449 = @tactics.match_mp_tac(@real.real_le_div())
  let t448 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t450 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_mul()), t448), t449), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t447 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((k : Num)) * (pi / real_of_num((N : Num)))"), fn(x444 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s445 = @tactics.assume_tac(x444)
    fn(x446 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s445(x446)
    }
  })
  let t441 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), @calc_rat.asm_real_arith_tac)
  let t440 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), @int.arith_tac), @calc_rat.asm_real_arith_tac])
  let t442 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_rmul()), @tactics.conj_tac), t440), t441])
  let t439 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t443 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()])), t439), @tactics.conj_tac), t442), @tactics.all_tac])
  let t498 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num)) * (pi / real_of_num((N : Num))) <= real_of_num(k + 1) * (pi / real_of_num(N))"), fn(x436 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s437 = @tactics.assume_tac(x436)
    fn(x438 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s437(x438)
    }
  }), t443), t447), t450), t454), t467), t471), t472), t474), t475), t476), t477), @tactics.conj_tac), t494), t497])
  let t435 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) < (N : Num)"))
  let t500 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t435), t498), t499])
  let t501 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, ∃ a : Real, ∃ b : Real, k < (N : Num) → (∀ t : Real, real_of_num(k) * (pi / real_of_num(N)) <= t && t <= real_of_num(k + 1) * (pi / real_of_num(N)) → a <= min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)) && min(d / real_of_num(2), l / real_of_num(2) * sin(t)) <= b) && b - a <= l / real_of_num(2) * (pi / real_of_num(N)) && real_of_num(0) <= a && a <= d / real_of_num(2) && b <= d / real_of_num(2)"), fn(x432 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s433 = @tactics.mp_tac(x432)
    fn(x434 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s433(x434)
    }
  }), t500), @tactics.all_tac])
  let t431 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : (Num) -> Real, ∃ M : (Num) -> Real, ∀ k : Num, k < (N : Num) → (∀ t : Real, real_of_num(k) * (pi / real_of_num(N)) <= t && t <= real_of_num(k + 1) * (pi / real_of_num(N)) → m(k) <= min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)) && min(d / real_of_num(2), l / real_of_num(2) * sin(t)) <= M(k)) && M(k) - m(k) <= l / real_of_num(2) * (pi / real_of_num(N)) && real_of_num(0) <= m(k) && m(k) <= d / real_of_num(2) && M(k) <= d / real_of_num(2)"), @tactics.strip_assume_tac)
  let t429 = @simp.asm_rewrite_tac(@list.List([]))
  let t428 = @tactics.match_mp_tac(@expectation.random_variable_sin())
  let t427 = @tactics.match_mp_tac(@expectation.random_variable_cmul())
  let t426 = @simp.asm_rewrite_tac(@list.List([]))
  let t430 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.rv_level_le_rv()), t426), t427), t428), t429), @tactics.all_tac])
  let t425 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) <= (l : Real) / real_of_num(2) * sin((Theta : (A) -> Real)(x))}, prob_events(p))"), fn(x422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s423 = @tactics.assume_tac(x422)
    fn(x424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s423(x424)
    }
  })
  let t421 = @list.List([@meson.asm_meson_tac(@list.List([uniform_rv_imp_rv()])), @tactics.all_tac])
  let t420 = @tactics.subgoal_then(@term_syntax.parse_term("random_variable((p : Prob_space[A]), (Theta : (A) -> Real))"), fn(x417 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s418 = @tactics.assume_tac(x417)
    fn(x419 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s418(x419)
    }
  })
  let t416 = @list.List([@meson.asm_meson_tac(@list.List([uniform_rv_imp_rv()])), @tactics.all_tac])
  let t415 = @tactics.subgoal_then(@term_syntax.parse_term("random_variable((p : Prob_space[A]), (X : (A) -> Real))"), fn(x412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s413 = @tactics.assume_tac(x412)
    fn(x414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s413(x414)
    }
  })
  let t411 = @tactics.subgoal_then(@term_syntax.parse_term("!(pi == real_of_num(0))"), fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s409 = @tactics.assume_tac(x408)
    fn(x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s409(x410)
    }
  })
  let t407 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : Real) == real_of_num(0))"), fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s405 = @tactics.assume_tac(x404)
    fn(x406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s405(x406)
    }
  })
  let t403 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num((N : Num)) == real_of_num(0))"), fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s401 = @tactics.assume_tac(x400)
    fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s401(x402)
    }
  })
  let t398 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t399 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)")), t398), @int.arith_tac), @tactics.all_tac])
  let t397 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((N : Num))"), fn(x394 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s395 = @tactics.assume_tac(x394)
    fn(x396 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s395(x396)
    }
  })
  let t393 = @list.List([@simp.rewrite_tac(@list.List([@transcendentals.pi_pos()])), @tactics.all_tac])
  let t392 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pi"), fn(x389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s390 = @tactics.assume_tac(x389)
    fn(x391 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s390(x391)
    }
  })
  let t1447 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t392), t393), t397), t399), t403), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t407), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t411), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t415), t416), t420), t421), t425), t430), t431), t501), t505), t511), t515), t517), t521), t525), t529), t543), t547), t552), t556), t606), t610), t660), t664), t707), t708), t709), @tactics.conj_tac), t1446)
  buffon_general_core_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ l : Real, ∀ d : Real, real_of_num(0) < l && real_of_num(0) < d && uniform_rv(p, X, real_of_num(0), d / real_of_num(2)) && uniform_rv(p, Theta, real_of_num(0), pi) && indep_rv(p, X, Theta) → (∀ N : Num, 1 <= N → abs(prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= l / real_of_num(2) * sin(Theta(x))}) - real_of_num(2) / (d * pi) * real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => min(d / real_of_num(2), l / real_of_num(2) * sin(t)))) <= l * (pi / (d * real_of_num(N))))"), t1447))
}

///|
let buffon_general_core_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUFFON_GENERAL_CORE_BOUND")

///|
/// `BUFFON_GENERAL_CORE_BOUND`
pub fn buffon_general_core_bound() -> @kernel.Thm {
  buffon_general_core_bound_c.get()
}

///|
/// BUFFON_GENERAL_BRIDGE
fn step_25() -> Unit raise {
  let t1540 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t1539 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq()]))
  let t1537 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()]))
  let t1538 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(l : Real) * (pi / ((d : Real) * (e : Real))) < real_of_num((N : Num))")), t1537), @tactics.all_tac])
  let t1536 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) * pi / ((d : Real) * (e : Real)) < real_of_num((N : Num))"), fn(x1533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1534 = @tactics.mp_tac(x1533)
    fn(x1535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1534(x1535)
    }
  })
  let t1532 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq()]))
  let t1531 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()])), @tactics.all_tac])
  let t1530 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) * (pi / ((d : Real) * real_of_num((N : Num)))) == l * pi / (d * real_of_num(N))"), fn(x1527 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1528 = @tactics.subst1_tac(x1527)
    fn(x1529 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1528(x1529)
    }
  })
  let t1526 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_lt_mul()])), @tactics.all_tac])
  let t1525 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (d : Real) * (e : Real)"), fn(x1522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1523 = @tactics.assume_tac(x1522)
    fn(x1524 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1523(x1524)
    }
  })
  let t1520 = @simp.asm_rewrite_tac(@list.List([]))
  let t1517 = @term_syntax.parse_term("(N : Num)")
  let t1521 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x1519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1515 = @tactics.mp_tac(x1514)
      fn(x1516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1515(x1516)
      }
    })(((x1518 : @kernel.Thm) => @bool.spec(t1517, x1518))(x1519))
  }), t1520), @tactics.all_tac])
  let t1513 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) * (pi / ((d : Real) * real_of_num((N : Num))))"))
  let t1512 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t1511 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_lt_mul()])), @tactics.all_tac])
  let t1510 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (d : Real) * real_of_num((N : Num))"), fn(x1507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1508 = @tactics.assume_tac(x1507)
    fn(x1509 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1508(x1509)
    }
  })
  let t1505 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t1506 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (N : Num)")), t1505), @int.arith_tac), @tactics.all_tac])
  let t1504 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((N : Num))"), fn(x1501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1502 = @tactics.assume_tac(x1501)
    fn(x1503 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1502(x1503)
    }
  })
  let t1499 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le(), @real.real_lt_mul()]))
  let t1498 = @tactics.match_mp_tac(@real.real_le_inv())
  let t1497 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos()), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1496 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1495 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1494 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1493 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x < real_of_num(0) → false")))
  let t1492 = @tactics.undisch_tac(@term_syntax.parse_term("(l : Real) * (pi / ((d : Real) * (e : Real))) < real_of_num(0)"))
  let t1491 = @tactics.disch_then(fn(x1488 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1489 = @tactics.subst_all_tac(x1488)
    fn(x1490 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1489(x1490)
    }
  })
  let t1500 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (N : Num)) == !(N == 0)"))])), t1491), t1492), t1493), t1494), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1495), t1496), @tactics.conj_tac), t1497), t1498), t1499), @tactics.all_tac])
  let t1487 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (N : Num)"), fn(x1484 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1485 = @tactics.assume_tac(x1484)
    fn(x1486 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1485(x1486)
    }
  })
  let t1481 = @term_syntax.parse_term("(N : Num)")
  let t1483 = @tactics.disch_then((x1482 : @kernel.Thm) => @tactics.x_choose_tac(t1481, x1482))
  let t1480 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real) * (pi / ((d : Real) * (e : Real)))"), @real.real_arch_lt()))
  let t1479 = @simp.asm_rewrite_tac(@list.List([]))
  let t1474 = @term_syntax.parse_term("(d : Real)")
  let t1475 = @term_syntax.parse_term("(l : Real)")
  let t1476 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t1477 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t1478 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1477, t1476, t1475, t1474]), buffon_general_core_bound()))
  let t1473 = @list.List([@simp.asm_simp_tac(@list.List([@realarith.real_entire()])), @tactics.all_tac])
  let t1472 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : Real) * pi == real_of_num(0))"), fn(x1469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1470 = @tactics.assume_tac(x1469)
    fn(x1471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1470(x1471)
    }
  })
  let t1468 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos()), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1467 = @tactics.subgoal_then(@term_syntax.parse_term("!(pi == real_of_num(0))"), fn(x1464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1465 = @tactics.assume_tac(x1464)
    fn(x1466 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1465(x1466)
    }
  })
  let t1463 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : Real) == real_of_num(0))"), fn(x1460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1461 = @tactics.assume_tac(x1460)
    fn(x1462 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1461(x1462)
    }
  })
  let t1459 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_lt_mul()])), @tactics.all_tac])
  let t1458 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (d : Real) * pi"), fn(x1455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1456 = @tactics.assume_tac(x1455)
    fn(x1457 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1456(x1457)
    }
  })
  let t1454 = @list.List([@simp.rewrite_tac(@list.List([@transcendentals.pi_pos()])), @tactics.all_tac])
  let t1453 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pi"), fn(x1450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1451 = @tactics.assume_tac(x1450)
    fn(x1452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1451(x1452)
    }
  })
  let t1449 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1448 = @tactics.match_mp_tac(real_eq_epsilon())
  let t1541 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1448), t1449), @tactics.disch_tac), t1453), t1454), t1458), t1459), t1463), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1467), t1468), t1472), t1473), t1478), t1479), @tactics.disch_tac), t1480), t1483), t1487), t1500), t1504), t1506), t1510), t1511), t1512), t1513), @tactics.conj_tac), t1521), t1525), t1526), t1530), t1531), t1532), t1536), t1538), t1539), t1540)
  buffon_general_bridge_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ l : Real, ∀ d : Real, real_of_num(0) < l && real_of_num(0) < d && uniform_rv(p, X, real_of_num(0), d / real_of_num(2)) && uniform_rv(p, Theta, real_of_num(0), pi) && indep_rv(p, X, Theta) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= l / real_of_num(2) * sin(Theta(x))}) == real_of_num(2) / (d * pi) * real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => min(d / real_of_num(2), l / real_of_num(2) * sin(t)))"), t1541))
}

///|
let buffon_general_bridge_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUFFON_GENERAL_BRIDGE")

///|
/// `BUFFON_GENERAL_BRIDGE`
pub fn buffon_general_bridge() -> @kernel.Thm {
  buffon_general_bridge_c.get()
}

///|
/// BUFFON_GENERAL
fn step_26() -> Unit raise {
  let t1552 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t1551 = @tactics.disch_then(fn(x1548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1549 = @tactics.subst1_tac(x1548)
    fn(x1550 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1549(x1550)
    }
  })
  let t1547 = @simp.asm_rewrite_tac(@list.List([]))
  let t1542 = @term_syntax.parse_term("(d : Real)")
  let t1543 = @term_syntax.parse_term("(l : Real)")
  let t1544 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t1545 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t1546 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1545, t1544, t1543, t1542]), buffon_general_bridge()))
  let t1553 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1546), t1547), t1551), t1552)
  buffon_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ l : Real, ∀ d : Real, real_of_num(0) < l && real_of_num(0) < d && uniform_rv(p, X, real_of_num(0), d / real_of_num(2)) && uniform_rv(p, Theta, real_of_num(0), pi) && indep_rv(p, X, Theta) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= l / real_of_num(2) * sin(Theta(x))}) == real_of_num(2) / (pi * d) * real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => min(d / real_of_num(2), l / real_of_num(2) * sin(t)))"), t1553))
}

///|
let buffon_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUFFON_GENERAL")

///|
/// `BUFFON_GENERAL`
pub fn buffon_general() -> @kernel.Thm {
  buffon_general_c.get()
}

///|
/// MIN_SIN_INTEGRAL_SHORT
fn step_27() -> Unit raise {
  let t1580 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t1582 = @tactics.disch_then(fn(x1581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1578 = @tactics.subst1_tac(x1577)
      fn(x1579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1578(x1579)
      }
    })(t1580(x1581))
  })
  let t1576 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real) / real_of_num(2)"), has_real_integral_cmul_sin_0_pi()))
  let t1574 = @simp.asm_simp_tac(@list.List([]))
  let t1575 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integral_eq()), t1574), @tactics.all_tac])
  let t1573 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))) == real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => l / real_of_num(2) * sin(t))"), fn(x1570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1571 = @tactics.subst1_tac(x1570)
    fn(x1572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1571(x1572)
    }
  })
  let t1566 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), @transcendentals.sin_bounds())), @calc_rat.real_arith_tac)])
  let t1567 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), @tactics.conj_tac), t1566), @calc_rat.asm_real_arith_tac])
  let t1565 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) / real_of_num(2) * real_of_num(1)"))
  let t1568 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1565), @tactics.conj_tac), t1567), @calc_rat.asm_real_arith_tac])
  let t1564 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) / real_of_num(2) * sin((t : Real)) <= (d : Real) / real_of_num(2)"), fn(x1561 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1562 = @tactics.mp_tac(x1561)
    fn(x1563 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1562(x1563)
    }
  })
  let t1560 = @simp.asm_rewrite_tac(@list.List([]))
  let t1559 = @simp.rewrite_tac(@list.List([@realax.real_min()]))
  let t1558 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t1569 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)")), t1558), @tactics.strip_tac), t1559), @class.cond_cases_tac), t1560), t1564), t1568), @tactics.all_tac])
  let t1557 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Real, IN(t, real_interval([(real_of_num(0), pi)])) → min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)) == l / real_of_num(2) * sin(t)"), fn(x1554 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1555 = @tactics.assume_tac(x1554)
    fn(x1556 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1555(x1556)
    }
  })
  let t1583 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1557), t1569), t1573), t1575), t1576), t1582), @calc_rat.asm_real_arith_tac)
  min_sin_integral_short_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ d : Real, real_of_num(0) < l && real_of_num(0) < d && l <= d → real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => min(d / real_of_num(2), l / real_of_num(2) * sin(t))) == l"), t1583))
}

///|
let min_sin_integral_short_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MIN_SIN_INTEGRAL_SHORT")

///|
/// `MIN_SIN_INTEGRAL_SHORT`
pub fn min_sin_integral_short() -> @kernel.Thm {
  min_sin_integral_short_c.get()
}

///|
/// BUFFON_SHORT
fn step_28() -> Unit raise {
  let t1603 = @tactics.conv_tac(@calc_rat.real_field)
  let t1602 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos()), @calc_rat.real_arith_tac)])), @tactics.all_tac])
  let t1601 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && !(pi == real_of_num(0))"), @tactics.strip_assume_tac)
  let t1600 = @tactics.disch_then(fn(x1597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1598 = @tactics.subst1_tac(x1597)
    fn(x1599 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1598(x1599)
    }
  })
  let t1596 = @simp.asm_rewrite_tac(@list.List([]))
  let t1594 = @term_syntax.parse_term("(d : Real)")
  let t1595 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Real)"), t1594]), min_sin_integral_short()))
  let t1593 = @tactics.disch_then(fn(x1590 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1591 = @tactics.subst1_tac(x1590)
    fn(x1592 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1591(x1592)
    }
  })
  let t1589 = @simp.asm_rewrite_tac(@list.List([]))
  let t1584 = @term_syntax.parse_term("(d : Real)")
  let t1585 = @term_syntax.parse_term("(l : Real)")
  let t1586 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t1587 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t1588 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1587, t1586, t1585, t1584]), buffon_general()))
  let t1604 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1588), t1589), t1593), t1595), t1596), t1600), t1601), t1602), t1603)
  buffon_short_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ l : Real, ∀ d : Real, real_of_num(0) < l && l <= d && real_of_num(0) < d && uniform_rv(p, X, real_of_num(0), d / real_of_num(2)) && uniform_rv(p, Theta, real_of_num(0), pi) && indep_rv(p, X, Theta) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= l / real_of_num(2) * sin(Theta(x))}) == real_of_num(2) * l / (pi * d)"), t1604))
}

///|
let buffon_short_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUFFON_SHORT")

///|
/// `BUFFON_SHORT`
pub fn buffon_short() -> @kernel.Thm {
  buffon_short_c.get()
}

///|
/// SIN_PI_SUB
fn step_29() -> Unit raise {
  let t1605 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@transcendentals.sin_sub(), @transcendentals.sin_pi(), @transcendentals.cos_pi()]))), @calc_rat.real_arith_tac)
  sin_pi_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(pi - x) == sin(x)"), t1605))
}

///|
let sin_pi_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_PI_SUB")

///|
/// `SIN_PI_SUB`
pub fn sin_pi_sub() -> @kernel.Thm {
  sin_pi_sub_c.get()
}

///|
/// COS_PI_SUB
fn step_30() -> Unit raise {
  let t1606 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@transcendentals.cos_sub(), @transcendentals.cos_pi(), @transcendentals.sin_pi()]))), @calc_rat.real_arith_tac)
  cos_pi_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(pi - x) == -cos(x)"), t1606))
}

///|
let cos_pi_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COS_PI_SUB")

///|
/// `COS_PI_SUB`
pub fn cos_pi_sub() -> @kernel.Thm {
  cos_pi_sub_c.get()
}

///|
/// HAS_REAL_INTEGRAL_SIN
fn step_31() -> Unit raise {
  let t1622 = @simp.rewrite_tac(@list.List([@calc_int.real_neg_neg()]))
  let t1619 = @drule.match_mp(@realanalysis.has_real_derivative_neg())
  let t1621 = @tactics.disch_then(fn(x1620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1616 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1617 = @tactics.mp_tac(x1616)
      fn(x1618 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1617(x1618)
      }
    })(t1619(x1620))
  })
  let t1615 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @realanalysis.has_real_derivative_cos()))
  let t1614 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t1613 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1612 = @simp.asm_rewrite_tac(@list.List([]))
  let t1611 = @tactics.match_mp_tac(@realanalysis.real_fundamental_theorem_of_calculus())
  let t1610 = @tactics.subgoal_then(@term_syntax.parse_term("cos((a : Real)) - cos((b : Real)) == -cos(b) - -cos(a)"), fn(x1607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1608 = @tactics.subst1_tac(x1607)
    fn(x1609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1608(x1609)
    }
  })
  let t1623 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1610), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1611), t1612), t1613), t1614), t1615), t1621), t1622)
  has_real_integral_sin_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a <= b → has_real_integral(sin, cos(a) - cos(b), real_interval([(a, b)]))"), t1623))
}

///|
let has_real_integral_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_REAL_INTEGRAL_SIN")

///|
/// `HAS_REAL_INTEGRAL_SIN`
pub fn has_real_integral_sin() -> @kernel.Thm {
  has_real_integral_sin_c.get()
}

///|
/// HAS_REAL_INTEGRAL_CMUL_SIN
fn step_32() -> Unit raise {
  let t1636 = @simp.rewrite_tac(@list.List([]))
  let t1633 = @drule.match_mp(@realanalysis.has_real_integral_lmul())
  let t1630 = @term_syntax.parse_term("(c : Real)")
  let t1635 = @tactics.disch_then(fn(x1634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1627 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1628 = @tactics.mp_tac(x1627)
        fn(x1629 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1628(x1629)
        }
      })(((x1631 : @kernel.Thm) => @bool.spec(t1630, x1631))(x1632))
    })(t1633(x1634))
  })
  let t1626 = @simp.asm_rewrite_tac(@list.List([]))
  let t1624 = @term_syntax.parse_term("(b : Real)")
  let t1625 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t1624]), has_real_integral_sin()))
  let t1637 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1625), t1626), t1635), t1636)
  has_real_integral_cmul_sin_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ a : Real, ∀ b : Real, a <= b → has_real_integral((t : Real) => c * sin(t), c * (cos(a) - cos(b)), real_interval([(a, b)]))"), t1637))
}

///|
let has_real_integral_cmul_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_REAL_INTEGRAL_CMUL_SIN")

///|
/// `HAS_REAL_INTEGRAL_CMUL_SIN`
pub fn has_real_integral_cmul_sin() -> @kernel.Thm {
  has_real_integral_cmul_sin_c.get()
}

///|
/// MIN_SIN_INTEGRAL_LONG
fn step_33() -> Unit raise {
  let t1941 = @tactics.conv_tac(@calc_rat.real_field)
  let t1940 = @tactics.undisch_tac(@term_syntax.parse_term("!((l : Real) == real_of_num(0))"))
  let t1939 = @simp.asm_rewrite_tac(@list.List([]))
  let t1937 = @simp.asm_simp_tac(@list.List([@real.pow_2_sqrt(), @realarith.real_lt_imp_le()]))
  let t1936 = @simp.asm_simp_tac(@list.List([@real.sqrt_div(), @real.real_pow_le(), @realarith.real_lt_imp_le()]))
  let t1934 = @tactics.conv_tac(@calc_rat.real_field)
  let t1935 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((l : Real) == real_of_num(0))")), t1934), @tactics.all_tac])
  let t1938 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - pow((d : Real) / (l : Real), 2) == (pow(l, 2) - pow(d, 2)) / pow(l, 2)"), fn(x1931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1932 = @tactics.subst1_tac(x1931)
    fn(x1933 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1932(x1933)
    }
  }), t1935), t1936), t1937), @tactics.all_tac])
  let t1930 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt(real_of_num(1) - pow((d : Real) / (l : Real), 2)) == sqrt(pow(l, 2) - pow(d, 2)) / l"), fn(x1927 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1928 = @tactics.assume_tac(x1927)
    fn(x1929 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1928(x1929)
    }
  })
  let t1926 = @simp.asm_rewrite_tac(@list.List([]))
  let t1924 = @simp.asm_rewrite_tac(@list.List([]))
  let t1923 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(d : Real) / (l : Real)"), @transcendentals.asn_plus_acs()))
  let t1925 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("alpha"), t1923), t1924), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1922 = @tactics.subgoal_then(@term_syntax.parse_term("pi - real_of_num(2) * (alpha : Real) == real_of_num(2) * acs((d : Real) / (l : Real))"), fn(x1919 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1920 = @tactics.assume_tac(x1919)
    fn(x1921 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1920(x1921)
    }
  })
  let t1918 = @simp.asm_rewrite_tac(@list.List([]))
  let t1914 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t1916 = @tactics.disch_then(fn(x1915 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1911 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1912 = @tactics.subst1_tac(x1911)
      fn(x1913 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1912(x1913)
      }
    })(t1914(x1915))
  })
  let t1910 = @simp.rewrite_tac(@list.List([cos_pi_sub(), @transcendentals.cos_pi()]))
  let t1909 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("pi - (alpha : Real) <= pi")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1907 = @term_syntax.parse_term("pi")
  let t1908 = @term_syntax.parse_term("pi - (alpha : Real)")
  let t1917 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Real) / real_of_num(2)"), t1908, t1907]), has_real_integral_cmul_sin())), @tactics.ants_tac), t1909), t1910), t1916), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1906 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(pi - (alpha : Real), pi)]), (t : Real) => (l : Real) / real_of_num(2) * sin(t)) == l / real_of_num(2) * (real_of_num(1) - cos(alpha))"), fn(x1903 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1904 = @tactics.assume_tac(x1903)
    fn(x1905 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1904(x1905)
    }
  })
  let t1899 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t1901 = @tactics.disch_then(fn(x1900 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1897 = @tactics.subst1_tac(x1896)
      fn(x1898 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1897(x1898)
      }
    })(t1899(x1900))
  })
  let t1895 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi - alpha")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1893 = @term_syntax.parse_term("(d : Real) / real_of_num(2)")
  let t1894 = @term_syntax.parse_term("pi - (alpha : Real)")
  let t1902 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(alpha : Real)"), t1894, t1893]), @realanalysis.has_real_integral_const())), @tactics.ants_tac), t1895), t1901), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1892 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([((alpha : Real), pi - alpha)]), (t : Real) => (d : Real) / real_of_num(2)) == d / real_of_num(2) * (pi - real_of_num(2) * alpha)"), fn(x1889 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1890 = @tactics.assume_tac(x1889)
    fn(x1891 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1890(x1891)
    }
  })
  let t1887 = @simp.rewrite_tac(@list.List([]))
  let t1884 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t1886 = @tactics.disch_then(fn(x1885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1882 = @tactics.subst1_tac(x1881)
      fn(x1883 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1882(x1883)
      }
    })(t1884(x1885))
  })
  let t1880 = @simp.rewrite_tac(@list.List([@transcendentals.cos_0()]))
  let t1879 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1877 = @term_syntax.parse_term("(alpha : Real)")
  let t1878 = @term_syntax.parse_term("real_of_num(0)")
  let t1888 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Real) / real_of_num(2)"), t1878, t1877]), has_real_integral_cmul_sin())), @tactics.ants_tac), t1879), t1880), t1886), t1887), @tactics.all_tac])
  let t1876 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(real_of_num(0), (alpha : Real))]), (t : Real) => (l : Real) / real_of_num(2) * sin(t)) == l / real_of_num(2) * (real_of_num(1) - cos(alpha))"), fn(x1873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1874 = @tactics.assume_tac(x1873)
    fn(x1875 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1874(x1875)
    }
  })
  let t1870 = @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(d : Real) / real_of_num(2) <= (l : Real) / real_of_num(2) * sin((t : Real))")), @calc_rat.real_arith_tac)
  let t1868 = @tactics.first_assum(fn(x1865 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1866 = @tactics.accept_tac(x1865)
    fn(x1867 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1866(x1867)
    }
  })
  let t1869 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (l : Real)")), @calc_rat.real_arith_tac), t1868])
  let t1864 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1862 = @tactics.conv_tac(@calc_rat.real_field)
  let t1863 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((l : Real) == real_of_num(0))")), t1862), @tactics.all_tac])
  let t1861 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) / real_of_num(2) * ((d : Real) / l) == d / real_of_num(2)"), fn(x1860 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1858 = @tactics.subst1_tac(x1857)
      fn(x1859 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1858(x1859)
      }
    })(@equal.gsym(x1860))
  })
  let t1856 = @simp.asm_rewrite_tac(@list.List([]))
  let t1854 = @simp.rewrite_tac(@list.List([sin_pi_sub()]))
  let t1852 = @tactics.mp_tac(@transcendentals.pi_pos())
  let t1851 = @tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi / real_of_num(2)"))
  let t1850 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Real) <= pi"))
  let t1849 = @tactics.undisch_tac(@term_syntax.parse_term("pi - (alpha : Real) <= (t : Real)"))
  let t1853 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.sin_mono_le()), t1849), t1850), t1851), t1852), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1855 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sin(pi - (t : Real)) <= sin((alpha : Real))"), fn(x1846 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1847 = @tactics.mp_tac(x1846)
    fn(x1848 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1847(x1848)
    }
  }), t1853), t1854), @tactics.all_tac])
  let t1871 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sin((t : Real)) <= sin((alpha : Real))"), fn(x1843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1844 = @tactics.mp_tac(x1843)
    fn(x1845 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1844(x1845)
    }
  }), t1855), t1856), @tactics.disch_tac), t1861), t1863), t1864), @tactics.conj_tac), t1869), t1870])
  let t1842 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) / real_of_num(2) * sin((t : Real)) <= (d : Real) / real_of_num(2)"), fn(x1839 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1840 = @tactics.mp_tac(x1839)
    fn(x1841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1840(x1841)
    }
  })
  let t1838 = @simp.rewrite_tac(@list.List([]))
  let t1837 = @simp.rewrite_tac(@list.List([@realax.real_min()]))
  let t1836 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t1835 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1872 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integral_eq()), t1835), t1836), @tactics.strip_tac), t1837), @class.cond_cases_tac), t1838), t1842), t1871), @tactics.all_tac])
  let t1834 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(pi - (alpha : Real), pi)]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))) == real_integral(real_interval([(pi - alpha, pi)]), (t : Real) => l / real_of_num(2) * sin(t))"), fn(x1831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1832 = @tactics.assume_tac(x1831)
    fn(x1833 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1832(x1833)
    }
  })
  let t1828 = @tactics.first_assum(fn(x1825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1826 = @tactics.accept_tac(x1825)
    fn(x1827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1826(x1827)
    }
  })
  let t1829 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (l : Real)")), @calc_rat.real_arith_tac), t1828])
  let t1824 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1822 = @tactics.conv_tac(@calc_rat.real_field)
  let t1823 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((l : Real) == real_of_num(0))")), t1822), @tactics.all_tac])
  let t1821 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Real) / real_of_num(2) == (l : Real) / real_of_num(2) * (d / l)"), fn(x1818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1819 = @tactics.subst1_tac(x1818)
    fn(x1820 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1819(x1820)
    }
  })
  let t1817 = @simp.asm_rewrite_tac(@list.List([]))
  let t1814 = @simp.asm_rewrite_tac(@list.List([]))
  let t1811 = @simp.rewrite_tac(@list.List([sin_pi_sub()]))
  let t1809 = @tactics.mp_tac(@transcendentals.pi_pos())
  let t1808 = @tactics.undisch_tac(@term_syntax.parse_term("pi / real_of_num(2) <= (t : Real)"))
  let t1807 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Real) <= pi - (alpha : Real)"))
  let t1806 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)"))
  let t1810 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.sin_mono_le()), t1806), t1807), t1808), t1809), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1812 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sin((alpha : Real)) <= sin(pi - (t : Real))"), fn(x1803 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1804 = @tactics.mp_tac(x1803)
    fn(x1805 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1804(x1805)
    }
  }), t1810), t1811), @calc_rat.real_arith_tac)
  let t1802 = @tactics.mp_tac(@transcendentals.pi_pos())
  let t1801 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Real) <= pi / real_of_num(2)"))
  let t1800 = @tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= (t : Real)"))
  let t1799 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)"))
  let t1813 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.sin_mono_le()), t1799), t1800), t1801), t1802), @calc_rat.real_arith_tac), t1812])
  let t1798 = @term_syntax.parse_term("pi / real_of_num(2)")
  let t1815 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : Real)"), t1798]), @realax.real_le_total()))), t1813), t1814])
  let t1816 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(t : Real) <= pi - (alpha : Real) → sin(alpha) <= sin(t)"), fn(x1795 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1796 = @tactics.mp_tac(x1795)
    fn(x1797 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1796(x1797)
    }
  }), t1815), @tactics.all_tac])
  let t1794 = @tactics.subgoal_then(@term_syntax.parse_term("sin((alpha : Real)) <= sin((t : Real))"), fn(x1791 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1792 = @tactics.mp_tac(x1791)
    fn(x1793 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1792(x1793)
    }
  })
  let t1790 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) → !p → (q : Bool)")))
  let t1789 = @tactics.undisch_tac(@term_syntax.parse_term("!((d : Real) / real_of_num(2) <= (l : Real) / real_of_num(2) * sin((t : Real)))"))
  let t1788 = @simp.rewrite_tac(@list.List([]))
  let t1787 = @simp.rewrite_tac(@list.List([@realax.real_min()]))
  let t1786 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t1785 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1830 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integral_eq()), t1785), t1786), @tactics.strip_tac), t1787), @class.cond_cases_tac), t1788), t1789), t1790), t1794), t1816), t1817), @tactics.disch_tac), t1821), t1823), t1824), @tactics.conj_tac), t1829), @tactics.all_tac])
  let t1784 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([((alpha : Real), pi - alpha)]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))) == real_integral(real_interval([(alpha, pi - alpha)]), (t : Real) => d / real_of_num(2))"), fn(x1781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1782 = @tactics.assume_tac(x1781)
    fn(x1783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1782(x1783)
    }
  })
  let t1778 = @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(d : Real) / real_of_num(2) <= (l : Real) / real_of_num(2) * sin((t : Real))")), @calc_rat.real_arith_tac)
  let t1776 = @tactics.first_assum(fn(x1773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1774 = @tactics.accept_tac(x1773)
    fn(x1775 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1774(x1775)
    }
  })
  let t1777 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (l : Real)")), @calc_rat.real_arith_tac), t1776])
  let t1772 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1770 = @tactics.conv_tac(@calc_rat.real_field)
  let t1771 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((l : Real) == real_of_num(0))")), t1770), @tactics.all_tac])
  let t1769 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) / real_of_num(2) * ((d : Real) / l) == d / real_of_num(2)"), fn(x1768 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1765 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1766 = @tactics.subst1_tac(x1765)
      fn(x1767 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1766(x1767)
      }
    })(@equal.gsym(x1768))
  })
  let t1764 = @simp.asm_rewrite_tac(@list.List([]))
  let t1762 = @tactics.mp_tac(@transcendentals.pi_pos())
  let t1761 = @tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi / real_of_num(2)"))
  let t1760 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Real) <= (alpha : Real)"))
  let t1759 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (t : Real)"))
  let t1763 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.sin_mono_le()), t1759), t1760), t1761), t1762), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1779 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sin((t : Real)) <= sin((alpha : Real))"), fn(x1756 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1757 = @tactics.mp_tac(x1756)
    fn(x1758 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1757(x1758)
    }
  }), t1763), t1764), @tactics.disch_tac), t1769), t1771), t1772), @tactics.conj_tac), t1777), t1778])
  let t1755 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) / real_of_num(2) * sin((t : Real)) <= (d : Real) / real_of_num(2)"), fn(x1752 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1753 = @tactics.mp_tac(x1752)
    fn(x1754 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1753(x1754)
    }
  })
  let t1751 = @simp.rewrite_tac(@list.List([]))
  let t1750 = @simp.rewrite_tac(@list.List([@realax.real_min()]))
  let t1749 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t1748 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1780 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integral_eq()), t1748), t1749), @tactics.strip_tac), t1750), @class.cond_cases_tac), t1751), t1755), t1779), @tactics.all_tac])
  let t1747 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(real_of_num(0), (alpha : Real))]), (t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))) == real_integral(real_interval([(real_of_num(0), alpha)]), (t : Real) => l / real_of_num(2) * sin(t))"), fn(x1744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1745 = @tactics.assume_tac(x1744)
    fn(x1746 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1745(x1746)
    }
  })
  let t1743 = @tactics.disch_then(fn(x1742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1739 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1740 = @tactics.assume_tac(x1739)
      fn(x1741 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1740(x1741)
      }
    })(@equal.sym(x1742))
  })
  let t1737 = @tactics.undisch_tac(@term_syntax.parse_term("pi - (alpha : Real) <= pi"))
  let t1736 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)"))
  let t1735 = @simp.asm_rewrite_tac(@list.List([@misc.subset_real_interval()]))
  let t1733 = @term_syntax.parse_term("pi")
  let t1734 = @tactics.map_every(fn(x1730 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1731 = @tactics.exists_tac(x1730)
    fn(x1732 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1731(x1732)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(0)"), t1733]))
  let t1729 = @tactics.match_mp_tac(@realanalysis.real_integrable_subinterval())
  let t1728 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("pi - (alpha : Real) <= pi")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi - alpha")), @calc_rat.real_arith_tac), @tactics.all_tac])), @tactics.conj_tac), t1728), t1729), t1734), t1735), t1736), t1737), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1724 = @term_syntax.parse_term("pi - (alpha : Real)")
  let t1725 = @term_syntax.parse_term("pi")
  let t1726 = @term_syntax.parse_term("(alpha : Real)")
  let t1727 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))"), t1726, t1725, t1724]), @realanalysis.real_integral_combine()))
  let t1723 = @tactics.disch_then(fn(x1722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1720 = @tactics.assume_tac(x1719)
      fn(x1721 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1720(x1721)
      }
    })(@equal.sym(x1722))
  })
  let t1717 = @simp.asm_rewrite_tac(@list.List([]))
  let t1716 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1718 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)")), @calc_rat.real_arith_tac), @tactics.all_tac])), @tactics.conj_tac), t1716), t1717), @tactics.all_tac])
  let t1712 = @term_syntax.parse_term("(alpha : Real)")
  let t1713 = @term_syntax.parse_term("pi")
  let t1714 = @term_syntax.parse_term("real_of_num(0)")
  let t1715 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t))"), t1714, t1713, t1712]), @realanalysis.real_integral_combine()))
  let t1710 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_sin()]))
  let t1709 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t1708 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_const()])), @tactics.all_tac])
  let t1707 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_min())
  let t1711 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_integrable_continuous()), t1707), @tactics.conj_tac), t1708), t1709), t1710), @tactics.all_tac])
  let t1706 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((t : Real) => min((d : Real) / real_of_num(2), (l : Real) / real_of_num(2) * sin(t)), real_interval([(real_of_num(0), pi)]))"), fn(x1703 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1704 = @tactics.assume_tac(x1703)
    fn(x1705 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1704(x1705)
    }
  })
  let t1702 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1701 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= pi - (alpha : Real)"), fn(x1698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1699 = @tactics.assume_tac(x1698)
    fn(x1700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1699(x1700)
    }
  })
  let t1696 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < pi"))
  let t1697 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi / real_of_num(2)")), t1696), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1695 = @tactics.subgoal_then(@term_syntax.parse_term("(alpha : Real) <= pi - alpha"), fn(x1692 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1693 = @tactics.assume_tac(x1692)
    fn(x1694 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1693(x1694)
    }
  })
  let t1691 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1690 = @tactics.subgoal_then(@term_syntax.parse_term("pi - (alpha : Real) <= pi"), fn(x1687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1688 = @tactics.assume_tac(x1687)
    fn(x1689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1688(x1689)
    }
  })
  let t1685 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < pi"))
  let t1686 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) <= pi / real_of_num(2)")), t1685), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1684 = @tactics.subgoal_then(@term_syntax.parse_term("(alpha : Real) <= pi"), fn(x1681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1682 = @tactics.assume_tac(x1681)
    fn(x1683 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1682(x1683)
    }
  })
  let t1677 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (d : Real) / (l : Real)"))
  let t1678 = @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@transcendentals.sin_0()])), t1677), @calc_rat.real_arith_tac)
  let t1676 = @tactics.mp_tac(@transcendentals.pi_pos())
  let t1675 = @tactics.undisch_tac(@term_syntax.parse_term("-(pi / real_of_num(2)) <= (alpha : Real)"))
  let t1674 = @tactics.undisch_tac(@term_syntax.parse_term("(alpha : Real) < real_of_num(0)"))
  let t1679 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.sin_mono_le()), t1674), t1675), t1676), @calc_rat.real_arith_tac), t1678])
  let t1673 = @tactics.subgoal_then(@term_syntax.parse_term("sin((alpha : Real)) <= sin(real_of_num(0))"), fn(x1670 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1671 = @tactics.mp_tac(x1670)
    fn(x1672 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1671(x1672)
    }
  })
  let t1680 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_not_lt())])), @tactics.disch_tac), t1673), t1679), @tactics.all_tac])
  let t1669 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (alpha : Real)"), fn(x1666 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1667 = @tactics.assume_tac(x1666)
    fn(x1668 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1667(x1668)
    }
  })
  let t1664 = @simp.asm_simp_tac(@list.List([@transcendentals.asn_bounds()]))
  let t1665 = @list.List([@tactics.then_tac(@simp.expand_tac("alpha"), t1664), @tactics.all_tac])
  let t1663 = @tactics.subgoal_then(@term_syntax.parse_term("-(pi / real_of_num(2)) <= (alpha : Real) && alpha <= pi / real_of_num(2)"), @tactics.strip_assume_tac)
  let t1661 = @simp.asm_simp_tac(@list.List([@transcendentals.cos_asn()]))
  let t1662 = @list.List([@tactics.then_tac(@simp.expand_tac("alpha"), t1661), @tactics.all_tac])
  let t1660 = @tactics.subgoal_then(@term_syntax.parse_term("cos((alpha : Real)) == sqrt(real_of_num(1) - pow((d : Real) / (l : Real), 2))"), fn(x1657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1658 = @tactics.assume_tac(x1657)
    fn(x1659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1658(x1659)
    }
  })
  let t1655 = @simp.asm_simp_tac(@list.List([@transcendentals.sin_asn()]))
  let t1656 = @list.List([@tactics.then_tac(@simp.expand_tac("alpha"), t1655), @tactics.all_tac])
  let t1654 = @tactics.subgoal_then(@term_syntax.parse_term("sin((alpha : Real)) == (d : Real) / (l : Real)"), fn(x1651 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1652 = @tactics.assume_tac(x1651)
    fn(x1653 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1652(x1653)
    }
  })
  let t1650 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num(1) <= (d : Real) / (l : Real) && d / l <= real_of_num(1)"), @tactics.strip_assume_tac)
  let t1649 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_lt_div(), @real.real_le_ldiv_eq()])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1648 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (d : Real) / (l : Real) && d / l <= real_of_num(1)"), @tactics.strip_assume_tac)
  let t1647 = @simp.abbrev_tac(@term_syntax.parse_term("(alpha : Real) == asn((d : Real) / (l : Real))"))
  let t1646 = @tactics.subgoal_then(@term_syntax.parse_term("!((l : Real) == real_of_num(0))"), fn(x1643 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1644 = @tactics.assume_tac(x1643)
    fn(x1645 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1644(x1645)
    }
  })
  let t1642 = @list.List([@simp.rewrite_tac(@list.List([@transcendentals.pi_pos()])), @tactics.all_tac])
  let t1641 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pi"), fn(x1638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1639 = @tactics.assume_tac(x1638)
    fn(x1640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1639(x1640)
    }
  })
  let t1942 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1641), t1642), t1646), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1647), t1648), t1649), t1650), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1654), t1656), t1660), t1662), t1663), t1665), t1669), t1680), t1684), t1686), t1690), t1691), t1695), t1697), t1701), t1702), t1706), t1711), t1715), @tactics.ants_tac), t1718), t1723), t1727), @tactics.ants_tac), t1738), t1743), t1747), t1780), t1784), t1830), t1834), t1872), t1876), t1888), t1892), t1902), t1906), t1917), t1918), t1922), t1925), t1926), t1930), t1938), t1939), t1940), t1941)
  min_sin_integral_long_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ d : Real, real_of_num(0) < l && real_of_num(0) < d && d <= l → real_integral(real_interval([(real_of_num(0), pi)]), (t : Real) => min(d / real_of_num(2), l / real_of_num(2) * sin(t))) == l - sqrt(pow(l, 2) - pow(d, 2)) + d * acs(d / l)"), t1942))
}

///|
let min_sin_integral_long_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MIN_SIN_INTEGRAL_LONG")

///|
/// `MIN_SIN_INTEGRAL_LONG`
pub fn min_sin_integral_long() -> @kernel.Thm {
  min_sin_integral_long_c.get()
}

///|
/// BUFFON_LONG
fn step_34() -> Unit raise {
  let t1960 = @simp.rewrite_tac(@list.List([]))
  let t1959 = @tactics.disch_then(fn(x1956 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1957 = @tactics.subst1_tac(x1956)
    fn(x1958 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1957(x1958)
    }
  })
  let t1955 = @simp.asm_rewrite_tac(@list.List([]))
  let t1953 = @term_syntax.parse_term("(d : Real)")
  let t1954 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Real)"), t1953]), min_sin_integral_long()))
  let t1952 = @tactics.disch_then(fn(x1949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1950 = @tactics.subst1_tac(x1949)
    fn(x1951 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1950(x1951)
    }
  })
  let t1948 = @simp.asm_rewrite_tac(@list.List([]))
  let t1943 = @term_syntax.parse_term("(d : Real)")
  let t1944 = @term_syntax.parse_term("(l : Real)")
  let t1945 = @term_syntax.parse_term("(Theta : (A) -> Real)")
  let t1946 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t1947 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1946, t1945, t1944, t1943]), buffon_general()))
  let t1961 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1947), t1948), t1952), t1954), t1955), t1959), t1960)
  buffon_long_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ Theta : (A) -> Real, ∀ l : Real, ∀ d : Real, real_of_num(0) < l && real_of_num(0) < d && d <= l && uniform_rv(p, X, real_of_num(0), d / real_of_num(2)) && uniform_rv(p, Theta, real_of_num(0), pi) && indep_rv(p, X, Theta) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) <= l / real_of_num(2) * sin(Theta(x))}) == real_of_num(2) / (pi * d) * (l - sqrt(pow(l, 2) - pow(d, 2)) + d * acs(d / l))"), t1961))
}

///|
let buffon_long_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUFFON_LONG")

///|
/// `BUFFON_LONG`
pub fn buffon_long() -> @kernel.Thm {
  buffon_long_c.get()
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
}
