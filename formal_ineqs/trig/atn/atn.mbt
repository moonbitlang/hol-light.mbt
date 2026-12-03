// Translated from upstream Formal_ineqs/trig/atn.hl; edit this file directly.

///|
/// Formal_ineqs/trig/atn.hl:20
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// halfatn
fn step_2() -> Unit raise {
  halfatn_c.set(@pair.new_definition(@term_syntax.parse_term("(halfatn : (Real) -> Real)((x : Real)) == x / (sqrt(real_of_num(1) + pow(x, 2)) + real_of_num(1))")))
}

///|
let halfatn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn")

///|
/// `Atn.halfatn`
pub fn halfatn() -> @kernel.Thm {
  halfatn_c.get()
}

///|
/// halfatn4
fn step_3() -> Unit raise {
  halfatn4_c.set(@pair.new_definition(@term_syntax.parse_term("(halfatn4 : (Real) -> Real) == o(halfatn, o(halfatn, o(halfatn, halfatn)))")))
}

///|
let halfatn4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn4")

///|
/// `Atn.halfatn4`
pub fn halfatn4() -> @kernel.Thm {
  halfatn4_c.get()
}

///|
/// abs_lemma
fn step_4() -> Unit raise {
  abs_lemma_c.set(@tactics.prove(@term_syntax.parse_term("real_of_num(0) < (a : Real) → abs(a) == a"), @calc_rat.real_arith_tac))
}

///|
let abs_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_lemma")

///|
/// `Atn.abs_lemma`
pub fn abs_lemma() -> @kernel.Thm {
  abs_lemma_c.get()
}

///|
/// pos_lemma
fn step_5() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) → real_of_num(0) < real_of_num(1) + a")))), t1)
  pos_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < real_of_num(1) + pow(x, 2)"), t2))
}

///|
let pos_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_lemma")

///|
/// `Atn.pos_lemma`
pub fn pos_lemma() -> @kernel.Thm {
  pos_lemma_c.get()
}

///|
/// pos_lemma2
fn step_6() -> Unit raise {
  let t3 = @simp.simp_tac(@list.List([@real.sqrt_le_0(), @realarith.real_lt_imp_le(), pos_lemma()]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) → real_of_num(0) < a + real_of_num(1)")))), t3)
  pos_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < sqrt(real_of_num(1) + pow(x, 2)) + real_of_num(1)"), t4))
}

///|
let pos_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pos_lemma2")

///|
/// `Atn.pos_lemma2`
pub fn pos_lemma2() -> @kernel.Thm {
  pos_lemma2_c.get()
}

///|
/// eq_lemma
fn step_7() -> Unit raise {
  let t11 = @tactics.conv_tac(@calc_rat.real_field)
  let t10 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), pos_lemma2()))
  let t9 = @list.List([@simp.simp_tac(@list.List([@real.real_sqrt_pow_2(), abs_lemma(), pos_lemma2(), pos_lemma()])), @tactics.all_tac])
  let t8 = @tactics.subgoal_then(@term_syntax.parse_term("pow(sqrt(real_of_num(1) + pow((x : Real), 2)), 2) == real_of_num(1) + pow(x, 2)"), fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.mp_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([halfatn(), @real.real_pow_div()]))), t8), t9), t10), t11)
  eq_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) - pow(halfatn(x), 2) == real_of_num(2) / (sqrt(real_of_num(1) + pow(x, 2)) + real_of_num(1))"), t12))
}

///|
let eq_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_lemma")

///|
/// `Atn.eq_lemma`
pub fn eq_lemma() -> @kernel.Thm {
  eq_lemma_c.get()
}

///|
/// halfatn_bounds_abs
fn step_8() -> Unit raise {
  let t16 = @simp.rewrite_tac(@list.List([@real.real_pow2_abs()]))
  let t15 = @tactics.match_mp_tac(@real.real_lt_rsqrt())
  let t14 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (y : Real) → x < real_of_num(1) * (y + real_of_num(1))")))
  let t13 = @simp.simp_tac(@list.List([abs_lemma(), pos_lemma2(), @real.real_lt_ldiv_eq()]))
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([halfatn(), @real.real_abs_div()]))), t13), t14), t15), t16), @calc_rat.real_arith_tac)
  halfatn_bounds_abs_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(halfatn(x)) < real_of_num(1)"), t17))
}

