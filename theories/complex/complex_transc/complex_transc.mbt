// Translated from upstream Complex/complex_transc.ml; edit this file directly.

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
  csqrt_c.set(@pair.new_definition(@term_syntax.parse_term("(csqrt : (Complex) -> Complex)((z : Complex)) == (if Im(z) == real_of_num(0) { if real_of_num(0) <= Re(z) { complex((sqrt(Re(z)), real_of_num(0))) } else { complex((real_of_num(0), sqrt(-Re(z)))) } } else { complex((sqrt((complex_norm(z) + Re(z)) / real_of_num(2)), Im(z) / abs(Im(z)) * sqrt((complex_norm(z) - Re(z)) / real_of_num(2)))) })")))
}

///|
let csqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("csqrt")

///|
/// `csqrt`
pub fn csqrt() -> @kernel.Thm {
  csqrt_c.get()
}

///|
/// COMPLEX_NORM_GE_RE_IM
fn step_4() -> Unit raise {
  let t3 = @simp.asm_simp_tac(@list.List([@real.real_le_addr(), @real.real_le_addl(), @realarith.real_pow_2(), @analysis.real_le_square()]))
  let t2 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t1 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_norm()]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.pow_2_sqrt_abs())]))), t1), @tactics.conj_tac), t2), t3)
  complex_norm_ge_re_im_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, abs(Re(z)) <= complex_norm(z) && abs(Im(z)) <= complex_norm(z)"), t4))
}

///|
let complex_norm_ge_re_im_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLEX_NORM_GE_RE_IM")

///|
/// `COMPLEX_NORM_GE_RE_IM`
pub fn complex_norm_ge_re_im() -> @kernel.Thm {
  complex_norm_ge_re_im_c.get()
}

///|
/// CSQRT
fn step_5() -> Unit raise {
  let t34 = @simp.asm_simp_tac(@list.List([@real.real_div_refl(), @real.real_abs_zero(), @analysis.real_mul_rid()]))
  let t33 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @equal.gsym(@realax.real_div())]))
  let t32 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t30 = @term_syntax.parse_term("real_of_num(2) * ((i : Real) * (a' : Real) * ((a : Real) * (h : Real))) == i * (real_of_num(2) * h * (a * a'))")
  let t31 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t30)]))
  let t29 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_inv(), @calc_int.real_abs_num()]))
  let t28 = @simp.rewrite_tac(@list.List([@real.pow_2_sqrt_abs()]))
  let t27 = @simp.rewrite_tac(@list.List([@real.real_add_sub(), @equal.gsym(@real.real_pow_mul())]))
  let t26 = @simp.simp_tac(@list.List([@real.sqrt_pow_2(), @realarith.real_le_add(), @simp.rewrite_rule(@list.List([@equal.gsym(@realarith.real_pow_2())]))(@analysis.real_le_square())]))
  let t25 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_norm(), @equal.gsym(@realarith.real_pow_2())]))
  let t24 = @simp.rewrite_tac(@list.List([@real.real_diffsq()]))
  let t22 = @term_syntax.parse_term("(a : Real) * (b : Real) * ((a' : Real) * b) == a * a' * (b * b)")
  let t23 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t22)]))
  let t21 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t19 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t18 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t16 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) + (r : Real) - (m - r) == r * real_of_num(2)"))]))
  let t15 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @equal.gsym(@analysis.real_sub_rdistrib())]))
  let t20 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_pow_div(), @real.real_pow2_abs(), @real.real_pow_eq_0(), @real.real_div_refl()])), t15), t16), t17), t18), t19), @tactics.all_tac])
  let t14 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_eq(), @complexnumbers.re(), @complexnumbers.im()]))
  let t13 = @simp.asm_simp_tac(@list.List([@real.real_le_div(), @analysis.real_pos(), @equal.gsym(@real.sqrt_mul()), @real.sqrt_pow_2()]))
  let t12 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Complex)"), complex_norm_ge_re_im())), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t11 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= complex_norm((z : Complex)) + Re(z) && real_of_num(0) <= complex_norm(z) - Re(z)"), @tactics.strip_assume_tac)
  let t10 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2())]))
  let t9 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) * s - (i : Real) * (s' : Real) * (i * s') == s * s - i * i * (s' * s') && s * (i * s') + i * s' * s == real_of_num(2) * (i * (s * s'))"))]))
  let t8 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul(), @complexnumbers.re(), @complexnumbers.im()]))
  let t6 = @simp.asm_simp_tac(@list.List([@real.sqrt_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → real_of_num(0) <= -x"))]))
  let t5 = @simp.rewrite_tac(@list.List([@analysis.real_neg_eq(), @equal.gsym(@realarith.real_pow_2())]))
  let t7 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@complexnumbers.cx_def(), @complexnumbers.complex_mul(), @complexnumbers.re(), @complexnumbers.im(), @analysis.real_mul_rzero(), @analysis.real_mul_lzero(), @analysis.real_sub_lzero(), @analysis.real_sub_rzero(), @realax.real_add_lid(), @complexnumbers.complex_eq()]))), t5), t6), @tactics.all_tac])
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexnumbers.complex_pow_2(), csqrt()]))), @class.cond_cases_tac), t7), t8), t9), t10), t11), t12), t13), t14), @tactics.conj_tac), t20), t21), t23), t24), t25), t26), t27), t28), t29), t31), t32), t33), t34)
  csqrt_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_pow(csqrt(z), 2) == z"), t35))
}

