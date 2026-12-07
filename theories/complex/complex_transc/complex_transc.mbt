// Translated from upstream Complex/complex_transc.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Complex/complex_transc")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Complex/complex_transc.ml:9
fn step_1() -> Unit {
  @printer.unparse_as_infix("exp")
}

///|
/// Complex/complex_transc.ml:10
fn step_2() -> Unit {
  @preterm.remove_interface("exp")
}

///|
/// csqrt
fn step_3() -> Unit raise {
  thm_store.set("csqrt", @pair.new_definition(@term_syntax.parse_term("(csqrt : (Complex) -> Complex)((z : Complex)) == (if Im(z) == real_of_num(0) { if real_of_num(0) <= Re(z) { complex((sqrt(Re(z)), real_of_num(0))) } else { complex((real_of_num(0), sqrt(-Re(z)))) } } else { complex((sqrt((complex_norm(z) + Re(z)) / real_of_num(2)), Im(z) / abs(Im(z)) * sqrt((complex_norm(z) - Re(z)) / real_of_num(2)))) })")))
}

///|
/// COMPLEX_NORM_GE_RE_IM
fn step_4() -> Unit raise {
  let t3 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_ADDR"), @real.thm("REAL_LE_ADDL"), @realarith.thm("REAL_POW_2"), @analysis.thm("REAL_LE_SQUARE")]))
  let t2 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t1 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("complex_norm")]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("POW_2_SQRT_ABS"))]))), t1), @tactics.conj_tac), t2), t3)
  thm_store.set("COMPLEX_NORM_GE_RE_IM", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, abs(Re(z)) <= complex_norm(z) && abs(Im(z)) <= complex_norm(z)"), t4))
}

///|
/// CSQRT
fn step_5() -> Unit raise {
  let t34 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @real.thm("REAL_ABS_ZERO"), @analysis.thm("REAL_MUL_RID")]))
  let t33 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @equal.gsym(@realax.thm("real_div"))]))
  let t32 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t30 = @term_syntax.parse_term("real_of_num(2) * ((i : Real) * (a' : Real) * ((a : Real) * (h : Real))) == i * (real_of_num(2) * h * (a * a'))")
  let t31 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t30)]))
  let t29 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t28 = @simp.rewrite_tac(@list.List([@real.thm("POW_2_SQRT_ABS")]))
  let t27 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_SUB"), @equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t26 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @realarith.thm("REAL_LE_ADD"), @simp.rewrite_rule(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))(@analysis.thm("REAL_LE_SQUARE"))]))
  let t25 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("complex_norm"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t24 = @simp.rewrite_tac(@list.List([@real.thm("REAL_DIFFSQ")]))
  let t22 = @term_syntax.parse_term("(a : Real) * (b : Real) * ((a' : Real) * b) == a * a' * (b * b)")
  let t23 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t22)]))
  let t21 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t19 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_MUL_RID")]))
  let t18 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t16 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) + (r : Real) - (m - r) == r * real_of_num(2)"))]))
  let t15 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID"), @equal.gsym(@analysis.thm("REAL_SUB_RDISTRIB"))]))
  let t20 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW2_ABS"), @real.thm("REAL_POW_EQ_0"), @real.thm("REAL_DIV_REFL")])), t15), t16), t17), t18), t19), @tactics.all_tac])
  let t14 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_EQ"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM")]))
  let t13 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @analysis.thm("REAL_POS"), @equal.gsym(@real.thm("SQRT_MUL")), @real.thm("SQRT_POW_2")]))
  let t12 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Complex)"), thm_store.get("COMPLEX_NORM_GE_RE_IM"))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t11 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= complex_norm((z : Complex)) + Re(z) && real_of_num(0) <= complex_norm(z) - Re(z)"), @tactics.strip_assume_tac)
  let t10 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t9 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) * s - (i : Real) * (s' : Real) * (i * s') == s * s - i * i * (s' * s') && s * (i * s') + i * s' * s == real_of_num(2) * (i * (s * s'))"))]))
  let t8 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("complex_mul"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM")]))
  let t6 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → real_of_num(0) <= -x"))]))
  let t5 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_NEG_EQ"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t7 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@complexnumbers.thm("CX_DEF"), @complexnumbers.thm("complex_mul"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM"), @analysis.thm("REAL_MUL_RZERO"), @analysis.thm("REAL_MUL_LZERO"), @analysis.thm("REAL_SUB_LZERO"), @analysis.thm("REAL_SUB_RZERO"), @realax.thm("REAL_ADD_LID"), @complexnumbers.thm("COMPLEX_EQ")]))), t5), t6), @tactics.all_tac])
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_POW_2"), thm_store.get("csqrt")]))), @class.cond_cases_tac), t7), t8), t9), t10), t11), t12), t13), t14), @tactics.conj_tac), t20), t21), t23), t24), t25), t26), t27), t28), t29), t31), t32), t33), t34)
  thm_store.set("CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_pow(csqrt(z), 2) == z"), t35))
}

