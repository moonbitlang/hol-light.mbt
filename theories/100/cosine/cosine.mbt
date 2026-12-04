// Translated from upstream 100/cosine.ml; edit this file directly.

///|
/// 100/cosine.ml:7
fn step_1() -> Unit raise {
  @vectors.prioritize_vector(())
}

///|
/// vangle
fn step_2() -> Unit raise {
  vangle_c.set(@pair.new_definition(@term_syntax.parse_term("(vangle : (Cart[Real, _], Cart[Real, _]) -> Real)((x : Cart[Real, _]), (y : Cart[Real, _])) == (if x == vec(0) || y == vec(0) { pi / real_of_num(2) } else { acs(dot(x, y) / (norm(x) * norm(y))) })")))
}

///|
let vangle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("vangle")

///|
/// `vangle`
pub fn vangle() -> @kernel.Thm {
  vangle_c.get()
}

///|
/// angle
fn step_3() -> Unit raise {
  angle_c.set(@pair.new_definition(@term_syntax.parse_term("(angle : ((Cart[Real, _], Cart[Real, _], Cart[Real, _])) -> Real)(((a : Cart[Real, _]), (b : Cart[Real, _]), (c : Cart[Real, _]))) == vangle(vector_sub(a, b), vector_sub(c, b))")))
}

///|
let angle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("angle")

///|
/// `angle`
pub fn angle() -> @kernel.Thm {
  angle_c.get()
}

///|
/// VANGLE
fn step_4() -> Unit raise {
  let t11 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t12 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t11]), @vectors.norm_cauchy_schwarz_abs()))
  let t10 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_le_ldiv_eq(), @vectors.norm_pos_lt(), @real.real_lt_mul()]))
  let t9 = @tactics.match_mp_tac(@equal.gsym(@transcendentals.cos_acs()))
  let t8 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_eq_ldiv_eq()), @real.real_lt_mul(), @vectors.norm_pos_lt()]))
  let t6 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == c * (a * b)")
  let t7 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t6)]))
  let t5 = @simp.asm_rewrite_tac(@list.List([@vectors.dot_rzero(), @vectors.norm_0(), @calc_int.real_mul_lzero(), @calc_int.real_mul_rzero()]))
  let t4 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, N]) == vec(0)"))
  let t3 = @simp.asm_rewrite_tac(@list.List([@vectors.dot_lzero(), @vectors.norm_0(), @calc_int.real_mul_lzero()]))
  let t2 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == vec(0)"))
  let t1 = @simp.rewrite_tac(@list.List([vangle()]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), t2), t3), t4), t5), t7), t8), t9), t10), t12), @calc_rat.real_arith_tac)
  vangle_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], dot(x, y) == norm(x) * (norm(y) * cos(vangle(x, y)))"), t13))
}

///|
let vangle_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VANGLE")

///|
/// `VANGLE`
pub fn vangle_v1() -> @kernel.Thm {
  vangle_v1_c.get()
}

///|
/// VANGLE_RANGE
fn step_5() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([@vectors.norm_cauchy_schwarz_abs()]))
  let t19 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → -real_of_num(1) * a <= x && x <= real_of_num(1) * a")))
  let t18 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_le_ldiv_eq(), @real.real_lt_mul(), @vectors.norm_pos_lt()]))
  let t17 = @tactics.match_mp_tac(@transcendentals.acs_bounds())
  let t16 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t15 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos()), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t14 = @simp.rewrite_tac(@list.List([vangle()]))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t14), @class.cond_cases_tac), t15), t16), t17), t18), t19), t20)
  vangle_range_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], real_of_num(0) <= vangle(x, y) && vangle(x, y) <= pi"), t21))
}

///|
let vangle_range_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VANGLE_RANGE")

///|
/// `VANGLE_RANGE`
pub fn vangle_range() -> @kernel.Thm {
  vangle_range_c.get()
}