///|
let csqrt_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CSQRT")

///|
/// `CSQRT`
pub fn csqrt_v1() -> @kernel.Thm {
  csqrt_v1_c.get()
}

///|
/// cexp
fn step_6() -> Unit raise {
  cexp_c.set(@pair.new_definition(@term_syntax.parse_term("(cexp : (Complex) -> Complex)((z : Complex)) == complex_mul(Cx(exp(Re(z))), complex((cos(Im(z)), sin(Im(z)))))")))
}

///|
let cexp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cexp")

///|
/// `cexp`
pub fn cexp() -> @kernel.Thm {
  cexp_c.get()
}

///|
/// CX_CEXP
fn step_7() -> Unit raise {
  let t36 = @equal.gsym(@complexnumbers.cx_mul())
  let t37 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexnumbers.cx_def()), t36, @analysis.real_mul_rid()]))
  let t38 = @tactics.then_tac(@simp.rewrite_tac(@list.List([cexp(), @complexnumbers.cx_def(), @complexnumbers.re(), @complexnumbers.im(), @transc.sin_0(), @transc.cos_0()])), t37)
  cx_cexp_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(exp(x)) == cexp(Cx(x))"), t38))
}

///|
let cx_cexp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CX_CEXP")

///|
/// `CX_CEXP`
pub fn cx_cexp() -> @kernel.Thm {
  cx_cexp_c.get()
}

///|
/// CEXP_0
fn step_8() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@equal.gsym(cx_cexp()), @transc.real_exp_0()]))
  cexp_0_c.set(@tactics.prove(@term_syntax.parse_term("cexp(Cx(real_of_num(0))) == Cx(real_of_num(1))"), t39))
}

///|
let cexp_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_0")

///|
/// `CEXP_0`
pub fn cexp_0() -> @kernel.Thm {
  cexp_0_c.get()
}

///|
/// CEXP_ADD
fn step_9() -> Unit raise {
  let t41 = @tactics.conv_tac(@calc_rat.real_ring)
  let t40 = @simp.rewrite_tac(@list.List([@transc.real_exp_add(), @transc.sin_add(), @transc.cos_add()]))
  let t42 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.complex_eq(), cexp(), @complexnumbers.complex_mul(), @complexnumbers.complex_add(), @complexnumbers.re(), @complexnumbers.im(), @complexnumbers.cx_def()])), t40), t41)
  cexp_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, cexp(complex_add(w, z)) == complex_mul(cexp(w), cexp(z))"), t42))
}

///|
let cexp_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_ADD")

///|
/// `CEXP_ADD`
pub fn cexp_add() -> @kernel.Thm {
  cexp_add_c.get()
}

///|
/// CEXP_MUL
fn step_10() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_ac()]))
  let t45 = @simp.asm_rewrite_tac(@list.List([cexp_add(), @complexnumbers.complex_mul_lid()]))
  let t44 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc()), @complexnumbers.complex_add_rdistrib(), @complexnumbers.cx_add()]))
  let t43 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_lzero(), cexp_0()]))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@complexnumbers.complex_pow()]))), t43), t44), t45), t46)
  cexp_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Complex, cexp(complex_mul(Cx(real_of_num(n)), z)) == complex_pow(cexp(z), n)"), t47))
}