///|
/// cexp
fn step_6() -> Unit raise {
  thm_store.set("cexp", @pair.new_definition(@term_syntax.parse_term("(cexp : (Complex) -> Complex)((z : Complex)) == complex_mul(Cx(exp(Re(z))), complex((cos(Im(z)), sin(Im(z)))))")))
}

///|
/// CX_CEXP
fn step_7() -> Unit raise {
  let t36 = @equal.gsym(@complexnumbers.thm("CX_MUL"))
  let t37 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexnumbers.thm("CX_DEF")), t36, @analysis.thm("REAL_MUL_RID")]))
  let t38 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cexp"), @complexnumbers.thm("CX_DEF"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM"), @transc.thm("SIN_0"), @transc.thm("COS_0")])), t37)
  thm_store.set("CX_CEXP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(exp(x)) == cexp(Cx(x))"), t38))
}

///|
/// CEXP_0
fn step_8() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_CEXP")), @transc.thm("REAL_EXP_0")]))
  thm_store.set("CEXP_0", @tactics.prove(@term_syntax.parse_term("cexp(Cx(real_of_num(0))) == Cx(real_of_num(1))"), t39))
}

///|
/// CEXP_ADD
fn step_9() -> Unit raise {
  let t41 = @tactics.conv_tac(@calc_rat.real_ring)
  let t40 = @simp.rewrite_tac(@list.List([@transc.thm("REAL_EXP_ADD"), @transc.thm("SIN_ADD"), @transc.thm("COS_ADD")]))
  let t42 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_EQ"), thm_store.get("cexp"), @complexnumbers.thm("complex_mul"), @complexnumbers.thm("complex_add"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM"), @complexnumbers.thm("CX_DEF")])), t40), t41)
  thm_store.set("CEXP_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, cexp(complex_add(w, z)) == complex_mul(cexp(w), cexp(z))"), t42))
}

///|
/// CEXP_MUL
fn step_10() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_MUL_AC")]))
  let t45 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CEXP_ADD"), @complexnumbers.thm("COMPLEX_MUL_LID")]))
  let t44 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @complexnumbers.thm("COMPLEX_ADD_RDISTRIB"), @complexnumbers.thm("CX_ADD")]))
  let t43 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_MUL_LZERO"), thm_store.get("CEXP_0")]))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@complexnumbers.thm("complex_pow")]))), t43), t44), t45), t46)
  thm_store.set("CEXP_MUL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Complex, cexp(complex_mul(Cx(real_of_num(n)), z)) == complex_pow(cexp(z), n)"), t47))
}

