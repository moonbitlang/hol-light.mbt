// Translated from upstream IEEE/fixed_thms.hl; edit this file directly.

///|
/// FFORMAT_SPLIT
fn step_1() -> Unit raise {
  fformat_split_c.set(@class.taut(@term_syntax.parse_term("∀ fmt : Fformat, dest_fformat(fmt) == (FST(dest_fformat(fmt)), FST(SND(dest_fformat(fmt))), SND(SND(dest_fformat(fmt))))")))
}

///|
let fformat_split_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_SPLIT")

///|
/// `FFORMAT_SPLIT`
pub fn fformat_split() -> @kernel.Thm {
  fformat_split_c.get()
}

///|
/// FFORMAT_VALID_IMP_RADIX_LT_1
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@fixed.is_valid_fformat()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), @int.arith_tac)
  fformat_valid_imp_radix_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ e : Int, is_valid_fformat((r, p, e)) → 1 < FST((r, p, e))"), t2))
}

///|
let fformat_valid_imp_radix_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_VALID_IMP_RADIX_LT_1")

///|
/// `FFORMAT_VALID_IMP_RADIX_LT_1`
pub fn fformat_valid_imp_radix_lt_1() -> @kernel.Thm {
  fformat_valid_imp_radix_lt_1_c.get()
}

///|
/// FFORMAT_VALID_IMP_RADIX_EVEN
fn step_3() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([]))
  let t3 = @simp.rewrite_tac(@list.List([@fixed.is_valid_fformat()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3), t4)
  fformat_valid_imp_radix_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ e : Int, is_valid_fformat((r, p, e)) → EVEN(FST((r, p, e)))"), t5))
}

///|
let fformat_valid_imp_radix_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_VALID_IMP_RADIX_EVEN")

///|
/// `FFORMAT_VALID_IMP_RADIX_EVEN`
pub fn fformat_valid_imp_radix_even() -> @kernel.Thm {
  fformat_valid_imp_radix_even_c.get()
}

///|
/// FFORMAT_VALID_IMP_PREC_LT_0
fn step_4() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  let t6 = @simp.rewrite_tac(@list.List([@fixed.is_valid_fformat()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6), t7)
  fformat_valid_imp_prec_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ e : Int, is_valid_fformat((r, p, e)) → 0 < FST(SND((r, p, e)))"), t8))
}

///|
let fformat_valid_imp_prec_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_VALID_IMP_PREC_LT_0")

///|
/// `FFORMAT_VALID_IMP_PREC_LT_0`
pub fn fformat_valid_imp_prec_lt_0() -> @kernel.Thm {
  fformat_valid_imp_prec_lt_0_c.get()
}

///|
/// FFORMAT_VALID
fn step_5() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([@fixed.fformat_typbij()]))
  fformat_valid_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, is_valid_fformat(dest_fformat(fmt))"), t9))
}

///|
let fformat_valid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_VALID")

///|
/// `FFORMAT_VALID`
pub fn fformat_valid() -> @kernel.Thm {
  fformat_valid_c.get()
}

///|
/// FFORMAT_RADIX_LT_1
fn step_6() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([fformat_valid()]))
  let t11 = @tactics.match_mp_tac(fformat_valid_imp_radix_lt_1())
  let t10 = @simp.once_rewrite_tac(@list.List([fformat_split()]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fr()]))), t10), t11), t12)
  fformat_radix_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, 1 < fr(fmt)"), t13))
}

///|
let fformat_radix_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_LT_1")

///|
/// `FFORMAT_RADIX_LT_1`
pub fn fformat_radix_lt_1() -> @kernel.Thm {
  fformat_radix_lt_1_c.get()
}

///|
/// FFORMAT_RADIX_LT_0
fn step_7() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([fformat_radix_lt_1()]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 0 < x")))), t14)
  fformat_radix_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, 0 < fr(fmt)"), t15))
}

///|
let fformat_radix_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_LT_0")

///|
/// `FFORMAT_RADIX_LT_0`
pub fn fformat_radix_lt_0() -> @kernel.Thm {
  fformat_radix_lt_0_c.get()
}

///|
/// FFORMAT_RADIX_NE_0
fn step_8() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([fformat_radix_lt_0()]))
  let t16 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → !(x == 0)")))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))), t16), t17)
  fformat_radix_ne_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, !(real_of_num(fr(fmt)) == real_of_num(0))"), t18))
}

///|
let fformat_radix_ne_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_NE_0")

///|
/// `FFORMAT_RADIX_NE_0`
pub fn fformat_radix_ne_0() -> @kernel.Thm {
  fformat_radix_ne_0_c.get()
}

///|
/// FFORMAT_RADIX_EVEN
fn step_9() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([fformat_valid()]))
  let t20 = @tactics.match_mp_tac(fformat_valid_imp_radix_even())
  let t19 = @simp.once_rewrite_tac(@list.List([fformat_split()]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fr()]))), t19), t20), t21)
  fformat_radix_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, EVEN(fr(fmt))"), t22))
}

///|
let fformat_radix_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_EVEN")

///|
/// `FFORMAT_RADIX_EVEN`
pub fn fformat_radix_even() -> @kernel.Thm {
  fformat_radix_even_c.get()
}

///|
/// FFORMAT_PREC_LT_0
fn step_10() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([fformat_valid()]))
  let t24 = @tactics.match_mp_tac(fformat_valid_imp_prec_lt_0())
  let t23 = @simp.once_rewrite_tac(@list.List([fformat_split()]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fp()]))), t23), t24), t25)
  fformat_prec_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, 0 < fp(fmt)"), t26))
}

///|
let fformat_prec_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_PREC_LT_0")

///|
/// `FFORMAT_PREC_LT_0`
pub fn fformat_prec_lt_0() -> @kernel.Thm {
  fformat_prec_lt_0_c.get()
}

///|
/// FFORMAT_PREC_MINUS_1
fn step_11() -> Unit raise {
  let t29 = @simp.rewrite_tac(@list.List([fformat_prec_lt_0()]))
  let t28 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == (0 < n)"))]))
  let t27 = @simp.rewrite_tac(@list.List([@int.int_of_num_le()]))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(int_of_num(0) <= (x : Int) - int_of_num(1)) == (int_of_num(1) <= x)"))])), t27), t28), t29)
  fformat_prec_minus_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, int_of_num(0) <= int_of_num(fp(fmt)) - int_of_num(1)"), t30))
}

///|
let fformat_prec_minus_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_PREC_MINUS_1")

///|
/// `FFORMAT_PREC_MINUS_1`
pub fn fformat_prec_minus_1() -> @kernel.Thm {
  fformat_prec_minus_1_c.get()
}

///|
/// FFORMAT_PREC_IPOW_EQ_EXP
fn step_12() -> Unit raise {
  let t32 = @simp.rewrite_tac(@list.List([fformat_prec_lt_0()]))
  let t31 = @tactics.match_mp_tac(@common.ipow_eq_exp_p())
  let t33 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t31), t32)
  fformat_prec_ipow_eq_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ipow(real_of_num(fr(fmt)), int_of_num(fp(fmt)) - int_of_num(1)) == real_of_num(EXP(fr(fmt), fp(fmt) - 1))"), t33))
}

///|
let fformat_prec_ipow_eq_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_PREC_IPOW_EQ_EXP")

///|
/// `FFORMAT_PREC_IPOW_EQ_EXP`
pub fn fformat_prec_ipow_eq_exp() -> @kernel.Thm {
  fformat_prec_ipow_eq_exp_c.get()
}

///|
/// FFORMAT_RADIX_IPOW_LE_0
fn step_13() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([fformat_radix_lt_0()]))
  let t36 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t35 = @tactics.match_mp_tac(@common.ipow_lt_0())
  let t34 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t34), t35), t36), t37)
  fformat_radix_ipow_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ e : Int, real_of_num(0) <= ipow(real_of_num(fr(fmt)), e)"), t38))
}

///|
let fformat_radix_ipow_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_IPOW_LE_0")

///|
/// `FFORMAT_RADIX_IPOW_LE_0`
pub fn fformat_radix_ipow_le_0() -> @kernel.Thm {
  fformat_radix_ipow_le_0_c.get()
}

///|
/// FFORMAT_RADIX_IPOW_LT_0
fn step_14() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([fformat_radix_lt_0()]))
  let t40 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t39 = @tactics.match_mp_tac(@common.ipow_lt_0())
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t39), t40), t41)
  fformat_radix_ipow_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ e : Int, real_of_num(0) < ipow(real_of_num(fr(fmt)), e)"), t42))
}

///|
let fformat_radix_ipow_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_IPOW_LT_0")

///|
/// `FFORMAT_RADIX_IPOW_LT_0`
pub fn fformat_radix_ipow_lt_0() -> @kernel.Thm {
  fformat_radix_ipow_lt_0_c.get()
}

///|
/// FFORMAT_RADIX_IPOW_NEQ_0
fn step_15() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([fformat_radix_lt_0()]))
  let t45 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t44 = @tactics.match_mp_tac(@common.ipow_lt_0())
  let t43 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))")))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t43), t44), t45), t46)
  fformat_radix_ipow_neq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ e : Int, !(ipow(real_of_num(fr(fmt)), e) == real_of_num(0))"), t47))
}

///|
let fformat_radix_ipow_neq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_IPOW_NEQ_0")

///|
/// `FFORMAT_RADIX_IPOW_NEQ_0`
pub fn fformat_radix_ipow_neq_0() -> @kernel.Thm {
  fformat_radix_ipow_neq_0_c.get()
}

///|
/// FFORMAT_RADIX_IPOW_ADD_EXP
fn step_16() -> Unit raise {
  let t49 = @simp.rewrite_tac(@list.List([fformat_radix_ne_0()]))
  let t48 = @tactics.match_mp_tac(@common.ipow_add_exp())
  let t50 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t48), t49)
  fformat_radix_ipow_add_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ u : Int, ∀ v : Int, ipow(real_of_num(fr(fmt)), u) * ipow(real_of_num(fr(fmt)), v) == ipow(real_of_num(fr(fmt)), u + v)"), t50))
}

///|
let fformat_radix_ipow_add_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FFORMAT_RADIX_IPOW_ADD_EXP")

///|
/// `FFORMAT_RADIX_IPOW_ADD_EXP`
pub fn fformat_radix_ipow_add_exp() -> @kernel.Thm {
  fformat_radix_ipow_add_exp_c.get()
}

///|
/// FIXED_NEG_SYM
fn step_17() -> Unit raise {
  let t55 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t54 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t53 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t52 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t51 = @simp.rewrite_tac(@list.List([@fixed.fixed()]))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t51), t52), t53), t54), t55)
  fixed_neg_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, IN(x, fixed(fmt)) == IN(-x, fixed(fmt))"), t56))
}

///|
let fixed_neg_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_NEG_SYM")

///|
/// `FIXED_NEG_SYM`
pub fn fixed_neg_sym() -> @kernel.Thm {
  fixed_neg_sym_c.get()
}

///|
/// FIXED_FINF_IN_FIXED
fn step_18() -> Unit raise {
  let t81 = @tactics.use_then("infixed", fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let infixed = x79
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_neg_sym())]))(infixed)]))
  })
  let t78 = @simp.asm_rewrite_tac(@list.List([]))
  let t71 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_lt_0())
  let t72 = @simp.rewrite_rule(@list.List([@equal.gsym(@real.real_of_num_lt())]))(t71)
  let t73 = @drule.match_mp(@common.ipow_lt_0())(t72)
  let t74 = @bool.spec(@term_syntax.parse_term("fe((fmt : Fformat))"), t73)
  let t75 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))(t74)
  let t76 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@equal.gsym(@real.real_abs_refl())]))(t75)]))
  let t70 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Int) - (y : Int) + ((z : Int) - x + y) == z"))]))
  let t68 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ne_0())
  let t69 = @simp.rewrite_tac(@list.List([@drule.match_mp(@common.ipow_add_exp())(t68)]))
  let t66 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_prec_lt_0())
  let t67 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr((fmt : Fformat))"), @common.ipow_eq_exp_p()))(t66))]))
  let t65 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) <= x"))]))
  let t64 = @tactics.exists_tac(@term_syntax.parse_term("EXP(fr((fmt : Fformat)), fp(fmt) - 1)"))
  let t63 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t62 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t61 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t77 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.finf(), @fixed.fixed()])), t61), t62), t63), t64), t65), t67), t69), t70), t76), @tactics.all_tac])
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("IN(finf((fmt : Fformat)), fixed(fmt))"), fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s59 = ((x57 : @kernel.Thm) => @tactics.label_tac("infixed", x57))(x58)
    fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s59(x60)
    }
  })), t77), t78), t81)
  fixed_finf_in_fixed_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, IN(finf(fmt), fixed(fmt)) && IN(-finf(fmt), fixed(fmt))"), t82))
}

///|
let fixed_finf_in_fixed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FINF_IN_FIXED")

///|
/// `FIXED_FINF_IN_FIXED`
pub fn fixed_finf_in_fixed() -> @kernel.Thm {
  fixed_finf_in_fixed_c.get()
}

///|
/// FIXED_ZERO_IN_FIXED
fn step_19() -> Unit raise {
  let t86 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t85 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t84 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t83 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t87 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fixed()]))), t83), t84), t85), t86), @int.arith_tac)
  fixed_zero_in_fixed_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, IN(real_of_num(0), fixed(fmt))"), t87))
}

///|
let fixed_zero_in_fixed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_ZERO_IN_FIXED")

///|
/// `FIXED_ZERO_IN_FIXED`
pub fn fixed_zero_in_fixed() -> @kernel.Thm {
  fixed_zero_in_fixed_c.get()
}

///|
/// FIXED_FULP_IN_FIXED
fn step_20() -> Unit raise {
  let t95 = @term_syntax.parse_term("fe((fmt : Fformat)) - int_of_num(fp(fmt)) + int_of_num(1)")
  let t96 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t95]), fformat_radix_ipow_le_0())
  let t97 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(t96)])), @int.arith_tac)
  let t94 = @simp.rewrite_tac(@list.List([fformat_radix_ne_0()]))
  let t93 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t98 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@common.exp_le_1()), t93), t94), t97])
  let t92 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t91 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t90 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t89 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t88 = @simp.rewrite_tac(@list.List([@fixed.fixed()]))
  let t99 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fulp()]))), t88), t89), t90), t91), t92), @tactics.conj_tac), t98)
  fixed_fulp_in_fixed_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, IN(fulp(fmt), fixed(fmt))"), t99))
}

///|
let fixed_fulp_in_fixed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FULP_IN_FIXED")

///|
/// `FIXED_FULP_IN_FIXED`
pub fn fixed_fulp_in_fixed() -> @kernel.Thm {
  fixed_fulp_in_fixed_c.get()
}

///|
/// FIXED_FINF_BOUNDS
fn step_21() -> Unit raise {
  let t142 = @simp.asm_rewrite_tac(@list.List([]))
  let t141 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(z : Real) <= abs(z)"))]))
  let t140 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t143 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t140), t141), t142)
  let t139 = @simp.asm_rewrite_tac(@list.List([]))
  let t138 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(z : Real) <= abs(z)"))]))
  let t137 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t136 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) <= (y : Real)) == (-y <= x)"))])), t136), t137), t138), t139), t143])
  let t134 = @simp.asm_rewrite_tac(@list.List([]))
  let t133 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t132 = @simp.rewrite_tac(@list.List([fformat_prec_ipow_eq_exp()]))
  let t131 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t130 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t129 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) * (y : Real) <= (z : Real) * y) == (y * x <= y * z)"))]))
  let t128 = @simp.gen_rewrite_tac(fn(x127 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s122 = @equal.rand_conv(x121)
      fn(x123 : @kernel.Term) -> @kernel.Thm raise {
        s122(x123)
      }
    })((fn(x124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s125 = @equal.once_depth_conv(x124)
      fn(x126 : @kernel.Term) -> @kernel.Thm raise {
        s125(x126)
      }
    })(x127))
  }, @list.List([@equal.gsym(fformat_radix_ipow_add_exp())]))
  let t120 = @simp.gen_rewrite_tac(fn(x119 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x113 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s114 = @equal.rand_conv(x113)
      fn(x115 : @kernel.Term) -> @kernel.Thm raise {
        s114(x115)
      }
    })((fn(x116 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s117 = @equal.once_depth_conv(x116)
      fn(x118 : @kernel.Term) -> @kernel.Thm raise {
        s117(x118)
      }
    })(x119))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("fe((fmt : Fformat)) == int_of_num(fp(fmt)) - int_of_num(1) + (fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))]))
  let t135 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.finf()])), t120), t128), t129), t130), t131), t132), t133), t134), @tactics.all_tac])
  let t112 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((f : Num)) * ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1)) <= finf(fmt)"), fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s110 = ((x108 : @kernel.Thm) => @tactics.label_tac("leqfinf", x108))(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  })
  let t107 = @tactics.disch_then(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x100
    let t103 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(thm)
    let t104 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t103)
    let t105 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t104)
    let t106 = @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(t105)
    @tactics.choose_then((x102 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["frac1", "frac2"]), x102))(t106)
  })
  let t145 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t107), t112), t135), @tactics.conj_tac), t144)
  fixed_finf_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, IN(x, fixed(fmt)) → -finf(fmt) <= x && x <= finf(fmt)"), t145))
}

///|
let fixed_finf_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FINF_BOUNDS")

///|
/// `FIXED_FINF_BOUNDS`
pub fn fixed_finf_bounds() -> @kernel.Thm {
  fixed_finf_bounds_c.get()
}

///|
/// FIXED_FRAC_LT_0
fn step_22() -> Unit raise {
  let t156 = @tactics.use_then("a1", fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let a1 = x151
    @tactics.use_then("a3", fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let a3 = x153
      let t155 = @bool.conj(a3, @simp.once_rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((u : Real) == real_of_num(0)) == !(abs(u) == real_of_num(0))"))]))(a1))
      @simp.rewrite_tac(@list.List([@drule.match_mp(@common.real_mult_not_0())(t155)]))
    })
  })
  let t150 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t149 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((f : Num) == 0) → 0 < f")))
  let t148 = @tactics.disch_then(fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x146
    @common.label_conjuncts_tac(@list.List(["a1", "a2", "a3"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(thm))
  })
  let t157 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t148), t149), t150), t156)
  fixed_frac_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ u : Real, ∀ f : Num, !(u == real_of_num(0)) && is_frac(fmt, u, f) → 0 < f"), t157))
}

///|
let fixed_frac_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FRAC_LT_0")

///|
/// `FIXED_FRAC_LT_0`
pub fn fixed_frac_lt_0() -> @kernel.Thm {
  fixed_frac_lt_0_c.get()
}

///|
/// FIXED_FF_EXISTS
fn step_23() -> Unit raise {
  let t176 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @tactics.exists_tac(@term_syntax.parse_term("(f : Num)"))
  let t174 = @tactics.use_then("xfixed", fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xfixed = x166
    let t171 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(xfixed)
    let t172 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t171)
    let t173 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t172)
    @tactics.choose_then(fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s169 = @tactics.assume_tac(x168)
      fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s169(x170)
      }
    })(t173)
  })
  let t165 = @simp.rewrite_tac(@list.List([@fixed.ff()]))
  let t164 = @simp.rewrite_tac(@list.List([]))
  let t163 = @tactics.exists_tac(@term_syntax.parse_term("ff((fmt : Fformat), (x : Real))"))
  let t162 = @tactics.disch_then(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s160 = ((x158 : @kernel.Thm) => @tactics.label_tac("xfixed", x158))(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  })
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t162), t163), t164), t165), @canon.select_elim_tac), t174), t175), t176)
  fixed_ff_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, IN(x, fixed(fmt)) → (∃ f : Num, ff(fmt, x) == f && is_frac(fmt, x, f))"), t177))
}

///|
let fixed_ff_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_EXISTS")

///|
/// `FIXED_FF_EXISTS`
pub fn fixed_ff_exists() -> @kernel.Thm {
  fixed_ff_exists_c.get()
}

///|
/// FIXED_FF_UNIQUE
fn step_24() -> Unit raise {
  let t188 = @tactics.use_then("f2frac", fn(x186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let f2frac = x186
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(f2frac))
  })
  let t189 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("f1frac", fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let f1frac = x184
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(f1frac))
  }), t188), @int.asm_arith_tac)
  let t183 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t190 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))"))), t183), t189])
  let t182 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t181 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t180 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t179 = @tactics.disch_then((x178 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["f1frac", "f2frac"]), x178))
  let t191 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t179), t180), t181), t182), @tactics.conj_tac), t190)
  fixed_ff_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ f1 : Num, ∀ f2 : Num, is_frac(fmt, x, f1) && is_frac(fmt, x, f2) → f1 == f2"), t191))
}

///|
let fixed_ff_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_UNIQUE")

///|
/// `FIXED_FF_UNIQUE`
pub fn fixed_ff_unique() -> @kernel.Thm {
  fixed_ff_unique_c.get()
}

///|
/// FIXED_FULP_LE_0
fn step_25() -> Unit raise {
  let t192 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_le_0())]))
  let t193 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fulp()]))), t192)
  fixed_fulp_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, real_of_num(0) <= fulp(fmt)"), t193))
}

///|
let fixed_fulp_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FULP_LE_0")

///|
/// `FIXED_FULP_LE_0`
pub fn fixed_fulp_le_0() -> @kernel.Thm {
  fixed_fulp_le_0_c.get()
}

///|
/// FIXED_FULP_LT_0
fn step_26() -> Unit raise {
  let t194 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t195 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fulp()]))), t194)
  fixed_fulp_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, real_of_num(0) < fulp(fmt)"), t195))
}

///|
let fixed_fulp_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FULP_LT_0")

///|
/// `FIXED_FULP_LT_0`
pub fn fixed_fulp_lt_0() -> @kernel.Thm {
  fixed_fulp_lt_0_c.get()
}

///|
/// FIXED_FULP_LE_FINF
fn step_27() -> Unit raise {
  let t229 = @simp.rewrite_tac(@list.List([@fixed.finf()]))
  let t228 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Int) - (y : Int) + ((z : Int) - x + y) == z"))]))
  let t226 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ne_0())
  let t227 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr((fmt : Fformat)))"), @common.ipow_add_exp()))(t226)]))
  let t225 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_prec_lt_0())
  let t230 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr((fmt : Fformat))"), @common.ipow_eq_exp_p()))(t225))])), t227), t228), t229), @int.arith_tac)
  let t223 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_le_0())]))
  let t220 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_prec_lt_0())]))
  let t221 = @tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (n : Num) → 0 <= n - 1")))), t220)
  let t219 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ne_0())
  let t222 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@realax.real_of_num_eq()]))(t219)), @int.asm_arith_tac), t221])
  let t218 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("fr((fmt : Fformat))"), @arith.le_exp())]))
  let t217 = @simp.gen_rewrite_tac(fn(x216 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x210 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s211 = @equal.rator_conv(x210)
      fn(x212 : @kernel.Term) -> @kernel.Thm raise {
        s211(x212)
      }
    })((fn(x213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s214 = @equal.rand_conv(x213)
      fn(x215 : @kernel.Term) -> @kernel.Thm raise {
        s214(x215)
      }
    })(x216))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("1 == EXP(fr((fmt : Fformat)), 0)"))]))
  let t224 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t217), t218), @class.cond_cases_tac), t222), t223])
  let t209 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t231 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x208 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x204 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s199 = @equal.rator_conv(x198)
        fn(x200 : @kernel.Term) -> @kernel.Thm raise {
          s199(x200)
        }
      })((fn(x201 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s202 = @equal.rand_conv(x201)
        fn(x203 : @kernel.Term) -> @kernel.Thm raise {
          s202(x203)
        }
      })(x204))
    })((fn(x205 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s206 = @equal.once_depth_conv(x205)
      fn(x207 : @kernel.Term) -> @kernel.Thm raise {
        s206(x207)
      }
    })(x208))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))])), t209), @tactics.conj_tac), t224), t230])
  let t197 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(EXP(fr((fmt : Fformat)), fp(fmt) - 1)) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t196 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t232 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fixed.fulp()]))), t196), t197), @tactics.conj_tac), t231)
  fixed_fulp_le_finf_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, fulp(fmt) <= finf(fmt)"), t232))
}

///|
let fixed_fulp_le_finf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FULP_LE_FINF")

///|
/// `FIXED_FULP_LE_FINF`
pub fn fixed_fulp_le_finf() -> @kernel.Thm {
  fixed_fulp_le_finf_c.get()
}

///|
/// FIXED_FF_LE
fn step_28() -> Unit raise {
  let t249 = @tactics.use_then("ffisfrac", fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ffisfrac = x247
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(ffisfrac)]))
  })
  let t245 = @tactics.use_then("xfixed", fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xfixed = x243
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(xfixed)]))
  })
  let t246 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), @canon.select_elim_tac), t245), @tactics.all_tac])
  let t242 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), (x : Real), ff(fmt, x))"), fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s240 = ((x238 : @kernel.Thm) => @tactics.label_tac("ffisfrac", x238))(x239)
    fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s240(x241)
    }
  })
  let t237 = @tactics.disch_then(fn(x234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s235 = ((x233 : @kernel.Thm) => @tactics.label_tac("xfixed", x233))(x234)
    fn(x236 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s235(x236)
    }
  })
  let t250 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t237), t242), t246), t249)
  fixed_ff_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, is_fixed(fmt, x) → ff(fmt, x) <= EXP(fr(fmt), fp(fmt) - 1)"), t250))
}

///|
let fixed_ff_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_LE")

///|
/// `FIXED_FF_LE`
pub fn fixed_ff_le() -> @kernel.Thm {
  fixed_ff_le_c.get()
}

///|
/// FIXED_FF_LT
fn step_29() -> Unit raise {
  let t280 = @simp.asm_rewrite_tac(@list.List([]))
  let t279 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.finf())]))
  let t278 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t276 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ne_0())
  let t277 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr((fmt : Fformat)))"), @common.ipow_add_exp()))(t276)]))
  let t275 = @list.List([@simp.rewrite_tac(@list.List([fformat_radix_ipow_lt_0()])), @tactics.all_tac])
  let t274 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"), fn(x272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x272
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@real.real_lt_rmul_eq())(thm))]))
  })
  let t270 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_prec_lt_0())
  let t271 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr((fmt : Fformat))"), @common.ipow_eq_exp_p()))(t270))]))
  let t269 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt())]))
  let t268 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(ff((fmt : Fformat), (x : Real))) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1)) < finf(fmt)"), fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s266 = @tactics.assume_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  })
  let t264 = @tactics.remove_then("ffisfrac", fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ffisfrac = x262
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(ffisfrac))
  })
  let t260 = @tactics.use_then("xfixed", fn(x258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xfixed = x258
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(xfixed)]))
  })
  let t261 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), @canon.select_elim_tac), t260), @tactics.all_tac])
  let t257 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), (x : Real), ff(fmt, x))"), fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s255 = ((x253 : @kernel.Thm) => @tactics.label_tac("ffisfrac", x253))(x254)
    fn(x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s255(x256)
    }
  })
  let t252 = @tactics.disch_then((x251 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xfixed", "absxlt"]), x251))
  let t281 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t252), t257), t261), t264), t268), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t269), t271), t274), t275), t277), t278), t279), t280)
  fixed_ff_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, is_fixed(fmt, x) && abs(x) < finf(fmt) → ff(fmt, x) < EXP(fr(fmt), fp(fmt) - 1)"), t281))
}