///|
let cexp_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_MUL")

///|
/// `CEXP_MUL`
pub fn cexp_mul() -> @kernel.Thm {
  cexp_mul_c.get()
}

///|
/// CEXP_NONZERO
fn step_11() -> Unit raise {
  let t50 = @tactics.conv_tac(@calc_rat.real_ring)
  let t49 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Im((z : Complex))"), @transc.sin_circle()))
  let t48 = @simp.rewrite_tac(@list.List([@complexnumbers.cx_def(), @complexnumbers.re(), @complexnumbers.im(), @complexnumbers.complex_eq()]))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([cexp(), @complexnumbers.complex_entire(), @complexnumbers.cx_inj(), @transc.real_exp_nz()]))), t48), t49), t50)
  cexp_nonzero_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, !(cexp(z) == Cx(real_of_num(0)))"), t51))
}

///|
let cexp_nonzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_NONZERO")

///|
/// `CEXP_NONZERO`
pub fn cexp_nonzero() -> @kernel.Thm {
  cexp_nonzero_c.get()
}

///|
/// CEXP_NEG_LMUL
fn step_12() -> Unit raise {
  let t52 = @simp.rewrite_tac(@list.List([@equal.gsym(cexp_add()), @complexnumbers.complex_add_linv(), cexp_0()]))
  cexp_neg_lmul_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_mul(cexp(complex_neg(z)), cexp(z)) == Cx(real_of_num(1))"), t52))
}

///|
let cexp_neg_lmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_NEG_LMUL")

///|
/// `CEXP_NEG_LMUL`
pub fn cexp_neg_lmul() -> @kernel.Thm {
  cexp_neg_lmul_c.get()
}

///|
/// CEXP_NEG_RMUL
fn step_13() -> Unit raise {
  let t53 = @simp.rewrite_tac(@list.List([@equal.gsym(cexp_add()), @complexnumbers.complex_add_rinv(), cexp_0()]))
  cexp_neg_rmul_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_mul(cexp(z), cexp(complex_neg(z))) == Cx(real_of_num(1))"), t53))
}

///|
let cexp_neg_rmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_NEG_RMUL")

///|
/// `CEXP_NEG_RMUL`
pub fn cexp_neg_rmul() -> @kernel.Thm {
  cexp_neg_rmul_c.get()
}

///|
/// CEXP_NEG
fn step_14() -> Unit raise {
  let t54 = @meson.meson_tac(@list.List([cexp_neg_lmul(), @complexnumbers.complex_mul_linv_uniq()]))
  cexp_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, cexp(complex_neg(z)) == complex_inv(cexp(z))"), t54))
}

///|
let cexp_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_NEG")

///|
/// `CEXP_NEG`
pub fn cexp_neg() -> @kernel.Thm {
  cexp_neg_c.get()
}

///|
/// CEXP_SUB
fn step_15() -> Unit raise {
  let t55 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_sub(), @complexnumbers.complex_div(), cexp_neg(), cexp_add()]))
  cexp_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, cexp(complex_sub(w, z)) == complex_div(cexp(w), cexp(z))"), t55))
}

///|
let cexp_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_SUB")

///|
/// `CEXP_SUB`
pub fn cexp_sub() -> @kernel.Thm {
  cexp_sub_c.get()
}

///|
/// ccos
fn step_16() -> Unit raise {
  ccos_c.set(@pair.new_definition(@term_syntax.parse_term("(ccos : (Complex) -> Complex)((z : Complex)) == complex_div(complex_add(cexp(complex_mul(ii, z)), cexp(complex_mul(complex_neg(ii), z))), Cx(real_of_num(2)))")))
}

///|
let ccos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ccos")

///|
/// `ccos`
pub fn ccos() -> @kernel.Thm {
  ccos_c.get()
}

///|
/// csin
fn step_17() -> Unit raise {
  csin_c.set(@pair.new_definition(@term_syntax.parse_term("(csin : (Complex) -> Complex)((z : Complex)) == complex_div(complex_sub(cexp(complex_mul(ii, z)), cexp(complex_mul(complex_neg(ii), z))), complex_mul(Cx(real_of_num(2)), ii))")))
}

///|
let csin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("csin")

///|
/// `csin`
pub fn csin() -> @kernel.Thm {
  csin_c.get()
}