///|
/// CEXP_NONZERO
fn step_11() -> Unit raise {
  let t50 = @tactics.conv_tac(@calc_rat.real_ring)
  let t49 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Im((z : Complex))"), @transc.thm("SIN_CIRCLE")))
  let t48 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("CX_DEF"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM"), @complexnumbers.thm("COMPLEX_EQ")]))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("cexp"), @complexnumbers.thm("COMPLEX_ENTIRE"), @complexnumbers.thm("CX_INJ"), @transc.thm("REAL_EXP_NZ")]))), t48), t49), t50)
  thm_store.set("CEXP_NONZERO", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, !(cexp(z) == Cx(real_of_num(0)))"), t51))
}

///|
/// CEXP_NEG_LMUL
fn step_12() -> Unit raise {
  let t52 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_ADD")), @complexnumbers.thm("COMPLEX_ADD_LINV"), thm_store.get("CEXP_0")]))
  thm_store.set("CEXP_NEG_LMUL", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_mul(cexp(complex_neg(z)), cexp(z)) == Cx(real_of_num(1))"), t52))
}

///|
/// CEXP_NEG_RMUL
fn step_13() -> Unit raise {
  let t53 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_ADD")), @complexnumbers.thm("COMPLEX_ADD_RINV"), thm_store.get("CEXP_0")]))
  thm_store.set("CEXP_NEG_RMUL", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_mul(cexp(z), cexp(complex_neg(z))) == Cx(real_of_num(1))"), t53))
}

///|
/// CEXP_NEG
fn step_14() -> Unit raise {
  let t54 = @meson.meson_tac(@list.List([thm_store.get("CEXP_NEG_LMUL"), @complexnumbers.thm("COMPLEX_MUL_LINV_UNIQ")]))
  thm_store.set("CEXP_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, cexp(complex_neg(z)) == complex_inv(cexp(z))"), t54))
}

///|
/// CEXP_SUB
fn step_15() -> Unit raise {
  let t55 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("complex_sub"), @complexnumbers.thm("complex_div"), thm_store.get("CEXP_NEG"), thm_store.get("CEXP_ADD")]))
  thm_store.set("CEXP_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, cexp(complex_sub(w, z)) == complex_div(cexp(w), cexp(z))"), t55))
}

///|
/// ccos
fn step_16() -> Unit raise {
  thm_store.set("ccos", @pair.new_definition(@term_syntax.parse_term("(ccos : (Complex) -> Complex)((z : Complex)) == complex_div(complex_add(cexp(complex_mul(ii, z)), cexp(complex_mul(complex_neg(ii), z))), Cx(real_of_num(2)))")))
}

///|
/// csin
fn step_17() -> Unit raise {
  thm_store.set("csin", @pair.new_definition(@term_syntax.parse_term("(csin : (Complex) -> Complex)((z : Complex)) == complex_div(complex_sub(cexp(complex_mul(ii, z)), cexp(complex_mul(complex_neg(ii), z))), complex_mul(Cx(real_of_num(2)), ii))")))
}

///|
/// CX_CSIN, CX_CCOS
fn step_18() -> Unit raise {
  let t60 = @tactics.conv_tac(@calc_rat.real_ring)
  let t59 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_MUL_RZERO")]))
  let t58 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t57 = @equal.gsym(@realax.thm("real_sub"))
  let t61 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos"), thm_store.get("cexp"), @complexnumbers.thm("CX_DEF"), @complexnumbers.thm("ii"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM"), @complexnumbers.thm("complex_mul"), @complexnumbers.thm("complex_add"), @analysis.thm("REAL_MUL_RZERO"), @analysis.thm("REAL_MUL_LZERO"), @analysis.thm("REAL_SUB_RZERO"), @realax.thm("REAL_MUL_LID"), @complexnumbers.thm("complex_neg"), @transc.thm("REAL_EXP_0"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_MUL_LNEG"), @analysis.thm("REAL_NEG_0"), @calc_int.thm("REAL_ADD_RID"), @complexnumbers.thm("complex_sub"), @transc.thm("SIN_NEG"), @transc.thm("COS_NEG"), @equal.gsym(@real.thm("REAL_MUL_2")), t57, @complexnumbers.thm("complex_div"), @analysis.thm("REAL_SUB_REFL"), @complexnumbers.thm("complex_inv"), @analysis.thm("REAL_SUB_RNEG")])), @tactics.conj_tac), @tactics.gen_tac), t58), t59), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t60)
  let t62 = (@term_syntax.parse_term("(∀ x : Real, Cx(sin(x)) == csin(Cx(x))) && (∀ x : Real, Cx(cos(x)) == ccos(Cx(x)))"), t61)
  let (cx_csin, cx_ccos) = @bool.conj_pair((fn(x56 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x56.0, x56.1)
  })(t62))
  thm_store.set("CX_CSIN", cx_csin)
  thm_store.set("CX_CCOS", cx_ccos)
}