///|
let fixed_ff_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_LT")

///|
/// `FIXED_FF_LT`
pub fn fixed_ff_lt() -> @kernel.Thm {
  fixed_ff_lt_c.get()
}

///|
/// FIXED_FF_FINF
fn step_30() -> Unit raise {
  let t315 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t314 = @simp.rewrite_tac(@list.List([@fixed.finf()]))
  let t316 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)"))), t314), t315), @tactics.all_tac])
  let t313 = @tactics.subgoal_then(@term_syntax.parse_term("finf((fmt : Fformat)) == abs(finf(fmt))"), fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x304
    @simp.gen_rewrite_tac(fn(x312 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x306 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s307 = @equal.rand_conv(x306)
        fn(x308 : @kernel.Term) -> @kernel.Thm raise {
          s307(x308)
        }
      })((fn(x309 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s310 = @equal.once_depth_conv(x309)
        fn(x311 : @kernel.Term) -> @kernel.Thm raise {
          s310(x311)
        }
      })(x312))
    }, @list.List([thm]))
  })
  let t303 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.finf())]))
  let t302 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t300 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ne_0())
  let t301 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr((fmt : Fformat)))"), @common.ipow_add_exp()))(t300)]))
  let t299 = @list.List([@simp.rewrite_tac(@list.List([fformat_radix_ipow_neq_0()])), @tactics.all_tac])
  let t298 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t297 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t295 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_prec_lt_0())
  let t296 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr((fmt : Fformat))"), @common.ipow_eq_exp_p()))(t295))]))
  let t294 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t293 = @tactics.remove_then("ffisfrac", fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ffisfrac = x291
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(ffisfrac))
  })
  let t287 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(fixed_finf_in_fixed())
  let t288 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t287)
  let t289 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t288)]))
  let t290 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), @canon.select_elim_tac), t289), @tactics.all_tac])
  let t286 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), finf(fmt), ff(fmt, finf(fmt)))"), fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s284 = ((x282 : @kernel.Thm) => @tactics.label_tac("ffisfrac", x282))(x283)
    fn(x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s284(x285)
    }
  })
  let t317 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t286), t290), t293), t294), t296), t297), t298), @tactics.conj_tac), t299), t301), t302), t303), t313), t316), @int.asm_arith_tac)
  fixed_ff_finf_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ff(fmt, finf(fmt)) == EXP(fr(fmt), fp(fmt) - 1)"), t317))
}

///|
let fixed_ff_finf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_FINF")

///|
/// `FIXED_FF_FINF`
pub fn fixed_ff_finf() -> @kernel.Thm {
  fixed_ff_finf_c.get()
}

///|
/// FIXED_FF_NEG
fn step_31() -> Unit raise {
  let t354 = @simp.asm_rewrite_tac(@list.List([]))
  let t353 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t352 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Fformat)"))
  let t351 = @tactics.match_mp_tac(fixed_ff_unique())
  let t349 = @tactics.use_then("xfixed", fn(x347 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xfixed_1 = x347
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(xfixed_1)]))
  })
  let t346 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.is_frac())]))
  let t345 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t344 = @simp.gen_rewrite_tac(fn(x343 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x337 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s338 = @equal.rand_conv(x337)
      fn(x339 : @kernel.Term) -> @kernel.Thm raise {
        s338(x339)
      }
    })((fn(x340 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s341 = @equal.once_depth_conv(x340)
      fn(x342 : @kernel.Term) -> @kernel.Thm raise {
        s341(x342)
      }
    })(x343))
  }, @list.List([@fixed.is_frac()]))
  let t350 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), t344), t345), t346), @canon.select_elim_tac), t349), @tactics.all_tac])
  let t336 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), (x : Real), ff(fmt, -x))"), fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s334 = ((x332 : @kernel.Thm) => @tactics.label_tac("ffnegisfrac", x332))(x333)
    fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s334(x335)
    }
  })
  let t330 = @tactics.use_then("xfixed", fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xfixed = x328
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(xfixed)]))
  })
  let t331 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), @canon.select_elim_tac), t330), @tactics.all_tac])
  let t327 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), (x : Real), ff(fmt, x))"), fn(x324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s325 = ((x323 : @kernel.Thm) => @tactics.label_tac("ffisfrac", x323))(x324)
    fn(x326 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s325(x326)
    }
  })
  let t322 = @tactics.disch_then(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s320 = ((x318 : @kernel.Thm) => @tactics.label_tac("xfixed", x318))(x319)
    fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s320(x321)
    }
  })
  let t355 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t322), t327), t331), t336), t350), t351), t352), t353), t354)
  fixed_ff_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, is_fixed(fmt, x) → ff(fmt, -x) == ff(fmt, x)"), t355))
}

///|
let fixed_ff_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_NEG")

///|
/// `FIXED_FF_NEG`
pub fn fixed_ff_neg() -> @kernel.Thm {
  fixed_ff_neg_c.get()
}

///|
/// FIXED_FF_REP
fn step_32() -> Unit raise {
  let t372 = @tactics.use_then("ffisfrac", fn(x370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ffisfrac = x370
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(ffisfrac)]))
  })
  let t368 = @tactics.use_then("xfixed", fn(x366 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xfixed = x366
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(xfixed)]))
  })
  let t369 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), @canon.select_elim_tac), t368), @tactics.all_tac])
  let t365 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), (x : Real), ff(fmt, x))"), fn(x362 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s363 = ((x361 : @kernel.Thm) => @tactics.label_tac("ffisfrac", x361))(x362)
    fn(x364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s363(x364)
    }
  })
  let t360 = @tactics.disch_then(fn(x357 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s358 = ((x356 : @kernel.Thm) => @tactics.label_tac("xfixed", x356))(x357)
    fn(x359 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s358(x359)
    }
  })
  let t373 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t360), t365), t369), t372)
  fixed_ff_rep_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, is_fixed(fmt, x) → abs(x) == real_of_num(ff(fmt, x)) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"), t373))
}

///|
let fixed_ff_rep_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_REP")

///|
/// `FIXED_FF_REP`
pub fn fixed_ff_rep() -> @kernel.Thm {
  fixed_ff_rep_c.get()
}

///|
/// FIXED_FF_ZERO
fn step_33() -> Unit raise {
  let t392 = @tactics.use_then("ffisfrac", fn(x390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ffisfrac = x390
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_frac()]))(ffisfrac)]))
  })
  let t393 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) * (x : Real) == abs(real_of_num(0))"))])), t392)
  let t394 = @list.List([@simp.rewrite_tac(@list.List([fformat_radix_ipow_neq_0()])), t393])
  let t389 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_eq_mul_rcancel())]))
  let t388 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1)) == real_of_num(0)"))
  let t387 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("∀ b : Bool, !b && ((a : Bool) || b) → a")))
  let t386 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t385 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t383 = @tactics.use_then("zerofixed", fn(x381 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let zerofixed = x381
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(zerofixed)]))
  })
  let t384 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.ff()])), @canon.select_elim_tac), t383), @tactics.all_tac])
  let t380 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac((fmt : Fformat), real_of_num(0), ff(fmt, real_of_num(0)))"), fn(x377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s378 = ((x376 : @kernel.Thm) => @tactics.label_tac("ffisfrac", x376))(x377)
    fn(x379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s378(x379)
    }
  })
  let t374 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_zero_in_fixed())
  let t375 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(t374)
  let t395 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.label_tac("zerofixed", @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t375))), t380), t384), t385), t386), t387), t388), t389), @tactics.conj_tac), t394)
  fixed_ff_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ff(fmt, real_of_num(0)) == 0"), t395))
}

///|
let fixed_ff_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FF_ZERO")

///|
/// `FIXED_FF_ZERO`
pub fn fixed_ff_zero() -> @kernel.Thm {
  fixed_ff_zero_c.get()
}

///|
/// FIXED_CORR
fn step_34() -> Unit raise {
  fixed_corr_c.set(@define.define_(@term_syntax.parse_term("(fixed_corr : (Fformat, Num) -> Real)((fmt : Fformat), (n : Num)) == (if n == 0 { real_of_num(0) } else { if ODD(n) { -real_of_num(DIV(n + 1, 2)) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1)) } else { real_of_num(DIV(n, 2)) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1)) } })")))
}

///|
let fixed_corr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_CORR")

///|
/// `FIXED_CORR`
pub fn fixed_corr() -> @kernel.Thm {
  fixed_corr_c.get()
}

///|
/// FIXED_PREIMAGE
fn step_35() -> Unit raise {
  fixed_preimage_c.set(@define.define_(@term_syntax.parse_term("(fixed_preimage : (Fformat, Num) -> Bool)((fmt : Fformat)) == {(n : Num) | 0 <= n && n <= 2 * EXP(fr(fmt), fp(fmt) - 1)}")))
}

///|
let fixed_preimage_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_PREIMAGE")

///|
/// `FIXED_PREIMAGE`
pub fn fixed_preimage() -> @kernel.Thm {
  fixed_preimage_c.get()
}

///|
/// FIXED_IN_IMAGE
fn step_36() -> Unit raise {
  let t459 = @tactics.use_then("fpos", fn(x455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let fpos = x455
    let t457 = @drule.match_mp(@common.double_neg_1_odd())(fpos)
    let t458 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("!ODD(2 * (f : Num) - 1)")), t457)
    @tactics.contr_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("(!(a : Bool) && a) == false"))]))(t458))
  })
  let t454 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t453 = @simp.rewrite_tac(@list.List([fixed_preimage()]))
  let t452 = @tactics.use_then("frac2", fn(x450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let frac2_2 = x450
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real) * (z : Real)) == (-y * z == -x)"))]))(frac2_2)]))
  })
  let t449 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == -abs(x)"), fn(x447 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x447
    @simp.once_rewrite_tac(@list.List([thm_1]))
  })
  let t460 = @list.List([@int.asm_arith_tac, @tactics.thenl(@class.cond_cases_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV(2 * (f : Num) - 1 + 1, 2) == f"))])), t449), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t452), t453), t454), @int.asm_arith_tac), t459]))])
  let t446 = @tactics.exists_tac(@term_syntax.parse_term("2 * (f : Num) - 1"))
  let t461 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("a1", fn(x442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let a1_1 = x442
    let t444 = @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))
    let t445 = @bool.conj(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → !(x == real_of_num(0))")))(t444), a1_1)
    @tactics.label_tac("fpos", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_frac_lt_0()))(t445))
  }), t446), @class.cond_cases_tac), t460)
  let t438 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t437 = @simp.rewrite_tac(@list.List([fixed_preimage()]))
  let t436 = @tactics.use_then("absx", fn(x431 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx = x431
    @tactics.use_then("frac2", fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let frac2_1 = x433
      let t435 = @bool.conj(@equal.gsym(absx), frac2_1)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@theorems.eq_trans())(t435)]))
    })
  })
  let t429 = @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t430 = @tactics.label_tac("absx", @simp.rewrite_rule(@list.List([@equal.gsym(@real.real_abs_refl())]))(t429))
  let t439 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV(2 * (z : Num), 2) == z"))])), t430), t436), t437), t438), @int.asm_arith_tac)
  let t428 = @kernel.assume_rule(@term_syntax.parse_term("ODD(2 * (f : Num))"))
  let t440 = @tactics.thenl(@class.cond_cases_tac, @list.List([@tactics.contr_tac(@simp.rewrite_rule(@list.List([@common.double_not_odd()]))(t428)), t439]))
  let t427 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t426 = @simp.rewrite_tac(@list.List([fixed_preimage()]))
  let t425 = @tactics.use_then("f0subsimp", fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let f0subsimp = x423
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@real.real_abs_zero()]))(f0subsimp))]))
  })
  let t422 = @tactics.use_then("f0sub", fn(x420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let f0sub = x420
    @tactics.label_tac("f0subsimp", @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) * (x : Real) == real_of_num(0)"))]))(f0sub))
  })
  let t419 = @tactics.use_then("frac2", fn(x415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let frac2 = x415
    @tactics.use_then("f0", fn(x417 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let f0 = x417
      @tactics.label_tac("f0sub", @simp.rewrite_rule(@list.List([f0]))(frac2))
    })
  })
  let t441 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(f : Num) == 0"), fn(x412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s413 = ((x411 : @kernel.Thm) => @tactics.label_tac("f0", x411))(x412)
    fn(x414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s413(x414)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t419), t422), t425), t426), t427), @int.asm_arith_tac), t440])
  let t462 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("2 * (f : Num)")), @class.cond_cases_tac), t441), t461])
  let t410 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t409 = @tactics.use_then("a1", fn(x407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let a1 = x407
    @common.label_conjuncts_tac(@list.List(["frac1", "frac2"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(a1))
  })
  let t406 = @tactics.disch_then(fn(x397 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x397
    let t403 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(thm)
    let t404 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t403)
    let t405 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t404)
    @tactics.choose_then(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s401 = ((x399 : @kernel.Thm) => @tactics.label_tac("a1", x399))(x400)
      fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s401(x402)
      }
    })(t405)
  })
  let t396 = @simp.rewrite_tac(@list.List([fixed_corr()]))
  let t463 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t396), t406), t409), t410), t462)
  fixed_in_image_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, IN(x, fixed(fmt)) → (∃ n : Num, IN(n, fixed_preimage(fmt)) && fixed_corr(fmt, n) == x)"), t463))
}

///|
let fixed_in_image_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_IN_IMAGE")

///|
/// `FIXED_IN_IMAGE`
pub fn fixed_in_image() -> @kernel.Thm {
  fixed_in_image_c.get()
}

///|
/// FIXED_FINITE
fn step_37() -> Unit raise {
  let t534 = @simp.asm_rewrite_tac(@list.List([]))
  let t533 = @tactics.exists_tac(@term_syntax.parse_term("{(y : Real) | ∃ n : Num, IN(n, fixed_preimage((fmt : Fformat))) && y == fixed_corr(fmt, n)}"))
  let t532 = @tactics.match_mp_tac(@sets.finite_subset())
  let t530 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_in_image())]))
  let t529 = @simp.gen_rewrite_tac(fn(x528 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x524 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x520 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x516 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x512 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x508 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(x502 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s503 = @equal.rand_conv(x502)
                fn(x504 : @kernel.Term) -> @kernel.Thm raise {
                  s503(x504)
                }
              })((fn(x505 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s506 = @equal.abs_conv(x505)
                fn(x507 : @kernel.Term) -> @kernel.Thm raise {
                  s506(x507)
                }
              })(x508))
            })((fn(x509 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s510 = @equal.rand_conv(x509)
              fn(x511 : @kernel.Term) -> @kernel.Thm raise {
                s510(x511)
              }
            })(x512))
          })((fn(x513 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s514 = @equal.rand_conv(x513)
            fn(x515 : @kernel.Term) -> @kernel.Thm raise {
              s514(x515)
            }
          })(x516))
        })((fn(x517 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s518 = @equal.abs_conv(x517)
          fn(x519 : @kernel.Term) -> @kernel.Thm raise {
            s518(x519)
          }
        })(x520))
      })((fn(x521 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s522 = @equal.rand_conv(x521)
        fn(x523 : @kernel.Term) -> @kernel.Thm raise {
          s522(x523)
        }
      })(x524))
    })((fn(x525 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s526 = @equal.once_depth_conv(x525)
      fn(x527 : @kernel.Term) -> @kernel.Thm raise {
        s526(x527)
      }
    })(x528))
  }, @list.List([@theorems.eq_sym_eq()]))
  let t501 = @simp.gen_rewrite_tac(fn(x500 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x496 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x492 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x486 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s487 = @equal.rand_conv(x486)
          fn(x488 : @kernel.Term) -> @kernel.Thm raise {
            s487(x488)
          }
        })((fn(x489 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s490 = @equal.abs_conv(x489)
          fn(x491 : @kernel.Term) -> @kernel.Thm raise {
            s490(x491)
          }
        })(x492))
      })((fn(x493 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s494 = @equal.rand_conv(x493)
        fn(x495 : @kernel.Term) -> @kernel.Thm raise {
          s494(x495)
        }
      })(x496))
    })((fn(x497 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s498 = @equal.once_depth_conv(x497)
      fn(x499 : @kernel.Term) -> @kernel.Thm raise {
        s498(x499)
      }
    })(x500))
  }, @list.List([@sets.in_elim_thm()]))
  let t531 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.subset()]))), t501), t529), t530), @tactics.all_tac])
  let t485 = @tactics.subgoal_then(@term_syntax.parse_term("∀ fmt : Fformat, SUBSET(fixed(fmt), {(y : Real) | ∃ n : Num, IN(n, fixed_preimage(fmt)) && y == fixed_corr(fmt, n)})"), fn(x482 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s483 = ((x481 : @kernel.Thm) => @tactics.label_tac("lem3", x481))(x482)
    fn(x484 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s483(x484)
    }
  })
  let t479 = @tactics.use_then("lem1", fn(x477 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lem1 = x477
    @simp.rewrite_tac(@list.List([lem1]))
  })
  let t476 = @tactics.match_mp_tac(@sets.finite_image())
  let t480 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@sets.image())]))), t476), t479), @tactics.all_tac])
  let t475 = @tactics.subgoal_then(@term_syntax.parse_term("∀ fmt : Fformat, FINITE({(y : Real) | ∃ n : Num, IN(n, fixed_preimage(fmt)) && y == fixed_corr(fmt, n)})"), fn(x472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s473 = ((x471 : @kernel.Thm) => @tactics.label_tac("lem2", x471))(x472)
    fn(x474 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s473(x474)
    }
  })
  let t469 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t468 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.numseg())]))
  let t470 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([fixed_preimage()]))), t468), t469), @tactics.all_tac])
  let t535 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ fmt : Fformat, FINITE(fixed_preimage(fmt))"), fn(x465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s466 = ((x464 : @kernel.Thm) => @tactics.label_tac("lem1", x464))(x465)
    fn(x467 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s466(x467)
    }
  }), t470), t475), t480), t485), t531), @tactics.gen_tac), t532), t533), t534)
  fixed_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, FINITE(fixed(fmt))"), t535))
}

///|
let fixed_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FINITE")

///|
/// `FIXED_FINITE`
pub fn fixed_finite() -> @kernel.Thm {
  fixed_finite_c.get()
}

///|
/// FIXED_NONEMPTY
fn step_38() -> Unit raise {
  let t545 = @term_syntax.parse_term("fp((fmt : Fformat)) - 1 == 0")
  let t544 = @simp.rewrite_rule(@list.List([@realax.real_of_num_eq()]))(fformat_radix_ne_0())
  let t546 = @bool.disj1(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), t544), t545)
  let t547 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@equal.gsym(@arith.exp_lt_0())]))(t546)]))
  let t543 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) * (x : Real) == real_of_num(0)"))]))
  let t542 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t541 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t540 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t539 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t538 = @simp.rewrite_tac(@list.List([@sets.union()]))
  let t537 = @simp.rewrite_tac(@list.List([@fixed.fixed()]))
  let t536 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t548 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())]))), t536), t537), t538), t539), t540), t541), t542), t543), t547), @int.arith_tac)
  fixed_nonempty_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, !(fixed(fmt) == {})"), t548))
}

///|
let fixed_nonempty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_NONEMPTY")

///|
/// `FIXED_NONEMPTY`
pub fn fixed_nonempty() -> @kernel.Thm {
  fixed_nonempty_c.get()
}

///|
/// FIXED_GLB_EXISTS
fn step_39() -> Unit raise {
  let t597 = @tactics.use_then("sup2", fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let sup2 = x595
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@sets.in_elim_thm()]))(sup2)]))
  })
  let t594 = @tactics.use_then("sup1", fn(x592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let sup1 = x592
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@sets.in_elim_thm()]))(sup1)]))
  })
  let t591 = @tactics.use_then("sup0", fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let sup0 = x589
    @common.label_conjuncts_tac(@list.List(["sup1", "sup2"]), sup0)
  })
  let t588 = @simp.rewrite_tac(@list.List([@fixed.is_lb()]))
  let t587 = @simp.rewrite_tac(@list.List([@fixed.is_glb()]))
  let t586 = @simp.rewrite_tac(@list.List([]))
  let t585 = @tactics.exists_tac(@term_syntax.parse_term("sup({(z : Real) | IN(z, fixed((fmt : Fformat))) && z <= (x : Real)})"))
  let t584 = @tactics.use_then("fin", fn(x579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let fin = x579
    @tactics.use_then("notempty", fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let notempty = x581
      let t583 = @bool.conj(fin, notempty)
      @tactics.label_tac("sup0", @drule.match_mp(@sets.sup_finite())(t583))
    })
  })
  let t577 = @simp.rewrite_tac(@list.List([fixed_finf_in_fixed()]))
  let t576 = @tactics.use_then("absx", fn(x574 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x574
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@real.real_abs_bounds()]))(absx)]))
  })
  let t573 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t572 = @simp.rewrite_tac(@list.List([@sets.inter()]))
  let t571 = @tactics.exists_tac(@term_syntax.parse_term("-finf((fmt : Fformat))"))
  let t578 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())])), t571), t572), t573), t576), t577), @tactics.all_tac])
  let t570 = @tactics.subgoal_then(@term_syntax.parse_term("!({(z : Real) | IN(z, fixed((fmt : Fformat))) && z <= (x : Real)} == {})"), fn(x567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s568 = ((x566 : @kernel.Thm) => @tactics.label_tac("notempty", x566))(x567)
    fn(x569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s568(x569)
    }
  })
  let t564 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) → a"))]))
  let t563 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t562 = @simp.rewrite_tac(@list.List([@sets.subset()]))
  let t561 = @simp.rewrite_tac(@list.List([fixed_finite()]))
  let t560 = @tactics.exists_tac(@term_syntax.parse_term("fixed((fmt : Fformat))"))
  let t565 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t560), t561), t562), t563), t564), @tactics.all_tac])
  let t559 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(z : Real) | IN(z, fixed((fmt : Fformat))) && z <= (x : Real)})"), fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s557 = ((x555 : @kernel.Thm) => @tactics.label_tac("fin", x555))(x556)
    fn(x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s557(x558)
    }
  })
  let t554 = @simp.rewrite_tac(@list.List([@fixed.glb()]))
  let t553 = @tactics.disch_then(fn(x550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s551 = ((x549 : @kernel.Thm) => @tactics.label_tac("absx", x549))(x550)
    fn(x552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s551(x552)
    }
  })
  let t598 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t553), t554), t559), t565), t570), t578), t584), t585), t586), t587), t588), t591), t594), t597)
  fixed_glb_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, glb(fmt, x) == y && is_glb(fmt, x, y))"), t598))
}

///|
let fixed_glb_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_EXISTS")

///|
/// `FIXED_GLB_EXISTS`
pub fn fixed_glb_exists() -> @kernel.Thm {
  fixed_glb_exists_c.get()
}

///|
/// FIXED_LUB_EXISTS
fn step_40() -> Unit raise {
  let t647 = @tactics.use_then("inf2", fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let inf2 = x645
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@sets.in_elim_thm()]))(inf2)]))
  })
  let t644 = @tactics.use_then("inf1", fn(x642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let inf1 = x642
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@sets.in_elim_thm()]))(inf1)]))
  })
  let t641 = @tactics.use_then("inf0", fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let inf0 = x639
    @common.label_conjuncts_tac(@list.List(["inf1", "inf2"]), inf0)
  })
  let t638 = @simp.rewrite_tac(@list.List([@fixed.is_ub()]))
  let t637 = @simp.rewrite_tac(@list.List([@fixed.is_lub()]))
  let t636 = @simp.rewrite_tac(@list.List([]))
  let t635 = @tactics.exists_tac(@term_syntax.parse_term("inf({(z : Real) | IN(z, fixed((fmt : Fformat))) && (x : Real) <= z})"))
  let t634 = @tactics.use_then("fin", fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let fin = x629
    @tactics.use_then("notempty", fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let notempty = x631
      let t633 = @bool.conj(fin, notempty)
      @tactics.label_tac("inf0", @drule.match_mp(@sets.inf_finite())(t633))
    })
  })
  let t627 = @simp.rewrite_tac(@list.List([fixed_finf_in_fixed()]))
  let t626 = @tactics.use_then("absx", fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x624
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@real.real_abs_bounds()]))(absx)]))
  })
  let t623 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t622 = @simp.rewrite_tac(@list.List([@sets.inter()]))
  let t621 = @tactics.exists_tac(@term_syntax.parse_term("finf((fmt : Fformat))"))
  let t628 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())])), t621), t622), t623), t626), t627), @tactics.all_tac])
  let t620 = @tactics.subgoal_then(@term_syntax.parse_term("!({(z : Real) | IN(z, fixed((fmt : Fformat))) && (x : Real) <= z} == {})"), fn(x617 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s618 = ((x616 : @kernel.Thm) => @tactics.label_tac("notempty", x616))(x617)
    fn(x619 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s618(x619)
    }
  })
  let t614 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) → a"))]))
  let t613 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t612 = @simp.rewrite_tac(@list.List([@sets.subset()]))
  let t611 = @simp.rewrite_tac(@list.List([fixed_finite()]))
  let t610 = @tactics.exists_tac(@term_syntax.parse_term("fixed((fmt : Fformat))"))
  let t615 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t610), t611), t612), t613), t614), @tactics.all_tac])
  let t609 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(z : Real) | IN(z, fixed((fmt : Fformat))) && (x : Real) <= z})"), fn(x606 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s607 = ((x605 : @kernel.Thm) => @tactics.label_tac("fin", x605))(x606)
    fn(x608 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s607(x608)
    }
  })
  let t604 = @simp.rewrite_tac(@list.List([@fixed.lub()]))
  let t603 = @tactics.disch_then(fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s601 = ((x599 : @kernel.Thm) => @tactics.label_tac("absx", x599))(x600)
    fn(x602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s601(x602)
    }
  })
  let t648 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t603), t604), t609), t615), t620), t628), t634), t635), t636), t637), t638), t641), t644), t647)
  fixed_lub_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, lub(fmt, x) == y && is_lub(fmt, x, y))"), t648))
}