///|
let cx_csin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CX_CSIN")

///|
/// `CX_CSIN`
pub fn cx_csin() -> @kernel.Thm {
  cx_csin_c.get()
}

///|
let cx_ccos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CX_CCOS")

///|
/// `CX_CCOS`
pub fn cx_ccos() -> @kernel.Thm {
  cx_ccos_c.get()
}

///|
/// CX_CSIN, CX_CCOS
fn step_18() -> Unit raise {
  let t60 = @tactics.conv_tac(@calc_rat.real_ring)
  let t59 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero()]))
  let t58 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t57 = @equal.gsym(@realax.real_sub())
  let t61 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([csin(), ccos(), cexp(), @complexnumbers.cx_def(), @complexnumbers.ii(), @complexnumbers.re(), @complexnumbers.im(), @complexnumbers.complex_mul(), @complexnumbers.complex_add(), @analysis.real_mul_rzero(), @analysis.real_mul_lzero(), @analysis.real_sub_rzero(), @realax.real_mul_lid(), @complexnumbers.complex_neg(), @transc.real_exp_0(), @realax.real_add_lid(), @calc_int.real_mul_lneg(), @analysis.real_neg_0(), @calc_int.real_add_rid(), @complexnumbers.complex_sub(), @transc.sin_neg(), @transc.cos_neg(), @equal.gsym(@real.real_mul_2()), t57, @complexnumbers.complex_div(), @analysis.real_sub_refl(), @complexnumbers.complex_inv(), @analysis.real_sub_rneg()])), @tactics.conj_tac), @tactics.gen_tac), t58), t59), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t60)
  let t62 = (@term_syntax.parse_term("(∀ x : Real, Cx(sin(x)) == csin(Cx(x))) && (∀ x : Real, Cx(cos(x)) == ccos(Cx(x)))"), t61)
  let (cx_csin, cx_ccos) = @bool.conj_pair((fn(x56 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x56.0, x56.1)
  })(t62))
  cx_csin_c.set(cx_csin)
  cx_ccos_c.set(cx_ccos)
}

///|
/// CSIN_0
fn step_19() -> Unit raise {
  let t63 = @simp.rewrite_tac(@list.List([@equal.gsym(cx_csin()), @transc.sin_0()]))
  csin_0_c.set(@tactics.prove(@term_syntax.parse_term("csin(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t63))
}

///|
let csin_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CSIN_0")

///|
/// `CSIN_0`
pub fn csin_0() -> @kernel.Thm {
  csin_0_c.get()
}

///|
/// CCOS_0
fn step_20() -> Unit raise {
  let t64 = @simp.rewrite_tac(@list.List([@equal.gsym(cx_ccos()), @transc.cos_0()]))
  ccos_0_c.set(@tactics.prove(@term_syntax.parse_term("ccos(Cx(real_of_num(0))) == Cx(real_of_num(1))"), t64))
}

///|
let ccos_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CCOS_0")

///|
/// `CCOS_0`
pub fn ccos_0() -> @kernel.Thm {
  ccos_0_c.get()
}

///|
/// CSIN_CIRCLE
fn step_21() -> Unit raise {
  let t68 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t67 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_lneg()]))
  let t66 = @tactics.mp_tac(@complexnumbers.complex_pow_ii_2())
  let t65 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("complex_mul(ii, (z : Complex))"), cexp_neg_lmul()))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([csin(), ccos()]))), t65), t66), t67), t68)
  csin_circle_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_add(complex_pow(csin(z), 2), complex_pow(ccos(z), 2)) == Cx(real_of_num(1))"), t69))
}

///|
let csin_circle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CSIN_CIRCLE")

///|
/// `CSIN_CIRCLE`
pub fn csin_circle() -> @kernel.Thm {
  csin_circle_c.get()
}

///|
/// CSIN_ADD
fn step_22() -> Unit raise {
  let t72 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t71 = @tactics.mp_tac(@complexnumbers.complex_pow_ii_2())
  let t70 = @simp.rewrite_tac(@list.List([csin(), ccos(), @complexnumbers.complex_add_ldistrib(), cexp_add()]))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t70), t71), t72)
  csin_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, csin(complex_add(w, z)) == complex_add(complex_mul(csin(w), ccos(z)), complex_mul(ccos(w), csin(z)))"), t73))
}

///|
let csin_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CSIN_ADD")