///|
let halfatn_bounds_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_bounds_abs")

///|
/// `Atn.halfatn_bounds_abs`
pub fn halfatn_bounds_abs() -> @kernel.Thm {
  halfatn_bounds_abs_c.get()
}

///|
/// halfatn_half
fn step_9() -> Unit raise {
  let t31 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.real_le_pow_2()))
  let t30 = @tactics.match_mp_tac(@real.real_le_rsqrt())
  let t29 = @simp.rewrite_tac(@list.List([@real.real_le_radd()]))
  let t28 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s26 = @tactics.mp_tac(x25)
    fn(x27 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s26(x27)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t24 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t23 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) * (real_of_num(1) + real_of_num(1)) <= t * (a : Real) → t <= t * (a / real_of_num(2))")))
  let t22 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) / real_of_num(2) * (a : Real) == t * (a / real_of_num(2))"))]))
  let t21 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real)"))
  let t20 = @tactics.match_mp_tac(@realarith.real_lte_trans())
  let t19 = @simp.simp_tac(@list.List([abs_lemma(), pos_lemma2(), @real.real_lt_ldiv_eq()]))
  let t18 = @tactics.repeat_tac(@tactics.strip_tac)
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([halfatn(), @real.real_abs_div()])), t18), t19), t20), t21), t22), t23), t24), @tactics.conj_tac), t28), t29), t30), t31), @calc_rat.real_arith_tac)
  halfatn_half_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ t : Real, abs(x) < t → abs(halfatn(x)) < t / real_of_num(2)"), t32))
}

///|
let halfatn_half_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_half")

///|
/// `Atn.halfatn_half`
pub fn halfatn_half() -> @kernel.Thm {
  halfatn_half_c.get()
}

///|
/// atn_half
fn step_10() -> Unit raise {
  let t43 = @tactics.conv_tac(@calc_rat.real_field)
  let t42 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), pos_lemma2()))
  let t41 = @simp.rewrite_tac(@list.List([eq_lemma(), halfatn()]))
  let t39 = @equal.gsym(@realarith.real_pow_2())
  let t40 = @simp.asm_simp_tac(@list.List([@transcendentals.atn_add_small(), @equal.gsym(@real.real_mul_2()), t39]))
  let t37 = @simp.rewrite_tac(@list.List([@misc.abs_square_lt_1(), halfatn_bounds_abs()]))
  let t38 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), @real.real_abs_pow(), @real.real_pow2_abs()])), t37), @tactics.all_tac])
  let t36 = @tactics.subgoal_then(@term_syntax.parse_term("abs(halfatn((x : Real)) * halfatn(x)) < real_of_num(1)"), fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s34 = @tactics.assume_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  })
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@real.real_mul_2()]))), t36), t38), t40), @tactics.ap_term_tac), t41), t42), t43)
  atn_half_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, atn(x) == real_of_num(2) * atn(halfatn(x))"), t44))
}

///|
let atn_half_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_half")

///|
/// `Atn.atn_half`
pub fn atn_half() -> @kernel.Thm {
  atn_half_c.get()
}

///|
/// rat_lemma4_lt
fn step_11() -> Unit raise {
  let t50 = @simp.asm_simp_tac(@list.List([@real.real_div_refl(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (y2 : Real) → !(y2 == real_of_num(0))")), @realarith.real_mul_rid()]))
  let t49 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x2 : Real) / (y2 : Real) * (y1 : Real) * y2 == x2 * (y1 * (y2 / y2))"))]))
  let t46 = @term_syntax.parse_term("(y2 : Real)")
  let t47 = @term_syntax.parse_term("(x2 : Real) / (y2 : Real) * (y1 : Real)")
  let t48 = @simp.asm_simp_tac(@list.List([@equal.gsym(@bool.specl(@list.List([@term_syntax.parse_term("(x1 : Real)"), t47, t46]), @real.real_lt_rmul_eq()))]))
  let t45 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq()]))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t45), t48), t49), t50)
  rat_lemma4_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ x1 : Real, ∀ y1 : Real, ∀ x2 : Real, ∀ y2 : Real, real_of_num(0) < y1 && real_of_num(0) < y2 → (x1 / y1 < x2 / y2) == (x1 * y2 < x2 * y1)"), t51))
}