///|
let fixed_lub_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_LUB_EXISTS")

///|
/// `FIXED_LUB_EXISTS`
pub fn fixed_lub_exists() -> @kernel.Thm {
  fixed_lub_exists_c.get()
}

///|
/// FIXED_GLB_UNIQUE
fn step_41() -> Unit raise {
  let t671 = @simp.asm_rewrite_tac(@list.List([]))
  let t672 = @list.List([@tactics.then_tac(@tactics.use_then("glby13", fn(x669 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glby13 = x669
    @tactics.match_mp_tac(glby13)
  }), t671), @tactics.all_tac])
  let t668 = @tactics.subgoal_then(@term_syntax.parse_term("(y2 : Real) <= (y1 : Real)"), fn(x665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s666 = @tactics.assume_tac(x665)
    fn(x667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s666(x667)
    }
  })
  let t663 = @simp.asm_rewrite_tac(@list.List([]))
  let t664 = @list.List([@tactics.then_tac(@tactics.use_then("glby23", fn(x661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glby23 = x661
    @tactics.match_mp_tac(glby23)
  }), t663), @tactics.all_tac])
  let t660 = @tactics.subgoal_then(@term_syntax.parse_term("(y1 : Real) <= (y2 : Real)"), fn(x657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s658 = @tactics.assume_tac(x657)
    fn(x659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s658(x659)
    }
  })
  let t656 = @tactics.use_then("glby21", fn(x654 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glby21 = x654
    @common.label_conjuncts_tac(@list.List(["glby22", "glby23"]), @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(glby21))
  })
  let t653 = @tactics.use_then("glby11", fn(x651 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glby11 = x651
    @common.label_conjuncts_tac(@list.List(["glby12", "glby13"]), @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(glby11))
  })
  let t650 = @tactics.disch_then((x649 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "glby11", "glby21"]), x649))
  let t673 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t650), t653), t656), t660), t664), t668), t672), @int.asm_arith_tac)
  fixed_glb_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ y1 : Real, ∀ y2 : Real, abs(x) <= finf(fmt) && is_glb(fmt, x, y1) && is_glb(fmt, x, y2) → y1 == y2"), t673))
}

///|
let fixed_glb_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_UNIQUE")

///|
/// `FIXED_GLB_UNIQUE`
pub fn fixed_glb_unique() -> @kernel.Thm {
  fixed_glb_unique_c.get()
}

///|
/// FIXED_LUB_UNIQUE
fn step_42() -> Unit raise {
  let t696 = @simp.asm_rewrite_tac(@list.List([]))
  let t697 = @list.List([@tactics.then_tac(@tactics.use_then("luby23", fn(x694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let luby23 = x694
    @tactics.match_mp_tac(luby23)
  }), t696), @tactics.all_tac])
  let t693 = @tactics.subgoal_then(@term_syntax.parse_term("(y2 : Real) <= (y1 : Real)"), fn(x690 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s691 = @tactics.assume_tac(x690)
    fn(x692 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s691(x692)
    }
  })
  let t688 = @simp.asm_rewrite_tac(@list.List([]))
  let t689 = @list.List([@tactics.then_tac(@tactics.use_then("luby13", fn(x686 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let luby13 = x686
    @tactics.match_mp_tac(luby13)
  }), t688), @tactics.all_tac])
  let t685 = @tactics.subgoal_then(@term_syntax.parse_term("(y1 : Real) <= (y2 : Real)"), fn(x682 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s683 = @tactics.assume_tac(x682)
    fn(x684 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s683(x684)
    }
  })
  let t681 = @tactics.use_then("luby21", fn(x679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let luby21 = x679
    @common.label_conjuncts_tac(@list.List(["luby22", "luby23"]), @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(luby21))
  })
  let t678 = @tactics.use_then("luby11", fn(x676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let luby11 = x676
    @common.label_conjuncts_tac(@list.List(["luby12", "luby13"]), @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(luby11))
  })
  let t675 = @tactics.disch_then((x674 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "luby11", "luby21"]), x674))
  let t698 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t675), t678), t681), t685), t689), t693), t697), @int.asm_arith_tac)
  fixed_lub_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ y1 : Real, ∀ y2 : Real, abs(x) <= finf(fmt) && is_lub(fmt, x, y1) && is_lub(fmt, x, y2) → y1 == y2"), t698))
}

///|
let fixed_lub_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_LUB_UNIQUE")

///|
/// `FIXED_LUB_UNIQUE`
pub fn fixed_lub_unique() -> @kernel.Thm {
  fixed_lub_unique_c.get()
}

///|
/// FIXED_GLB_IS_FIXED
fn step_43() -> Unit raise {
  let t708 = @tactics.use_then("isglb", fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isglb = x705
    let t707 = @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(isglb)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_lb()]))(t707)]))
  })
  let t704 = @simp.asm_rewrite_tac(@list.List([]))
  let t703 = @tactics.disch_then(fn(x699 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x699
    let t702 = @drule.match_mp(fixed_glb_exists())(thm)
    @tactics.choose_then((x701 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["glbeq", "isglb"]), x701))(t702)
  })
  let t709 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t703), t704), t708)
  fixed_glb_is_fixed_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → IN(glb(fmt, x), fixed(fmt))"), t709))
}

///|
let fixed_glb_is_fixed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_IS_FIXED")

///|
/// `FIXED_GLB_IS_FIXED`
pub fn fixed_glb_is_fixed() -> @kernel.Thm {
  fixed_glb_is_fixed_c.get()
}

///|
/// FIXED_LUB_IS_FIXED
fn step_44() -> Unit raise {
  let t719 = @tactics.use_then("islub", fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islub = x716
    let t718 = @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(islub)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_ub()]))(t718)]))
  })
  let t715 = @simp.asm_rewrite_tac(@list.List([]))
  let t714 = @tactics.disch_then(fn(x710 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x710
    let t713 = @drule.match_mp(fixed_lub_exists())(thm)
    @tactics.choose_then((x712 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["lubeq", "islub"]), x712))(t713)
  })
  let t720 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t714), t715), t719)
  fixed_lub_is_fixed_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → IN(lub(fmt, x), fixed(fmt))"), t720))
}

///|
let fixed_lub_is_fixed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_LUB_IS_FIXED")

///|
/// `FIXED_LUB_IS_FIXED`
pub fn fixed_lub_is_fixed() -> @kernel.Thm {
  fixed_lub_is_fixed_c.get()
}

///|
/// FIXED_PLUS_FULP_NNEG
fn step_45() -> Unit raise {
  let t731 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add()]))
  let t730 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num((x : Num)) * (y : Real) + y == (real_of_num(x) + real_of_num(1)) * y"))]))
  let t729 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t728 = @tactics.use_then("a1", fn(x724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let a1 = x724
    @tactics.use_then("a3", fn(x726 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let a3 = x726
      @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(a1)]))(a3)]))
    })
  })
  let t723 = @tactics.disch_then(fn(x721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x721
    @common.label_conjuncts_tac(@list.List(["a1", "a2", "a3"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(thm))
  })
  let t732 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t723), t728), t729), t730), t731)
  fixed_plus_fulp_nneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ u : Real, ∀ f : Num, real_of_num(0) <= u && is_frac(fmt, u, f) → u + fulp(fmt) == real_of_num(f + 1) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"), t732))
}

///|
let fixed_plus_fulp_nneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_PLUS_FULP_NNEG")

///|
/// `FIXED_PLUS_FULP_NNEG`
pub fn fixed_plus_fulp_nneg() -> @kernel.Thm {
  fixed_plus_fulp_nneg_c.get()
}

///|
/// FIXED_PLUS_FULP_NEG
fn step_46() -> Unit raise {
  let t755 = @tactics.use_then("a5", fn(x752 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let a5 = x752
    let t754 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (f : Num) → 1 <= f")))(a5)
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.real_of_num_sub())(t754)]))
  })
  let t751 = @tactics.use_then("a1", fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let a1_1 = x746
    @tactics.use_then("a2", fn(x748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let a2_1 = x748
      let t750 = @bool.conj(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(u : Real) < real_of_num(0) → !(u == real_of_num(0))")))(a1_1), a2_1)
      @tactics.label_tac("a5", @drule.match_mp(fixed_frac_lt_0())(t750))
    })
  })
  let t745 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(real_of_num((x : Num)) * (y : Real)) + y == -(real_of_num(x) - real_of_num(1)) * y"))]))
  let t744 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t743 = @tactics.use_then("a1", fn(x739 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let a1 = x739
    @tactics.use_then("a4", fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let a4 = x741
      @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < real_of_num(0) → (abs(x) == (z : Real)) == (x == -z)")))(a1)]))(a4)]))
    })
  })
  let t738 = @tactics.use_then("a2", fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let a2 = x736
    @common.label_conjuncts_tac(@list.List(["a3", "a4"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(a2))
  })
  let t735 = @tactics.disch_then(fn(x733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x733
    @common.label_conjuncts_tac(@list.List(["a1", "a2"]), thm)
  })
  let t756 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t735), t738), t743), t744), t745), t751), t755)
  fixed_plus_fulp_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ u : Real, ∀ f : Num, u < real_of_num(0) && is_frac(fmt, u, f) → u + fulp(fmt) == -real_of_num(f - 1) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"), t756))
}

///|
let fixed_plus_fulp_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_PLUS_FULP_NEG")

///|
/// `FIXED_PLUS_FULP_NEG`
pub fn fixed_plus_fulp_neg() -> @kernel.Thm {
  fixed_plus_fulp_neg_c.get()
}

///|
/// FIXED_FULP_DISTANCE
fn step_47() -> Unit raise {
  let t913 = @simp.rewrite_tac(@list.List([fformat_radix_lt_0()]))
  let t912 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t911 = @simp.asm_rewrite_tac(@list.List([]))
  let t910 = @tactics.use_then("veq", fn(x908 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let veq_1 = x908
    @simp.rewrite_tac(@list.List([@equal.gsym(veq_1)]))
  })
  let t907 = @tactics.use_then("ueq", fn(x905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ueq_1 = x905
    @simp.rewrite_tac(@list.List([@equal.gsym(ueq_1)]))
  })
  let t904 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(a : Real) * (b : Real) == -(a * b)"))]))
  let t903 = @tactics.use_then("ulp", fn(x901 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ulp_1 = x901
    @simp.rewrite_tac(@list.List([@equal.gsym(ulp_1)]))
  })
  let t900 = @tactics.use_then("fgt0", fn(x897 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let fgt0_2 = x897
    let t899 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (n : Num) → 1 <= n")))(fgt0_2)
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.real_of_num_sub())(t899)]))
  })
  let t896 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-((a : Real) * (b : Real)) == -a * b"))]))
  let t895 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_le_neg2())]))
  let t894 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (z : Real) - real_of_num(1) * z == (x - real_of_num(1)) * z"))]))
  let t893 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) <= (y : Real) + (z : Real)) == (x - z <= y)"))]))
  let t892 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + real_of_num(1)) * (y : Real) == x * y + real_of_num(1) * y"))]))
  let t891 = @tactics.exists_tac(@term_syntax.parse_term("fe((fmt : Fformat)) - int_of_num(fp(fmt)) + int_of_num(1)"))
  let t890 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(fr((fmt : Fformat)))"))
  let t889 = @tactics.match_mp_tac(@common.ipow_between())
  let t888 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) == (b : Num)) == (b == a)"))]))
  let t887 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t886 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add()]))
  let t885 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real) - real_of_num(1)) == (x + real_of_num(1) == y)"))]))
  let t884 = @tactics.use_then("fgt0", fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let fgt0_1 = x881
    let t883 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 1 <= x")))(fgt0_1)
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@real.real_of_num_sub())(t883))]))
  })
  let t880 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_neq_0()]))
  let t879 = @simp.rewrite_tac(@list.List([@real.real_eq_mul_rcancel()]))
  let t878 = @simp.rewrite_tac(@list.List([@real.real_eq_neg2()]))
  let t877 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(a : Real) * (b : Real) == -(a * b)"))]))
  let t876 = @simp.asm_rewrite_tac(@list.List([]))
  let t875 = @tactics.use_then("vle0", fn(x871 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let vle0 = x871
    @tactics.use_then("vfrac2", fn(x873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let vfrac2_1 = x873
      @tactics.label_tac("veq", @simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → (abs(x) == (z : Real)) == (x == -z)")))(vle0)]))(vfrac2_1))
    })
  })
  let t870 = @tactics.use_then("ul0", fn(x866 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let ul0_1 = x866
    @tactics.use_then("ufrac2", fn(x868 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let ufrac2_1 = x868
      @tactics.label_tac("ueq", @simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < real_of_num(0) → (abs(x) == (z : Real)) == (x == -z)")))(ul0_1)]))(ufrac2_1))
    })
  })
  let t865 = @simp.asm_rewrite_tac(@list.List([]))
  let t863 = @tactics.exists_tac(@term_syntax.parse_term("(u : Real) + fulp((fmt : Fformat))"))
  let t864 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t863), @int.asm_arith_tac), @tactics.all_tac])
  let t862 = @tactics.subgoal_then(@term_syntax.parse_term("(v : Real) <= real_of_num(0)"), fn(x859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s860 = ((x858 : @kernel.Thm) => @tactics.label_tac("vle0", x858))(x859)
    fn(x861 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s860(x861)
    }
  })
  let t856 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t855 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= (x : Real) - real_of_num(1)) == (real_of_num(1) <= x)"))]))
  let t854 = @tactics.use_then("fgt0", fn(x851 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let fgt0 = x851
    let t853 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 1 <= x")))(fgt0)
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@real.real_of_num_sub())(t853))]))
  })
  let t850 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t849 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t848 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= (x : Real) * (y : Real)) == (real_of_num(0) * y <= x * y)"))]))
  let t847 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) <= real_of_num(0)) == (real_of_num(0) <= x)"))]))
  let t846 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(a : Real) * (b : Real) == -(a * b)"))]))
  let t857 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t846), t847), t848), t849), t850), t854), t855), t856), @int.asm_arith_tac), @tactics.all_tac])
  let t845 = @tactics.subgoal_then(@term_syntax.parse_term("(u : Real) + fulp((fmt : Fformat)) <= real_of_num(0)"), fn(x842 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s843 = ((x841 : @kernel.Thm) => @tactics.label_tac("ulpleq0", x841))(x842)
    fn(x844 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s843(x844)
    }
  })
  let t840 = @tactics.use_then("ul0", fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let ul0 = x835
    @tactics.use_then("ufrac", fn(x837 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let ufrac_2 = x837
      let t839 = @bool.conj(ul0, ufrac_2)
      @tactics.label_tac("ulp", @drule.match_mp(fixed_plus_fulp_neg())(t839))
    })
  })
  let t834 = @tactics.use_then("unleq0", fn(x829 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let unleq0_1 = x829
    @tactics.use_then("ufrac", fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let ufrac_1 = x831
      let t833 = @bool.conj(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (u : Real)) → !(u == real_of_num(0))")))(unleq0_1), ufrac_1)
      @tactics.label_tac("fgt0", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_frac_lt_0()))(t833))
    })
  })
  let t828 = @tactics.use_then("unleq0", fn(x826 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let unleq0 = x826
    @tactics.label_tac("ul0", @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → x < real_of_num(0)")))(unleq0))
  })
  let t914 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("unleq0", @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (u : Real))"))), t828), t834), t840), t845), t857), t862), t864), t865), t870), t875), t876), t877), t878), t879), t880), t884), t885), t886), t887), t888), t889), t890), t891), t892), t893), t894), t895), t896), t900), t903), t904), t907), t910), t911), t912), t913)
  let t825 = @simp.rewrite_tac(@list.List([fformat_radix_lt_0()]))
  let t824 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t823 = @simp.asm_rewrite_tac(@list.List([]))
  let t822 = @tactics.use_then("veq", fn(x820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let veq = x820
    @simp.rewrite_tac(@list.List([@equal.gsym(veq)]))
  })
  let t819 = @tactics.use_then("ueq", fn(x817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ueq = x817
    @simp.rewrite_tac(@list.List([@equal.gsym(ueq)]))
  })
  let t816 = @tactics.use_then("ulp", fn(x814 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ulp = x814
    @simp.rewrite_tac(@list.List([@equal.gsym(ulp)]))
  })
  let t813 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add()]))
  let t812 = @tactics.exists_tac(@term_syntax.parse_term("fe((fmt : Fformat)) - int_of_num(fp(fmt)) + int_of_num(1)"))
  let t811 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(fr((fmt : Fformat)))"))
  let t810 = @tactics.match_mp_tac(@common.ipow_between())
  let t809 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t808 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_neq_0()]))
  let t807 = @simp.rewrite_tac(@list.List([@real.real_eq_mul_rcancel()]))
  let t806 = @simp.asm_rewrite_tac(@list.List([]))
  let t805 = @tactics.use_then("vge0", fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let vge0 = x801
    @tactics.use_then("vfrac2", fn(x803 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let vfrac2 = x803
      @tactics.label_tac("veq", @simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(vge0)]))(vfrac2))
    })
  })
  let t800 = @tactics.use_then("uge0", fn(x796 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let uge0_1 = x796
    @tactics.use_then("ufrac2", fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let ufrac2 = x798
      @tactics.label_tac("ueq", @simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(uge0_1)]))(ufrac2))
    })
  })
  let t795 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t794 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (u : Real) && is_frac((fmt : Fformat), u, (f1 : Num))"), fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x792
    @tactics.label_tac("ulp", @drule.match_mp(fixed_plus_fulp_nneg())(thm))
  })
  let t791 = @tactics.use_then("ulev", fn(x786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let ulev = x786
    @tactics.use_then("uge0", fn(x788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let uge0 = x788
      let t790 = @bool.conj(uge0, ulev)
      @tactics.label_tac("vge0", @drule.match_mp(@realax.real_le_trans())(t790))
    })
  })
  let t915 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("uge0", @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (u : Real)"))), t791), t794), t795), t800), t805), t806), t807), t808), t809), t810), t811), t812), t813), t816), t819), t822), t823), t824), t825), t914])
  let t785 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (u : Real)"))
  let t784 = @tactics.use_then("vfrac", fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let vfrac = x782
    @common.label_conjuncts_tac(@list.List(["vfrac1", "vfrac2"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(vfrac))
  })
  let t781 = @tactics.use_then("ufrac", fn(x779 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ufrac = x779
    @common.label_conjuncts_tac(@list.List(["ufrac1", "ufrac2"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(ufrac))
  })
  let t778 = @tactics.use_then("vfixed", fn(x769 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let vfixed = x769
    let t775 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(vfixed)
    let t776 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t775)
    let t777 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t776)
    @tactics.x_choose_then(@term_syntax.parse_term("(f2 : Num)"))(fn(x772 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s773 = ((x771 : @kernel.Thm) => @tactics.label_tac("vfrac", x771))(x772)
      fn(x774 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s773(x774)
      }
    })(t777)
  })
  let t768 = @tactics.use_then("ufixed", fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ufixed = x759
    let t765 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(ufixed)
    let t766 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t765)
    let t767 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t766)
    @tactics.x_choose_then(@term_syntax.parse_term("(f1 : Num)"))(fn(x762 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s763 = ((x761 : @kernel.Thm) => @tactics.label_tac("ufrac", x761))(x762)
      fn(x764 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s763(x764)
      }
    })(t767)
  })
  let t758 = @tactics.disch_then((x757 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ufixed", "vfixed", "ulev", "vlefulp"]), x757))
  let t916 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t758), t768), t778), t781), t784), t785), t915)
  fixed_fulp_distance_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ u : Real, ∀ v : Real, IN(u, fixed(fmt)) && IN(v, fixed(fmt)) && u <= v && v <= u + fulp(fmt) → v == u || v == u + fulp(fmt)"), t916))
}

///|
let fixed_fulp_distance_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_FULP_DISTANCE")

///|
/// `FIXED_FULP_DISTANCE`
pub fn fixed_fulp_distance() -> @kernel.Thm {
  fixed_fulp_distance_c.get()
}