///|
/// ORTHOGONAL_VANGLE
fn step_6() -> Unit raise {
  let t53 = @simp.asm_rewrite_tac(@list.List([@vectors.norm_eq_0()]))
  let t52 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realarith.real_entire(), @real.real_inv_eq_0()]))
  let t51 = @simp.asm_simp_tac(@list.List([@transcendentals.cos_acs(), @transcendentals.cos_pi2()]))
  let t47 = @term_syntax.parse_term("cos")
  let t50 = @tactics.disch_then(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s45 = @tactics.mp_tac(x44)
      fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s45(x46)
      }
    })(((x48 : @kernel.Thm) => @equal.ap_term(t47, x48))(x49))
  })
  let t42 = @equal.gsym(@real.real_le_ldiv_eq())
  let t43 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), t42, @real.real_lt_mul(), @vectors.norm_pos_lt()]))
  let t41 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_mul_lneg())]))
  let t40 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_bounds_le())]))
  let t39 = @simp.gen_rewrite_tac(fn(x38 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x32 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s33 = @equal.land_conv(x32)
      fn(x34 : @kernel.Term) -> @kernel.Thm raise {
        s33(x34)
      }
    })((fn(x35 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s36 = @equal.rand_conv(x35)
      fn(x37 : @kernel.Term) -> @kernel.Thm raise {
        s36(x37)
      }
    })(x38))
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t31 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t54 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t31]), @vectors.norm_cauchy_schwarz_abs())), t39), t40), t41), t43), @tactics.strip_tac), t50), t51), t52), t53)
  let t30 = @tactics.mp_tac(@transcendentals.pi_pos())
  let t29 = @tactics.match_mp_tac(@transcendentals.acs_cos())
  let t27 = @equal.gsym(@transcendentals.cos_pi2())
  let t28 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div()), t27]))
  let t55 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@realax.real_div(), @calc_int.real_mul_lzero()])), @tactics.disch_tac), t28), t29), t30), @calc_rat.real_arith_tac), t54])
  let t26 = @simp.asm_rewrite_tac(@list.List([@vectors.dot_rzero()]))
  let t25 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Real, N]) == vec(0)"))
  let t24 = @simp.asm_rewrite_tac(@list.List([@vectors.dot_lzero()]))
  let t23 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Real, N]) == vec(0)"))
  let t22 = @simp.rewrite_tac(@list.List([@vectors.orthogonal(), vangle()]))
  let t56 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t22), t23), t24), t25), t26), @tactics.eq_tac), t55)
  orthogonal_vangle_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], orthogonal(x, y) == (vangle(x, y) == pi / real_of_num(2))"), t56))
}

///|
let orthogonal_vangle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ORTHOGONAL_VANGLE")

///|
/// `ORTHOGONAL_VANGLE`
pub fn orthogonal_vangle() -> @kernel.Thm {
  orthogonal_vangle_c.get()
}

///|
/// VANGLE_EQ_PI
fn step_7() -> Unit raise {
  let t63 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_rneg(), @calc_int.real_neg_neg(), @realarith.real_mul_rid()]))
  let t62 = @simp.rewrite_tac(@list.List([@vectors.norm_neg(), @vectors.dot_rneg(), @vectors.vector_mul_rneg()]))
  let t60 = @term_syntax.parse_term("-(y : Cart[Real, N])")
  let t61 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t60]), @vectors.norm_cauchy_schwarz_eq()))
  let t59 = @simp.asm_rewrite_tac(@list.List([@transcendentals.cos_pi()]))
  let t57 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t58 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t57]), vangle_v1()))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t58), t59), @tactics.strip_tac), t61), t62), t63), @vectors.vector_arith_tac)
  vangle_eq_pi_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], vangle(x, y) == pi → op_pct(norm(x), y) + op_pct(norm(y), x) == vec(0)"), t64))
}

///|
let vangle_eq_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VANGLE_EQ_PI")

///|
/// `VANGLE_EQ_PI`
pub fn vangle_eq_pi() -> @kernel.Thm {
  vangle_eq_pi_c.get()
}

///|
/// ANGLE_EQ_PI
fn step_8() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([@vectors.dist(), @vectors.norm_sub()]))
  let t79 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(B : Cart[Real, N]) - (A : Cart[Real, N]) + ((C : Cart[Real, N]) - B) == C - A"))]))
  let t78 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.norm_triangle_eq())]))
  let t77 = @simp.gen_rewrite_tac((x76 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x73 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s74 = @equal.land_conv(x73)
    fn(x75 : @kernel.Term) -> @kernel.Thm raise {
      s74(x75)
    }
  }, x76), @list.List([@vectors.norm_sub()]))
  let t72 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(vector_add((a : Cart[Real, _]), op_pct((x : Real), vector_sub((b : Cart[Real, _]), (c : Cart[Real, _])))) == vec(0)) == (a == op_pct(x, vector_sub(c, b)))"))]))
  let t69 = @drule.match_mp(vangle_eq_pi())
  let t71 = @tactics.disch_then(fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s67 = @tactics.mp_tac(x66)
      fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s67(x68)
      }
    })(t69(x70))
  })
  let t65 = @simp.rewrite_tac(@list.List([angle()]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t65), t71), t72), t77), t78), t79), t80)
  angle_eq_pi_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, N], ∀ B : Cart[Real, N], ∀ C : Cart[Real, N], angle((A, B, C)) == pi → distance((A, C)) == distance((A, B)) + distance((B, C))"), t81))
}