///|
/// `CSIN_ADD`
pub fn csin_add() -> @kernel.Thm {
  csin_add_c.get()
}

///|
/// CCOS_ADD
fn step_23() -> Unit raise {
  let t76 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t75 = @tactics.mp_tac(@complexnumbers.complex_pow_ii_2())
  let t74 = @simp.rewrite_tac(@list.List([csin(), ccos(), @complexnumbers.complex_add_ldistrib(), cexp_add()]))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t74), t75), t76)
  ccos_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, ccos(complex_add(w, z)) == complex_sub(complex_mul(ccos(w), ccos(z)), complex_mul(csin(w), csin(z)))"), t77))
}

///|
let ccos_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CCOS_ADD")

///|
/// `CCOS_ADD`
pub fn ccos_add() -> @kernel.Thm {
  ccos_add_c.get()
}

///|
/// CSIN_NEG
fn step_24() -> Unit raise {
  let t79 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t78 = @tactics.mp_tac(@complexnumbers.complex_pow_ii_2())
  let t80 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([csin(), @complexnumbers.complex_mul_lneg(), @complexnumbers.complex_mul_rneg(), @complexnumbers.complex_neg_neg()])), @tactics.gen_tac), t78), t79)
  csin_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, csin(complex_neg(z)) == complex_neg(csin(z))"), t80))
}

///|
let csin_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CSIN_NEG")

///|
/// `CSIN_NEG`
pub fn csin_neg() -> @kernel.Thm {
  csin_neg_c.get()
}

///|
/// CCOS_NEG
fn step_25() -> Unit raise {
  let t82 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t81 = @tactics.mp_tac(@complexnumbers.complex_pow_ii_2())
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([ccos(), @complexnumbers.complex_mul_lneg(), @complexnumbers.complex_mul_rneg(), @complexnumbers.complex_neg_neg()])), @tactics.gen_tac), t81), t82)
  ccos_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, ccos(complex_neg(z)) == ccos(z)"), t83))
}

///|
let ccos_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CCOS_NEG")

///|
/// `CCOS_NEG`
pub fn ccos_neg() -> @kernel.Thm {
  ccos_neg_c.get()
}

///|
/// CSIN_DOUBLE
fn step_26() -> Unit raise {
  let t84 = @tactics.conv_tac(@complexnumbers.complex_ring)
  let t85 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.complex_ring(@term_syntax.parse_term("complex_mul(Cx(real_of_num(2)), (x : Complex)) == complex_add(x, x)")), csin_add()])), t84)
  csin_double_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, csin(complex_mul(Cx(real_of_num(2)), z)) == complex_mul(Cx(real_of_num(2)), complex_mul(csin(z), ccos(z)))"), t85))
}

///|
let csin_double_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CSIN_DOUBLE")

///|
/// `CSIN_DOUBLE`
pub fn csin_double() -> @kernel.Thm {
  csin_double_c.get()
}

///|
/// CCOS_DOUBLE
fn step_27() -> Unit raise {
  let t86 = @tactics.conv_tac(@complexnumbers.complex_ring)
  let t87 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexnumbers.complex_ring(@term_syntax.parse_term("complex_mul(Cx(real_of_num(2)), (x : Complex)) == complex_add(x, x)")), ccos_add()])), t86)
  ccos_double_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, ccos(complex_mul(Cx(real_of_num(2)), z)) == complex_sub(complex_pow(ccos(z), 2), complex_pow(csin(z), 2))"), t87))
}

///|
let ccos_double_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CCOS_DOUBLE")

///|
/// `CCOS_DOUBLE`
pub fn ccos_double() -> @kernel.Thm {
  ccos_double_c.get()
}

///|
/// CEXP_EULER
fn step_28() -> Unit raise {
  let t89 = @tactics.conv_tac(@complexnumbers.complex_field)
  let t88 = @tactics.mp_tac(@complexnumbers.complex_pow_ii_2())
  let t90 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([ccos(), csin()])), t88), t89)
  cexp_euler_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, cexp(complex_mul(ii, z)) == complex_add(ccos(z), complex_mul(ii, csin(z)))"), t90))
}

///|
let cexp_euler_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_EULER")

///|
/// `CEXP_EULER`
pub fn cexp_euler() -> @kernel.Thm {
  cexp_euler_c.get()
}