///|
let rat_lemma4_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("rat_lemma4_lt")

///|
/// `Atn.rat_lemma4_lt`
pub fn rat_lemma4_lt() -> @kernel.Thm {
  rat_lemma4_lt_c.get()
}

///|
/// halfatn_odd
fn step_12() -> Unit raise {
  let t52 = @simp.rewrite_tac(@list.List([halfatn(), @calc_int.real_pow_neg(), @arith.two(), @arith.even(), @arith.one(), @calc_rat.real_arith(@term_syntax.parse_term("-((a : Real) / (b : Real)) == -a / b"))]))
  halfatn_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, halfatn(-x) == -halfatn(x)"), t52))
}

///|
let halfatn_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_odd")

///|
/// `Atn.halfatn_odd`
pub fn halfatn_odd() -> @kernel.Thm {
  halfatn_odd_c.get()
}

///|
/// real_sgn_imp
fn step_13() -> Unit raise {
  let t53 = @simp.rewrite_tac(@list.List([@real.real_sgn_eq(), @realax.real_gt()]))
  real_sgn_imp_c.set(@tactics.prove(@term_syntax.parse_term("(∀ x : Real, real_of_num(0) < x → real_sgn(x) == real_of_num(1)) && (∀ x : Real, x < real_of_num(0) → real_sgn(x) == -real_of_num(1)) && (∀ x : Real, x == real_of_num(0) → real_sgn(x) == real_of_num(0))"), t53))
}

///|
let real_sgn_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sgn_imp")

///|
/// `Atn.real_sgn_imp`
pub fn real_sgn_imp() -> @kernel.Thm {
  real_sgn_imp_c.get()
}

///|
/// real_sgn_eq_pos
fn step_14() -> Unit raise {
  let t55 = @simp.asm_rewrite_tac(@list.List([]))
  let t54 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_sgn_ineqs())]))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t54), t55)
  real_sgn_eq_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_sgn(a) == real_sgn(b) → (real_of_num(0) <= a) == (real_of_num(0) <= b)"), t56))
}

///|
let real_sgn_eq_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sgn_eq_pos")

///|
/// `Atn.real_sgn_eq_pos`
pub fn real_sgn_eq_pos() -> @kernel.Thm {
  real_sgn_eq_pos_c.get()
}

///|
/// real_sgn_eq_pos_lt
fn step_15() -> Unit raise {
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_sgn_ineqs())]))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t57), t58)
  real_sgn_eq_pos_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_sgn(a) == real_sgn(b) → (real_of_num(0) < a) == (real_of_num(0) < b)"), t59))
}

///|
let real_sgn_eq_pos_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sgn_eq_pos_lt")

///|
/// `Atn.real_sgn_eq_pos_lt`
pub fn real_sgn_eq_pos_lt() -> @kernel.Thm {
  real_sgn_eq_pos_lt_c.get()
}

///|
/// halfatn_sgn
fn step_16() -> Unit raise {
  let t60 = @simp.simp_tac(@list.List([pos_lemma2(), real_sgn_imp(), @real.real_div_1()]))
  let t61 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([halfatn(), @real.real_sgn_div()]))), t60)
  halfatn_sgn_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_sgn(halfatn(x)) == real_sgn(x)"), t61))
}

///|
let halfatn_sgn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_sgn")

///|
/// `Atn.halfatn_sgn`
pub fn halfatn_sgn() -> @kernel.Thm {
  halfatn_sgn_c.get()
}

///|
/// halfatn_pos_eq
fn step_17() -> Unit raise {
  let t62 = @simp.rewrite_tac(@list.List([halfatn_sgn()]))
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(real_sgn_eq_pos())), t62)
  halfatn_pos_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, (real_of_num(0) <= halfatn(x)) == (real_of_num(0) <= x)"), t63))
}

///|
let halfatn_pos_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_pos_eq")

///|
/// `Atn.halfatn_pos_eq`
pub fn halfatn_pos_eq() -> @kernel.Thm {
  halfatn_pos_eq_c.get()
}