///|
let angle_eq_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ANGLE_EQ_PI")

///|
/// `ANGLE_EQ_PI`
pub fn angle_eq_pi() -> @kernel.Thm {
  angle_eq_pi_c.get()
}

///|
/// SIN_ANGLE_POS
fn step_9() -> Unit raise {
  let t82 = @simp.simp_tac(@list.List([@transcendentals.sin_pos_pi_le(), angle(), vangle_range()]))
  sin_angle_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, _], ∀ B : Cart[Real, _], ∀ C : Cart[Real, _], real_of_num(0) <= sin(angle((A, B, C)))"), t82))
}

///|
let sin_angle_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_ANGLE_POS")

///|
/// `SIN_ANGLE_POS`
pub fn sin_angle_pos() -> @kernel.Thm {
  sin_angle_pos_c.get()
}

///|
/// ANGLE
fn step_10() -> Unit raise {
  let t83 = @simp.rewrite_tac(@list.List([angle(), @vectors.dist(), @equal.gsym(vangle_v1())]))
  angle_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, _], ∀ B : Cart[Real, _], ∀ C : Cart[Real, _], dot(vector_sub(A, C), vector_sub(B, C)) == real_mul(distance((A, C)), real_mul(distance((B, C)), cos(angle((A, C, B)))))"), t83))
}

///|
let angle_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ANGLE")

///|
/// `ANGLE`
pub fn angle_v1() -> @kernel.Thm {
  angle_v1_c.get()
}

///|
/// ANGLE_REFL
fn step_11() -> Unit raise {
  let t84 = @simp.rewrite_tac(@list.List([angle(), vangle(), @vectors.vector_sub_refl()]))
  angle_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, _], ∀ B : Cart[Real, _], angle((A, A, B)) == pi / real_of_num(2) && angle((B, A, A)) == pi / real_of_num(2)"), t84))
}

///|
let angle_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ANGLE_REFL")

///|
/// `ANGLE_REFL`
pub fn angle_refl() -> @kernel.Thm {
  angle_refl_c.get()
}

///|
/// ANGLE_REFL_MID
fn step_12() -> Unit raise {
  let t85 = @equal.gsym(@realarith.real_pow_2())
  let t86 = @simp.simp_tac(@list.List([angle(), vangle(), @vectors.vector_sub_eq(), @equal.gsym(@vectors.norm_pow_2()), t85, @real.real_div_refl(), @transcendentals.acs_1(), @real.real_pow_eq_0(), @calc_num.arith(), @vectors.norm_eq_0()]))
  angle_refl_mid_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, _], ∀ B : Cart[Real, _], !(A == B) → angle((A, B, A)) == real_of_num(0)"), t86))
}

///|
let angle_refl_mid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ANGLE_REFL_MID")

///|
/// `ANGLE_REFL_MID`
pub fn angle_refl_mid() -> @kernel.Thm {
  angle_refl_mid_c.get()
}

///|
/// ANGLE_SYM
fn step_13() -> Unit raise {
  let t87 = @simp.rewrite_tac(@list.List([angle(), vangle(), @vectors.vector_sub_eq(), @theorems.disj_sym(), @realax.real_mul_sym(), @vectors.dot_sym()]))
  angle_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, _], ∀ B : Cart[Real, _], ∀ C : Cart[Real, _], angle((A, B, C)) == angle((C, B, A))"), t87))
}

///|
let angle_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ANGLE_SYM")

///|
/// `ANGLE_SYM`
pub fn angle_sym() -> @kernel.Thm {
  angle_sym_c.get()
}

///|
/// ANGLE_RANGE
fn step_14() -> Unit raise {
  let t88 = @simp.rewrite_tac(@list.List([angle(), vangle_range()]))
  angle_range_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, _], ∀ B : Cart[Real, _], ∀ C : Cart[Real, _], real_of_num(0) <= angle((A, B, C)) && angle((A, B, C)) <= pi"), t88))
}