///|
/// DEMOIVRE
fn step_29() -> Unit raise {
  let t92 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_mul_ac()]))
  let t91 = @equal.gsym(cexp_mul())
  let t93 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(cexp_euler()), t91])), t92)
  demoivre_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, ∀ n : Num, complex_pow(complex_add(ccos(z), complex_mul(ii, csin(z))), n) == complex_add(ccos(complex_mul(Cx(real_of_num(n)), z)), complex_mul(ii, csin(complex_mul(Cx(real_of_num(n)), z))))"), t93))
}

///|
let demoivre_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEMOIVRE")

///|
/// `DEMOIVRE`
pub fn demoivre() -> @kernel.Thm {
  demoivre_c.get()
}

///|
/// EXISTS_COMPLEX
fn step_30() -> Unit raise {
  let t94 = @meson.meson_tac(@list.List([@complexnumbers.re(), @complexnumbers.im(), @complexnumbers.complex()]))
  exists_complex_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Real, Real) -> Bool, (∃ z : Complex, P(Re(z), Im(z))) == (∃ x : Real, ∃ y : Real, P(x, y))"), t94))
}

///|
let exists_complex_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXISTS_COMPLEX")

///|
/// `EXISTS_COMPLEX`
pub fn exists_complex() -> @kernel.Thm {
  exists_complex_c.get()
}

///|
/// COMPLEX_UNIMODULAR_POLAR
fn step_31() -> Unit raise {
  let t115 = @simp.asm_rewrite_tac(@list.List([@complexnumbers.complex_eq(), @complexnumbers.re(), @complexnumbers.im()]))
  let t114 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real)"))
  let t111 = @drule.match_mp(@transc.circle_sincos())
  let t109 = @term_syntax.parse_term("(t : Real)")
  let t113 = @tactics.disch_then(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x110 : @kernel.Thm) => @tactics.x_choose_tac(t109, x110))(t111(x112))
  })
  let t108 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), @realax.real_mul_lid()]))
  let t107 = @simp.simp_tac(@list.List([@realarith.real_pow_2(), @simp.rewrite_rule(@list.List([@realarith.real_pow_2()]))(@real.sqrt_pow_2()), @analysis.real_le_square(), @realarith.real_le_add()]))
  let t106 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_norm()]))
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
  complex_unimodular_polar_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, complex_norm(z) == real_of_num(1) → (∃ x : Real, z == complex((cos(x), sin(x))))"), t116))
}

///|
let complex_unimodular_polar_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLEX_UNIMODULAR_POLAR")

///|
/// `COMPLEX_UNIMODULAR_POLAR`
pub fn complex_unimodular_polar() -> @kernel.Thm {
  complex_unimodular_polar_c.get()
}

///|
/// SIN_INTEGER_2PI
fn step_32() -> Unit raise {
  let t121 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero(), @analysis.real_mul_rzero(), @analysis.real_neg_0()]))
  let t120 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pi * real_of_num((n : Num)) == real_of_num(n) * pi")), @transc.sin_npi()]))
  let t119 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), @transc.sin_double()]))
  let t118 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_rneg(), @transc.sin_neg()]))
  let t117 = @tactics.repeat_tac(@tactics.strip_tac)
  let t122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.integer(), @calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) == real_of_num((n : Num))) == (x == real_of_num(n) || x == -real_of_num(n))"))])), t117), t118), t119), t120), t121)
  sin_integer_2pi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → sin(real_of_num(2) * pi * n) == real_of_num(0)"), t122))
}

///|
let sin_integer_2pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIN_INTEGER_2PI")

///|
/// `SIN_INTEGER_2PI`
pub fn sin_integer_2pi() -> @kernel.Thm {
  sin_integer_2pi_c.get()
}

///|
/// COS_INTEGER_2PI
fn step_33() -> Unit raise {
  let t131 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @analysis.real_sub_rzero()]))
  let t130 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t129 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), @realarith.real_pow_2()]))
  let t128 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t127 = @simp.rewrite_tac(@list.List([@real.real_pow_pow()]))
  let t126 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pi * real_of_num((n : Num)) == real_of_num(n) * pi")), @transc.sin_npi(), @transc.cos_npi()]))
  let t125 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), @transc.cos_double()]))
  let t124 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_rneg(), @transc.cos_neg()]))
  let t123 = @tactics.repeat_tac(@tactics.strip_tac)
  let t132 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.integer(), @calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) == real_of_num((n : Num))) == (x == real_of_num(n) || x == -real_of_num(n))"))])), t123), t124), t125), t126), t127), t128), t129), t130), t131)
  cos_integer_2pi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → cos(real_of_num(2) * pi * n) == real_of_num(1)"), t132))
}