///|
/// CSIN_0
fn step_19() -> Unit raise {
  let t63 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_CSIN")), @transc.thm("SIN_0")]))
  thm_store.set("CSIN_0", @tactics.prove(@term_syntax.parse_term("csin(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t63))
}

///|
/// CCOS_0
fn step_20() -> Unit raise {
  let t64 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_CCOS")), @transc.thm("COS_0")]))
  thm_store.set("CCOS_0", @tactics.prove(@term_syntax.parse_term("ccos(Cx(real_of_num(0))) == Cx(real_of_num(1))"), t64))
}

///|
/// CSIN_CIRCLE
fn step_21() -> Unit raise {
  let t68 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t67 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_MUL_LNEG")]))
  let t66 = @tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2"))
  let t65 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("complex_mul(ii, (z : Complex))"), thm_store.get("CEXP_NEG_LMUL")))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos")]))), t65), t66), t67), t68)
  thm_store.set("CSIN_CIRCLE", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_add(complex_pow(csin(z), 2), complex_pow(ccos(z), 2)) == Cx(real_of_num(1))"), t69))
}

///|
/// CSIN_ADD
fn step_22() -> Unit raise {
  let t72 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t71 = @tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2"))
  let t70 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos"), @complexnumbers.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("CEXP_ADD")]))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t70), t71), t72)
  thm_store.set("CSIN_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, csin(complex_add(w, z)) == complex_add(complex_mul(csin(w), ccos(z)), complex_mul(ccos(w), csin(z)))"), t73))
}

///|
/// CCOS_ADD
fn step_23() -> Unit raise {
  let t76 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t75 = @tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2"))
  let t74 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos"), @complexnumbers.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("CEXP_ADD")]))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t74), t75), t76)
  thm_store.set("CCOS_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, ccos(complex_add(w, z)) == complex_sub(complex_mul(ccos(w), ccos(z)), complex_mul(csin(w), csin(z)))"), t77))
}

///|
/// CSIN_NEG
fn step_24() -> Unit raise {
  let t79 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t78 = @tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2"))
  let t80 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), @complexnumbers.thm("COMPLEX_MUL_LNEG"), @complexnumbers.thm("COMPLEX_MUL_RNEG"), @complexnumbers.thm("COMPLEX_NEG_NEG")])), @tactics.gen_tac), t78), t79)
  thm_store.set("CSIN_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, csin(complex_neg(z)) == complex_neg(csin(z))"), t80))
}

///|
/// CCOS_NEG
fn step_25() -> Unit raise {
  let t82 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t81 = @tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2"))
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), @complexnumbers.thm("COMPLEX_MUL_LNEG"), @complexnumbers.thm("COMPLEX_MUL_RNEG"), @complexnumbers.thm("COMPLEX_NEG_NEG")])), @tactics.gen_tac), t81), t82)
  thm_store.set("CCOS_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, ccos(complex_neg(z)) == ccos(z)"), t83))
}

///|
/// CSIN_DOUBLE
fn step_26() -> Unit raise {
  let t84 = @tactics.conv_tac(@complexnumbers.complex_ring)
  let t85 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.complex_ring(@term_syntax.parse_term("complex_mul(Cx(real_of_num(2)), (x : Complex)) == complex_add(x, x)")), thm_store.get("CSIN_ADD")])), t84)
  thm_store.set("CSIN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, csin(complex_mul(Cx(real_of_num(2)), z)) == complex_mul(Cx(real_of_num(2)), complex_mul(csin(z), ccos(z)))"), t85))
}

///|
/// CCOS_DOUBLE
fn step_27() -> Unit raise {
  let t86 = @tactics.conv_tac(@complexnumbers.complex_ring)
  let t87 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.complex_ring(@term_syntax.parse_term("complex_mul(Cx(real_of_num(2)), (x : Complex)) == complex_add(x, x)")), thm_store.get("CCOS_ADD")])), t86)
  thm_store.set("CCOS_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, ccos(complex_mul(Cx(real_of_num(2)), z)) == complex_sub(complex_pow(ccos(z), 2), complex_pow(csin(z), 2))"), t87))
}