///|
let angle_range_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ANGLE_RANGE")

///|
/// `ANGLE_RANGE`
pub fn angle_range() -> @kernel.Thm {
  angle_range_c.get()
}

///|
/// LAW_OF_COSINES
fn step_15() -> Unit raise {
  let t89 = @equal.gsym(vangle_v1())
  let t90 = @simp.rewrite_tac(@list.List([angle(), @simp.once_rewrite_rule(@list.List([@vectors.norm_sub()]))(@vectors.dist()), t89, @vectors.norm_pow_2()]))
  let t91 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t90), @vectors.vector_arith_tac)
  law_of_cosines_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, N], ∀ B : Cart[Real, N], ∀ C : Cart[Real, N], pow(distance((B, C)), 2) == pow(distance((A, B)), 2) + (pow(distance((A, C)), 2) - real_of_num(2) * (distance((A, B)) * (distance((A, C)) * cos(angle((B, A, C))))))"), t91))
}

///|
let law_of_cosines_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAW_OF_COSINES")

///|
/// `LAW_OF_COSINES`
pub fn law_of_cosines() -> @kernel.Thm {
  law_of_cosines_c.get()
}

///|
/// LAW_OF_SINES
fn step_16() -> Unit raise {
  let t123 = @tactics.conv_tac(@calc_rat.real_ring)
  let t122 = @simp.rewrite_tac(@list.List([@vectors.dot_lsub(), @vectors.dot_rsub(), @vectors.dot_sym()]))
  let t121 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @vectors.dist(), @vectors.norm_pow_2()]))
  let t119 = @equal.gsym(angle_v1())
  let t120 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_mul()), t119]))
  let t118 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((a : Real) * ((real_of_num(1) - (x : Real)) * (b : Real)) == (c : Real) * ((real_of_num(1) - (y : Real)) * (d : Real))) == (a * b - a * (b * x) == c * d - c * (d * y))"))]))
  let t117 = @simp.gen_rewrite_tac(fn(x116 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s107 = @equal.rand_conv(x106)
        fn(x108 : @kernel.Term) -> @kernel.Thm raise {
          s107(x108)
        }
      })((fn(x109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s110 = @equal.land_conv(x109)
        fn(x111 : @kernel.Term) -> @kernel.Thm raise {
          s110(x111)
        }
      })(x112))
    })((fn(x113 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s114 = @equal.once_depth_conv(x113)
      fn(x115 : @kernel.Term) -> @kernel.Thm raise {
        s114(x115)
      }
    })(x116))
  }, @list.List([@vectors.dist_sym()]))
  let t105 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.dist())]))
  let t104 = @simp.once_rewrite_tac(@list.List([@vectors.dist_sym()]))
  let t101 = @drule.match_mp(@calc_rat.real_ring(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) → pow(a, 2) * (x : Real) == pow(a, 2) * (y : Real) → x == y")))
  let t103 = @tactics.first_x_assum(fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t101(x102))
  })
  let t100 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@vectors.norm_eq_0())])))
  let t99 = @tactics.rule_assum_tac(@simp.once_rewrite_rule(@list.List([@equal.gsym(@vectors.vector_sub_eq())])))
  let t98 = @simp.asm_rewrite_tac(@list.List([angle_refl(), @transcendentals.cos_pi2()]))
  let t97 = @class.asm_cases_tac(@term_syntax.parse_term("(A : Cart[Real, N]) == (B : Cart[Real, N])"))
  let t95 = @bool.spec_all(@transcendentals.sin_circle())
  let t96 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + (y : Real) == real_of_num(1) → x == real_of_num(1) - y")))(t95)]))
  let t94 = @simp.simp_tac(@list.List([sin_angle_pos(), @vectors.dist_pos_le(), @realax.real_le_mul(), @calc_num.arith()]))
  let t93 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t92 = @tactics.match_mp_tac(@real.real_pow_eq())
  let t124 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t92), t93), t94), t96), t97), t98), t99), t100), t103), t104), t105), t117), t118), t120), t121), t122), t123)
  law_of_sines_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, N], ∀ B : Cart[Real, N], ∀ C : Cart[Real, N], sin(angle((A, B, C))) * distance((B, C)) == sin(angle((B, A, C))) * distance((A, C))"), t124))
}

///|
let law_of_sines_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LAW_OF_SINES")

///|
/// `LAW_OF_SINES`
pub fn law_of_sines() -> @kernel.Thm {
  law_of_sines_c.get()
}