///|
let cos_integer_2pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COS_INTEGER_2PI")

///|
/// `COS_INTEGER_2PI`
pub fn cos_integer_2pi() -> @kernel.Thm {
  cos_integer_2pi_c.get()
}

///|
/// SINCOS_PRINCIPAL_VALUE
fn step_34() -> Unit raise {
  let t136 = @tactics.conv_tac(@calc_rat.real_ring)
  let t135 = @simp.simp_tac(@list.List([@floor.floor_frac(), sin_integer_2pi(), cos_integer_2pi()]))
  let t134 = @simp.simp_tac(@list.List([@real.real_div_lmul(), @realarith.real_entire(), @realax.real_of_num_eq(), @calc_num.arith(), @analysis.real_lt_imp_nz(), @transc.pi_pos(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (a - (b : Real) - (c : Real)) == b + c")), @transc.sin_add(), @transc.cos_add()]))
  let t137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.frac_floor(), @analysis.real_sub_ldistrib()])), t134), t135), t136)
  let t133 = @calc_rat.real_arith(@term_syntax.parse_term("((p : Real) - (x : Real) <= p) == (real_of_num(2) * p * real_of_num(0) <= x)"))
  let t138 = @list.List([@simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) < p - (x : Real)) == (x < real_of_num(2) * p * real_of_num(1))")), t133, @analysis.real_lt_lmul_eq(), @real.real_le_lmul_eq(), @real.real_lt_mul(), @transc.pi_pos(), @real.real_of_num_lt(), @calc_num.arith(), @floor.floor_frac()])), t137])
  let t139 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("pi - real_of_num(2) * pi * frac((pi - (x : Real)) / (real_of_num(2) * pi))"))), @tactics.conj_tac), t138)
  sincos_principal_value_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∃ y : Real, (-pi < y && y <= pi) && sin(y) == sin(x) && cos(y) == cos(x)"), t139))
}

///|
let sincos_principal_value_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SINCOS_PRINCIPAL_VALUE")

///|
/// `SINCOS_PRINCIPAL_VALUE`
pub fn sincos_principal_value() -> @kernel.Thm {
  sincos_principal_value_c.get()
}

///|
/// clog
fn step_35() -> Unit raise {
  clog_c.set(@pair.new_definition(@term_syntax.parse_term("(clog : (Complex) -> Complex)((z : Complex)) == select((w : Complex) => cexp(w) == z && -pi < Im(w) && Im(w) <= pi)")))
}

///|
let clog_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("clog")

///|
/// `clog`
pub fn clog() -> @kernel.Thm {
  clog_c.get()
}

///|
/// CLOG_WORKS
fn step_36() -> Unit raise {
  let t157 = @meson.asm_meson_tac(@list.List([@complexnumbers.cx_inj(), @complexnumbers.complex_div_lmul(), @complexnumbers.complex_norm_zero()]))
  let t156 = @simp.asm_rewrite_tac(@list.List([]))
  let t155 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t154 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t153 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), sincos_principal_value()))
  let t152 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t150 = @simp.asm_simp_tac(@list.List([@complexnumbers.complex_abs_norm(), @real.real_div_refl(), @complexnumbers.complex_norm_zero()]))
  let t151 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@complexnumbers.complex_norm_div(), @complexnumbers.complex_norm_cx()])), t150), @tactics.all_tac])
  let t149 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("complex_div((z : Complex), Cx(complex_norm(z)))"), complex_unimodular_polar()))
  let t148 = @list.List([@meson.asm_meson_tac(@list.List([@transc.real_exp_ln(), @complexnumbers.complex_norm_nz()])), @tactics.all_tac])
  let t147 = @tactics.subgoal_then(@term_syntax.parse_term("exp(ln(complex_norm((z : Complex)))) == complex_norm(z)"), fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s145 = @tactics.subst1_tac(x144)
    fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s145(x146)
    }
  })
  let t143 = @tactics.exists_tac(@term_syntax.parse_term("ln(complex_norm((z : Complex)))"))
  let t142 = @simp.rewrite_tac(@list.List([cexp(), exists_complex()]))
  let t141 = @tactics.conv_tac(@class.select_conv)
  let t140 = @simp.rewrite_tac(@list.List([clog()]))
  let t158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t140), t141), t142), t143), t147), t148), t149), @tactics.ants_tac), t151), t152), t153), t154), t155), @tactics.strip_tac), t156), t157)
  clog_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, !(z == Cx(real_of_num(0))) → cexp(clog(z)) == z && -pi < Im(clog(z)) && Im(clog(z)) <= pi"), t158))
}