///|
/// FIXED_GLB_LUB_BOUNDS
fn step_48() -> Unit raise {
  let t1162 = @simp.asm_rewrite_tac(@list.List([]))
  let t1161 = @tactics.use_then("isleast", fn(x1159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isleast_1 = x1159
    @tactics.match_mp_tac(isleast_1)
  })
  let t1158 = @tactics.use_then("islub", fn(x1156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islub_3 = x1156
    @common.label_conjuncts_tac(@list.List(["islb", "isleast"]), @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(islub_3))
  })
  let t1154 = @simp.asm_rewrite_tac(@list.List([]))
  let t1155 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_ub()])), t1154), @tactics.all_tac])
  let t1153 = @tactics.subgoal_then(@term_syntax.parse_term("is_ub((fmt : Fformat), (x : Real), (y1 : Real) + fulp(fmt))"), fn(x1150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1151 = ((x1149 : @kernel.Thm) => @tactics.label_tac("ulpisub", x1149))(x1150)
    fn(x1152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1151(x1152)
    }
  })
  let t1148 = @kernel.assume_rule(@term_syntax.parse_term("!((y1 : Real) + fulp((fmt : Fformat)) <= (x : Real))"))
  let t1163 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.label_tac("ulpgeqx", @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((z : Real) <= (y : Real)) → y <= z")))(t1148)), t1153), t1155), t1158), t1161), t1162)
  let t1147 = @tactics.use_then("isgreat", fn(x1143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let isgreat_1 = x1143
    @tactics.use_then("ulpislb", fn(x1145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let ulpislb_1 = x1145
      @tactics.assume_tac(@drule.match_mp(isgreat_1)(ulpislb_1))
    })
  })
  let t1141 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t1140 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t1142 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < x + (y : Real)) == (real_of_num(0) < y)"))])), t1140), t1141), @tactics.all_tac])
  let t1139 = @tactics.subgoal_then(@term_syntax.parse_term("(y1 : Real) < y1 + fulp((fmt : Fformat))"), fn(x1136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1137 = ((x1135 : @kernel.Thm) => @tactics.label_tac("y1lequlp", x1135))(x1136)
    fn(x1138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1137(x1138)
    }
  })
  let t1133 = @simp.asm_rewrite_tac(@list.List([]))
  let t1134 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_lb()])), t1133), @tactics.all_tac])
  let t1132 = @tactics.subgoal_then(@term_syntax.parse_term("is_lb((fmt : Fformat), (x : Real), (y1 : Real) + fulp(fmt))"), fn(x1129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1130 = ((x1128 : @kernel.Thm) => @tactics.label_tac("ulpislb", x1128))(x1129)
    fn(x1131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1130(x1131)
    }
  })
  let t1164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.label_tac("ulpleqx", @kernel.assume_rule(@term_syntax.parse_term("(y1 : Real) + fulp((fmt : Fformat)) <= (x : Real)"))), t1132), t1134), t1139), t1142), t1147), @int.asm_arith_tac), t1163])
  let t1127 = @class.asm_cases_tac(@term_syntax.parse_term("(y1 : Real) + fulp((fmt : Fformat)) <= (x : Real)"))
  let t1123 = @simp.asm_rewrite_tac(@list.List([]))
  let t1122 = @tactics.match_mp_tac(fixed_plus_fulp_neg())
  let t1124 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) == (a : Real) * (b : Real)) == (x == -a * b)"))])), t1122), t1123)
  let t1121 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1120 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t1119 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1118 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(a : Real) * (b : Real) <= real_of_num(0)) == (real_of_num(0) <= a * b)"))]))
  let t1125 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("y1neg", fn(x1113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let y1neg = x1113
    @tactics.use_then("y1frac0", fn(x1115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y1frac0_1 = x1115
      let t1117 = @bool.conj(y1neg, y1frac0_1)
      @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_plus_fulp_neg())(t1117)]))
    })
  }), t1118), t1119), t1120), t1121), @int.arith_tac), t1124])
  let t1112 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) && -x == (y : Real) → abs(x) == y")))
  let t1111 = @simp.asm_rewrite_tac(@list.List([]))
  let t1110 = @tactics.exists_tac(@term_syntax.parse_term("(f1 : Num) - 1"))
  let t1109 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t1108 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t1107 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1126 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.fixed()])), t1107), t1108), t1109), t1110), t1111), t1112), @tactics.conj_tac), t1125), @tactics.all_tac])
  let t1106 = @tactics.subgoal_then(@term_syntax.parse_term("IN((y1 : Real) + fulp((fmt : Fformat)), fixed(fmt))"), fn(x1103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1104 = ((x1102 : @kernel.Thm) => @tactics.label_tac("ulpfixed", x1102))(x1103)
    fn(x1105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1104(x1105)
    }
  })
  let t1100 = @simp.asm_rewrite_tac(@list.List([]))
  let t1099 = @simp.rewrite_tac(@list.List([@equal.gsym(fformat_prec_ipow_eq_exp())]))
  let t1098 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt())]))
  let t1101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (y : Num) → x - 1 <= y"))), t1098), t1099), t1100), @tactics.all_tac])
  let t1097 = @tactics.subgoal_then(@term_syntax.parse_term("(f1 : Num) - 1 <= EXP(fr((fmt : Fformat)), fp(fmt) - 1)"), fn(x1094 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1095 = ((x1093 : @kernel.Thm) => @tactics.label_tac("f1leq", x1093))(x1094)
    fn(x1096 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1095(x1096)
    }
  })
  let t1091 = @simp.asm_rewrite_tac(@list.List([]))
  let t1090 = @tactics.exists_tac(@term_syntax.parse_term("(y1 : Real)"))
  let t1092 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_frac_lt_0())), t1090), t1091), @int.asm_arith_tac), @tactics.all_tac])
  let t1089 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (f1 : Num)"), fn(x1086 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1087 = ((x1085 : @kernel.Thm) => @tactics.label_tac("f1gt0", x1085))(x1086)
    fn(x1088 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1087(x1088)
    }
  })
  let t1084 = @tactics.use_then("y1frac0", fn(x1082 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let y1frac0 = x1082
    @common.label_conjuncts_tac(@list.List(["y1frac1", "y1frac2"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(y1frac0))
  })
  let t1081 = @tactics.use_then("y1fixed", fn(x1075 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let y1fixed_1 = x1075
    let t1078 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(y1fixed_1)
    let t1079 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t1078)
    let t1080 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t1079)
    @tactics.x_choose_then(@term_syntax.parse_term("(f1 : Num)"))((x1077 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y1frac0"]), x1077))(t1080)
  })
  let t1074 = @tactics.use_then("islb", fn(x1072 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islb_2 = x1072
    @common.label_conjuncts_tac(@list.List(["y1fixed", "y1leqx"]), @simp.rewrite_rule(@list.List([@fixed.is_lb()]))(islb_2))
  })
  let t1071 = @tactics.use_then("isglb", fn(x1069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isglb_3 = x1069
    @common.label_conjuncts_tac(@list.List(["islb", "isgreat"]), @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(isglb_3))
  })
  let t1068 = @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (y1 : Real))"))
  let t1165 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("y1neg", @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real)) == (y < real_of_num(0))"))]))(t1068)), t1071), t1074), t1081), t1084), t1089), t1092), t1097), t1101), t1106), t1126), t1127), t1164)
  let t1065 = @tactics.use_then("islub", fn(x1062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islub_2 = x1062
    let t1064 = @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(islub_2)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_ub()]))(t1064)]))
  })
  let t1061 = @tactics.match_mp_tac(fixed_finf_bounds())
  let t1060 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("-finf((fmt : Fformat)) <= (x : Real) && x <= finf(fmt) → x <= finf(fmt)")))
  let t1059 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t1058 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t1057 = @simp.asm_rewrite_tac(@list.List([]))
  let t1056 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (z : Real) && (x : Real) <= (y : Real) → x <= y + z")))
  let t1054 = @tactics.use_then("isglb", fn(x1051 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isglb_2 = x1051
    let t1053 = @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(isglb_2)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.is_lb()]))(t1053)]))
  })
  let t1050 = @tactics.match_mp_tac(fixed_finf_bounds())
  let t1049 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("-finf((fmt : Fformat)) <= (x : Real) && x <= finf(fmt) → x <= finf(fmt)")))
  let t1048 = @simp.asm_rewrite_tac(@list.List([]))
  let t1047 = @simp.gen_rewrite_tac(fn(x1046 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1040 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1041 = @equal.rand_conv(x1040)
      fn(x1042 : @kernel.Term) -> @kernel.Thm raise {
        s1041(x1042)
      }
    })((fn(x1043 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1044 = @equal.once_depth_conv(x1043)
      fn(x1045 : @kernel.Term) -> @kernel.Thm raise {
        s1044(x1045)
      }
    })(x1046))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) <= (y : Real)) == !(y < x)"))]))
  let t1055 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real)) == (x <= y && y <= x)"))])), t1047), t1048), t1049), t1050), t1054), @tactics.all_tac])
  let t1066 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y1 : Real) == finf((fmt : Fformat))"), fn(x1037 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1038 = ((x1036 : @kernel.Thm) => @tactics.label_tac("eqinf", x1036))(x1037)
    fn(x1039 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1038(x1039)
    }
  }), t1055), t1056), t1057), t1058), t1059), t1060), t1061), t1065)
  let t1033 = @simp.asm_rewrite_tac(@list.List([]))
  let t1032 = @tactics.use_then("isleast", fn(x1030 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isleast = x1030
    @tactics.match_mp_tac(isleast)
  })
  let t1029 = @tactics.use_then("islub", fn(x1027 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islub_1 = x1027
    @common.label_conjuncts_tac(@list.List(["islb", "isleast"]), @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(islub_1))
  })
  let t1025 = @simp.asm_rewrite_tac(@list.List([]))
  let t1026 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_ub()])), t1025), @tactics.all_tac])
  let t1024 = @tactics.subgoal_then(@term_syntax.parse_term("is_ub((fmt : Fformat), (x : Real), (y1 : Real) + fulp(fmt))"), fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1022 = ((x1020 : @kernel.Thm) => @tactics.label_tac("ulpisub", x1020))(x1021)
    fn(x1023 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1022(x1023)
    }
  })
  let t1019 = @kernel.assume_rule(@term_syntax.parse_term("!((y1 : Real) + fulp((fmt : Fformat)) <= (x : Real))"))
  let t1034 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.label_tac("ulpgeqx", @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((z : Real) <= (y : Real)) → y <= z")))(t1019)), t1024), t1026), t1029), t1032), t1033)
  let t1018 = @tactics.use_then("isgreat", fn(x1014 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let isgreat = x1014
    @tactics.use_then("ulpislb", fn(x1016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let ulpislb = x1016
      @tactics.assume_tac(@drule.match_mp(isgreat)(ulpislb))
    })
  })
  let t1012 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t1011 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t1013 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < x + (y : Real)) == (real_of_num(0) < y)"))])), t1011), t1012), @tactics.all_tac])
  let t1010 = @tactics.subgoal_then(@term_syntax.parse_term("(y1 : Real) < y1 + fulp((fmt : Fformat))"), fn(x1007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1008 = ((x1006 : @kernel.Thm) => @tactics.label_tac("y1lequlp", x1006))(x1007)
    fn(x1009 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1008(x1009)
    }
  })
  let t1004 = @simp.asm_rewrite_tac(@list.List([]))
  let t1005 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_lb()])), t1004), @tactics.all_tac])
  let t1003 = @tactics.subgoal_then(@term_syntax.parse_term("is_lb((fmt : Fformat), (x : Real), (y1 : Real) + fulp(fmt))"), fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1001 = ((x999 : @kernel.Thm) => @tactics.label_tac("ulpislb", x999))(x1000)
    fn(x1002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1001(x1002)
    }
  })
  let t1035 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.label_tac("ulpleqx", @kernel.assume_rule(@term_syntax.parse_term("(y1 : Real) + fulp((fmt : Fformat)) <= (x : Real)"))), t1003), t1005), t1010), t1013), t1018), @int.asm_arith_tac), t1034])
  let t998 = @class.asm_cases_tac(@term_syntax.parse_term("(y1 : Real) + fulp((fmt : Fformat)) <= (x : Real)"))
  let t994 = @simp.asm_rewrite_tac(@list.List([]))
  let t993 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t992 = @simp.asm_rewrite_tac(@list.List([]))
  let t995 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(fixed_plus_fulp_nneg()), t992), t993), t994)
  let t991 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t990 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t989 = @simp.asm_rewrite_tac(@list.List([]))
  let t996 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → real_of_num(0) <= x + y"))), t989), t990), t991), t995])
  let t988 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x == (y : Real) → abs(x) == y")))
  let t987 = @simp.asm_rewrite_tac(@list.List([]))
  let t986 = @tactics.exists_tac(@term_syntax.parse_term("(f1 : Num) + 1"))
  let t985 = @simp.rewrite_tac(@list.List([@fixed.is_frac()]))
  let t984 = @simp.rewrite_tac(@list.List([@fixed.is_fixed()]))
  let t983 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t997 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.fixed()])), t983), t984), t985), t986), t987), t988), @tactics.conj_tac), t996), @tactics.all_tac])
  let t982 = @tactics.subgoal_then(@term_syntax.parse_term("IN((y1 : Real) + fulp((fmt : Fformat)), fixed(fmt))"), fn(x979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s980 = ((x978 : @kernel.Thm) => @tactics.label_tac("ulpfixed", x978))(x979)
    fn(x981 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s980(x981)
    }
  })
  let t976 = @simp.asm_rewrite_tac(@list.List([]))
  let t975 = @tactics.use_then("y1geq0", fn(x971 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let y1geq0 = x971
    @tactics.use_then("y1frac2", fn(x973 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y1frac2 = x973
      @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(y1geq0)]))(y1frac2))]))
    })
  })
  let t970 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t969 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.finf())]))
  let t968 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Int) - (y : Int) + int_of_num(1) + (y - int_of_num(1)) == x"))]))
  let t966 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ne_0())
  let t967 = @simp.rewrite_tac(@list.List([@drule.match_mp(@common.ipow_add_exp())(t966)]))
  let t965 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_lt_0()]))
  let t964 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t963 = @tactics.match_mp_tac(@real.real_lt_lcancel_imp())
  let t962 = @simp.rewrite_tac(@list.List([@equal.gsym(fformat_prec_ipow_eq_exp())]))
  let t961 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt())]))
  let t977 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) < (y : Num) → x + 1 <= y"))), t961), t962), t963), t964), t965), t967), t968), t969), t970), t975), t976), @tactics.all_tac])
  let t960 = @tactics.subgoal_then(@term_syntax.parse_term("(f1 : Num) + 1 <= EXP(fr((fmt : Fformat)), fp(fmt) - 1)"), fn(x957 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s958 = ((x956 : @kernel.Thm) => @tactics.label_tac("f1leq", x956))(x957)
    fn(x959 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s958(x959)
    }
  })
  let t955 = @tactics.use_then("y1fixed", fn(x948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let y1fixed = x948
    let t951 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(y1fixed)
    let t952 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t951)
    let t953 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t952)
    let t954 = @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(t953)
    @tactics.x_choose_then(@term_syntax.parse_term("(f1 : Num)"))((x950 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y1frac1", "y1frac2"]), x950))(t954)
  })
  let t947 = @tactics.use_then("islb", fn(x945 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islb_1 = x945
    @common.label_conjuncts_tac(@list.List(["y1fixed", "y1leqx"]), @simp.rewrite_rule(@list.List([@fixed.is_lb()]))(islb_1))
  })
  let t1067 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("isglb", fn(x943 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isglb_1 = x943
    @common.label_conjuncts_tac(@list.List(["islb", "isgreat"]), @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(isglb_1))
  }), t947), t955), t960), t977), t982), t997), t998), t1035), t1066])
  let t942 = @class.asm_cases_tac(@term_syntax.parse_term("(y1 : Real) < finf((fmt : Fformat))"))
  let t1166 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.label_tac("y1geq0", @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (y1 : Real)"))), t942), t1067), t1165])
  let t1167 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (y1 : Real)")), t1166)
  let t941 = @tactics.use_then("isub", fn(x939 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isub = x939
    @common.label_conjuncts_tac(@list.List(["y2fixed", "xleqy2"]), @simp.rewrite_rule(@list.List([@fixed.is_ub()]))(isub))
  })
  let t938 = @tactics.use_then("islb", fn(x936 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islb = x936
    @common.label_conjuncts_tac(@list.List(["y1fixed", "y1leqx"]), @simp.rewrite_rule(@list.List([@fixed.is_lb()]))(islb))
  })
  let t935 = @tactics.use_then("islub", fn(x933 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let islub = x933
    @common.label_conjuncts_tac(@list.List(["isub", "isleast"]), @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(islub))
  })
  let t1168 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("isglb", fn(x931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let isglb = x931
    @common.label_conjuncts_tac(@list.List(["islb", "isgreat"]), @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(isglb))
  }), t935), t938), t941), @int.asm_arith_tac), t1167])
  let t930 = @simp.asm_rewrite_tac(@list.List([]))
  let t929 = @tactics.use_then("absx", fn(x925 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x925
    let t928 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_lub_exists()))(absx_1)
    @tactics.x_choose_then(@term_syntax.parse_term("(y2 : Real)"))((x927 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["lubeq", "islub"]), x927))(t928)
  })
  let t924 = @tactics.use_then("absx", fn(x920 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x920
    let t923 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_exists()))(absx)
    @tactics.x_choose_then(@term_syntax.parse_term("(y1 : Real)"))((x922 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["glbeq", "isglb"]), x922))(t923)
  })
  let t919 = @tactics.disch_then(fn(x917 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let thm = x917
    @tactics.label_tac("absx", thm)
  })
  let t1169 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t919), t924), t929), t930), @tactics.conj_tac), t1168)
  fixed_glb_lub_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → glb(fmt, x) <= lub(fmt, x) && lub(fmt, x) <= glb(fmt, x) + fulp(fmt)"), t1169))
}

///|
let fixed_glb_lub_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LUB_BOUNDS")

///|
/// `FIXED_GLB_LUB_BOUNDS`
pub fn fixed_glb_lub_bounds() -> @kernel.Thm {
  fixed_glb_lub_bounds_c.get()
}

///|
/// FIXED_GLB_LUB_DIST
fn step_49() -> Unit raise {
  let t1175 = @simp.asm_rewrite_tac(@list.List([]))
  let t1176 = @tactics.then_tac(@tactics.match_mp_tac(fixed_glb_lub_bounds()), t1175)
  let t1173 = @simp.asm_rewrite_tac(@list.List([]))
  let t1174 = @tactics.then_tac(@tactics.match_mp_tac(fixed_lub_is_fixed()), t1173)
  let t1172 = @simp.asm_rewrite_tac(@list.List([]))
  let t1177 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(fixed_glb_is_fixed()), t1172), t1174])), t1176])
  let t1171 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool)) == ((a && b) && c && d)"))]))
  let t1170 = @tactics.match_mp_tac(fixed_fulp_distance())
  let t1178 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1170), t1171), @tactics.conj_tac), t1177)
  fixed_glb_lub_dist_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → lub(fmt, x) == glb(fmt, x) || lub(fmt, x) == glb(fmt, x) + fulp(fmt)"), t1178))
}

///|
let fixed_glb_lub_dist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LUB_DIST")

///|
/// `FIXED_GLB_LUB_DIST`
pub fn fixed_glb_lub_dist() -> @kernel.Thm {
  fixed_glb_lub_dist_c.get()
}

///|
/// FIXED_GLB_LUB_DIST_2
fn step_50() -> Unit raise {
  let t1185 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_le_0())
  let t1186 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(t1185)]))
  let t1184 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - x == y"))]))
  let t1187 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1184), t1186), @int.arith_tac)
  let t1183 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_le_0())]))
  let t1182 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((x : Real) - x) == real_of_num(0)"))]))
  let t1188 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1182), t1183), t1187])
  let t1181 = @tactics.disch_then(fn(x1179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x1179
    @tactics.disj_cases_tac(@drule.match_mp(fixed_glb_lub_dist())(thm))
  })
  let t1189 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1181), t1188)
  fixed_glb_lub_dist_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → abs(lub(fmt, x) - glb(fmt, x)) <= fulp(fmt)"), t1189))
}

///|
let fixed_glb_lub_dist_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LUB_DIST_2")

///|
/// `FIXED_GLB_LUB_DIST_2`
pub fn fixed_glb_lub_dist_2() -> @kernel.Thm {
  fixed_glb_lub_dist_2_c.get()
}

///|
/// `dump_glb_lub_info`
pub fn dump_glb_lub_info(x1190 : @kernel.Thm) -> @tactics.Tactic raise {
  let absx = x1190
  let t1234 = @tactics.use_then("lub7", fn(x1232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub7 = x1232
    @common.label_conjuncts_tac(@list.List(["lub8", "lub9"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(lub7))
  })
  let t1231 = @tactics.use_then("lub5", fn(x1222 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub5 = x1222
    let t1228 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(lub5)
    let t1229 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t1228)
    let t1230 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t1229)
    @tactics.choose_then(fn(x1225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1226 = ((x1224 : @kernel.Thm) => @tactics.label_tac("lub7", x1224))(x1225)
      fn(x1227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1226(x1227)
      }
    })(t1230)
  })
  let t1221 = @tactics.use_then("lub3", fn(x1219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub3 = x1219
    @common.label_conjuncts_tac(@list.List(["lub5", "lub6"]), @simp.rewrite_rule(@list.List([@fixed.is_ub()]))(lub3))
  })
  let t1218 = @tactics.use_then("lub2", fn(x1216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub2 = x1216
    @common.label_conjuncts_tac(@list.List(["lub3", "lub4"]), @simp.rewrite_rule(@list.List([@fixed.is_lub()]))(lub2))
  })
  let t1215 = @tactics.use_then("glb7", fn(x1213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb7 = x1213
    @common.label_conjuncts_tac(@list.List(["glb8", "glb9"]), @simp.rewrite_rule(@list.List([@fixed.is_frac()]))(glb7))
  })
  let t1212 = @tactics.use_then("glb5", fn(x1203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb5 = x1203
    let t1209 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(glb5)
    let t1210 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t1209)
    let t1211 = @simp.rewrite_rule(@list.List([@fixed.is_fixed()]))(t1210)
    @tactics.choose_then(fn(x1206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1207 = ((x1205 : @kernel.Thm) => @tactics.label_tac("glb7", x1205))(x1206)
      fn(x1208 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1207(x1208)
      }
    })(t1211)
  })
  let t1202 = @tactics.use_then("glb3", fn(x1200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb3 = x1200
    @common.label_conjuncts_tac(@list.List(["glb5", "glb6"]), @simp.rewrite_rule(@list.List([@fixed.is_lb()]))(glb3))
  })
  let t1199 = @tactics.use_then("glb2", fn(x1197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb2 = x1197
    @common.label_conjuncts_tac(@list.List(["glb3", "glb4"]), @simp.rewrite_rule(@list.List([@fixed.is_glb()]))(glb2))
  })
  let t1195 = @drule.match_mp(fixed_lub_exists())(absx)
  let t1196 = @tactics.choose_then((x1194 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["lub1", "lub2"]), x1194))(t1195)
  let t1193 = @drule.match_mp(fixed_glb_exists())(absx)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.choose_then((x1192 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["glb1", "glb2"]), x1192))(t1193), t1196), t1199), t1202), t1212), t1215), t1218), t1221), t1231), t1234)
}

///|
/// FIXED_GLB_LUB_FRAC
fn step_51() -> Unit raise {
  let t1358 = @tactics.use_then("lub9", fn(x1356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub9_2 = x1356
    @simp.rewrite_tac(@list.List([@equal.gsym(lub9_2)]))
  })
  let t1354 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_le_0())]))
  let t1353 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1352 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(a : Real) * (b : Real) <= real_of_num(0)) == (real_of_num(0) <= a * b)"))]))
  let t1351 = @simp.asm_rewrite_tac(@list.List([]))
  let t1355 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x) + fulp(fmt)"))])), t1351), t1352), t1353), t1354), @int.arith_tac), @tactics.all_tac])
  let t1350 = @tactics.subgoal_then(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) <= real_of_num(0)"), fn(x1347 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1348 = ((x1346 : @kernel.Thm) => @tactics.label_tac("lubgeq0", x1346))(x1347)
    fn(x1349 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1348(x1349)
    }
  })
  let t1345 = @tactics.use_then("glb1", fn(x1343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_5 = x1343
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_5)]))
  })
  let t1342 = @tactics.use_then("plusulp", fn(x1340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let plusulp = x1340
    @simp.rewrite_tac(@list.List([@equal.gsym(plusulp)]))
  })
  let t1339 = @tactics.use_then("ylt0", fn(x1334 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let ylt0 = x1334
    @tactics.use_then("glb7", fn(x1336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let glb7_1 = x1336
      let t1338 = @bool.conj(ylt0, glb7_1)
      @tactics.label_tac("plusulp", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_plus_fulp_neg()))(t1338))
    })
  })
  let t1333 = @simp.gen_rewrite_tac(fn(x1332 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1326 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1327 = @equal.rand_conv(x1326)
      fn(x1328 : @kernel.Term) -> @kernel.Thm raise {
        s1327(x1328)
      }
    })((fn(x1329 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1330 = @equal.once_depth_conv(x1329)
      fn(x1331 : @kernel.Term) -> @kernel.Thm raise {
        s1330(x1331)
      }
    })(x1332))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == -(-a * b)"))]))
  let t1359 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("glb1", fn(x1323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_4 = x1323
    let t1325 = @bool.conj(glb1_4, @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= glb((fmt : Fformat), (x : Real)))")))
    @tactics.label_tac("ylt0", @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) == (y : Real) && !(real_of_num(0) <= x) → y < real_of_num(0)")))(t1325))
  }), t1333), t1339), t1342), t1345), t1350), t1355), t1358), @int.asm_arith_tac)
  let t1322 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t1360 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))"))), t1322), t1359])
  let t1321 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t1320 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t1319 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t1361 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.disj2_tac), t1319), t1320), t1321), @tactics.conj_tac), t1360)
  let t1316 = @tactics.use_then("lub9", fn(x1314 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub9_1 = x1314
    @simp.rewrite_tac(@list.List([@equal.gsym(lub9_1)]))
  })
  let t1310 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1311 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1310), @int.asm_arith_tac)
  let t1312 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1311])
  let t1309 = @tactics.exists_tac(@term_syntax.parse_term("glb((fmt : Fformat), (x : Real))"))
  let t1313 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= (y : Real) → real_of_num(0) <= y"))), t1309), @tactics.conj_tac), t1312), @tactics.all_tac])
  let t1308 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= lub((fmt : Fformat), (x : Real))"), fn(x1305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1306 = ((x1304 : @kernel.Thm) => @tactics.label_tac("lubgeq0", x1304))(x1305)
    fn(x1307 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1306(x1307)
    }
  })
  let t1303 = @tactics.use_then("glb1", fn(x1301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_3 = x1301
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_3)]))
  })
  let t1300 = @tactics.use_then("yge0", fn(x1295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let yge0 = x1295
    @tactics.use_then("glb7", fn(x1297 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let glb7 = x1297
      let t1299 = @bool.conj(yge0, glb7)
      @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_plus_fulp_nneg()))(t1299))]))
    })
  })
  let t1317 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("glb1", fn(x1292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_2 = x1292
    let t1294 = @bool.conj(glb1_2, @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= glb((fmt : Fformat), (x : Real))")))
    @tactics.label_tac("yge0", @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) == (y : Real) && real_of_num(0) <= x → real_of_num(0) <= y")))(t1294))
  }), t1300), t1303), t1308), t1313), t1316), @int.asm_arith_tac)
  let t1291 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t1318 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))"))), t1291), t1317])
  let t1290 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t1289 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t1288 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t1362 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.disj1_tac), t1288), t1289), t1290), @tactics.conj_tac), t1318), t1361])
  let t1363 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= glb((fmt : Fformat), (x : Real))")), t1362)
  let t1285 = @tactics.use_then("lub1", fn(x1283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_1 = x1283
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1_1)]))
  })
  let t1282 = @tactics.use_then("glb1", fn(x1280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_1 = x1280
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_1)]))
  })
  let t1279 = @tactics.use_then("lub9", fn(x1277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub9 = x1277
    @simp.rewrite_tac(@list.List([@equal.gsym(lub9)]))
  })
  let t1286 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("glb9", fn(x1275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb9 = x1275
    @simp.rewrite_tac(@list.List([@equal.gsym(glb9)]))
  }), t1279), t1282), t1285), @int.asm_arith_tac)
  let t1274 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_lt_0())]))
  let t1287 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))"))), t1274), t1286])
  let t1273 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(fr((fmt : Fformat))), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))"))
  let t1272 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t1271 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t1270 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x)"))]))
  let t1269 = @tactics.use_then("lub1", fn(x1267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x1267
    @simp.once_rewrite_tac(@list.List([@equal.gsym(lub1)]))
  })
  let t1364 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.use_then("glb1", fn(x1265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1 = x1265
    @simp.once_rewrite_tac(@list.List([@equal.gsym(glb1)]))
  })), t1269), t1270), t1271), t1272), t1273), @tactics.conj_tac), t1287), t1363])
  let t1264 = @tactics.use_then("absx", fn(x1262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x1262
    @tactics.disj_cases_tac(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_dist()))(absx_1))
  })
  let t1261 = @simp.asm_rewrite_tac(@list.List([]))
  let t1259 = @simp.asm_rewrite_tac(@list.List([]))
  let t1258 = @tactics.exists_tac(@term_syntax.parse_term("glb((fmt : Fformat), (x : Real))"))
  let t1260 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_ff_unique())), t1258), t1259), @tactics.all_tac])
  let t1257 = @tactics.subgoal_then(@term_syntax.parse_term("(f2 : Num) == (f : Num)"), fn(x1254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1255 = ((x1253 : @kernel.Thm) => @tactics.label_tac("f2eq", x1253))(x1254)
    fn(x1256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1255(x1256)
    }
  })
  let t1251 = @simp.asm_rewrite_tac(@list.List([]))
  let t1250 = @tactics.exists_tac(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real))"))
  let t1252 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_ff_unique())), t1250), t1251), @tactics.all_tac])
  let t1249 = @tactics.subgoal_then(@term_syntax.parse_term("(f1 : Num) == (f' : Num)"), fn(x1246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1247 = ((x1245 : @kernel.Thm) => @tactics.label_tac("f1eq", x1245))(x1246)
    fn(x1248 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1247(x1248)
    }
  })
  let t1244 = @tactics.disch_then((x1243 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["lubfrac", "glbfrac"]), x1243))
  let t1242 = @tactics.use_then("absx", fn(x1240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1240
    dump_glb_lub_info(absx)
  })
  let t1239 = @tactics.disch_then(fn(x1236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1237 = ((x1235 : @kernel.Thm) => @tactics.label_tac("absx", x1235))(x1236)
    fn(x1238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1237(x1238)
    }
  })
  let t1365 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1239), t1242), t1244), t1249), t1252), t1257), t1260), t1261), t1264), t1364)
  fixed_glb_lub_frac_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ f1 : Num, ∀ f2 : Num, abs(x) <= finf(fmt) → is_frac(fmt, lub(fmt, x), f1) && is_frac(fmt, glb(fmt, x), f2) → f1 == f2 && lub(fmt, x) == glb(fmt, x) || f1 == f2 + 1 || f1 == f2 - 1"), t1365))
}

///|
let fixed_glb_lub_frac_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LUB_FRAC")

///|
/// `FIXED_GLB_LUB_FRAC`
pub fn fixed_glb_lub_frac() -> @kernel.Thm {
  fixed_glb_lub_frac_c.get()
}

///|
/// FIXED_GLB_LUB_DISCRETE
fn step_52() -> Unit raise {
  let t1384 = @tactics.use_then("sbounds", fn(x1378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let sbounds = x1378
    @tactics.use_then("absx", fn(x1380 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let absx_1 = x1380
      let t1382 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("IN((s : Real), fixed((fmt : Fformat)))")), sbounds)
      let t1383 = @bool.conj(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_is_fixed()))(absx_1), t1382)
      @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_fulp_distance())(t1383)]))
    })
  })
  let t1377 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) == (y : Real) || x == (z : Real) → x <= y || z <= x")))
  let t1374 = @kernel.assume_rule(@term_syntax.parse_term("!((s : Real) < glb((fmt : Fformat), (x : Real)) || lub(fmt, x) < s)"))
  let t1375 = @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Real) < (y : Real) || (z : Real) < x) == (y <= x && x <= z)"))]))(t1374)
  let t1376 = @tactics.label_tac("sbounds", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x) + fulp(fmt)"))]))(t1375))
  let t1385 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1376), t1377), t1384)
  let t1386 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t1385])
  let t1387 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.use_then("absx", fn(x1372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1372
    @tactics.disj_cases_tac(@drule.match_mp(fixed_glb_lub_dist())(absx))
  }), t1386)])
  let t1371 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) < glb((fmt : Fformat), (x : Real)) || lub(fmt, x) < s"))
  let t1370 = @tactics.disch_then(fn(x1367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1368 = ((x1366 : @kernel.Thm) => @tactics.label_tac("absx", x1366))(x1367)
    fn(x1369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1368(x1369)
    }
  })
  let t1388 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1370), @tactics.gen_tac), @tactics.disch_tac), t1371), t1387)
  fixed_glb_lub_discrete_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∀ s : Real, IN(s, fixed(fmt)) → s <= glb(fmt, x) || lub(fmt, x) <= s)"), t1388))
}