///|
/// TRIANGLE_ANGLE_SUM_LEMMA
fn step_17() -> Unit raise {
  let t152 = @tactics.conv_tac(@calc_rat.real_ring)
  let t151 = @simp.rewrite_tac(@list.List([@transcendentals.cos_add(), @transcendentals.sin_add(), angle_sym()]))
  let t148 = @term_syntax.parse_term("angle(((B : Cart[Real, N]), (C : Cart[Real, N]), (A : Cart[Real, N])))")
  let t149 = @term_syntax.parse_term("angle(((A : Cart[Real, N]), (B : Cart[Real, N]), (C : Cart[Real, N])))")
  let t150 = @tactics.map_every(fn(x146 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x146
    @tactics.mp_tac(@bool.spec(t, @transcendentals.sin_circle()))
  }, @list.List([@term_syntax.parse_term("angle(((B : Cart[Real, N]), (A : Cart[Real, N]), (C : Cart[Real, N])))"), t149, t148]))
  let t145 = @simp.rewrite_tac(@list.List([@transcendentals.cos_add(), @transcendentals.sin_add(), @vectors.dist(), @vectors.norm_sub()]))
  let t142 = @term_syntax.parse_term("(A : Cart[Real, N])")
  let t143 = @term_syntax.parse_term("(C : Cart[Real, N])")
  let t144 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(B : Cart[Real, N])"), t143, t142]), law_of_sines()))
  let t139 = @term_syntax.parse_term("(C : Cart[Real, N])")
  let t140 = @term_syntax.parse_term("(A : Cart[Real, N])")
  let t141 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(B : Cart[Real, N])"), t140, t139]), law_of_sines()))
  let t136 = @term_syntax.parse_term("(C : Cart[Real, N])")
  let t137 = @term_syntax.parse_term("(B : Cart[Real, N])")
  let t138 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(A : Cart[Real, N])"), t137, t136]), law_of_sines()))
  let t133 = @term_syntax.parse_term("(A : Cart[Real, N])")
  let t134 = @term_syntax.parse_term("(B : Cart[Real, N])")
  let t135 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(C : Cart[Real, N])"), t134, t133]), law_of_cosines()))
  let t130 = @term_syntax.parse_term("(C : Cart[Real, N])")
  let t131 = @term_syntax.parse_term("(A : Cart[Real, N])")
  let t132 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(B : Cart[Real, N])"), t131, t130]), law_of_cosines()))
  let t127 = @term_syntax.parse_term("(C : Cart[Real, N])")
  let t128 = @term_syntax.parse_term("(B : Cart[Real, N])")
  let t129 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(A : Cart[Real, N])"), t128, t127]), law_of_cosines()))
  let t126 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.norm_eq_0())]))
  let t125 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.vector_sub_eq())]))
  let t153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t125), t126), t129), t132), t135), t138), t141), t144), t145), t150), t151), t152)
  triangle_angle_sum_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, N], ∀ B : Cart[Real, N], ∀ C : Cart[Real, N], !(A == B) && !(A == C) && !(B == C) → cos(angle((B, A, C)) + (angle((A, B, C)) + angle((B, C, A)))) == -real_of_num(1)"), t153))
}

///|
let triangle_angle_sum_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TRIANGLE_ANGLE_SUM_LEMMA")

///|
/// `TRIANGLE_ANGLE_SUM_LEMMA`
pub fn triangle_angle_sum_lemma() -> @kernel.Thm {
  triangle_angle_sum_lemma_c.get()
}