///|
/// CEXP_EULER
fn step_28() -> Unit raise {
  let t89 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t88 = @tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2"))
  let t90 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("csin")])), t88), t89)
  thm_store.set("CEXP_EULER", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, cexp(complex_mul(ii, z)) == complex_add(ccos(z), complex_mul(ii, csin(z)))"), t90))
}

///|
/// DEMOIVRE
fn step_29() -> Unit raise {
  let t92 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_MUL_AC")]))
  let t91 = @equal.gsym(thm_store.get("CEXP_MUL"))
  let t93 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_EULER")), t91])), t92)
  thm_store.set("DEMOIVRE", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, ∀ n : Num, complex_pow(complex_add(ccos(z), complex_mul(ii, csin(z))), n) == complex_add(ccos(complex_mul(Cx(real_of_num(n)), z)), complex_mul(ii, csin(complex_mul(Cx(real_of_num(n)), z))))"), t93))
}

///|
/// EXISTS_COMPLEX
fn step_30() -> Unit raise {
  let t94 = @meson.meson_tac(@list.List([@complexnumbers.thm("RE"), @complexnumbers.thm("IM"), @complexnumbers.thm("COMPLEX")]))
  thm_store.set("EXISTS_COMPLEX", @tactics.prove(@term_syntax.parse_term("∀ P : (Real, Real) -> Bool, (∃ z : Complex, P(Re(z), Im(z))) == (∃ x : Real, ∃ y : Real, P(x, y))"), t94))
}

///|
/// COMPLEX_UNIMODULAR_POLAR
fn step_31() -> Unit raise {
  let t115 = @simp.asm_rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_EQ"), @complexnumbers.thm("RE"), @complexnumbers.thm("IM")]))
  let t114 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real)"))
  let t111 = @drule.match_mp(@transc.thm("CIRCLE_SINCOS"))
  let t109 = @term_syntax.parse_term("(t : Real)")
  let t113 = @tactics.disch_then(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x110 : @kernel.Thm) => @tactics.x_choose_tac(t109, x110))(t111(x112))
  })
  let t108 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @realax.thm("REAL_MUL_LID")]))
  let t107 = @simp.simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @simp.rewrite_rule(@list.List([@realarith.thm("REAL_POW_2")]))(@real.thm("SQRT_POW_2")), @analysis.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_LE_ADD")]))
  let t106 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("complex_norm")]))
  let t103 = @term_syntax.parse_term("real_pow")
  let t100 = @term_syntax.parse_term("2")
  let t116 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s96 = @tactics.mp_tac(x95)
        fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s96(x97)
        }
      })((fn(x101 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x98 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) {
          fn(x99 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x98, x99)
          }
        })(x101)(t100)
      })(x102))
    })(((x104 : @kernel.Thm) => @equal.ap_term(t103, x104))(x105))
  })), t106), t107), t108), t113), t114), t115)
  thm_store.set("COMPLEX_UNIMODULAR_POLAR", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_norm(z) == real_of_num(1) → (∃ x : Real, z == complex((cos(x), sin(x))))"), t116))
}

///|
/// SIN_INTEGER_2PI
fn step_32() -> Unit raise {
  let t121 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_MUL_LZERO"), @analysis.thm("REAL_MUL_RZERO"), @analysis.thm("REAL_NEG_0")]))
  let t120 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pi * real_of_num((n : Num)) == real_of_num(n) * pi")), @transc.thm("SIN_NPI")]))
  let t119 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @transc.thm("SIN_DOUBLE")]))
  let t118 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @transc.thm("SIN_NEG")]))
  let t117 = @tactics.repeat_tac(@tactics.strip_tac)
  let t122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("integer"), @calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) == real_of_num((n : Num))) == (x == real_of_num(n) || x == -real_of_num(n))"))])), t117), t118), t119), t120), t121)
  thm_store.set("SIN_INTEGER_2PI", @tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → sin(real_of_num(2) * pi * n) == real_of_num(0)"), t122))
}