///|
let fixed_glb_lub_discrete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LUB_DISCRETE")

///|
/// `FIXED_GLB_LUB_DISCRETE`
pub fn fixed_glb_lub_discrete() -> @kernel.Thm {
  fixed_glb_lub_discrete_c.get()
}

///|
/// FIXED_GLB_LE_0
fn step_53() -> Unit raise {
  let t1407 = @tactics.use_then("glb4", fn(x1403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let glb4 = x1403
    @tactics.use_then("zerolb", fn(x1405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let zerolb = x1405
      @simp.rewrite_tac(@list.List([@drule.match_mp(glb4)(zerolb)]))
    })
  })
  let t1401 = @simp.asm_rewrite_tac(@list.List([]))
  let t1400 = @simp.rewrite_tac(@list.List([fixed_zero_in_fixed()]))
  let t1402 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_lb()])), t1400), t1401), @tactics.all_tac])
  let t1399 = @tactics.subgoal_then(@term_syntax.parse_term("is_lb((fmt : Fformat), (x : Real), real_of_num(0))"), fn(x1396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1397 = ((x1395 : @kernel.Thm) => @tactics.label_tac("zerolb", x1395))(x1396)
    fn(x1398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1397(x1398)
    }
  })
  let t1394 = @simp.asm_rewrite_tac(@list.List([]))
  let t1393 = @tactics.use_then("absx", fn(x1391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1391
    dump_glb_lub_info(absx)
  })
  let t1390 = @tactics.disch_then((x1389 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xgeq0"]), x1389))
  let t1408 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1390), t1393), t1394), t1399), t1402), t1407)
  fixed_glb_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && real_of_num(0) <= x → real_of_num(0) <= glb(fmt, x)"), t1408))
}

///|
let fixed_glb_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LE_0")

///|
/// `FIXED_GLB_LE_0`
pub fn fixed_glb_le_0() -> @kernel.Thm {
  fixed_glb_le_0_c.get()
}

///|
/// FIXED_GLB_LE_0_2
fn step_54() -> Unit raise {
  let t1417 = @simp.asm_rewrite_tac(@list.List([]))
  let t1416 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1415 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1414 = @simp.asm_rewrite_tac(@list.List([]))
  let t1413 = @tactics.use_then("absx", fn(x1411 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1411
    dump_glb_lub_info(absx)
  })
  let t1410 = @tactics.disch_then((x1409 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xgeq0"]), x1409))
  let t1418 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1410), t1413), t1414), t1415), t1416), t1417)
  fixed_glb_le_0_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && x <= real_of_num(0) → glb(fmt, x) <= real_of_num(0)"), t1418))
}

///|
let fixed_glb_le_0_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_GLB_LE_0_2")

///|
/// `FIXED_GLB_LE_0_2`
pub fn fixed_glb_le_0_2() -> @kernel.Thm {
  fixed_glb_le_0_2_c.get()
}

///|
/// FIXED_LUB_LE_0
fn step_55() -> Unit raise {
  let t1427 = @simp.asm_rewrite_tac(@list.List([]))
  let t1426 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1425 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1424 = @simp.asm_rewrite_tac(@list.List([]))
  let t1423 = @tactics.use_then("absx", fn(x1421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1421
    dump_glb_lub_info(absx)
  })
  let t1420 = @tactics.disch_then((x1419 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xgeq0"]), x1419))
  let t1428 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1420), t1423), t1424), t1425), t1426), t1427)
  fixed_lub_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && real_of_num(0) <= x → real_of_num(0) <= lub(fmt, x)"), t1428))
}

///|
let fixed_lub_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_LUB_LE_0")

///|
/// `FIXED_LUB_LE_0`
pub fn fixed_lub_le_0() -> @kernel.Thm {
  fixed_lub_le_0_c.get()
}

///|
/// FIXED_LUB_LE_0_2
fn step_56() -> Unit raise {
  let t1447 = @tactics.use_then("lub4", fn(x1443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let lub4 = x1443
    @tactics.use_then("zerolb", fn(x1445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let zerolb = x1445
      @simp.rewrite_tac(@list.List([@drule.match_mp(lub4)(zerolb)]))
    })
  })
  let t1441 = @simp.asm_rewrite_tac(@list.List([]))
  let t1440 = @simp.rewrite_tac(@list.List([fixed_zero_in_fixed()]))
  let t1442 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_ub()])), t1440), t1441), @tactics.all_tac])
  let t1439 = @tactics.subgoal_then(@term_syntax.parse_term("is_ub((fmt : Fformat), (x : Real), real_of_num(0))"), fn(x1436 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1437 = ((x1435 : @kernel.Thm) => @tactics.label_tac("zerolb", x1435))(x1436)
    fn(x1438 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1437(x1438)
    }
  })
  let t1434 = @simp.asm_rewrite_tac(@list.List([]))
  let t1433 = @tactics.use_then("absx", fn(x1431 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1431
    dump_glb_lub_info(absx)
  })
  let t1430 = @tactics.disch_then((x1429 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xgeq0"]), x1429))
  let t1448 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1430), t1433), t1434), t1439), t1442), t1447)
  fixed_lub_le_0_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && x <= real_of_num(0) → lub(fmt, x) <= real_of_num(0)"), t1448))
}

///|
let fixed_lub_le_0_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_LUB_LE_0_2")

///|
/// `FIXED_LUB_LE_0_2`
pub fn fixed_lub_le_0_2() -> @kernel.Thm {
  fixed_lub_le_0_2_c.get()
}

///|
/// CLOSER_LOWER
fn step_57() -> Unit raise {
  let t1463 = @simp.asm_rewrite_tac(@list.List([]))
  let t1462 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real) - (z : Real)) == z - y"), fn(x1459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1460 = @tactics.assume_tac(x1459)
    fn(x1461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1460(x1461)
    }
  })
  let t1458 = @simp.asm_rewrite_tac(@list.List([]))
  let t1457 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) - (z : Real)) == z - x"), fn(x1454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1455 = @tactics.assume_tac(x1454)
    fn(x1456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1455(x1456)
    }
  })
  let t1453 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) < (z : Real)"), fn(x1450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1451 = @tactics.assume_tac(x1450)
    fn(x1452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1451(x1452)
    }
  })
  let t1449 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1464 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1449), @tactics.disch_tac), t1453), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1457), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1458), t1462), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1463), @int.asm_arith_tac)
  closer_lower_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, x < y && y <= z → closer(y, x, z)"), t1464))
}

///|
let closer_lower_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_LOWER")

///|
/// `CLOSER_LOWER`
pub fn closer_lower() -> @kernel.Thm {
  closer_lower_c.get()
}

///|
/// CLOSER_HIGHER
fn step_58() -> Unit raise {
  let t1479 = @simp.asm_rewrite_tac(@list.List([]))
  let t1478 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real) - (z : Real)) == z - y"), fn(x1475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1476 = @tactics.assume_tac(x1475)
    fn(x1477 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1476(x1477)
    }
  })
  let t1474 = @simp.asm_rewrite_tac(@list.List([]))
  let t1473 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) - (z : Real)) == z - x"), fn(x1470 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1471 = @tactics.assume_tac(x1470)
    fn(x1472 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1471(x1472)
    }
  })
  let t1469 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) < (z : Real)"), fn(x1466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1467 = @tactics.assume_tac(x1466)
    fn(x1468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1467(x1468)
    }
  })
  let t1465 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1480 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1465), @tactics.disch_tac), t1469), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1473), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1474), t1478), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1479), @int.asm_arith_tac)
  closer_higher_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, x <= y && y < z → closer(y, z, x)"), t1480))
}

///|
let closer_higher_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_HIGHER")

///|
/// `CLOSER_HIGHER`
pub fn closer_higher() -> @kernel.Thm {
  closer_higher_c.get()
}

///|
/// CLOSER_EQ
fn step_59() -> Unit raise {
  let t1481 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1482 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1481), @int.arith_tac)
  closer_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, closer(y, y, x) == false"), t1482))
}

///|
let closer_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_EQ")

///|
/// `CLOSER_EQ`
pub fn closer_eq() -> @kernel.Thm {
  closer_eq_c.get()
}

///|
/// CLOSER_NEG
fn step_60() -> Unit raise {
  let t1483 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1484 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1483), @int.arith_tac)
  closer_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, closer(x, y, a) → !closer(y, x, a)"), t1484))
}

///|
let closer_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_NEG")

///|
/// `CLOSER_NEG`
pub fn closer_neg() -> @kernel.Thm {
  closer_neg_c.get()
}

///|
/// CLOSER_TRANS
fn step_61() -> Unit raise {
  let t1485 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1486 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1485), @int.arith_tac)
  closer_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, ∀ z : Real, closer(x, y, a) && closer(y, z, a) → closer(x, z, a)"), t1486))
}

///|
let closer_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_TRANS")

///|
/// `CLOSER_TRANS`
pub fn closer_trans() -> @kernel.Thm {
  closer_trans_c.get()
}

///|
/// CLOSER_TRANS_2
fn step_62() -> Unit raise {
  let t1487 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1488 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1487), @int.arith_tac)
  closer_trans_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, ∀ z : Real, !closer(x, y, a) && !closer(y, x, a) && closer(y, z, a) → closer(x, z, a)"), t1488))
}

///|
let closer_trans_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_TRANS_2")

///|
/// `CLOSER_TRANS_2`
pub fn closer_trans_2() -> @kernel.Thm {
  closer_trans_2_c.get()
}

///|
/// CLOSER_BETWEEN_1
fn step_63() -> Unit raise {
  let t1489 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1490 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1489), @int.arith_tac)
  closer_between_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, (closer(x, y, a) || !closer(y, x, a)) && x <= a && a <= y → abs(x - a) <= abs(y - x) / real_of_num(2)"), t1490))
}

///|
let closer_between_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_BETWEEN_1")

///|
/// `CLOSER_BETWEEN_1`
pub fn closer_between_1() -> @kernel.Thm {
  closer_between_1_c.get()
}

///|
/// CLOSER_BETWEEN_2
fn step_64() -> Unit raise {
  let t1491 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t1492 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1491), @int.arith_tac)
  closer_between_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, (closer(y, x, a) || !closer(x, y, a)) && x <= a && a <= y → abs(y - a) <= abs(y - x) / real_of_num(2)"), t1492))
}

///|
let closer_between_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSER_BETWEEN_2")

///|
/// `CLOSER_BETWEEN_2`
pub fn closer_between_2() -> @kernel.Thm {
  closer_between_2_c.get()
}

///|
/// is_closest
fn step_65() -> Unit raise {
  is_closest_c.set(@define.define_(@term_syntax.parse_term("(is_closest : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (∀ s : Real, IN(s, fixed(fmt)) && !(s == y) → closer(y, s, x) || !closer(s, y, x))")))
}

///|
let is_closest_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("is_closest")

///|
/// `is_closest`
pub fn is_closest() -> @kernel.Thm {
  is_closest_c.get()
}

///|
/// to_even
fn step_66() -> Unit raise {
  to_even_c.set(@define.define_(@term_syntax.parse_term("(to_even : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (∀ y2 : Real, ∀ f : Num, IN(y2, fixed(fmt)) && is_closest(fmt, x, y) && is_closest(fmt, x, y2) && !(y2 == y) && is_frac(fmt, y, f) → EVEN(f))")))
}

///|
let to_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("to_even")

///|
/// `to_even`
pub fn to_even() -> @kernel.Thm {
  to_even_c.get()
}

///|
/// glb_fixed_proof
fn step_67() -> Unit {
  let t1502 = @tactics.use_then("glbfixed", fn(x1500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glbfixed = x1500
    @simp.rewrite_tac(@list.List([glbfixed]))
  })
  let t1499 = @tactics.use_then("glb1", fn(x1497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1 = x1497
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1)]))
  })
  glb_fixed_proof_c.set(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("absx", fn(x1493 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1493
    let t1495 = @drule.match_mp(fixed_glb_is_fixed())(absx)
    let t1496 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(t1495)
    @tactics.label_tac("glbfixed", @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t1496))
  }), t1499), t1502))
}

///|
let glb_fixed_proof_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("glb_fixed_proof")

///|
/// `glb_fixed_proof`
pub fn glb_fixed_proof(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (glb_fixed_proof_c.get())(x)
}

///|
/// lub_fixed_proof
fn step_68() -> Unit {
  let t1512 = @tactics.use_then("lubfixed", fn(x1510 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lubfixed = x1510
    @simp.rewrite_tac(@list.List([lubfixed]))
  })
  let t1509 = @tactics.use_then("lub1", fn(x1507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x1507
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1)]))
  })
  lub_fixed_proof_c.set(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("absx", fn(x1503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1503
    let t1505 = @drule.match_mp(fixed_lub_is_fixed())(absx)
    let t1506 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(t1505)
    @tactics.label_tac("lubfixed", @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t1506))
  }), t1509), t1512))
}

///|
let lub_fixed_proof_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("lub_fixed_proof")

///|
/// `lub_fixed_proof`
pub fn lub_fixed_proof(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (lub_fixed_proof_c.get())(x)
}

///|
/// FIXED_RD_NEAREST_CLOSEST
fn step_69() -> Unit raise {
  let t1631 = @tactics.match_mp_tac(closer_higher())
  let t1632 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1631), @int.asm_arith_tac)
  let t1630 = @simp.rewrite_tac(@list.List([closer_eq()]))
  let t1629 = @tactics.use_then("lub1", fn(x1627 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_3 = x1627
    @simp.once_rewrite_tac(@list.List([lub1_3]))
  })
  let t1633 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1629), t1630), t1632])
  let t1634 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == lub((fmt : Fformat), (x : Real))")), t1633)
  let t1624 = @tactics.match_mp_tac(closer_lower())
  let t1623 = @simp.asm_rewrite_tac(@list.List([]))
  let t1622 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1621 = @tactics.match_mp_tac(closer_trans_2())
  let t1625 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1621), t1622), t1623), t1624), @int.asm_arith_tac)
  let t1620 = @simp.asm_rewrite_tac(@list.List([]))
  let t1619 = @tactics.use_then("glb1", fn(x1617 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_3 = x1617
    @simp.rewrite_tac(@list.List([glb1_3]))
  })
  let t1626 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1619), t1620), t1625])
  let t1635 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == glb((fmt : Fformat), (x : Real))")), t1626), t1634])
  let t1616 = @tactics.use_then("absx", fn(x1612 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_4 = x1612
    @tactics.use_then("sfixed", fn(x1614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let sfixed_3 = x1614
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_4))(sfixed_3))
    })
  })
  let t1611 = @tactics.disch_then((x1610 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sfixed", "sneqyp"]), x1610))
  let t1609 = @simp.asm_rewrite_tac(@list.List([]))
  let t1636 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y' : Real)")), t1609), @tactics.conj_tac), @list.List([lub_fixed_proof, @tactics.all_tac])), @tactics.gen_tac), t1611), @tactics.disj2_tac), t1616), t1635)
  let t1604 = @tactics.match_mp_tac(closer_higher())
  let t1603 = @simp.asm_rewrite_tac(@list.List([]))
  let t1602 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1601 = @tactics.match_mp_tac(closer_trans_2())
  let t1605 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1601), t1602), t1603), t1604), @int.asm_arith_tac)
  let t1600 = @simp.asm_rewrite_tac(@list.List([]))
  let t1599 = @tactics.use_then("lub1", fn(x1597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_2 = x1597
    @simp.once_rewrite_tac(@list.List([lub1_2]))
  })
  let t1606 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1599), t1600), t1605])
  let t1607 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == lub((fmt : Fformat), (x : Real))")), t1606)
  let t1594 = @tactics.match_mp_tac(closer_lower())
  let t1595 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1594), @int.asm_arith_tac)
  let t1593 = @simp.rewrite_tac(@list.List([closer_eq()]))
  let t1592 = @tactics.use_then("glb1", fn(x1590 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_2 = x1590
    @simp.rewrite_tac(@list.List([glb1_2]))
  })
  let t1596 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1592), t1593), t1595])
  let t1608 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == glb((fmt : Fformat), (x : Real))")), t1596), t1607])
  let t1589 = @tactics.use_then("absx", fn(x1585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_3 = x1585
    @tactics.use_then("sfixed", fn(x1587 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let sfixed_2 = x1587
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_3))(sfixed_2))
    })
  })
  let t1584 = @tactics.disch_then((x1583 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sfixed", "sneqy"]), x1583))
  let t1582 = @simp.asm_rewrite_tac(@list.List([]))
  let t1637 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y : Real)")), t1582), @tactics.conj_tac), @list.List([glb_fixed_proof, @tactics.all_tac])), @tactics.gen_tac), t1584), @tactics.disj2_tac), t1589), t1608), t1636])
  let t1579 = @tactics.then_tac(@tactics.match_mp_tac(closer_higher()), @int.asm_arith_tac)
  let t1576 = @tactics.match_mp_tac(closer_lower())
  let t1575 = @simp.asm_rewrite_tac(@list.List([]))
  let t1574 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1577 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_trans()), t1574), t1575), t1576), @int.asm_arith_tac)
  let t1573 = @simp.asm_rewrite_tac(@list.List([]))
  let t1572 = @tactics.use_then("glb1", fn(x1570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_1 = x1570
    @simp.rewrite_tac(@list.List([glb1_1]))
  })
  let t1578 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1572), t1573), t1577])
  let t1580 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == glb((fmt : Fformat), (x : Real))")), t1578), t1579])
  let t1569 = @tactics.use_then("absx", fn(x1565 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_2 = x1565
    @tactics.use_then("sfixed", fn(x1567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let sfixed_1 = x1567
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_2))(sfixed_1))
    })
  })
  let t1564 = @tactics.disch_then((x1563 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sfixed", "sneqyp"]), x1563))
  let t1562 = @simp.asm_rewrite_tac(@list.List([]))
  let t1581 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y' : Real)")), t1562), @tactics.conj_tac), @list.List([lub_fixed_proof, @tactics.all_tac])), @tactics.gen_tac), t1564), @tactics.disj1_tac), t1569), t1580), @tactics.all_tac])
  let t1556 = @tactics.match_mp_tac(closer_higher())
  let t1555 = @simp.asm_rewrite_tac(@list.List([]))
  let t1554 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_trans()), t1554), t1555), t1556), @int.asm_arith_tac)
  let t1553 = @simp.asm_rewrite_tac(@list.List([]))
  let t1552 = @tactics.use_then("lub1", fn(x1550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_1 = x1550
    @simp.rewrite_tac(@list.List([lub1_1]))
  })
  let t1558 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1552), t1553), t1557])
  let t1559 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == lub((fmt : Fformat), (x : Real))")), t1558)
  let t1549 = @tactics.match_mp_tac(closer_lower())
  let t1560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(s : Real) < glb((fmt : Fformat), (x : Real))"), fn(x1546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1547 = @tactics.assume_tac(x1546)
    fn(x1548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1547(x1548)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1549), @int.asm_arith_tac), t1559])
  let t1545 = @tactics.use_then("absx", fn(x1541 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_1 = x1541
    @tactics.use_then("sfixed", fn(x1543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let sfixed = x1543
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_1))(sfixed))
    })
  })
  let t1540 = @tactics.disch_then((x1539 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sfixed", "sneqy"]), x1539))
  let t1538 = @simp.rewrite_tac(@list.List([is_closest()]))
  let t1537 = @simp.asm_rewrite_tac(@list.List([]))
  let t1561 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y : Real)")), t1537), @tactics.conj_tac), @list.List([glb_fixed_proof, @tactics.all_tac])), t1538), @tactics.gen_tac), t1540), @tactics.disj1_tac), t1545), t1560), @tactics.all_tac])
  let t1536 = @tactics.use_then("lub1", fn(x1534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x1534
    @simp.rewrite_tac(@list.List([lub1]))
  })
  let t1533 = @tactics.use_then("glb1", fn(x1531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1 = x1531
    @simp.rewrite_tac(@list.List([glb1]))
  })
  let t1530 = @tactics.use_then("hidef", fn(x1528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let hidef = x1528
    @simp.rewrite_tac(@list.List([@equal.gsym(hidef)]))
  })
  let t1527 = @tactics.use_then("lodef", fn(x1525 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lodef = x1525
    @simp.rewrite_tac(@list.List([@equal.gsym(lodef)]))
  })
  let t1524 = @tactics.use_then("absx", fn(x1522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1522
    dump_glb_lub_info(absx)
  })
  let t1521 = @tactics.label_tac("hidef", @kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == (hi : Real)")))
  let t1520 = @tactics.label_tac("lodef", @kernel.assume_rule(@term_syntax.parse_term("glb((fmt : Fformat), (x : Real)) == (lo : Real)")))
  let t1519 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t1518 = @simp.rewrite_tac(@list.List([is_closest()]))
  let t1517 = @tactics.disch_then(fn(x1514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1515 = ((x1513 : @kernel.Thm) => @tactics.label_tac("absx", x1513))(x1514)
    fn(x1516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1515(x1516)
    }
  })
  let t1638 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1517), t1518), t1519), @pair.let_tac), t1520), t1521), t1524), t1527), t1530), t1533), t1536), @class.cond_cases_tac), t1561), @class.cond_cases_tac), t1581), @class.cond_cases_tac), t1637)
  fixed_rd_nearest_closest_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, fround(fmt, To_near, x) == y && is_fixed(fmt, y) && is_closest(fmt, x, y))"), t1638))
}

///|
let fixed_rd_nearest_closest_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_CLOSEST")

///|
/// `FIXED_RD_NEAREST_CLOSEST`
pub fn fixed_rd_nearest_closest() -> @kernel.Thm {
  fixed_rd_nearest_closest_c.get()
}