///|
/// halfatn_pos_lt_eq
fn step_18() -> Unit raise {
  let t64 = @simp.rewrite_tac(@list.List([halfatn_sgn()]))
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(real_sgn_eq_pos_lt())), t64)
  halfatn_pos_lt_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, (real_of_num(0) < halfatn(x)) == (real_of_num(0) < x)"), t65))
}

///|
let halfatn_pos_lt_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_pos_lt_eq")

///|
/// `Atn.halfatn_pos_lt_eq`
pub fn halfatn_pos_lt_eq() -> @kernel.Thm {
  halfatn_pos_lt_eq_c.get()
}

///|
/// halfatn_pos
fn step_19() -> Unit raise {
  let t67 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le(), pos_lemma2()]))
  let t66 = @tactics.match_mp_tac(@real.real_le_div())
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([halfatn()]))), @tactics.disch_tac), t66), t67)
  halfatn_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → real_of_num(0) <= halfatn(x)"), t68))
}

///|
let halfatn_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_pos")

///|
/// `Atn.halfatn_pos`
pub fn halfatn_pos() -> @kernel.Thm {
  halfatn_pos_c.get()
}

///|
/// halfatn_neg
fn step_20() -> Unit raise {
  let t71 = @simp.asm_simp_tac(@list.List([pos_lemma2()]))
  let t70 = @tactics.match_mp_tac(@real.real_lt_div())
  let t69 = @simp.rewrite_tac(@list.List([halfatn(), @calc_rat.real_arith(@term_syntax.parse_term("-((a : Real) / (b : Real)) == -a / b"))]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < real_of_num(0)) == (real_of_num(0) < -a)"))]))), @tactics.disch_tac), t69), t70), t71)
  halfatn_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, x < real_of_num(0) → halfatn(x) < real_of_num(0)"), t72))
}

///|
let halfatn_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_neg")

///|
/// `Atn.halfatn_neg`
pub fn halfatn_neg() -> @kernel.Thm {
  halfatn_neg_c.get()
}

///|
/// halfatn4_pos
fn step_21() -> Unit raise {
  let t75 = @simp.asm_rewrite_tac(@list.List([]))
  let t74 = @tactics.repeat_tac(@tactics.match_mp_tac(halfatn_pos()))
  let t73 = @simp.rewrite_tac(@list.List([halfatn4(), @trivia.o_thm()]))
  let t76 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t73), t74), t75)
  halfatn4_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → real_of_num(0) <= halfatn4(x)"), t76))
}

///|
let halfatn4_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn4_pos")

///|
/// `Atn.halfatn4_pos`
pub fn halfatn4_pos() -> @kernel.Thm {
  halfatn4_pos_c.get()
}

///|
/// halfatn4_pos_eq
fn step_22() -> Unit raise {
  let t77 = @simp.rewrite_tac(@list.List([halfatn4(), @trivia.o_thm(), halfatn_pos_eq()]))
  halfatn4_pos_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, (real_of_num(0) <= halfatn4(x)) == (real_of_num(0) <= x)"), t77))
}

///|
let halfatn4_pos_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn4_pos_eq")

///|
/// `Atn.halfatn4_pos_eq`
pub fn halfatn4_pos_eq() -> @kernel.Thm {
  halfatn4_pos_eq_c.get()
}

///|
/// halfatn4_pos_lt_eq
fn step_23() -> Unit raise {
  let t78 = @simp.rewrite_tac(@list.List([halfatn4(), @trivia.o_thm(), halfatn_pos_lt_eq()]))
  halfatn4_pos_lt_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, (real_of_num(0) < halfatn4(x)) == (real_of_num(0) < x)"), t78))
}

///|
let halfatn4_pos_lt_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn4_pos_lt_eq")

///|
/// `Atn.halfatn4_pos_lt_eq`
pub fn halfatn4_pos_lt_eq() -> @kernel.Thm {
  halfatn4_pos_lt_eq_c.get()
}