///|
/// COS_INTEGER_2PI
fn step_33() -> Unit raise {
  let t131 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE"), @analysis.thm("REAL_SUB_RZERO")]))
  let t130 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t129 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW")), @realarith.thm("REAL_POW_2")]))
  let t128 = @simp.once_rewrite_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t127 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW")]))
  let t126 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pi * real_of_num((n : Num)) == real_of_num(n) * pi")), @transc.thm("SIN_NPI"), @transc.thm("COS_NPI")]))
  let t125 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @transc.thm("COS_DOUBLE")]))
  let t124 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @transc.thm("COS_NEG")]))
  let t123 = @tactics.repeat_tac(@tactics.strip_tac)
  let t132 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("integer"), @calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) == real_of_num((n : Num))) == (x == real_of_num(n) || x == -real_of_num(n))"))])), t123), t124), t125), t126), t127), t128), t129), t130), t131)
  thm_store.set("COS_INTEGER_2PI", @tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → cos(real_of_num(2) * pi * n) == real_of_num(1)"), t132))
}

///|
/// SINCOS_PRINCIPAL_VALUE
fn step_34() -> Unit raise {
  let t136 = @tactics.conv_tac(@calc_rat.real_ring)
  let t135 = @simp.simp_tac(@list.List([@floor.thm("FLOOR_FRAC"), thm_store.get("SIN_INTEGER_2PI"), thm_store.get("COS_INTEGER_2PI")]))
  let t134 = @simp.simp_tac(@list.List([@real.thm("REAL_DIV_LMUL"), @realarith.thm("REAL_ENTIRE"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH"), @analysis.thm("REAL_LT_IMP_NZ"), @transc.thm("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (a - (b : Real) - (c : Real)) == b + c")), @transc.thm("SIN_ADD"), @transc.thm("COS_ADD")]))
  let t137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.thm("FRAC_FLOOR"), @analysis.thm("REAL_SUB_LDISTRIB")])), t134), t135), t136)
  let t133 = @calc_rat.real_arith(@term_syntax.parse_term("((p : Real) - (x : Real) <= p) == (real_of_num(2) * p * real_of_num(0) <= x)"))
  let t138 = @list.List([@simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) < p - (x : Real)) == (x < real_of_num(2) * p * real_of_num(1))")), t133, @analysis.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_LE_LMUL_EQ"), @real.thm("REAL_LT_MUL"), @transc.thm("PI_POS"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @floor.thm("FLOOR_FRAC")])), t137])
  let t139 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("pi - real_of_num(2) * pi * frac((pi - (x : Real)) / (real_of_num(2) * pi))"))), @tactics.conj_tac), t138)
  thm_store.set("SINCOS_PRINCIPAL_VALUE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∃ y : Real, (-pi < y && y <= pi) && sin(y) == sin(x) && cos(y) == cos(x)"), t139))
}

///|
/// clog
fn step_35() -> Unit raise {
  thm_store.set("clog", @pair.new_definition(@term_syntax.parse_term("(clog : (Complex) -> Complex)((z : Complex)) == select((w : Complex) => cexp(w) == z && -pi < Im(w) && Im(w) <= pi)")))
}