///|
/// FIXED_RD_NEAREST_EVEN
fn step_70() -> Unit raise {
  let t1949 = @simp.asm_rewrite_tac(@list.List([]))
  let t1948 = @tactics.use_then("e1", fn(x1946 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e1_2 = x1946
    @simp.rewrite_tac(@list.List([@equal.gsym(e1_2)]))
  })
  let t1945 = @simp.rewrite_tac(@list.List([]))
  let t1944 = @simp.gen_rewrite_tac(fn(x1943 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1937 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1938 = @equal.rand_conv(x1937)
      fn(x1939 : @kernel.Term) -> @kernel.Thm raise {
        s1938(x1939)
      }
    })((fn(x1940 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1941 = @equal.once_depth_conv(x1940)
      fn(x1942 : @kernel.Term) -> @kernel.Thm raise {
        s1941(x1942)
      }
    })(x1943))
  }, @list.List([@arith.even()]))
  let t1936 = @simp.gen_rewrite_tac(fn(x1935 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1929 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1930 = @equal.rand_conv(x1929)
      fn(x1931 : @kernel.Term) -> @kernel.Thm raise {
        s1930(x1931)
      }
    })((fn(x1932 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1933 = @equal.once_depth_conv(x1932)
      fn(x1934 : @kernel.Term) -> @kernel.Thm raise {
        s1933(x1934)
      }
    })(x1935))
  }, @list.List([@arith.even()]))
  let t1928 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 == SUC(0)"))]))
  let t1927 = @simp.rewrite_tac(@list.List([@arith.even_sub()]))
  let t1926 = @simp.asm_rewrite_tac(@list.List([]))
  let t1950 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(f' : Num) == (f : Num) - 1"))])), t1926), t1927), @tactics.disj2_tac), t1928), t1936), t1944), t1945), t1948), t1949)
  let t1925 = @simp.asm_rewrite_tac(@list.List([]))
  let t1924 = @simp.rewrite_tac(@list.List([@arith.even()]))
  let t1923 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1())]))
  let t1922 = @tactics.use_then("e1", fn(x1920 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e1_1 = x1920
    @simp.once_rewrite_tac(@list.List([@equal.gsym(e1_1)]))
  })
  let t1919 = @simp.asm_rewrite_tac(@list.List([]))
  let t1951 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(f' : Num) == (f : Num) + 1"))])), t1919), t1922), t1923), t1924), t1925), t1950])
  let t1918 = @tactics.disj_cases_tac(@kernel.assume_rule(@term_syntax.parse_term("(f' : Num) == (f : Num) + 1 || f' == f - 1")))
  let t1917 = @tactics.use_then("absx", fn(x1905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_4 = x1905
    @tactics.use_then("glb7", fn(x1907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb7_3 = x1907
      @tactics.use_then("glb1", fn(x1909 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let glb1_4 = x1909
        @tactics.use_then("lub1", fn(x1911 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
          let lub1_4 = x1911
          @tactics.use_then("lub7", fn(x1913 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let lub7_1 = x1913
            let t1915 = @simp.rewrite_rule(@list.List([@equal.gsym(glb1_4)]))(glb7_3)
            let t1916 = @bool.conj(@simp.rewrite_rule(@list.List([@equal.gsym(lub1_4)]))(lub7_1), t1915)
            @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_frac()))(absx_4))(t1916))
          })
        })
      })
    })
  })
  let t1904 = @tactics.use_then("glb7", fn(x1899 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let glb7_2 = x1899
    @tactics.use_then("e2", fn(x1901 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let e2_1 = x1901
      let t1903 = @bool.conj(glb7_2, e2_1)
      @tactics.label_tac("f2eq", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_ff_unique()))(t1903))
    })
  })
  let t1898 = @tactics.use_then("glb5", fn(x1894 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb5_1 = x1894
    let t1897 = @drule.match_mp(fixed_ff_exists())(glb5_1)
    @tactics.x_choose_then(@term_syntax.parse_term("(fy : Num)"))((x1896 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["e1", "e2"]), x1896))(t1897)
  })
  let t1893 = @tactics.use_then("feq", fn(x1891 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let feq_1 = x1891
    @simp.rewrite_tac(@list.List([@equal.gsym(feq_1)]))
  })
  let t1890 = @tactics.use_then("lub7", fn(x1885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let lub7 = x1885
    @tactics.use_then("yfrac", fn(x1887 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let yfrac_1 = x1887
      let t1889 = @bool.conj(lub7, yfrac_1)
      @tactics.label_tac("feq", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_ff_unique()))(t1889))
    })
  })
  let t1879 = @tactics.use_then("y2closest", fn(x1874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let y2closest_3 = x1874
    @tactics.use_then("notcl", fn(x1876 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let notcl_3 = x1876
      let t1878 = @bool.conj(y2closest_3, notcl_3)
      @tactics.contr_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && !a) == false"))]))(t1878))
    })
  })
  let t1871 = @tactics.then_tac(@tactics.match_mp_tac(closer_higher()), @int.asm_arith_tac)
  let t1870 = @tactics.match_mp_tac(closer_higher())
  let t1872 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1870), @int.asm_arith_tac), t1871])
  let t1869 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t1868 = @simp.asm_rewrite_tac(@list.List([]))
  let t1867 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t1866 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1865 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t1873 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([is_closest()])), t1865), t1866), t1867), t1868), t1869), @tactics.conj_tac), t1872), @tactics.all_tac])
  let t1880 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!is_closest((fmt : Fformat), (x : Real), (y2 : Real))"), fn(x1862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1863 = ((x1861 : @kernel.Thm) => @tactics.label_tac("notcl", x1861))(x1862)
    fn(x1864 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1863(x1864)
    }
  }), t1873), t1879)
  let t1881 = @list.List([@tactics.use_then("lub1", fn(x1855 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let lub1_3 = x1855
    @tactics.use_then("y2neqy", fn(x1857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y2neqy = x1857
      let t1859 = @kernel.assume_rule(@term_syntax.parse_term("(y2 : Real) == lub((fmt : Fformat), (x : Real))"))
      let t1860 = @bool.conj(@simp.rewrite_rule(@list.List([lub1_3]))(t1859), y2neqy)
      @tactics.contr_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && !a) == false"))]))(t1860))
    })
  }), t1880])
  let t1882 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y2 : Real) == lub((fmt : Fformat), (x : Real))")), t1881)
  let t1852 = @tactics.use_then("y2closest", fn(x1847 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let y2closest_2 = x1847
    @tactics.use_then("notcl", fn(x1849 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let notcl_2 = x1849
      let t1851 = @bool.conj(y2closest_2, notcl_2)
      @tactics.contr_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && !a) == false"))]))(t1851))
    })
  })
  let t1843 = @tactics.match_mp_tac(closer_lower())
  let t1842 = @simp.asm_rewrite_tac(@list.List([]))
  let t1841 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1844 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_trans_2()), t1841), t1842), t1843), @int.asm_arith_tac)
  let t1840 = @tactics.match_mp_tac(closer_lower())
  let t1839 = @simp.asm_rewrite_tac(@list.List([]))
  let t1838 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1837 = @tactics.match_mp_tac(closer_trans_2())
  let t1845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1837), t1838), t1839), t1840), @int.asm_arith_tac), t1844])
  let t1836 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t1835 = @simp.asm_rewrite_tac(@list.List([]))
  let t1834 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t1833 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1832 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t1846 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([is_closest()])), t1832), t1833), t1834), t1835), t1836), @tactics.conj_tac), t1845), @tactics.all_tac])
  let t1853 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!is_closest((fmt : Fformat), (x : Real), (y2 : Real))"), fn(x1829 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1830 = ((x1828 : @kernel.Thm) => @tactics.label_tac("notcl", x1828))(x1829)
    fn(x1831 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1830(x1831)
    }
  }), t1846), t1852)
  let t1827 = @simp.asm_rewrite_tac(@list.List([]))
  let t1826 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("(y2 : Real) == glb((fmt : Fformat), (x : Real))")))]))
  let t1825 = @tactics.use_then("glb1", fn(x1823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_3 = x1823
    @simp.once_rewrite_tac(@list.List([@equal.gsym(glb1_3)]))
  })
  let t1854 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()])), t1825), t1826), t1827), t1853])
  let t1883 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y2 : Real) == glb((fmt : Fformat), (x : Real))")), t1854), t1882])
  let t1884 = @list.List([@tactics.thenl(@tactics.use_then("absx", fn(x1819 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_3 = x1819
    @tactics.use_then("y2fixed", fn(x1821 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y2fixed_2 = x1821
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_3))(y2fixed_2))
    })
  }), t1883), @tactics.all_tac])
  let t1818 = @tactics.subgoal_then(@term_syntax.parse_term("!((y' : Real) == (y : Real))"), fn(x1815 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1816 = ((x1814 : @kernel.Thm) => @tactics.label_tac("lubneqglb", x1814))(x1815)
    fn(x1817 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1816(x1817)
    }
  })
  let t1813 = @tactics.disch_then((x1812 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y2fixed", "yclosest", "y2closest", "y2neqy", "yfrac"]), x1812))
  let t1811 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1810 = @simp.rewrite_tac(@list.List([to_even()]))
  let t1809 = @simp.asm_rewrite_tac(@list.List([]))
  let t1808 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1806 = @simp.asm_rewrite_tac(@list.List([]))
  let t1805 = @tactics.use_then("e1", fn(x1803 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let e1 = x1803
    @simp.rewrite_tac(@list.List([@equal.gsym(e1)]))
  })
  let t1802 = @tactics.use_then("f2eq", fn(x1800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let f2eq = x1800
    @simp.rewrite_tac(@list.List([f2eq]))
  })
  let t1799 = @tactics.use_then("glb7", fn(x1794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let glb7_1 = x1794
    @tactics.use_then("e2", fn(x1796 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let e2 = x1796
      let t1798 = @bool.conj(glb7_1, e2)
      @tactics.label_tac("f2eq", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_ff_unique()))(t1798))
    })
  })
  let t1793 = @tactics.use_then("glb5", fn(x1789 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb5 = x1789
    let t1792 = @drule.match_mp(fixed_ff_exists())(glb5)
    @tactics.x_choose_then(@term_syntax.parse_term("(fy : Num)"))((x1791 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["e1", "e2"]), x1791))(t1792)
  })
  let t1788 = @tactics.use_then("feq", fn(x1786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let feq = x1786
    @simp.rewrite_tac(@list.List([@equal.gsym(feq)]))
  })
  let t1785 = @tactics.use_then("glb7", fn(x1780 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let glb7 = x1780
    @tactics.use_then("yfrac", fn(x1782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let yfrac = x1782
      let t1784 = @bool.conj(glb7, yfrac)
      @tactics.label_tac("feq", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_ff_unique()))(t1784))
    })
  })
  let t1779 = @tactics.disch_then((x1778 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y2fixed", "yclosest", "y2closest", "y2neqy", "yfrac"]), x1778))
  let t1777 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1776 = @simp.rewrite_tac(@list.List([to_even()]))
  let t1775 = @simp.asm_rewrite_tac(@list.List([]))
  let t1807 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y : Real)")), t1775), @tactics.conj_tac), @list.List([glb_fixed_proof, @tactics.all_tac])), t1776), t1777), t1779), t1785), t1788), t1793), t1799), t1802), t1805), t1806), @tactics.all_tac])
  let t1773 = @tactics.use_then("y2closest", fn(x1768 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let y2closest_1 = x1768
    @tactics.use_then("notcl", fn(x1770 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let notcl_1 = x1770
      let t1772 = @bool.conj(y2closest_1, notcl_1)
      @tactics.contr_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && !a) == false"))]))(t1772))
    })
  })
  let t1763 = @tactics.then_tac(@tactics.match_mp_tac(closer_higher()), @int.asm_arith_tac)
  let t1762 = @tactics.match_mp_tac(closer_higher())
  let t1764 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1762), @int.asm_arith_tac), t1763])
  let t1760 = @simp.asm_rewrite_tac(@list.List([]))
  let t1761 = @list.List([@tactics.then_tac(@tactics.use_then("lub1", fn(x1758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_2 = x1758
    @simp.rewrite_tac(@list.List([lub1_2]))
  }), t1760), @tactics.all_tac])
  let t1765 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((y2 : Real) == lub((fmt : Fformat), (x : Real)))"), fn(x1755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1756 = @tactics.assume_tac(x1755)
    fn(x1757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1756(x1757)
    }
  }), t1761), @tactics.conj_tac), t1764)
  let t1751 = @tactics.match_mp_tac(closer_lower())
  let t1750 = @simp.asm_rewrite_tac(@list.List([]))
  let t1749 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1752 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_trans()), t1749), t1750), t1751), @int.asm_arith_tac)
  let t1748 = @tactics.match_mp_tac(closer_lower())
  let t1747 = @simp.asm_rewrite_tac(@list.List([]))
  let t1746 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1745 = @tactics.match_mp_tac(closer_trans())
  let t1753 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1745), t1746), t1747), t1748), @int.asm_arith_tac), t1752]))
  let t1744 = @simp.asm_rewrite_tac(@list.List([]))
  let t1743 = @tactics.match_mp_tac(closer_neg())
  let t1742 = @simp.asm_rewrite_tac(@list.List([]))
  let t1741 = @tactics.use_then("glb1", fn(x1739 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_2 = x1739
    @simp.rewrite_tac(@list.List([glb1_2]))
  })
  let t1754 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1741), t1742), t1743), t1744), t1753])
  let t1766 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y2 : Real) == glb((fmt : Fformat), (x : Real))")), t1754), t1765])
  let t1738 = @tactics.use_then("absx", fn(x1734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_2 = x1734
    @tactics.use_then("y2fixed", fn(x1736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y2fixed_1 = x1736
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_2))(y2fixed_1))
    })
  })
  let t1733 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t1732 = @simp.asm_rewrite_tac(@list.List([]))
  let t1731 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t1730 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1729 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t1767 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([is_closest()])), t1729), t1730), t1731), t1732), t1733), t1738), t1766), @tactics.all_tac])
  let t1728 = @tactics.subgoal_then(@term_syntax.parse_term("!is_closest((fmt : Fformat), (x : Real), (y2 : Real))"), fn(x1725 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1726 = ((x1724 : @kernel.Thm) => @tactics.label_tac("notcl", x1724))(x1725)
    fn(x1727 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1726(x1727)
    }
  })
  let t1723 = @tactics.disch_then((x1722 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y2fixed", "yclosest", "y2closest", "y2neqy", "yfrac"]), x1722))
  let t1721 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1720 = @simp.rewrite_tac(@list.List([to_even()]))
  let t1719 = @simp.asm_rewrite_tac(@list.List([]))
  let t1774 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y' : Real)")), t1719), @tactics.conj_tac), @list.List([lub_fixed_proof, @tactics.all_tac])), t1720), t1721), t1723), t1728), t1767), t1773), @tactics.all_tac])
  let t1717 = @tactics.use_then("y2closest", fn(x1712 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let y2closest = x1712
    @tactics.use_then("notcl", fn(x1714 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let notcl = x1714
      let t1716 = @bool.conj(y2closest, notcl)
      @tactics.contr_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && !a) == false"))]))(t1716))
    })
  })
  let t1705 = @tactics.match_mp_tac(closer_higher())
  let t1704 = @simp.asm_rewrite_tac(@list.List([]))
  let t1703 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1706 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_trans()), t1703), t1704), t1705), @int.asm_arith_tac)
  let t1702 = @tactics.match_mp_tac(closer_higher())
  let t1701 = @simp.asm_rewrite_tac(@list.List([]))
  let t1700 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t1699 = @tactics.match_mp_tac(closer_trans())
  let t1707 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1699), t1700), t1701), t1702), @int.asm_arith_tac), t1706]))
  let t1698 = @simp.asm_rewrite_tac(@list.List([]))
  let t1697 = @tactics.match_mp_tac(closer_neg())
  let t1696 = @simp.asm_rewrite_tac(@list.List([]))
  let t1695 = @tactics.use_then("lub1", fn(x1693 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_1 = x1693
    @simp.rewrite_tac(@list.List([lub1_1]))
  })
  let t1708 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1695), t1696), t1697), t1698), t1707])
  let t1709 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y2 : Real) == lub((fmt : Fformat), (x : Real))")), t1708)
  let t1691 = @tactics.then_tac(@tactics.match_mp_tac(closer_lower()), @int.asm_arith_tac)
  let t1690 = @tactics.match_mp_tac(closer_lower())
  let t1692 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_neg()), t1690), @int.asm_arith_tac), t1691])
  let t1688 = @simp.asm_rewrite_tac(@list.List([]))
  let t1689 = @list.List([@tactics.then_tac(@tactics.use_then("glb1", fn(x1686 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_1 = x1686
    @simp.rewrite_tac(@list.List([glb1_1]))
  }), t1688), @tactics.all_tac])
  let t1710 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((y2 : Real) == glb((fmt : Fformat), (x : Real)))"), fn(x1683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1684 = ((x1682 : @kernel.Thm) => @tactics.label_tac("y2negglb", x1682))(x1683)
    fn(x1685 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1684(x1685)
    }
  }), t1689), @tactics.conj_tac), t1692), t1709])
  let t1681 = @tactics.use_then("absx", fn(x1677 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_1 = x1677
    @tactics.use_then("y2fixed", fn(x1679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y2fixed = x1679
      @tactics.disj_cases_tac(@drule.match_mp(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_glb_lub_discrete()))(absx_1))(y2fixed))
    })
  })
  let t1676 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t1675 = @simp.asm_rewrite_tac(@list.List([]))
  let t1674 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t1673 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1672 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t1711 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([is_closest()])), t1672), t1673), t1674), t1675), t1676), t1681), t1710), @tactics.all_tac])
  let t1671 = @tactics.subgoal_then(@term_syntax.parse_term("!is_closest((fmt : Fformat), (x : Real), (y2 : Real))"), fn(x1668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1669 = ((x1667 : @kernel.Thm) => @tactics.label_tac("notcl", x1667))(x1668)
    fn(x1670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1669(x1670)
    }
  })
  let t1666 = @tactics.disch_then((x1665 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y2fixed", "yclosest", "y2closest", "y2neqy", "yfrac"]), x1665))
  let t1664 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1663 = @simp.rewrite_tac(@list.List([to_even()]))
  let t1662 = @simp.asm_rewrite_tac(@list.List([]))
  let t1718 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y : Real)")), t1662), @tactics.conj_tac), @list.List([glb_fixed_proof, @tactics.all_tac])), t1663), t1664), t1666), t1671), t1711), t1717), @tactics.all_tac])
  let t1661 = @tactics.use_then("lub1", fn(x1659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x1659
    @simp.rewrite_tac(@list.List([lub1]))
  })
  let t1658 = @tactics.use_then("glb1", fn(x1656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1 = x1656
    @simp.rewrite_tac(@list.List([glb1]))
  })
  let t1655 = @tactics.use_then("hidef", fn(x1653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let hidef = x1653
    @simp.rewrite_tac(@list.List([@equal.gsym(hidef)]))
  })
  let t1652 = @tactics.use_then("lodef", fn(x1650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lodef = x1650
    @simp.rewrite_tac(@list.List([@equal.gsym(lodef)]))
  })
  let t1649 = @tactics.use_then("absx", fn(x1647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1647
    dump_glb_lub_info(absx)
  })
  let t1646 = @tactics.label_tac("hidef", @kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == (hi : Real)")))
  let t1645 = @tactics.label_tac("lodef", @kernel.assume_rule(@term_syntax.parse_term("glb((fmt : Fformat), (x : Real)) == (lo : Real)")))
  let t1644 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t1643 = @tactics.disch_then(fn(x1640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1641 = ((x1639 : @kernel.Thm) => @tactics.label_tac("absx", x1639))(x1640)
    fn(x1642 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1641(x1642)
    }
  })
  let t1952 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1643), t1644), @pair.let_tac), t1645), t1646), t1649), t1652), t1655), t1658), t1661), @class.cond_cases_tac), t1718), @class.cond_cases_tac), t1774), @class.cond_cases_tac), t1807), t1808), t1809), @tactics.conj_tac), @list.List([lub_fixed_proof, @tactics.all_tac])), t1810), t1811), t1813), t1818), t1884), t1890), t1893), t1898), t1904), t1917), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1918), t1951)
  fixed_rd_nearest_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, fround(fmt, To_near, x) == y && is_fixed(fmt, y) && to_even(fmt, x, y))"), t1952))
}

///|
let fixed_rd_nearest_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_EVEN")

///|
/// `FIXED_RD_NEAREST_EVEN`
pub fn fixed_rd_nearest_even() -> @kernel.Thm {
  fixed_rd_nearest_even_c.get()
}

///|
/// FIXED_RD_NEAREST_EXISTS
fn step_71() -> Unit raise {
  let t1975 = @simp.asm_rewrite_tac(@list.List([]))
  let t1974 = @tactics.use_then("eq2", fn(x1972 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let eq2 = x1972
    @simp.rewrite_tac(@list.List([eq2]))
  })
  let t1971 = @simp.expand_tac("y")
  let t1970 = @simp.asm_rewrite_tac(@list.List([]))
  let t1969 = @simp.expand_tac("y")
  let t1968 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1967 = @tactics.use_then("absx", fn(x1963 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x1963
    let t1966 = @drule.match_mp(fixed_rd_nearest_even())(absx_1)
    @tactics.choose_then((x1965 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["eq2", "fixed2", "even"]), x1965))(t1966)
  })
  let t1962 = @tactics.use_then("absx", fn(x1958 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1958
    let t1961 = @drule.match_mp(fixed_rd_nearest_closest())(absx)
    @tactics.choose_then((x1960 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["eq1", "fixed1", "closest"]), x1960))(t1961)
  })
  let t1957 = @tactics.disch_then(fn(x1954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1955 = ((x1953 : @kernel.Thm) => @tactics.label_tac("absx", x1953))(x1954)
    fn(x1956 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1955(x1956)
    }
  })
  let t1976 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1957), t1962), t1967), t1968), t1969), t1970), t1971), t1974), t1975)
  fixed_rd_nearest_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, fround(fmt, To_near, x) == y && is_fixed(fmt, y) && is_closest(fmt, x, y) && to_even(fmt, x, y))"), t1976))
}

///|
let fixed_rd_nearest_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_EXISTS")

///|
/// `FIXED_RD_NEAREST_EXISTS`
pub fn fixed_rd_nearest_exists() -> @kernel.Thm {
  fixed_rd_nearest_exists_c.get()
}

///|
/// to_zero
fn step_72() -> Unit raise {
  to_zero_c.set(@define.define_(@term_syntax.parse_term("(to_zero : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (if real_of_num(0) <= x { real_of_num(0) <= y && y <= x && (∀ y' : Real, IN(y', fixed(fmt)) && y' <= x → y' <= y) } else { y <= real_of_num(0) && x <= y && (∀ y' : Real, IN(y', fixed(fmt)) && x <= y' → y <= y') })")))
}

///|
let to_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("to_zero")

///|
/// `to_zero`
pub fn to_zero() -> @kernel.Thm {
  to_zero_c.get()
}

///|
/// FIXED_RD_ZERO_EXISTS
fn step_73() -> Unit raise {
  let t2022 = @simp.asm_rewrite_tac(@list.List([]))
  let t2023 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@fixed.is_ub())])), t2022)
  let t2021 = @tactics.use_then("zeroub", fn(x2017 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let zeroub = x2017
    @tactics.use_then("lub4", fn(x2019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let lub4 = x2019
      @simp.rewrite_tac(@list.List([@drule.match_mp(lub4)(zeroub)]))
    })
  })
  let t2015 = @simp.asm_rewrite_tac(@list.List([]))
  let t2014 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → x <= real_of_num(0)")))
  let t2013 = @simp.rewrite_tac(@list.List([fixed_zero_in_fixed()]))
  let t2016 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_ub()])), t2013), t2014), t2015), @tactics.all_tac])
  let t2024 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("is_ub((fmt : Fformat), (x : Real), real_of_num(0))"), fn(x2010 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2011 = ((x2009 : @kernel.Thm) => @tactics.label_tac("zeroub", x2009))(x2010)
    fn(x2012 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2011(x2012)
    }
  }), t2016), t2021), t2023])
  let t2008 = @simp.asm_rewrite_tac(@list.List([]))
  let t2007 = @simp.rewrite_tac(@list.List([to_zero()]))
  let t2006 = @simp.asm_rewrite_tac(@list.List([]))
  let t2005 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t2001 = @simp.asm_rewrite_tac(@list.List([]))
  let t2002 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@fixed.is_lb())])), t2001)
  let t2000 = @tactics.use_then("zerolb", fn(x1996 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let zerolb = x1996
    @tactics.use_then("glb4", fn(x1998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let glb4 = x1998
      @simp.rewrite_tac(@list.List([@drule.match_mp(glb4)(zerolb)]))
    })
  })
  let t1994 = @simp.rewrite_tac(@list.List([fixed_zero_in_fixed()]))
  let t1993 = @simp.asm_rewrite_tac(@list.List([]))
  let t1995 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_lb()])), t1993), t1994), @tactics.all_tac])
  let t2003 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("is_lb((fmt : Fformat), (x : Real), real_of_num(0))"), fn(x1990 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1991 = ((x1989 : @kernel.Thm) => @tactics.label_tac("zerolb", x1989))(x1990)
    fn(x1992 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1991(x1992)
    }
  }), t1995), t2000), t2002])
  let t1988 = @simp.asm_rewrite_tac(@list.List([]))
  let t1987 = @simp.rewrite_tac(@list.List([to_zero()]))
  let t1986 = @simp.asm_rewrite_tac(@list.List([]))
  let t2004 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(y : Real)")), t1986), @tactics.conj_tac), @list.List([glb_fixed_proof, @tactics.all_tac])), t1987), t1988), @tactics.conj_tac), t2003), @tactics.all_tac])
  let t1985 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t1984 = @tactics.use_then("absx", fn(x1982 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x1982
    dump_glb_lub_info(absx)
  })
  let t1981 = @tactics.disch_then(fn(x1978 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1979 = ((x1977 : @kernel.Thm) => @tactics.label_tac("absx", x1977))(x1978)
    fn(x1980 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1979(x1980)
    }
  })
  let t2025 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1981), t1984), t1985), @class.cond_cases_tac), t2004), t2005), t2006), @tactics.conj_tac), @list.List([lub_fixed_proof, @tactics.all_tac])), t2007), t2008), @tactics.conj_tac), t2024)
  fixed_rd_zero_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, fround(fmt, To_zero, x) == y && is_fixed(fmt, y) && to_zero(fmt, x, y))"), t2025))
}

///|
let fixed_rd_zero_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_ZERO_EXISTS")

///|
/// `FIXED_RD_ZERO_EXISTS`
pub fn fixed_rd_zero_exists() -> @kernel.Thm {
  fixed_rd_zero_exists_c.get()
}

///|
/// to_pinf
fn step_74() -> Unit raise {
  to_pinf_c.set(@define.define_(@term_syntax.parse_term("(to_pinf : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (x <= y && (∀ y' : Real, IN(y', fixed(fmt)) && x <= y' → y <= y'))")))
}

///|
let to_pinf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("to_pinf")

///|
/// `to_pinf`
pub fn to_pinf() -> @kernel.Thm {
  to_pinf_c.get()
}

///|
/// FIXED_RD_PINF_EXISTS
fn step_75() -> Unit raise {
  let t2040 = @simp.asm_rewrite_tac(@list.List([]))
  let t2039 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.is_ub())]))
  let t2038 = @simp.asm_rewrite_tac(@list.List([]))
  let t2037 = @simp.rewrite_tac(@list.List([to_pinf()]))
  let t2036 = @simp.asm_rewrite_tac(@list.List([]))
  let t2035 = @tactics.exists_tac(@term_syntax.parse_term("(y' : Real)"))
  let t2034 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t2033 = @tactics.use_then("absx", fn(x2031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2031
    dump_glb_lub_info(absx)
  })
  let t2030 = @tactics.disch_then(fn(x2027 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2028 = ((x2026 : @kernel.Thm) => @tactics.label_tac("absx", x2026))(x2027)
    fn(x2029 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2028(x2029)
    }
  })
  let t2041 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2030), t2033), t2034), t2035), t2036), @tactics.conj_tac), @list.List([lub_fixed_proof, @tactics.all_tac])), t2037), t2038), t2039), t2040)
  fixed_rd_pinf_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, fround(fmt, To_pinf, x) == y && is_fixed(fmt, y) && to_pinf(fmt, x, y))"), t2041))
}

///|
let fixed_rd_pinf_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_PINF_EXISTS")

///|
/// `FIXED_RD_PINF_EXISTS`
pub fn fixed_rd_pinf_exists() -> @kernel.Thm {
  fixed_rd_pinf_exists_c.get()
}

///|
/// to_ninf
fn step_76() -> Unit raise {
  to_ninf_c.set(@define.define_(@term_syntax.parse_term("(to_ninf : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (y <= x && (∀ y' : Real, IN(y', fixed(fmt)) && y' <= x → y' <= y))")))
}

///|
let to_ninf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("to_ninf")

///|
/// `to_ninf`
pub fn to_ninf() -> @kernel.Thm {
  to_ninf_c.get()
}

///|
/// FIXED_RD_NINF_EXISTS
fn step_77() -> Unit raise {
  let t2056 = @simp.asm_rewrite_tac(@list.List([]))
  let t2055 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.is_lb())]))
  let t2054 = @simp.asm_rewrite_tac(@list.List([]))
  let t2053 = @simp.rewrite_tac(@list.List([to_ninf()]))
  let t2052 = @simp.asm_rewrite_tac(@list.List([]))
  let t2051 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t2050 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t2049 = @tactics.use_then("absx", fn(x2047 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2047
    dump_glb_lub_info(absx)
  })
  let t2046 = @tactics.disch_then(fn(x2043 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2044 = ((x2042 : @kernel.Thm) => @tactics.label_tac("absx", x2042))(x2043)
    fn(x2045 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2044(x2045)
    }
  })
  let t2057 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2046), t2049), t2050), t2051), t2052), @tactics.conj_tac), @list.List([glb_fixed_proof, @tactics.all_tac])), t2053), t2054), t2055), t2056)
  fixed_rd_ninf_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → (∃ y : Real, fround(fmt, To_ninf, x) == y && is_fixed(fmt, y) && to_ninf(fmt, x, y))"), t2057))
}

///|
let fixed_rd_ninf_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NINF_EXISTS")

///|
/// `FIXED_RD_NINF_EXISTS`
pub fn fixed_rd_ninf_exists() -> @kernel.Thm {
  fixed_rd_ninf_exists_c.get()
}

///|
/// FIXED_RD_IS_GLB_LUB
fn step_78() -> Unit raise {
  let t2065 = @simp.simp_tac(@list.List([]))
  let t2066 = @tactics.then_tac(@tactics.thenl(@class.cond_cases_tac, @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])), t2065)
  let t2064 = @simp.simp_tac(@list.List([]))
  let t2063 = @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])
  let t2062 = @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])
  let t2061 = @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])
  let t2067 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@pair.let_tac, @class.cond_cases_tac), t2061), @class.cond_cases_tac), t2062), @class.cond_cases_tac), t2063), t2064), t2066])
  let t2060 = @simp.simp_tac(@list.List([]))
  let t2059 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t2058 = @tactics.match_mp_tac(@fixed.roundmode_induct())
  let t2068 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t2058), t2059), t2060), @tactics.conj_tac), t2067)
  fixed_rd_is_glb_lub_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ m : Roundmode, ∀ y : Real, fround(fmt, m, x) == y → y == glb(fmt, x) || y == lub(fmt, x)"), t2068))
}