///|
/// COS_MINUS1_LEMMA
fn step_18() -> Unit raise {
  let t194 = @simp.simp_tac(@list.List([@transcendentals.cos_0(), @calc_int.real_mul_lzero(), @transcendentals.cos_npi()]))
  let t193 = @tactics.repeat_tac(@tactics.pop_assum(fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s191 = @tactics.mp_tac(x190)
    fn(x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s191(x192)
    }
  }))
  let t189 = @tactics.disch_then(fn(x186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s187 = @tactics.subst_all_tac(x186)
    fn(x188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s187(x188)
    }
  })
  let t185 = @simp.asm_rewrite_tac(@list.List([]))
  let t184 = @tactics.rule_assum_tac(@simp.simp_rule(@list.List([@real.real_lt_rmul_eq(), @transcendentals.pi_pos(), @real.real_of_num_lt()])))
  let t183 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) < 3 && !(n == 0) && !(n == 2) → n == 1")))
  let t182 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t181 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(n : Real) == real_of_num(1) → n * (p : Real) == p")))
  let t179 = @meson.asm_meson_tac(@list.List([@floor.integer_pos(), @realarith.real_lt_le()]))
  let t178 = @simp.simp_tac(@list.List([@transcendentals.pi_pos(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (p : Real) → !(p < real_of_num(0)) && !(p == real_of_num(0))"))]))
  let t176 = @simp.gen_rewrite_rule(fn(x175 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x175
  }, @list.List([@real.real_mul_pos_le()]))
  let t180 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s173 = @tactics.mp_tac(x172)
      fn(x174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s173(x174)
      }
    })(t176(x177))
  }), t178), t179), @tactics.all_tac])
  let t170 = @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s168 = @tactics.subst_all_tac(x167)
    fn(x169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s168(x169)
    }
  })
  let t171 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, (nn : Real) == real_of_num(n)"), t170)
  let t165 = @tactics.conv_tac(@calc_rat.real_ring)
  let t164 = @simp.asm_rewrite_tac(@list.List([]))
  let t166 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @transcendentals.sin_circle())), t164), t165), @tactics.all_tac])
  let t163 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.sin_eq_0())]))
  let t160 = @tactics.conjuncts_then2(fn(x154 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s155 = @tactics.assume_tac(x154)
    fn(x156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s155(x156)
    }
  }, fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s158 = @tactics.subst_all_tac(x157)
    fn(x159 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s158(x159)
    }
  })
  let t161 = @tactics.x_choose_then(@term_syntax.parse_term("(nn : Real)"))(t160)
  let t162 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Real, integer(n) && (x : Real) == n * pi"), t161)
  let t195 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t162), t163), t166), t171), t180), t181), t182), t183), t184), t185), @tactics.conj_tac), t189), t193), t194), @calc_rat.real_arith_tac)
  cos_minus1_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x) == -real_of_num(1) && real_of_num(0) <= x && x < real_of_num(3) * pi → x == pi"), t195))
}

///|
let cos_minus1_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COS_MINUS1_LEMMA")

///|
/// `COS_MINUS1_LEMMA`
pub fn cos_minus1_lemma() -> @kernel.Thm {
  cos_minus1_lemma_c.get()
}

///|
/// TRIANGLE_ANGLE_SUM
fn step_19() -> Unit raise {
  let t216 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.norm_eq_0()), @vectors.dist(), @vectors.norm_sub()]))
  let t213 = @simp.gen_rewrite_rule(fn(x210 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s211 = @equal.rand_conv(x210)
    fn(x212 : @kernel.Term) -> @kernel.Thm raise {
      s211(x212)
    }
  }, @list.List([@equal.gsym(@vectors.vector_sub_eq())]))
  let t215 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x207 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s208 = @tactics.mp_tac(x207)
      fn(x209 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s208(x209)
      }
    })(t213(x214))
  }))
  let t204 = @drule.match_mp(angle_eq_pi())
  let t206 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x201 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s202 = @tactics.mp_tac(x201)
      fn(x203 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s202(x203)
      }
    })(t204(x205))
  }))
  let t200 = @tactics.repeat_tac(@tactics.strip_tac)
  let t199 = @simp.asm_simp_tac(@list.List([angle_range()]))
  let t198 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (p : Real) && real_of_num(0) <= (y : Real) && y <= p && real_of_num(0) <= (z : Real) && z <= p && !(x == p && y == p && z == p) → x + (y + z) < real_of_num(3) * p")))
  let t197 = @simp.asm_simp_tac(@list.List([triangle_angle_sum_lemma(), @realarith.real_le_add(), angle_range()]))
  let t196 = @tactics.match_mp_tac(cos_minus1_lemma())
  let t217 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t196), t197), t198), t199), t200), t206), t215), t216), @calc_rat.real_arith_tac)
  triangle_angle_sum_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, N], ∀ B : Cart[Real, N], ∀ C : Cart[Real, N], !(A == B) && !(A == C) && !(B == C) → angle((B, A, C)) + (angle((A, B, C)) + angle((B, C, A))) == pi"), t217))
}

///|
let triangle_angle_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TRIANGLE_ANGLE_SUM")

///|
/// `TRIANGLE_ANGLE_SUM`
pub fn triangle_angle_sum() -> @kernel.Thm {
  triangle_angle_sum_c.get()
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
}