///|
/// CLOG_WORKS
fn step_36() -> Unit raise {
  let t157 = @meson.asm_meson_tac(@list.List([@complexnumbers.thm("CX_INJ"), @complexnumbers.thm("COMPLEX_DIV_LMUL"), @complexnumbers.thm("COMPLEX_NORM_ZERO")]))
  let t156 = @simp.asm_rewrite_tac(@list.List([]))
  let t155 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t154 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t153 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SINCOS_PRINCIPAL_VALUE")))
  let t152 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t150 = @simp.asm_simp_tac(@list.List([@complexnumbers.thm("COMPLEX_ABS_NORM"), @real.thm("REAL_DIV_REFL"), @complexnumbers.thm("COMPLEX_NORM_ZERO")]))
  let t151 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@complexnumbers.thm("COMPLEX_NORM_DIV"), @complexnumbers.thm("COMPLEX_NORM_CX")])), t150), @tactics.all_tac])
  let t149 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("complex_div((z : Complex), Cx(complex_norm(z)))"), thm_store.get("COMPLEX_UNIMODULAR_POLAR")))
  let t148 = @list.List([@meson.asm_meson_tac(@list.List([@transc.thm("REAL_EXP_LN"), @complexnumbers.thm("COMPLEX_NORM_NZ")])), @tactics.all_tac])
  let t147 = @tactics.subgoal_then(@term_syntax.parse_term("exp(ln(complex_norm((z : Complex)))) == complex_norm(z)"), fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s145 = @tactics.subst1_tac(x144)
    fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s145(x146)
    }
  })
  let t143 = @tactics.exists_tac(@term_syntax.parse_term("ln(complex_norm((z : Complex)))"))
  let t142 = @simp.rewrite_tac(@list.List([thm_store.get("cexp"), thm_store.get("EXISTS_COMPLEX")]))
  let t141 = @tactics.conv_tac(@class.select_conv)
  let t140 = @simp.rewrite_tac(@list.List([thm_store.get("clog")]))
  let t158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t140), t141), t142), t143), t147), t148), t149), @tactics.ants_tac), t151), t152), t153), t154), t155), @tactics.strip_tac), t156), t157)
  thm_store.set("CLOG_WORKS", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, !(z == Cx(real_of_num(0))) → cexp(clog(z)) == z && -pi < Im(clog(z)) && Im(clog(z)) <= pi"), t158))
}

///|
/// CEXP_CLOG
fn step_37() -> Unit raise {
  let t159 = @simp.simp_tac(@list.List([thm_store.get("CLOG_WORKS")]))
  thm_store.set("CEXP_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Complex, !(z == Cx(real_of_num(0))) → cexp(clog(z)) == z"), t159))
}

///|
/// unwinding
fn step_38() -> Unit raise {
  thm_store.set("unwinding", @pair.new_definition(@term_syntax.parse_term("(unwinding : (Complex) -> Complex)((z : Complex)) == complex_div(complex_sub(z, clog(cexp(z))), complex_mul(Cx(real_of_num(2) * pi), ii))")))
}

///|
/// COMPLEX_II_NZ
fn step_39() -> Unit raise {
  let t160 = @tactics.conv_tac(@complexnumbers.complex_ring)
  let t161 = @tactics.then_tac(@tactics.mp_tac(@complexnumbers.thm("COMPLEX_POW_II_2")), t160)
  thm_store.set("COMPLEX_II_NZ", @tactics.prove(@term_syntax.parse_term("!(ii == Cx(real_of_num(0)))"), t161))
}

///|
/// UNWINDING_2PI
fn step_40() -> Unit raise {
  let t164 = @tactics.mp_tac(@transc.thm("PI_POS"))
  let t163 = @simp.rewrite_tac(@list.List([@complexnumbers.thm("COMPLEX_ENTIRE"), @complexnumbers.thm("CX_INJ"), thm_store.get("COMPLEX_II_NZ")]))
  let t162 = @tactics.match_mp_tac(@complexnumbers.thm("COMPLEX_DIV_LMUL"))
  let t165 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("unwinding"), @complexnumbers.thm("COMPLEX_MUL_ASSOC")])), t162), t163), t164), @calc_rat.real_arith_tac)
  thm_store.set("UNWINDING_2PI", @tactics.prove(@term_syntax.parse_term("complex_mul(Cx(real_of_num(2) * pi), complex_mul(ii, unwinding((z : Complex)))) == complex_sub(z, clog(cexp(z)))"), t165))
}

///|
/// CLOG_MUL
fn step_41() -> Unit raise {
  let t166 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_ADD"), thm_store.get("CEXP_CLOG")]))
  let t167 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("UNWINDING_2PI"), @complexnumbers.complex_ring(@term_syntax.parse_term("complex_add((w : Complex), complex_sub((z : Complex), complex_sub(complex_add(w, z), (c : Complex)))) == c"))])), t166)
  thm_store.set("CLOG_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → clog(complex_mul(w, z)) == complex_add(clog(w), complex_sub(clog(z), complex_mul(Cx(real_of_num(2) * pi), complex_mul(ii, unwinding(complex_add(clog(w), clog(z)))))))"), t167))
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
}