///|
let fixed_rd_is_glb_lub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_IS_GLB_LUB")

///|
/// `FIXED_RD_IS_GLB_LUB`
pub fn fixed_rd_is_glb_lub() -> @kernel.Thm {
  fixed_rd_is_glb_lub_c.get()
}

///|
/// FIXED_RD_IS_GLB_LUB_2
fn step_79() -> Unit raise {
  let t2075 = @simp.simp_tac(@list.List([]))
  let t2076 = @tactics.then_tac(@tactics.thenl(@class.cond_cases_tac, @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])), t2075)
  let t2074 = @simp.simp_tac(@list.List([]))
  let t2073 = @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])
  let t2072 = @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])
  let t2071 = @list.List([@simp.simp_tac(@list.List([])), @tactics.all_tac])
  let t2077 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@pair.let_tac, @pair.let_tac), @class.cond_cases_tac), t2071), @class.cond_cases_tac), t2072), @class.cond_cases_tac), t2073), t2074), t2076])
  let t2070 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t2069 = @tactics.match_mp_tac(@fixed.roundmode_induct())
  let t2078 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t2069), t2070), @tactics.conj_tac), t2077)
  fixed_rd_is_glb_lub_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ m : Roundmode, fround(fmt, m, x) == glb(fmt, x) || fround(fmt, m, x) == lub(fmt, x)"), t2078))
}

///|
let fixed_rd_is_glb_lub_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_IS_GLB_LUB_2")

///|
/// `FIXED_RD_IS_GLB_LUB_2`
pub fn fixed_rd_is_glb_lub_2() -> @kernel.Thm {
  fixed_rd_is_glb_lub_2_c.get()
}

///|
/// FIXED_RD_LE_0
fn step_80() -> Unit raise {
  let t2083 = @simp.rewrite_tac(@list.List([fixed_lub_le_0()]))
  let t2084 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2083)
  let t2082 = @simp.rewrite_tac(@list.List([fixed_glb_le_0()]))
  let t2085 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2082), t2084])
  let t2079 = @term_syntax.parse_term("(m : Roundmode)")
  let t2080 = @term_syntax.parse_term("(x : Real)")
  let t2081 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2080, t2079]), fixed_rd_is_glb_lub_2()))
  let t2086 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2081), t2085)
  fixed_rd_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ m : Roundmode, abs(x) <= finf(fmt) && real_of_num(0) <= x → real_of_num(0) <= fround(fmt, m, x)"), t2086))
}

///|
let fixed_rd_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_LE_0")

///|
/// `FIXED_RD_LE_0`
pub fn fixed_rd_le_0() -> @kernel.Thm {
  fixed_rd_le_0_c.get()
}

///|
/// FIXED_RD_LE_0_2
fn step_81() -> Unit raise {
  let t2091 = @simp.rewrite_tac(@list.List([fixed_lub_le_0_2()]))
  let t2092 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2091)
  let t2090 = @simp.rewrite_tac(@list.List([fixed_glb_le_0_2()]))
  let t2093 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2090), t2092])
  let t2087 = @term_syntax.parse_term("(m : Roundmode)")
  let t2088 = @term_syntax.parse_term("(x : Real)")
  let t2089 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2088, t2087]), fixed_rd_is_glb_lub_2()))
  let t2094 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2089), t2093)
  fixed_rd_le_0_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ m : Roundmode, abs(x) <= finf(fmt) && x <= real_of_num(0) → fround(fmt, m, x) <= real_of_num(0)"), t2094))
}

///|
let fixed_rd_le_0_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_LE_0_2")

///|
/// `FIXED_RD_LE_0_2`
pub fn fixed_rd_le_0_2() -> @kernel.Thm {
  fixed_rd_le_0_2_c.get()
}

///|
/// FIXED_RD_MONO
fn step_82() -> Unit raise {
  let t2114 = @simp.asm_rewrite_tac(@list.List([]))
  let t2113 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t2112 = @simp.rewrite_tac(@list.List([@fixed.fixed()]))
  let t2111 = @simp.rewrite_tac(@list.List([@fixed.is_ub()]))
  let t2110 = @tactics.use_then("lub4", fn(x2108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub4 = x2108
    @tactics.match_mp_tac(lub4)
  })
  let t2107 = @simp.asm_rewrite_tac(@list.List([]))
  let t2115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("absx", fn(x2105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2105
    dump_glb_lub_info(absx_1)
  }), t2107), t2110), t2111), t2112), t2113), t2114)
  let t2103 = @tactics.use_then("absx", fn(x2101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2101
    @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_glb_lub_bounds())(absx)]))
  })
  let t2104 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2103), @int.asm_arith_tac])
  let t2099 = @term_syntax.parse_term("(m : Roundmode)")
  let t2100 = @term_syntax.parse_term("(x : Real)")
  let t2116 = @list.List([@tactics.thenl(@tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2100, t2099]), fixed_rd_is_glb_lub_2())), t2104), t2115])
  let t2098 = @tactics.exists_tac(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real))"))
  let t2097 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2096 = @tactics.disch_then((x2095 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "yfixed", "xleqy"]), x2095))
  let t2117 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2096), t2097), t2098), @tactics.conj_tac), t2116)
  fixed_rd_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ y : Real, ∀ m : Roundmode, abs(x) <= finf(fmt) && is_fixed(fmt, y) && x <= y → fround(fmt, m, x) <= y"), t2117))
}

///|
let fixed_rd_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_MONO")

///|
/// `FIXED_RD_MONO`
pub fn fixed_rd_mono() -> @kernel.Thm {
  fixed_rd_mono_c.get()
}

///|
/// FIXED_RD_MONO_2
fn step_83() -> Unit raise {
  let t2136 = @tactics.use_then("absx", fn(x2134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2134
    @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_glb_lub_bounds())(absx_1)]))
  })
  let t2137 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2136)])
  let t2132 = @term_syntax.parse_term("(m : Roundmode)")
  let t2133 = @term_syntax.parse_term("(x : Real)")
  let t2138 = @tactics.thenl(@tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2133, t2132]), fixed_rd_is_glb_lub_2())), t2137)
  let t2131 = @simp.asm_rewrite_tac(@list.List([]))
  let t2130 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t2129 = @simp.rewrite_tac(@list.List([@fixed.fixed()]))
  let t2128 = @simp.rewrite_tac(@list.List([@fixed.is_lb()]))
  let t2127 = @tactics.use_then("glb4", fn(x2125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb4 = x2125
    @tactics.match_mp_tac(glb4)
  })
  let t2124 = @simp.asm_rewrite_tac(@list.List([]))
  let t2139 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("absx", fn(x2122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2122
    dump_glb_lub_info(absx)
  }), t2124), t2127), t2128), t2129), t2130), t2131), t2138])
  let t2121 = @tactics.exists_tac(@term_syntax.parse_term("glb((fmt : Fformat), (x : Real))"))
  let t2120 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2119 = @tactics.disch_then((x2118 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "yfixed", "yleqx"]), x2118))
  let t2140 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2119), t2120), t2121), @tactics.conj_tac), t2139)
  fixed_rd_mono_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ y : Real, ∀ m : Roundmode, abs(x) <= finf(fmt) && is_fixed(fmt, y) && y <= x → y <= fround(fmt, m, x)"), t2140))
}

///|
let fixed_rd_mono_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_MONO_2")

///|
/// `FIXED_RD_MONO_2`
pub fn fixed_rd_mono_2() -> @kernel.Thm {
  fixed_rd_mono_2_c.get()
}

///|
/// FIXED_RD_EQ_0
fn step_84() -> Unit raise {
  let t2154 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t2153 = @simp.rewrite_tac(@list.List([@fixed.finf()]))
  let t2155 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(real_of_num(0)) == real_of_num(0)"))])), t2153), t2154), @int.arith_tac])
  let t2156 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(fixed_rd_le_0_2()), @tactics.conj_tac), t2155), @tactics.all_tac])
  let t2152 = @tactics.subgoal_then(@term_syntax.parse_term("fround((fmt : Fformat), (m : Roundmode), real_of_num(0)) <= real_of_num(0)"), fn(x2149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2150 = @tactics.assume_tac(x2149)
    fn(x2151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2150(x2151)
    }
  })
  let t2146 = @simp.rewrite_tac(@list.List([fformat_radix_ipow_le_0()]))
  let t2145 = @simp.rewrite_tac(@list.List([@fixed.finf()]))
  let t2147 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(real_of_num(0)) == real_of_num(0)"))])), t2145), t2146), @int.arith_tac])
  let t2148 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(fixed_rd_le_0()), @tactics.conj_tac), t2147), @tactics.all_tac])
  let t2144 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= fround((fmt : Fformat), (m : Roundmode), real_of_num(0))"), fn(x2141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2142 = @tactics.assume_tac(x2141)
    fn(x2143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2142(x2143)
    }
  })
  let t2157 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2144), t2148), t2152), t2156), @int.asm_arith_tac)
  fixed_rd_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ m : Roundmode, fround(fmt, m, real_of_num(0)) == real_of_num(0)"), t2157))
}

///|
let fixed_rd_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_EQ_0")

///|
/// `FIXED_RD_EQ_0`
pub fn fixed_rd_eq_0() -> @kernel.Thm {
  fixed_rd_eq_0_c.get()
}

///|
/// FIXED_RD_IS_FIXED
fn step_85() -> Unit raise {
  let t2175 = @tactics.use_then("absx", fn(x2171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2171
    let t2173 = @drule.match_mp(fixed_lub_is_fixed())(absx_1)
    let t2174 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(t2173)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t2174)]))
  })
  let t2176 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2175)
  let t2170 = @tactics.use_then("absx", fn(x2166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2166
    let t2168 = @drule.match_mp(fixed_glb_is_fixed())(absx)
    let t2169 = @simp.rewrite_rule(@list.List([@fixed.fixed()]))(t2168)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))(t2169)]))
  })
  let t2177 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2170), t2176])
  let t2163 = @term_syntax.parse_term("(m : Roundmode)")
  let t2164 = @term_syntax.parse_term("(x : Real)")
  let t2165 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2164, t2163]), fixed_rd_is_glb_lub_2()))
  let t2162 = @tactics.disch_then(fn(x2159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2160 = ((x2158 : @kernel.Thm) => @tactics.label_tac("absx", x2158))(x2159)
    fn(x2161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2160(x2161)
    }
  })
  let t2178 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2162), t2165), t2177)
  fixed_rd_is_fixed_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, ∀ m : Roundmode, abs(x) <= finf(fmt) → is_fixed(fmt, fround(fmt, m, x))"), t2178))
}

///|
let fixed_rd_is_fixed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_IS_FIXED")

///|
/// `FIXED_RD_IS_FIXED`
pub fn fixed_rd_is_fixed() -> @kernel.Thm {
  fixed_rd_is_fixed_c.get()
}

///|
/// FIXED_RD_NEAREST_ABS_ERROR
fn step_86() -> Unit raise {
  let t2293 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_le_0())
  let t2294 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(t2293)]))
  let t2292 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(y : Real) + (x : Real) - y == x"))]))
  let t2291 = @simp.asm_rewrite_tac(@list.List([]))
  let t2289 = @tactics.use_then("absx", fn(x2287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_3 = x2287
    @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_glb_lub_dist())(absx_3)]))
  })
  let t2286 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"))]))
  let t2285 = @tactics.use_then("glb1", fn(x2279 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let glb1_4 = x2279
    @tactics.use_then("lub1", fn(x2281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let lub1_4 = x2281
      let t2283 = @kernel.assume_rule(@term_syntax.parse_term("!((y' : Real) == (y : Real))"))
      let t2284 = @simp.rewrite_rule(@list.List([@equal.gsym(lub1_4)]))(t2283)
      @tactics.mp_tac(@simp.rewrite_rule(@list.List([@equal.gsym(glb1_4)]))(t2284))
    })
  })
  let t2278 = @tactics.use_then("lub1", fn(x2276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_3 = x2276
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1_3)]))
  })
  let t2290 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("glb1", fn(x2274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_3 = x2274
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_3)]))
  }), t2278), t2285), t2286), t2289), @tactics.all_tac])
  let t2295 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) == (y : Real) + fulp((fmt : Fformat))"), fn(x2271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2272 = @tactics.assume_tac(x2271)
    fn(x2273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2272(x2273)
    }
  }), t2290), t2291), t2292), t2294), @int.arith_tac)
  let t2270 = @simp.asm_rewrite_tac(@list.List([]))
  let t2269 = @tactics.use_then("closeassum", fn(x2263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let closeassum_1 = x2263
    @tactics.use_then("lub1", fn(x2265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let lub1_2 = x2265
      let t2267 = @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(y'' : Real) == lub((fmt : Fformat), (x : Real))"))]))(closeassum_1)
      let t2268 = @simp.rewrite_rule(@list.List([lub1_2]))(t2267)
      @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([is_closest()]))(t2268))
    })
  })
  let t2262 = @simp.asm_rewrite_tac(@list.List([]))
  let t2296 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_between_2()), t2262), t2269), t2270), t2295])
  let t2261 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real)) / real_of_num(2)"))
  let t2260 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2258 = @simp.asm_rewrite_tac(@list.List([]))
  let t2257 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= (y : Real) && !(x == y) → x < y")))
  let t2256 = @simp.asm_rewrite_tac(@list.List([]))
  let t2255 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t2259 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ x : Real, (z1 : Real) <= x && x < (z2 : Real) → !(z2 == z1)"))), t2255), t2256), t2257), t2258), @tactics.all_tac])
  let t2297 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((y' : Real) == (y : Real))"), fn(x2252 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2253 = @tactics.assume_tac(x2252)
    fn(x2254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2253(x2254)
    }
  }), t2259), t2260), t2261), @tactics.conj_tac), t2296)
  let t2251 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_le_0())]))
  let t2250 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) <= x / real_of_num(2)")))
  let t2249 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((y' : Real) - y') == real_of_num(0)"))]))
  let t2298 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2249), t2250), t2251), t2297])
  let t2248 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == (y' : Real)"))
  let t2299 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2248), t2298)
  let t2242 = @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_le_0())
  let t2243 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(t2242)]))
  let t2241 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(y : Real) + (x : Real) - y == x"))]))
  let t2240 = @simp.asm_rewrite_tac(@list.List([]))
  let t2238 = @tactics.use_then("absx", fn(x2236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_2 = x2236
    @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_glb_lub_dist())(absx_2)]))
  })
  let t2235 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"))]))
  let t2234 = @tactics.use_then("glb1", fn(x2228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let glb1_2 = x2228
    @tactics.use_then("lub1", fn(x2230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let lub1_1 = x2230
      let t2232 = @kernel.assume_rule(@term_syntax.parse_term("!((y' : Real) == (y : Real))"))
      let t2233 = @simp.rewrite_rule(@list.List([@equal.gsym(lub1_1)]))(t2232)
      @tactics.mp_tac(@simp.rewrite_rule(@list.List([@equal.gsym(glb1_2)]))(t2233))
    })
  })
  let t2227 = @tactics.use_then("lub1", fn(x2225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x2225
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1)]))
  })
  let t2239 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("glb1", fn(x2223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_1 = x2223
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_1)]))
  }), t2227), t2234), t2235), t2238), @tactics.all_tac])
  let t2244 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) == (y : Real) + fulp((fmt : Fformat))"), fn(x2220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2221 = @tactics.assume_tac(x2220)
    fn(x2222 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2221(x2222)
    }
  }), t2239), t2240), t2241), t2243), @int.arith_tac)
  let t2219 = @simp.asm_rewrite_tac(@list.List([]))
  let t2218 = @tactics.use_then("closeassum", fn(x2212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let closeassum = x2212
    @tactics.use_then("glb1", fn(x2214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let glb1 = x2214
      let t2216 = @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(y'' : Real) == glb((fmt : Fformat), (x : Real))"))]))(closeassum)
      let t2217 = @simp.rewrite_rule(@list.List([glb1]))(t2216)
      @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([is_closest()]))(t2217))
    })
  })
  let t2211 = @simp.asm_rewrite_tac(@list.List([]))
  let t2245 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(closer_between_1()), t2211), t2218), t2219), t2244])
  let t2210 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real)) / real_of_num(2)"))
  let t2209 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2207 = @simp.asm_rewrite_tac(@list.List([]))
  let t2206 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(y : Real) <= (x : Real) && !(x == y) → y < x")))
  let t2205 = @simp.asm_rewrite_tac(@list.List([]))
  let t2204 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t2208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ x : Real, (z1 : Real) < x && x <= (z2 : Real) → !(z2 == z1)"))), t2204), t2205), t2206), t2207), @tactics.all_tac])
  let t2246 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((y' : Real) == (y : Real))"), fn(x2201 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2202 = @tactics.assume_tac(x2201)
    fn(x2203 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2202(x2203)
    }
  }), t2208), t2209), t2210), @tactics.conj_tac), t2245)
  let t2200 = @simp.rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fformat_radix_ipow_le_0())]))
  let t2199 = @simp.rewrite_tac(@list.List([@fixed.fulp()]))
  let t2198 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) <= x / real_of_num(2)")))
  let t2197 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((y : Real) - y) == real_of_num(0)"))]))
  let t2247 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2197), t2198), t2199), t2200), t2246])
  let t2196 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == (y : Real)"))
  let t2300 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2196), t2247), t2299])
  let t2195 = @tactics.use_then("freq", fn(x2193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq = x2193
    @tactics.disj_cases_tac(@drule.match_mp(fixed_rd_is_glb_lub())(freq))
  })
  let t2192 = @simp.asm_rewrite_tac(@list.List([]))
  let t2191 = @tactics.use_then("absx", fn(x2187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2187
    let t2190 = @drule.match_mp(fixed_rd_nearest_closest())(absx_1)
    @tactics.choose_then((x2189 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "rdfixed", "closeassum"]), x2189))(t2190)
  })
  let t2186 = @tactics.use_then("absx", fn(x2184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2184
    dump_glb_lub_info(absx)
  })
  let t2183 = @tactics.disch_then(fn(x2180 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2181 = ((x2179 : @kernel.Thm) => @tactics.label_tac("absx", x2179))(x2180)
    fn(x2182 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2181(x2182)
    }
  })
  let t2301 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2183), t2186), t2191), t2192), t2195), t2300)
  fixed_rd_nearest_abs_error_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → abs(fround(fmt, To_near, x) - x) <= fulp(fmt) / real_of_num(2)"), t2301))
}

///|
let fixed_rd_nearest_abs_error_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_ABS_ERROR")

///|
/// `FIXED_RD_NEAREST_ABS_ERROR`
pub fn fixed_rd_nearest_abs_error() -> @kernel.Thm {
  fixed_rd_nearest_abs_error_c.get()
}

///|
/// FIXED_RD_ZERO_ABS_ERROR
fn step_87() -> Unit raise {
  let t2345 = @tactics.use_then("absx", fn(x2336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_3 = x2336
    @tactics.use_then("glb1", fn(x2338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb1_1 = x2338
      @tactics.use_then("lub1", fn(x2340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let lub1_1 = x2340
        let t2342 = @term_syntax.parse_term("(x : Real)")
        let t2343 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2342]), fixed_glb_lub_dist_2())
        let t2344 = @simp.rewrite_rule(@list.List([lub1_1]))(t2343)
        @simp.rewrite_tac(@list.List([@drule.match_mp(@simp.rewrite_rule(@list.List([glb1_1]))(t2344))(absx_3)]))
      })
    })
  })
  let t2335 = @simp.asm_rewrite_tac(@list.List([]))
  let t2346 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(z : Real) <= (a : Real) && a <= (w : Real) → abs(w - a) <= abs(w - z)"))), t2335), t2345])
  let t2334 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real))"))
  let t2333 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2347 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2333), t2334), @tactics.conj_tac), t2346)
  let t2331 = @tactics.use_then("absx", fn(x2322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_2 = x2322
    @tactics.use_then("glb1", fn(x2324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb1 = x2324
      @tactics.use_then("lub1", fn(x2326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let lub1 = x2326
        let t2328 = @term_syntax.parse_term("(x : Real)")
        let t2329 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2328]), fixed_glb_lub_dist_2())
        let t2330 = @simp.rewrite_rule(@list.List([lub1]))(t2329)
        @simp.rewrite_tac(@list.List([@drule.match_mp(@simp.rewrite_rule(@list.List([glb1]))(t2330))(absx_2)]))
      })
    })
  })
  let t2321 = @simp.asm_rewrite_tac(@list.List([]))
  let t2332 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(z : Real) <= (a : Real) && a <= (w : Real) → abs(z - a) <= abs(w - z)"))), t2321), t2331])
  let t2320 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real))"))
  let t2319 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2348 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2319), t2320), @tactics.conj_tac), t2332), t2347])
  let t2318 = @tactics.use_then("freq", fn(x2316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq = x2316
    @tactics.disj_cases_tac(@drule.match_mp(fixed_rd_is_glb_lub())(freq))
  })
  let t2315 = @simp.asm_rewrite_tac(@list.List([]))
  let t2314 = @tactics.use_then("absx", fn(x2310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2310
    let t2313 = @drule.match_mp(fixed_rd_zero_exists())(absx_1)
    @tactics.choose_then((x2312 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "rdfixed", "closeassum"]), x2312))(t2313)
  })
  let t2309 = @tactics.use_then("absx", fn(x2307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2307
    dump_glb_lub_info(absx)
  })
  let t2306 = @tactics.disch_then(fn(x2303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2304 = ((x2302 : @kernel.Thm) => @tactics.label_tac("absx", x2302))(x2303)
    fn(x2305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2304(x2305)
    }
  })
  let t2349 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2306), t2309), t2314), t2315), t2318), t2348)
  fixed_rd_zero_abs_error_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → abs(fround(fmt, To_zero, x) - x) <= fulp(fmt)"), t2349))
}

///|
let fixed_rd_zero_abs_error_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_ZERO_ABS_ERROR")

///|
/// `FIXED_RD_ZERO_ABS_ERROR`
pub fn fixed_rd_zero_abs_error() -> @kernel.Thm {
  fixed_rd_zero_abs_error_c.get()
}

///|
/// FIXED_RD_PINF_ABS_ERROR
fn step_88() -> Unit raise {
  let t2393 = @tactics.use_then("absx", fn(x2384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_3 = x2384
    @tactics.use_then("glb1", fn(x2386 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb1_1 = x2386
      @tactics.use_then("lub1", fn(x2388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let lub1_1 = x2388
        let t2390 = @term_syntax.parse_term("(x : Real)")
        let t2391 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2390]), fixed_glb_lub_dist_2())
        let t2392 = @simp.rewrite_rule(@list.List([lub1_1]))(t2391)
        @simp.rewrite_tac(@list.List([@drule.match_mp(@simp.rewrite_rule(@list.List([glb1_1]))(t2392))(absx_3)]))
      })
    })
  })
  let t2383 = @simp.asm_rewrite_tac(@list.List([]))
  let t2394 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(z : Real) <= (a : Real) && a <= (w : Real) → abs(w - a) <= abs(w - z)"))), t2383), t2393])
  let t2382 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real))"))
  let t2381 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2395 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2381), t2382), @tactics.conj_tac), t2394)
  let t2379 = @tactics.use_then("absx", fn(x2370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_2 = x2370
    @tactics.use_then("glb1", fn(x2372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb1 = x2372
      @tactics.use_then("lub1", fn(x2374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let lub1 = x2374
        let t2376 = @term_syntax.parse_term("(x : Real)")
        let t2377 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2376]), fixed_glb_lub_dist_2())
        let t2378 = @simp.rewrite_rule(@list.List([lub1]))(t2377)
        @simp.rewrite_tac(@list.List([@drule.match_mp(@simp.rewrite_rule(@list.List([glb1]))(t2378))(absx_2)]))
      })
    })
  })
  let t2369 = @simp.asm_rewrite_tac(@list.List([]))
  let t2380 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(z : Real) <= (a : Real) && a <= (w : Real) → abs(z - a) <= abs(w - z)"))), t2369), t2379])
  let t2368 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real))"))
  let t2367 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2396 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2367), t2368), @tactics.conj_tac), t2380), t2395])
  let t2366 = @tactics.use_then("freq", fn(x2364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq = x2364
    @tactics.disj_cases_tac(@drule.match_mp(fixed_rd_is_glb_lub())(freq))
  })
  let t2363 = @simp.asm_rewrite_tac(@list.List([]))
  let t2362 = @tactics.use_then("absx", fn(x2358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2358
    let t2361 = @drule.match_mp(fixed_rd_pinf_exists())(absx_1)
    @tactics.choose_then((x2360 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "rdfixed", "closeassum"]), x2360))(t2361)
  })
  let t2357 = @tactics.use_then("absx", fn(x2355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2355
    dump_glb_lub_info(absx)
  })
  let t2354 = @tactics.disch_then(fn(x2351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2352 = ((x2350 : @kernel.Thm) => @tactics.label_tac("absx", x2350))(x2351)
    fn(x2353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2352(x2353)
    }
  })
  let t2397 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2354), t2357), t2362), t2363), t2366), t2396)
  fixed_rd_pinf_abs_error_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → abs(fround(fmt, To_pinf, x) - x) <= fulp(fmt)"), t2397))
}

///|
let fixed_rd_pinf_abs_error_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_PINF_ABS_ERROR")

///|
/// `FIXED_RD_PINF_ABS_ERROR`
pub fn fixed_rd_pinf_abs_error() -> @kernel.Thm {
  fixed_rd_pinf_abs_error_c.get()
}