///|
/// halfatn_mono_lt
fn step_24() -> Unit raise {
  let t111 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t109 = @simp.asm_simp_tac(@list.List([halfatn_pos(), halfatn_neg(), @calc_rat.real_arith(@term_syntax.parse_term("!((y : Real) < real_of_num(0)) → real_of_num(0) <= y"))]))
  let t108 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t110 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lte_trans()), t108), t109), @tactics.all_tac])
  let t107 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) < real_of_num(0)"))
  let t105 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t104 = @simp.rewrite_tac(@list.List([@equal.gsym(halfatn_odd())]))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < (b : Real)) == (-b < -a)"))])), t104), t105), @int.asm_arith_tac), @tactics.all_tac])
  let t103 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) < real_of_num(0)"))
  let t102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t100 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @realax.real_mul_sym(), @real.real_le_radd(), @equal.gsym(@real.real_le_square_abs())]))
  let t99 = @simp.asm_simp_tac(@list.List([@real.sqrt_pow_2(), @realarith.real_lt_imp_le(), pos_lemma(), @realax.real_add_ldistrib()]))
  let t98 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @real.real_le_square_abs(), @real.real_pow_mul()]))
  let t97 = @tactics.first_assum(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x95
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t94 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) == y && abs((x : Real)) == x"), fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s92 = @tactics.assume_tac(x91)
    fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s92(x93)
    }
  })
  let t90 = @list.List([@simp.simp_tac(@list.List([abs_lemma(), pos_lemma(), @real.sqrt_pos_lt()])), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, sqrt(real_of_num(1) + pow(a, 2)) == abs(sqrt(real_of_num(1) + pow(a, 2)))"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x87
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t86 = @simp.asm_rewrite_tac(@list.List([]))
  let t85 = @tactics.match_mp_tac(@real.real_let_add2())
  let t84 = @simp.rewrite_tac(@list.List([@realax.real_add_ldistrib(), @realarith.real_mul_rid()]))
  let t83 = @simp.simp_tac(@list.List([rat_lemma4_lt(), pos_lemma2()]))
  let t82 = @tactics.repeat_tac(@tactics.strip_tac)
  let t101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([halfatn()])), t82), t83), t84), t85), t86), t89), t90), t94), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t97), t98), t99), t100), @int.asm_arith_tac), @tactics.all_tac])
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x < y → halfatn(x) < halfatn(y)"), fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s80 = @tactics.assume_tac(x79)
    fn(x81 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s80(x81)
    }
  }), t101), t102), t103), t106), t107), t110), t111), @int.asm_arith_tac)
  halfatn_mono_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → halfatn(x) < halfatn(y)"), t112))
}

///|
let halfatn_mono_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_mono_lt")

///|
/// `Atn.halfatn_mono_lt`
pub fn halfatn_mono_lt() -> @kernel.Thm {
  halfatn_mono_lt_c.get()
}

///|
/// halfatn_mono
fn step_25() -> Unit raise {
  let t114 = @simp.asm_simp_tac(@list.List([halfatn_mono_lt()]))
  let t113 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.real_le_lt()])), t113), t114)
  halfatn_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x <= y → halfatn(x) <= halfatn(y)"), t115))
}

///|
let halfatn_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_mono")

///|
/// `Atn.halfatn_mono`
pub fn halfatn_mono() -> @kernel.Thm {
  halfatn_mono_c.get()
}

///|
/// atn_halfatn4
fn step_26() -> Unit raise {
  let t116 = @simp.rewrite_tac(@list.List([halfatn4(), @trivia.o_thm(), @equal.gsym(atn_half())]))
  let t117 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(16) * (x : Real) == real_of_num(2) * (real_of_num(2) * (real_of_num(2) * (real_of_num(2) * x)))"))])), t116)
  atn_halfatn4_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, atn(x) == real_of_num(16) * atn(halfatn4(x))"), t117))
}

///|
let atn_halfatn4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_halfatn4")

///|
/// `Atn.atn_halfatn4`
pub fn atn_halfatn4() -> @kernel.Thm {
  atn_halfatn4_c.get()
}

///|
/// halfatn4_bound
fn step_27() -> Unit raise {
  let t119 = @simp.rewrite_tac(@list.List([halfatn_bounds_abs()]))
  let t118 = @tactics.repeat_tac(@tactics.match_mp_tac(halfatn_half()))
  let t120 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([halfatn4(), @trivia.o_thm(), @calc_rat.real_arith(@term_syntax.parse_term("inv(real_of_num(8)) == real_of_num(1) / real_of_num(2) / real_of_num(2) / real_of_num(2)"))]))), t118), t119)
  halfatn4_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(halfatn4(x)) < inv(real_of_num(8))"), t120))
}

///|
let halfatn4_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn4_bound")