///|
let clog_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOG_WORKS")

///|
/// `CLOG_WORKS`
pub fn clog_works() -> @kernel.Thm {
  clog_works_c.get()
}

///|
/// CEXP_CLOG
fn step_37() -> Unit raise {
  let t159 = @simp.simp_tac(@list.List([clog_works()]))
  cexp_clog_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Complex, !(z == Cx(real_of_num(0))) → cexp(clog(z)) == z"), t159))
}

///|
let cexp_clog_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CEXP_CLOG")

///|
/// `CEXP_CLOG`
pub fn cexp_clog() -> @kernel.Thm {
  cexp_clog_c.get()
}

///|
/// unwinding
fn step_38() -> Unit raise {
  unwinding_c.set(@pair.new_definition(@term_syntax.parse_term("(unwinding : (Complex) -> Complex)((z : Complex)) == complex_div(complex_sub(z, clog(cexp(z))), complex_mul(Cx(real_of_num(2) * pi), ii))")))
}

///|
let unwinding_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("unwinding")

///|
/// `unwinding`
pub fn unwinding() -> @kernel.Thm {
  unwinding_c.get()
}

///|
/// COMPLEX_II_NZ
fn step_39() -> Unit raise {
  let t160 = @tactics.conv_tac(@complexnumbers.complex_ring)
  let t161 = @tactics.then_tac(@tactics.mp_tac(@complexnumbers.complex_pow_ii_2()), t160)
  complex_ii_nz_c.set(@tactics.prove(@term_syntax.parse_term("!(ii == Cx(real_of_num(0)))"), t161))
}

///|
let complex_ii_nz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLEX_II_NZ")

///|
/// `COMPLEX_II_NZ`
pub fn complex_ii_nz() -> @kernel.Thm {
  complex_ii_nz_c.get()
}

///|
/// UNWINDING_2PI
fn step_40() -> Unit raise {
  let t164 = @tactics.mp_tac(@transc.pi_pos())
  let t163 = @simp.rewrite_tac(@list.List([@complexnumbers.complex_entire(), @complexnumbers.cx_inj(), complex_ii_nz()]))
  let t162 = @tactics.match_mp_tac(@complexnumbers.complex_div_lmul())
  let t165 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([unwinding(), @complexnumbers.complex_mul_assoc()])), t162), t163), t164), @calc_rat.real_arith_tac)
  unwinding_2pi_c.set(@tactics.prove(@term_syntax.parse_term("complex_mul(Cx(real_of_num(2) * pi), complex_mul(ii, unwinding((z : Complex)))) == complex_sub(z, clog(cexp(z)))"), t165))
}

///|
let unwinding_2pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNWINDING_2PI")

///|
/// `UNWINDING_2PI`
pub fn unwinding_2pi() -> @kernel.Thm {
  unwinding_2pi_c.get()
}

///|
/// CLOG_MUL
fn step_41() -> Unit raise {
  let t166 = @simp.asm_simp_tac(@list.List([cexp_add(), cexp_clog()]))
  let t167 = @tactics.then_tac(@simp.rewrite_tac(@list.List([unwinding_2pi(), @complexnumbers.complex_ring(@term_syntax.parse_term("complex_add((w : Complex), complex_sub((z : Complex), complex_sub(complex_add(w, z), (c : Complex)))) == c"))])), t166)
  clog_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ w : Complex, ∀ z : Complex, !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → clog(complex_mul(w, z)) == complex_add(clog(w), complex_sub(clog(z), complex_mul(Cx(real_of_num(2) * pi), complex_mul(ii, unwinding(complex_add(clog(w), clog(z)))))))"), t167))
}

///|
let clog_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOG_MUL")

///|
/// `CLOG_MUL`
pub fn clog_mul() -> @kernel.Thm {
  clog_mul_c.get()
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