///|
/// FIXED_RD_NINF_ABS_ERROR
fn step_89() -> Unit raise {
  let t2441 = @tactics.use_then("absx", fn(x2432 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_3 = x2432
    @tactics.use_then("glb1", fn(x2434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb1_1 = x2434
      @tactics.use_then("lub1", fn(x2436 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let lub1_1 = x2436
        let t2438 = @term_syntax.parse_term("(x : Real)")
        let t2439 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2438]), fixed_glb_lub_dist_2())
        let t2440 = @simp.rewrite_rule(@list.List([lub1_1]))(t2439)
        @simp.rewrite_tac(@list.List([@drule.match_mp(@simp.rewrite_rule(@list.List([glb1_1]))(t2440))(absx_3)]))
      })
    })
  })
  let t2431 = @simp.asm_rewrite_tac(@list.List([]))
  let t2442 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(z : Real) <= (a : Real) && a <= (w : Real) → abs(w - a) <= abs(w - z)"))), t2431), t2441])
  let t2430 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real))"))
  let t2429 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2443 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2429), t2430), @tactics.conj_tac), t2442)
  let t2427 = @tactics.use_then("absx", fn(x2418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_2 = x2418
    @tactics.use_then("glb1", fn(x2420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb1 = x2420
      @tactics.use_then("lub1", fn(x2422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let lub1 = x2422
        let t2424 = @term_syntax.parse_term("(x : Real)")
        let t2425 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Fformat)"), t2424]), fixed_glb_lub_dist_2())
        let t2426 = @simp.rewrite_rule(@list.List([lub1]))(t2425)
        @simp.rewrite_tac(@list.List([@drule.match_mp(@simp.rewrite_rule(@list.List([glb1]))(t2426))(absx_2)]))
      })
    })
  })
  let t2417 = @simp.asm_rewrite_tac(@list.List([]))
  let t2428 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(z : Real) <= (a : Real) && a <= (w : Real) → abs(z - a) <= abs(w - z)"))), t2417), t2427])
  let t2416 = @tactics.exists_tac(@term_syntax.parse_term("abs((y' : Real) - (y : Real))"))
  let t2415 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2444 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2415), t2416), @tactics.conj_tac), t2428), t2443])
  let t2414 = @tactics.use_then("freq", fn(x2412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq = x2412
    @tactics.disj_cases_tac(@drule.match_mp(fixed_rd_is_glb_lub())(freq))
  })
  let t2411 = @simp.asm_rewrite_tac(@list.List([]))
  let t2410 = @tactics.use_then("absx", fn(x2406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2406
    let t2409 = @drule.match_mp(fixed_rd_ninf_exists())(absx_1)
    @tactics.choose_then((x2408 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "rdfixed", "closeassum"]), x2408))(t2409)
  })
  let t2405 = @tactics.use_then("absx", fn(x2403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2403
    dump_glb_lub_info(absx)
  })
  let t2402 = @tactics.disch_then(fn(x2399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2400 = ((x2398 : @kernel.Thm) => @tactics.label_tac("absx", x2398))(x2399)
    fn(x2401 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2400(x2401)
    }
  })
  let t2445 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2402), t2405), t2410), t2411), t2414), t2444)
  fixed_rd_ninf_abs_error_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) → abs(fround(fmt, To_ninf, x) - x) <= fulp(fmt)"), t2445))
}

///|
let fixed_rd_ninf_abs_error_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NINF_ABS_ERROR")

///|
/// `FIXED_RD_NINF_ABS_ERROR`
pub fn fixed_rd_ninf_abs_error() -> @kernel.Thm {
  fixed_rd_ninf_abs_error_c.get()
}

///|
/// FIXED_RD_NEAREST_TO_GLB
fn step_90() -> Unit raise {
  let t2501 = @simp.asm_rewrite_tac(@list.List([]))
  let t2500 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t2499 = @tactics.use_then("freq", fn(x2497 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq_1 = x2497
    @simp.rewrite_tac(@list.List([@equal.gsym(freq_1)]))
  })
  let t2495 = @simp.asm_rewrite_tac(@list.List([]))
  let t2494 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) - (z : Real) < (y : Real)) == (x < z + y)"))]))
  let t2493 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - x == y"))]))
  let t2492 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x) + fulp(fmt)"))]))
  let t2491 = @tactics.use_then("lub1", fn(x2489 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_1 = x2489
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1_1)]))
  })
  let t2488 = @tactics.use_then("glb1", fn(x2486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_1 = x2486
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_1)]))
  })
  let t2485 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(2) * ((x : Real) - (y : Real)) < (y' : Real) - y) == (x - y < (y' - y) / real_of_num(2))"))]))
  let t2484 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(2) * (x : Real) - real_of_num(2) * (y : Real) == real_of_num(2) * (x - y)"))]))
  let t2483 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(2) * (x : Real) - (y : Real) < (y' : Real)) == (real_of_num(2) * x - real_of_num(2) * y < y' - y)"))]))
  let t2482 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) - (y : Real) < (y' : Real) - x) == (real_of_num(2) * x - y < y')"))]))
  let t2481 = @tactics.use_then("lub6", fn(x2479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub6 = x2479
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(y : Real) <= (x : Real) → abs(x - y) == x - y")))(lub6)]))
  })
  let t2478 = @tactics.use_then("glb6", fn(x2476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb6 = x2476
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(y : Real) <= (x : Real) → abs(y - x) == x - y")))(glb6)]))
  })
  let t2475 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t2496 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2475), t2478), t2481), t2482), t2483), t2484), t2485), t2488), t2491), t2492), t2493), t2494), t2495), @tactics.all_tac])
  let t2502 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("closer(glb((fmt : Fformat), (x : Real)), lub(fmt, x), x)"), fn(x2472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2473 = ((x2471 : @kernel.Thm) => @tactics.label_tac("glbcloser", x2471))(x2472)
    fn(x2474 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2473(x2474)
    }
  }), t2496), t2499), t2500), @pair.let_tac), t2501)
  let t2468 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x)"))]))
  let t2467 = @tactics.use_then("lub1", fn(x2465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x2465
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1)]))
  })
  let t2464 = @tactics.use_then("glb1", fn(x2462 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1 = x2462
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1)]))
  })
  let t2469 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2464), t2467), t2468)
  let t2470 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2469])
  let t2503 = @list.List([@tactics.thenl(@tactics.use_then("freq", fn(x2460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq = x2460
    @tactics.disj_cases_tac(@drule.match_mp(fixed_rd_is_glb_lub())(freq))
  }), t2470), t2502])
  let t2459 = @tactics.use_then("absx", fn(x2457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_2 = x2457
    @tactics.disj_cases_tac(@drule.match_mp(fixed_glb_lub_dist())(absx_2))
  })
  let t2456 = @simp.asm_rewrite_tac(@list.List([]))
  let t2455 = @tactics.use_then("absx", fn(x2451 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2451
    let t2454 = @drule.match_mp(fixed_rd_nearest_closest())(absx_1)
    @tactics.choose_then((x2453 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "rdfixed", "closeassum"]), x2453))(t2454)
  })
  let t2450 = @tactics.use_then("absx", fn(x2448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2448
    dump_glb_lub_info(absx)
  })
  let t2447 = @tactics.disch_then((x2446 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xleqglb"]), x2446))
  let t2504 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2447), t2450), t2455), t2456), t2459), t2503)
  fixed_rd_nearest_to_glb_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && x < glb(fmt, x) + fulp(fmt) / real_of_num(2) → fround(fmt, To_near, x) == glb(fmt, x)"), t2504))
}

///|
let fixed_rd_nearest_to_glb_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_TO_GLB")

///|
/// `FIXED_RD_NEAREST_TO_GLB`
pub fn fixed_rd_nearest_to_glb() -> @kernel.Thm {
  fixed_rd_nearest_to_glb_c.get()
}

///|
/// FIXED_RD_NEAREST_TO_LUB
fn step_91() -> Unit raise {
  let t2567 = @simp.asm_rewrite_tac(@list.List([]))
  let t2566 = @tactics.use_then("lubcloser", fn(x2564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lubcloser = x2564
    @tactics.assume_tac(@drule.match_mp(closer_neg())(lubcloser))
  })
  let t2563 = @simp.rewrite_tac(@list.List([@fixed.fround()]))
  let t2562 = @tactics.use_then("freq", fn(x2560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq_1 = x2560
    @simp.rewrite_tac(@list.List([@equal.gsym(freq_1)]))
  })
  let t2558 = @simp.asm_rewrite_tac(@list.List([]))
  let t2557 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) - (z : Real) < (y : Real)) == (x - y < z)"))]))
  let t2556 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - x == y"))]))
  let t2555 = @simp.gen_rewrite_tac(fn(x2554 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2548 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2549 = @equal.rand_conv(x2548)
      fn(x2550 : @kernel.Term) -> @kernel.Thm raise {
        s2549(x2550)
      }
    })((fn(x2551 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2552 = @equal.once_depth_conv(x2551)
      fn(x2553 : @kernel.Term) -> @kernel.Thm raise {
        s2552(x2553)
      }
    })(x2554))
  }, @list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x) + fulp(fmt)"))]))
  let t2547 = @tactics.use_then("lub1", fn(x2545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1_1 = x2545
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1_1)]))
  })
  let t2544 = @tactics.use_then("glb1", fn(x2542 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1_1 = x2542
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1_1)]))
  })
  let t2541 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((y' : Real) - (x : Real) < x - (y : Real)) == (y' - x < (y' - y) / real_of_num(2))"))]))
  let t2540 = @tactics.use_then("lub6", fn(x2538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub6 = x2538
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(y : Real) <= (x : Real) → abs(x - y) == x - y")))(lub6)]))
  })
  let t2537 = @tactics.use_then("glb6", fn(x2535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb6 = x2535
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(y : Real) <= (x : Real) → abs(y - x) == x - y")))(glb6)]))
  })
  let t2534 = @simp.rewrite_tac(@list.List([@common.closer()]))
  let t2559 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2534), t2537), t2540), t2541), t2544), t2547), t2555), t2556), t2557), t2558), @tactics.all_tac])
  let t2568 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("closer(lub((fmt : Fformat), (x : Real)), glb(fmt, x), x)"), fn(x2531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2532 = ((x2530 : @kernel.Thm) => @tactics.label_tac("lubcloser", x2530))(x2531)
    fn(x2533 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2532(x2533)
    }
  }), t2559), t2562), t2563), t2566), @pair.let_tac), t2567)
  let t2528 = @simp.asm_rewrite_tac(@list.List([]))
  let t2527 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) == glb(fmt, x)"))]))
  let t2526 = @tactics.use_then("lub1", fn(x2524 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let lub1 = x2524
    @simp.rewrite_tac(@list.List([@equal.gsym(lub1)]))
  })
  let t2523 = @tactics.use_then("glb1", fn(x2521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let glb1 = x2521
    @simp.rewrite_tac(@list.List([@equal.gsym(glb1)]))
  })
  let t2529 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2523), t2526), t2527), t2528])
  let t2569 = @list.List([@tactics.thenl(@tactics.use_then("freq", fn(x2519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let freq = x2519
    @tactics.disj_cases_tac(@drule.match_mp(fixed_rd_is_glb_lub())(freq))
  }), t2529), t2568])
  let t2518 = @tactics.use_then("absx", fn(x2516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_2 = x2516
    @tactics.disj_cases_tac(@drule.match_mp(fixed_glb_lub_dist())(absx_2))
  })
  let t2515 = @simp.asm_rewrite_tac(@list.List([]))
  let t2514 = @tactics.use_then("absx", fn(x2510 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_1 = x2510
    let t2513 = @drule.match_mp(fixed_rd_nearest_closest())(absx_1)
    @tactics.choose_then((x2512 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "rdfixed", "closeassum"]), x2512))(t2513)
  })
  let t2509 = @tactics.use_then("absx", fn(x2507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2507
    dump_glb_lub_info(absx)
  })
  let t2506 = @tactics.disch_then((x2505 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xleqglb"]), x2505))
  let t2570 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2506), t2509), t2514), t2515), t2518), t2569)
  fixed_rd_nearest_to_lub_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && lub(fmt, x) - fulp(fmt) / real_of_num(2) < x → fround(fmt, To_near, x) == lub(fmt, x)"), t2570))
}

///|
let fixed_rd_nearest_to_lub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_TO_LUB")

///|
/// `FIXED_RD_NEAREST_TO_LUB`
pub fn fixed_rd_nearest_to_lub() -> @kernel.Thm {
  fixed_rd_nearest_to_lub_c.get()
}

///|
/// FIXED_RD_NEAREST_TO_0
fn step_92() -> Unit raise {
  let t2745 = @simp.asm_rewrite_tac(@list.List([]))
  let t2744 = @tactics.use_then("absx", fn(x2739 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_5 = x2739
    @tactics.use_then("fulpleqx", fn(x2741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let fulpleqx = x2741
      let t2743 = @bool.conj(absx_5, fulpleqx)
      @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_rd_nearest_to_lub())(t2743)]))
    })
  })
  let t2737 = @tactics.use_then("absxleqfulp", fn(x2734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absxleqfulp_2 = x2734
    let t2736 = @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → (abs(x) < (z : Real)) == (x > -z)")))(t2736)]))(absxleqfulp_2))
  })
  let t2733 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) - (x : Real) == -x"))]))
  let t2738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2733), t2737), @int.asm_arith_tac), @tactics.all_tac])
  let t2732 = @tactics.subgoal_then(@term_syntax.parse_term("lub((fmt : Fformat), (x : Real)) - fulp(fmt) / real_of_num(2) < x"), fn(x2729 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2730 = ((x2728 : @kernel.Thm) => @tactics.label_tac("fulpleqx", x2728))(x2729)
    fn(x2731 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2730(x2731)
    }
  })
  let t2727 = @tactics.use_then("islub0", fn(x2720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let islub0 = x2720
    @tactics.use_then("lub2", fn(x2722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let lub2 = x2722
      @tactics.use_then("absx", fn(x2724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let absx_4 = x2724
        let t2726 = @bool.conj(absx_4, @bool.conj(lub2, islub0))
        @tactics.label_tac("yeq0", @drule.match_mp(fixed_lub_unique())(t2726))
      })
    })
  })
  let t2719 = @tactics.use_then("absx", fn(x2717 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx_3 = x2717
    dump_glb_lub_info(absx_3)
  })
  let t2712 = @tactics.use_then("absxleqfulp", fn(x2709 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absxleqfulp_1 = x2709
    let t2711 = @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → (abs(x) < (z : Real)) == (x > -z)")))(t2711)]))(absxleqfulp_1))
  })
  let t2708 = @tactics.exists_tac(@term_syntax.parse_term("-fulp((fmt : Fformat)) / real_of_num(2)"))
  let t2707 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) < y && y <= (z : Real) → x < z")))
  let t2713 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → !(y == x)"))), t2707), t2708), t2712), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @int.asm_arith_tac])), @tactics.all_tac])
  let t2714 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((y' : Real) == -fulp((fmt : Fformat)))"), fn(x2704 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2705 = @tactics.assume_tac(x2704)
    fn(x2706 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2705(x2706)
    }
  }), t2713), @int.asm_arith_tac), @int.asm_arith_tac])
  let t2703 = @tactics.use_then("fulpleqy", fn(x2694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let fulpleqy = x2694
    @tactics.use_then("negfulpfixed", fn(x2696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let negfulpfixed = x2696
      @tactics.use_then("yfixed", fn(x2698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let yfixed_1 = x2698
        @tactics.use_then("yleqfulp0", fn(x2700 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          let yleqfulp0 = x2700
          let t2702 = @bool.conj(negfulpfixed, @bool.conj(yfixed_1, @bool.conj(fulpleqy, yleqfulp0)))
          @tactics.disj_cases_tac(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_distance()))(t2702))
        })
      })
    })
  })
  let t2692 = @simp.asm_rewrite_tac(@list.List([]))
  let t2693 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(x : Real) + x == real_of_num(0)"))])), t2692), @tactics.all_tac])
  let t2691 = @tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) <= -fulp((fmt : Fformat)) + fulp(fmt)"), fn(x2688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2689 = ((x2687 : @kernel.Thm) => @tactics.label_tac("yleqfulp0", x2687))(x2688)
    fn(x2690 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2689(x2690)
    }
  })
  let t2685 = @simp.rewrite_tac(@list.List([fixed_fulp_in_fixed()]))
  let t2686 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(fixed_neg_sym())])), t2685), @tactics.all_tac])
  let t2684 = @tactics.subgoal_then(@term_syntax.parse_term("IN(-fulp((fmt : Fformat)), fixed(fmt))"), fn(x2681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2682 = ((x2680 : @kernel.Thm) => @tactics.label_tac("negfulpfixed", x2680))(x2681)
    fn(x2683 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2682(x2683)
    }
  })
  let t2715 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("-fulp((fmt : Fformat)) <= (y' : Real)"), fn(x2677 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2678 = ((x2676 : @kernel.Thm) => @tactics.label_tac("fulpleqy", x2676))(x2677)
    fn(x2679 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2678(x2679)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2684), t2686), t2691), t2693), t2703), t2714), @int.asm_arith_tac])
  let t2675 = @class.asm_cases_tac(@term_syntax.parse_term("(y' : Real) <= real_of_num(0)"))
  let t2674 = @tactics.disch_then((x2673 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["yfixed", "yleqx"]), x2673))
  let t2671 = @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))
  let t2672 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → x <= real_of_num(0)")))(t2671)]))
  let t2670 = @simp.rewrite_tac(@list.List([fixed_zero_in_fixed()]))
  let t2669 = @simp.asm_rewrite_tac(@list.List([]))
  let t2668 = @simp.rewrite_tac(@list.List([@fixed.is_ub()]))
  let t2716 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_lub()])), t2668), t2669), t2670), t2672), @tactics.gen_tac), t2674), t2675), t2715), @tactics.all_tac])
  let t2746 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("is_lub((fmt : Fformat), (x : Real), real_of_num(0))"), fn(x2665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2666 = ((x2664 : @kernel.Thm) => @tactics.label_tac("islub0", x2664))(x2665)
    fn(x2667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2666(x2667)
    }
  }), t2716), t2719), t2727), t2732), t2738), t2744), t2745)
  let t2663 = @simp.asm_rewrite_tac(@list.List([]))
  let t2662 = @tactics.use_then("absx", fn(x2657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let absx_2 = x2657
    @tactics.use_then("xleqfulp", fn(x2659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let xleqfulp = x2659
      let t2661 = @bool.conj(absx_2, xleqfulp)
      @simp.rewrite_tac(@list.List([@drule.match_mp(fixed_rd_nearest_to_glb())(t2661)]))
    })
  })
  let t2655 = @simp.asm_rewrite_tac(@list.List([]))
  let t2653 = @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t2654 = @simp.gen_rewrite_tac(fn(x2652 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2648 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2642 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2643 = @equal.rator_conv(x2642)
        fn(x2644 : @kernel.Term) -> @kernel.Thm raise {
          s2643(x2644)
        }
      })((fn(x2645 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2646 = @equal.rand_conv(x2645)
        fn(x2647 : @kernel.Term) -> @kernel.Thm raise {
          s2646(x2647)
        }
      })(x2648))
    })((fn(x2649 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2650 = @equal.once_depth_conv(x2649)
      fn(x2651 : @kernel.Term) -> @kernel.Thm raise {
        s2650(x2651)
      }
    })(x2652))
  }, @list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(t2653)]))
  let t2641 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) + (x : Real) == x"))]))
  let t2656 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2641), t2654), t2655), @tactics.all_tac])
  let t2640 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) < glb((fmt : Fformat), x) + fulp(fmt) / real_of_num(2)"), fn(x2637 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2638 = ((x2636 : @kernel.Thm) => @tactics.label_tac("xleqfulp", x2636))(x2637)
    fn(x2639 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2638(x2639)
    }
  })
  let t2635 = @tactics.use_then("isglb0", fn(x2628 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let isglb0 = x2628
    @tactics.use_then("glb2", fn(x2630 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let glb2 = x2630
      @tactics.use_then("absx", fn(x2632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let absx_1 = x2632
        let t2634 = @bool.conj(absx_1, @bool.conj(glb2, isglb0))
        @tactics.label_tac("yeq0", @drule.match_mp(fixed_glb_unique())(t2634))
      })
    })
  })
  let t2627 = @tactics.use_then("absx", fn(x2625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absx = x2625
    dump_glb_lub_info(absx)
  })
  let t2618 = @simp.rewrite_tac(@list.List([fixed_fulp_lt_0()]))
  let t2619 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) / real_of_num(2) < x) == (real_of_num(0) < x)"))])), t2618)])
  let t2617 = @tactics.use_then("absxleqfulp", fn(x2614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let absxleqfulp = x2614
    let t2616 = @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(t2616)]))(absxleqfulp))
  })
  let t2613 = @tactics.exists_tac(@term_syntax.parse_term("fulp((fmt : Fformat)) / real_of_num(2)"))
  let t2612 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) <= y && y < (z : Real) → x < z")))
  let t2611 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(0) + (x : Real) == x"))]))
  let t2620 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → !(x == y)"))), t2611), t2612), t2613), t2617), @tactics.conj_tac), t2619), @tactics.all_tac])
  let t2621 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((y' : Real) == real_of_num(0) + fulp((fmt : Fformat)))"), fn(x2608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2609 = @tactics.assume_tac(x2608)
    fn(x2610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2609(x2610)
    }
  }), t2620), @int.asm_arith_tac)
  let t2622 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t2621])
  let t2607 = @tactics.use_then("yleqfulp", fn(x2600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let yleqfulp = x2600
    @tactics.use_then("zerofixed", fn(x2602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let zerofixed = x2602
      @tactics.use_then("yfixed", fn(x2604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let yfixed = x2604
        let t2606 = @bool.conj(zerofixed, @bool.conj(yfixed, @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)")), yleqfulp)))
        @tactics.disj_cases_tac(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_fulp_distance()))(t2606))
      })
    })
  })
  let t2623 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) <= real_of_num(0) + fulp((fmt : Fformat))"), fn(x2597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2598 = ((x2596 : @kernel.Thm) => @tactics.label_tac("yleqfulp", x2596))(x2597)
    fn(x2599 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2598(x2599)
    }
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2607), t2622), @int.asm_arith_tac])
  let t2595 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)"))
  let t2594 = @tactics.disch_then((x2593 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["yfixed", "yleqx"]), x2593))
  let t2592 = @simp.rewrite_tac(@list.List([fixed_zero_in_fixed()]))
  let t2591 = @simp.asm_rewrite_tac(@list.List([]))
  let t2590 = @simp.rewrite_tac(@list.List([@fixed.is_lb()]))
  let t2624 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_glb()])), t2590), t2591), t2592), @tactics.gen_tac), t2594), t2595), t2623), @tactics.all_tac])
  let t2747 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("is_glb((fmt : Fformat), (x : Real), real_of_num(0))"), fn(x2587 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2588 = ((x2586 : @kernel.Thm) => @tactics.label_tac("isglb0", x2586))(x2587)
    fn(x2589 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2588(x2589)
    }
  }), t2624), t2627), t2635), t2640), t2656), t2662), t2663), t2746])
  let t2585 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t2584 = @tactics.label_tac("zerofixed", @bool.spec(@term_syntax.parse_term("(fmt : Fformat)"), fixed_zero_in_fixed()))
  let t2582 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([fixed_fulp_le_finf()]))])
  let t2581 = @tactics.exists_tac(@term_syntax.parse_term("fulp((fmt : Fformat))"))
  let t2583 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t2581), @tactics.conj_tac), t2582), @tactics.all_tac])
  let t2580 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= finf((fmt : Fformat))"), fn(x2577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2578 = ((x2576 : @kernel.Thm) => @tactics.label_tac("absx", x2576))(x2577)
    fn(x2579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2578(x2579)
    }
  })
  let t2575 = @tactics.disch_then(fn(x2572 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2573 = ((x2571 : @kernel.Thm) => @tactics.label_tac("absxleqfulp", x2571))(x2572)
    fn(x2574 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2573(x2574)
    }
  })
  let t2748 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2575), t2580), t2583), t2584), t2585), t2747)
  fixed_rd_nearest_to_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) < fulp(fmt) / real_of_num(2) → fround(fmt, To_near, x) == real_of_num(0)"), t2748))
}

///|
let fixed_rd_nearest_to_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_TO_0")

///|
/// `FIXED_RD_NEAREST_TO_0`
pub fn fixed_rd_nearest_to_0() -> @kernel.Thm {
  fixed_rd_nearest_to_0_c.get()
}

///|
/// FIXED_RD_NEAREST_REL_ERROR
fn step_93() -> Unit raise {
  let t2771 = @simp.asm_rewrite_tac(@list.List([]))
  let t2772 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(fixed_rd_nearest_abs_error()), t2771), @int.asm_arith_tac])
  let t2770 = @tactics.exists_tac(@term_syntax.parse_term("fulp((fmt : Fformat)) / real_of_num(2)"))
  let t2769 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2768 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * abs(real_of_num(1)) == a"))]))
  let t2767 = @tactics.use_then("xneq0", fn(x2765 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xneq0_1 = x2765
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.real_div_refl())(xneq0_1)]))
  })
  let t2764 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_div())]))
  let t2763 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * ((b : Real) / (c : Real)) == b * (a / c)"))]))
  let t2773 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * real_of_num(1) == x"))])), t2763), t2764), t2767), t2768), t2769), t2770), @tactics.conj_tac), t2772)])
  let t2762 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t2761 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t2760 = @simp.rewrite_tac(@list.List([@real.real_abs_div()]))
  let t2774 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.rerror()])), t2760), t2761), t2762), @tactics.conj_tac), t2773)
  let t2759 = @tactics.use_then("xneq0", fn(x2757 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let xneq0 = x2757
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.real_div_refl())(xneq0)]))
  })
  let t2756 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t2755 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) - (x : Real)) / x == -(x / x)"))]))
  let t2754 = @simp.rewrite_tac(@list.List([@common.rerror()]))
  let t2753 = @simp.asm_rewrite_tac(@list.List([]))
  let t2752 = @kernel.assume_rule(@term_syntax.parse_term("abs((x : Real)) < fulp((fmt : Fformat)) / real_of_num(2)"))
  let t2775 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.assume_tac(@drule.match_mp(fixed_rd_nearest_to_0())(t2752)), t2753), t2754), t2755), t2756), t2759), @int.arith_tac), t2774])
  let t2751 = @class.asm_cases_tac(@term_syntax.parse_term("abs((x : Real)) < fulp((fmt : Fformat)) / real_of_num(2)"))
  let t2750 = @tactics.disch_then((x2749 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absx", "xneq0"]), x2749))
  let t2776 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2750), t2751), t2775)
  fixed_rd_nearest_rel_error_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Fformat, ∀ x : Real, abs(x) <= finf(fmt) && !(x == real_of_num(0)) → rerror(x, fround(fmt, To_near, x)) <= real_of_num(1)"), t2776))
}

///|
let fixed_rd_nearest_rel_error_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FIXED_RD_NEAREST_REL_ERROR")

///|
/// `FIXED_RD_NEAREST_REL_ERROR`
pub fn fixed_rd_nearest_rel_error() -> @kernel.Thm {
  fixed_rd_nearest_rel_error_c.get()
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
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
}