///|
/// `Atn.halfatn4_bound`
pub fn halfatn4_bound() -> @kernel.Thm {
  halfatn4_bound_c.get()
}

///|
/// atn_series_alt_sign
fn step_28() -> Unit raise {
  let t153 = @simp.asm_simp_tac(@list.List([@misc.from_0(), @series.atn_series()]))
  let t151 = @term_syntax.parse_term("0")
  let t152 = @tactics.map_every(fn(x148 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s149 = @tactics.exists_tac(x148)
    fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s149(x150)
    }
  }, @list.List([@term_syntax.parse_term("atn((x : Real))"), t151]))
  let t154 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_series_terms_tozero()), t152), t153)
  let t147 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t145 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le()]))
  let t146 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_div()), t145))
  let t144 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) * (x : Real) <= real_of_num(0)) == (real_of_num(0) <= x)"))]))
  let t143 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow(-real_of_num(1), 2) == real_of_num(1)")), @real.real_pow_one(), @realax.real_mul_lid()]))
  let t142 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t141 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()]))
  let t140 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 3 + (2 * n + 1) == (2 * n + 2) * 2"))]))
  let t138 = @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + n == 2 * n + 1"))
  let t139 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add()), t138]))
  let t155 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) * ((d : Real) / (e : Real) * (f : Real)) == a * d * (c * f / b / e)"))])), t139), t140), t141), t142), t143), t144), t146), t147)
  let t137 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le(), @real.real_abs_pos()]))
  let t136 = @tactics.match_mp_tac(@real.real_pow_mono_inv())
  let t135 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t133 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t134 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le()), t133), @tactics.all_tac])
  let t132 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t131 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t156 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.rat_lemma4()])), t131), t132), @tactics.conj_tac), t134), t135), @tactics.conj_tac), @list.List([@tactics.all_tac, @int.arith_tac])), t136), t137), @int.arith_tac), t155, t154])
  let t130 = @tactics.repeat_tac(@tactics.strip_tac)
  let t129 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_of_num_lt()])), @int.arith_tac), @tactics.all_tac])
  let t128 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(0) < real_of_num(2 * n + 3) && real_of_num(0) < real_of_num(2 * n + 1)"), fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.assume_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })
  let t124 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / (a : Real) * (b : Real) == b / a")), @calc_int.real_abs_num()]))
  let t123 = @simp.rewrite_tac(@list.List([@series.abs_neg_one_pow_v1(), @int.arith_rule(@term_syntax.parse_term("2 * ((n : Num) + 1) + 1 == 2 * n + 3"))]))
  let t122 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div()]))
  let t121 = @tactics.conv_tac(@pair.let_conv)
  let t157 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t121), t122), t123), t124), t128), t129), t130), t156)
  atn_series_alt_sign_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → LET((f : (Num) -> Real) => LET_END((∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially)), (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow(x, 2 * i + 1))"), t157))
}

///|
let atn_series_alt_sign_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_series_alt_sign")

///|
/// `Atn.atn_series_alt_sign`
pub fn atn_series_alt_sign() -> @kernel.Thm {
  atn_series_alt_sign_c.get()
}

///|
/// atn_poly_bound
fn step_29() -> Unit raise {
  let t165 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / (a : Real) * (b : Real) == b / a")), @calc_int.real_abs_num()]))
  let t164 = @simp.rewrite_tac(@list.List([@series.abs_neg_one_pow_v1(), @int.arith_rule(@term_syntax.parse_term("2 * ((n : Num) + 1) + 1 == 2 * n + 3"))]))
  let t163 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div()]))
  let t162 = @simp.asm_simp_tac(@list.List([@series.atn_infsum(), @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 - 1 == n"))]))
  let t161 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.conv_rule(@equal.depth_conv(@pair.let_conv), atn_series_alt_sign())])), @int.arith_tac), @tactics.all_tac])
  let t158 = @term_syntax.parse_term("(n : Num) + 1")
  let t159 = @term_syntax.parse_term("0")
  let t160 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow((x : Real), 2 * i + 1)"), t159, t158]), @series.alt_sign_abs_bound()))
  let t166 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t160), @tactics.ants_tac), t161), t162), t163), t164), t165)
  atn_poly_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, abs(x) < real_of_num(1) → abs(atn(x) - sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow(x, 2 * i + 1))) <= pow(abs(x), 2 * n + 3) / real_of_num(2 * n + 3)"), t166))
}

///|
let atn_poly_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_poly_bound")

///|
/// `Atn.atn_poly_bound`
pub fn atn_poly_bound() -> @kernel.Thm {
  atn_poly_bound_c.get()
}

///|
/// atn_poly_pos_upper_bound
fn step_30() -> Unit raise {
  let t191 = @simp.asm_rewrite_tac(@list.List([]))
  let t189 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 2 * (n - 1) + 3 == 2 * n + 1"))]))
  let t188 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"))]))
  let t190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @real.real_pow_one()])), t188), t189), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t187 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) / real_of_num(2 * n + 1) * pow((x : Real), 2 * n + 1) == pow(abs(x), 2 * (n - 1) + 3) / real_of_num(2 * (n - 1) + 3)"), fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s185 = @tactics.assume_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  })
  let t182 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t183 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_right(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 0 < n")), t182]))
  let t181 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @term_syntax.parse_term("(x : Real)")
  let t180 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) - 1"), t179]), atn_poly_bound()))
  let t177 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")), @transcendentals.atn_pos_le()]))
  let t175 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / real_of_num(1) * (x : Real) == x"))
  let t176 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @int.arith_rule(@term_syntax.parse_term("2 * 0 + 1 == 1")), @real.real_pow_1(), t175]))
  let t174 = @simp.asm_simp_tac(@list.List([@series.atn_infsum(), @iterate.numseg_sing(), @iterate.sum_sing()]))
  let t173 = @simp.asm_simp_tac(@list.List([@equal.conv_rule(@equal.depth_conv(@pair.let_conv), atn_series_alt_sign())]))
  let t172 = @term_syntax.parse_term("0")
  let t178 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow((x : Real), 2 * i + 1)"), t172]), @series.alt_sign_bound())), t173), t174), t176), t177), @tactics.all_tac])
  let t171 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t170 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"), fn(x167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s168 = @tactics.assume_tac(x167)
    fn(x169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s168(x169)
    }
  })
  let t192 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t170), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t171), t178), t180), t181), t183), t187), t190), t191), @calc_rat.real_arith_tac)
  atn_poly_pos_upper_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, EVEN(n) && real_of_num(0) <= x && x < real_of_num(1) → atn(x) <= sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow(x, 2 * i + 1))"), t192))
}

///|
let atn_poly_pos_upper_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_poly_pos_upper_bound")

///|
/// `Atn.atn_poly_pos_upper_bound`
pub fn atn_poly_pos_upper_bound() -> @kernel.Thm {
  atn_poly_pos_upper_bound_c.get()
}

///|
/// atn_poly_pos_lower_bound
fn step_31() -> Unit raise {
  let t212 = @simp.asm_rewrite_tac(@list.List([]))
  let t210 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 2 * (n - 1) + 3 == 2 * n + 1"))]))
  let t209 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"))]))
  let t211 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @equal.gsym(@arith.not_odd()), @real.real_pow_one()])), t209), t210), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t208 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) / real_of_num(2 * n + 1) * pow((x : Real), 2 * n + 1) == -(pow(abs(x), 2 * (n - 1) + 3) / real_of_num(2 * (n - 1) + 3))"), fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s206 = @tactics.assume_tac(x205)
    fn(x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s206(x207)
    }
  })
  let t203 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t204 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_right(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 0 < n")), t203]))
  let t202 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @term_syntax.parse_term("(x : Real)")
  let t201 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) - 1"), t200]), atn_poly_bound()))
  let t198 = @simp.asm_rewrite_tac(@list.List([@arith.odd()]))
  let t199 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("ODD((n : Num))")), t198), @tactics.all_tac])
  let t197 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t196 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"), fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s194 = @tactics.assume_tac(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  })
  let t213 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t196), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t197), t199), t201), t202), t204), t208), t211), t212), @calc_rat.real_arith_tac)
  atn_poly_pos_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ODD(n) && real_of_num(0) <= x && x < real_of_num(1) → sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow(x, 2 * i + 1)) <= atn(x)"), t213))
}

///|
let atn_poly_pos_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_poly_pos_lower_bound")

///|
/// `Atn.atn_poly_pos_lower_bound`
pub fn atn_poly_pos_lower_bound() -> @kernel.Thm {
  atn_poly_pos_lower_bound_c.get()
}

///|
/// atn_halfatn4_pos_upper_bound
fn step_32() -> Unit raise {
  let t215 = @simp.asm_simp_tac(@list.List([halfatn4_pos(), halfatn4_bound(), @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < inv(real_of_num(8)) → x < real_of_num(1)"))]))
  let t214 = @tactics.match_mp_tac(atn_poly_pos_upper_bound())
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t214), t215)
  atn_halfatn4_pos_upper_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, EVEN(n) && real_of_num(0) <= x → atn(halfatn4(x)) <= sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow(halfatn4(x), 2 * i + 1))"), t216))
}

///|
let atn_halfatn4_pos_upper_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_halfatn4_pos_upper_bound")

///|
/// `Atn.atn_halfatn4_pos_upper_bound`
pub fn atn_halfatn4_pos_upper_bound() -> @kernel.Thm {
  atn_halfatn4_pos_upper_bound_c.get()
}

///|
/// atn_halfatn4_pos_lower_bound
fn step_33() -> Unit raise {
  let t218 = @simp.asm_simp_tac(@list.List([halfatn4_pos(), halfatn4_bound(), @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < inv(real_of_num(8)) → x < real_of_num(1)"))]))
  let t217 = @tactics.match_mp_tac(atn_poly_pos_lower_bound())
  let t219 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t217), t218)
  atn_halfatn4_pos_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ODD(n) && real_of_num(0) <= x → sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 1) * pow(halfatn4(x), 2 * i + 1)) <= atn(halfatn4(x))"), t219))
}

///|
let atn_halfatn4_pos_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_halfatn4_pos_lower_bound")

///|
/// `Atn.atn_halfatn4_pos_lower_bound`
pub fn atn_halfatn4_pos_lower_bound() -> @kernel.Thm {
  atn_halfatn4_pos_lower_bound_c.get()
}

///|
/// real_taylor_atn_halfatn4
fn step_34() -> Unit raise {
  let t239 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t240 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), t239), @int.arith_tac)
  let t238 = @simp.asm_simp_tac(@list.List([@real.real_abs_pos(), @realarith.real_lt_imp_le()]))
  let t237 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t241 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_inv_pow()])), t237), t238), t240])
  let t236 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t242 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_inv_mul(), @realax.real_div()])), t236), @tactics.conj_tac), t241)
  let t235 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) / (c : Real)) == a / c * b"))]))
  let t234 = @simp.asm_rewrite_tac(@list.List([]))
  let t232 = @term_syntax.parse_term("(y : Real)")
  let t233 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t232]), atn_poly_bound()))
  let t243 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) < real_of_num(1)"), fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s230 = @tactics.assume_tac(x229)
    fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s230(x231)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t233), t234), t235), t242])
  let t228 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((y : Real)), 2 * (n : Num) + 3) / real_of_num(2 * n + 3)"))
  let t227 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t225 = @simp.rewrite_tac(@list.List([halfatn4_bound()]))
  let t226 = @list.List([@tactics.then_tac(@simp.expand_tac("y"), t225), @tactics.all_tac])
  let t224 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) < inv(real_of_num(8))"), fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s222 = @tactics.assume_tac(x221)
    fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s222(x223)
    }
  })
  let t220 = @simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == halfatn4((x : Real))"))
  let t244 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t220), t224), t226), t227), t228), @tactics.conj_tac), t243)
  real_taylor_atn_halfatn4_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, abs(atn(halfatn4(x)) - sum(op_dot_dot(0, n), (j : Num) => pow(-real_of_num(1), j) * (pow(halfatn4(x), 2 * j + 1) / real_of_num(2 * j + 1)))) <= inv(pow(real_of_num(8), 2 * n + 3) * real_of_num(2 * n + 3))"), t244))
}

///|
let real_taylor_atn_halfatn4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_taylor_atn_halfatn4")

///|
/// `Atn.real_taylor_atn_halfatn4`
pub fn real_taylor_atn_halfatn4() -> @kernel.Thm {
  real_taylor_atn_halfatn4_c.get()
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
