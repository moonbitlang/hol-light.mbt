// Translated from upstream IEEE/ieee_thms.hl; edit this file directly.

///|
/// IEEE_FORMAT_SPLIT
fn step_1() -> Unit raise {
  ieee_format_split_c.set(@class.taut(@term_syntax.parse_term("∀ fmt : Ieee_format, dest_ieee_format(fmt) == (FST(dest_ieee_format(fmt)), FST(SND(dest_ieee_format(fmt))), FST(SND(SND(dest_ieee_format(fmt)))), SND(SND(SND(dest_ieee_format(fmt)))))")))
}

///|
let ieee_format_split_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_SPLIT")

///|
/// `IEEE_FORMAT_SPLIT`
pub fn ieee_format_split() -> @kernel.Thm {
  ieee_format_split_c.get()
}

///|
/// IEEE_FORMAT_VALID_IMP_RADIX_LT_1
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@ieee.is_valid_ieee_format()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), @int.arith_tac)
  ieee_format_valid_imp_radix_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ emin : Int, ∀ emax : Int, is_valid_ieee_format((r, p, emin, emax)) → 1 < FST((r, p, emin, emax))"), t2))
}

///|
let ieee_format_valid_imp_radix_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_VALID_IMP_RADIX_LT_1")

///|
/// `IEEE_FORMAT_VALID_IMP_RADIX_LT_1`
pub fn ieee_format_valid_imp_radix_lt_1() -> @kernel.Thm {
  ieee_format_valid_imp_radix_lt_1_c.get()
}

///|
/// IEEE_FORMAT_VALID_IMP_RADIX_EVEN
fn step_3() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([]))
  let t3 = @simp.rewrite_tac(@list.List([@ieee.is_valid_ieee_format()]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3), t4)
  ieee_format_valid_imp_radix_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ emin : Int, ∀ emax : Int, is_valid_ieee_format((r, p, emin, emax)) → EVEN(FST((r, p, emin, emax)))"), t5))
}

///|
let ieee_format_valid_imp_radix_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_VALID_IMP_RADIX_EVEN")

///|
/// `IEEE_FORMAT_VALID_IMP_RADIX_EVEN`
pub fn ieee_format_valid_imp_radix_even() -> @kernel.Thm {
  ieee_format_valid_imp_radix_even_c.get()
}

///|
/// IEEE_FORMAT_VALID_IMP_PREC_LT_1
fn step_4() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  let t6 = @simp.rewrite_tac(@list.List([@ieee.is_valid_ieee_format()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6), t7)
  ieee_format_valid_imp_prec_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ emin : Int, ∀ emax : Int, is_valid_ieee_format((r, p, emin, emax)) → 1 < FST(SND((r, p, emin, emax)))"), t8))
}

///|
let ieee_format_valid_imp_prec_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_VALID_IMP_PREC_LT_1")

///|
/// `IEEE_FORMAT_VALID_IMP_PREC_LT_1`
pub fn ieee_format_valid_imp_prec_lt_1() -> @kernel.Thm {
  ieee_format_valid_imp_prec_lt_1_c.get()
}

///|
/// IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX
fn step_5() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  let t9 = @simp.rewrite_tac(@list.List([@ieee.is_valid_ieee_format()]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9), t10)
  ieee_format_valid_imp_emin_le_emax_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, ∀ emin : Int, ∀ emax : Int, is_valid_ieee_format((r, p, emin, emax)) → FST(SND(SND((r, p, emin, emax)))) <= SND(SND(SND((r, p, emin, emax))))"), t11))
}

///|
let ieee_format_valid_imp_emin_le_emax_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX")

///|
/// `IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX`
pub fn ieee_format_valid_imp_emin_le_emax() -> @kernel.Thm {
  ieee_format_valid_imp_emin_le_emax_c.get()
}

///|
/// IEEE_FORMAT_VALID
fn step_6() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([@ieee.ieee_format_typbij()]))
  ieee_format_valid_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, is_valid_ieee_format(dest_ieee_format(fmt))"), t12))
}

///|
let ieee_format_valid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_VALID")

///|
/// `IEEE_FORMAT_VALID`
pub fn ieee_format_valid() -> @kernel.Thm {
  ieee_format_valid_c.get()
}

///|
/// IEEE_FORMAT_RADIX_LT_1
fn step_7() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([ieee_format_valid()]))
  let t14 = @tactics.match_mp_tac(ieee_format_valid_imp_radix_lt_1())
  let t13 = @simp.once_rewrite_tac(@list.List([ieee_format_split()]))
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.ieee_r()]))), t13), t14), t15)
  ieee_format_radix_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 1 < ieee_r(fmt)"), t16))
}

///|
let ieee_format_radix_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_LT_1")

///|
/// `IEEE_FORMAT_RADIX_LT_1`
pub fn ieee_format_radix_lt_1() -> @kernel.Thm {
  ieee_format_radix_lt_1_c.get()
}

///|
/// IEEE_FORMAT_RADIX_LT_0
fn step_8() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_1()]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 0 < x")))), t17)
  ieee_format_radix_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 0 < ieee_r(fmt)"), t18))
}

///|
let ieee_format_radix_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_LT_0")

///|
/// `IEEE_FORMAT_RADIX_LT_0`
pub fn ieee_format_radix_lt_0() -> @kernel.Thm {
  ieee_format_radix_lt_0_c.get()
}

///|
/// IEEE_FORMAT_RADIX_NE_0
fn step_9() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_0()]))
  let t19 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → !(x == 0)")))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realax.real_of_num_eq()]))), t19), t20)
  ieee_format_radix_ne_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, !(real_of_num(ieee_r(fmt)) == real_of_num(0))"), t21))
}

///|
let ieee_format_radix_ne_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_NE_0")

///|
/// `IEEE_FORMAT_RADIX_NE_0`
pub fn ieee_format_radix_ne_0() -> @kernel.Thm {
  ieee_format_radix_ne_0_c.get()
}

///|
/// IEEE_FORMAT_RADIX_EVEN
fn step_10() -> Unit raise {
  let t24 = @simp.rewrite_tac(@list.List([ieee_format_valid()]))
  let t23 = @tactics.match_mp_tac(ieee_format_valid_imp_radix_even())
  let t22 = @simp.once_rewrite_tac(@list.List([ieee_format_split()]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.ieee_r()]))), t22), t23), t24)
  ieee_format_radix_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, EVEN(ieee_r(fmt))"), t25))
}

///|
let ieee_format_radix_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_EVEN")

///|
/// `IEEE_FORMAT_RADIX_EVEN`
pub fn ieee_format_radix_even() -> @kernel.Thm {
  ieee_format_radix_even_c.get()
}

///|
/// IEEE_FORMAT_RADIX_LE_2
fn step_11() -> Unit raise {
  let t36 = @simp.rewrite_tac(@list.List([ieee_format_radix_even()]))
  let t35 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@realax.real_of_num_eq()]))(ieee_format_radix_ne_0())]))
  let t31 = @int.arith_rule(@term_syntax.parse_term("ODD(1)"))
  let t32 = @tactics.assume_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@arith.not_even())]))(t31))
  let t33 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("evenx", fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let evenx = x29
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(x : Num) == 1"))]))(evenx))
  }), t32), @int.asm_arith_tac), @int.asm_arith_tac])
  let t28 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 1"))
  let t27 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 0"))
  let t34 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then((x26 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "evenx"]), x26))), t27), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t28), t33), @tactics.all_tac])
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, !(x == 0) && EVEN(x) → 2 <= x"), @tactics.match_mp_tac)), t34), t35), t36)
  ieee_format_radix_le_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 2 <= ieee_r(fmt)"), t37))
}

///|
let ieee_format_radix_le_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_LE_2")

///|
/// `IEEE_FORMAT_RADIX_LE_2`
pub fn ieee_format_radix_le_2() -> @kernel.Thm {
  ieee_format_radix_le_2_c.get()
}

///|
/// IEEE_FORMAT_PREC_LT_1
fn step_12() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([ieee_format_valid()]))
  let t39 = @tactics.match_mp_tac(ieee_format_valid_imp_prec_lt_1())
  let t38 = @simp.once_rewrite_tac(@list.List([ieee_format_split()]))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.ieee_p()]))), t38), t39), t40)
  ieee_format_prec_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 1 < ieee_p(fmt)"), t41))
}

///|
let ieee_format_prec_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_PREC_LT_1")

///|
/// `IEEE_FORMAT_PREC_LT_1`
pub fn ieee_format_prec_lt_1() -> @kernel.Thm {
  ieee_format_prec_lt_1_c.get()
}

///|
/// IEEE_FORMAT_PREC_LE_1
fn step_13() -> Unit raise {
  let t42 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_1()]))
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 1 <= x")))), t42)
  ieee_format_prec_le_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 1 <= ieee_p(fmt)"), t43))
}

///|
let ieee_format_prec_le_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_PREC_LE_1")

///|
/// `IEEE_FORMAT_PREC_LE_1`
pub fn ieee_format_prec_le_1() -> @kernel.Thm {
  ieee_format_prec_le_1_c.get()
}

///|
/// IEEE_FORMAT_PREC_LT_0
fn step_14() -> Unit raise {
  let t44 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_1()]))
  let t45 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 0 < x")))), t44)
  ieee_format_prec_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 0 < ieee_p(fmt)"), t45))
}

///|
let ieee_format_prec_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_PREC_LT_0")

///|
/// `IEEE_FORMAT_PREC_LT_0`
pub fn ieee_format_prec_lt_0() -> @kernel.Thm {
  ieee_format_prec_lt_0_c.get()
}

///|
/// IEEE_FORMAT_PREC_NE_0
fn step_15() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_0()]))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (n : Num) → !(n == 0)")))), t46)
  ieee_format_prec_ne_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, !(ieee_p(fmt) == 0)"), t47))
}

///|
let ieee_format_prec_ne_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_PREC_NE_0")

///|
/// `IEEE_FORMAT_PREC_NE_0`
pub fn ieee_format_prec_ne_0() -> @kernel.Thm {
  ieee_format_prec_ne_0_c.get()
}

///|
/// IEEE_FORMAT_PREC_MINUS_1
fn step_16() -> Unit raise {
  let t50 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_0()]))
  let t49 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == (0 < n)"))]))
  let t48 = @simp.rewrite_tac(@list.List([@int.int_of_num_le()]))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(int_of_num(0) <= (x : Int) - int_of_num(1)) == (int_of_num(1) <= x)"))])), t48), t49), t50)
  ieee_format_prec_minus_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, int_of_num(0) <= int_of_num(ieee_p(fmt)) - int_of_num(1)"), t51))
}

///|
let ieee_format_prec_minus_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_PREC_MINUS_1")

///|
/// `IEEE_FORMAT_PREC_MINUS_1`
pub fn ieee_format_prec_minus_1() -> @kernel.Thm {
  ieee_format_prec_minus_1_c.get()
}

///|
/// IEEE_FORMAT_PREC_IPOW_EQ_EXP
fn step_17() -> Unit raise {
  let t53 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_0()]))
  let t52 = @tactics.match_mp_tac(@common.ipow_eq_exp_p())
  let t54 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t52), t53)
  ieee_format_prec_ipow_eq_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ipow(real_of_num(ieee_r(fmt)), int_of_num(ieee_p(fmt)) - int_of_num(1)) == real_of_num(EXP(ieee_r(fmt), ieee_p(fmt) - 1))"), t54))
}

///|
let ieee_format_prec_ipow_eq_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_PREC_IPOW_EQ_EXP")

///|
/// `IEEE_FORMAT_PREC_IPOW_EQ_EXP`
pub fn ieee_format_prec_ipow_eq_exp() -> @kernel.Thm {
  ieee_format_prec_ipow_eq_exp_c.get()
}

///|
/// IEEE_FORMAT_RADIX_IPOW_LE_0
fn step_18() -> Unit raise {
  let t58 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_0()]))
  let t57 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t56 = @tactics.match_mp_tac(@common.ipow_lt_0())
  let t55 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t55), t56), t57), t58)
  ieee_format_radix_ipow_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ e : Int, real_of_num(0) <= ipow(real_of_num(ieee_r(fmt)), e)"), t59))
}

///|
let ieee_format_radix_ipow_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_IPOW_LE_0")

///|
/// `IEEE_FORMAT_RADIX_IPOW_LE_0`
pub fn ieee_format_radix_ipow_le_0() -> @kernel.Thm {
  ieee_format_radix_ipow_le_0_c.get()
}

///|
/// IEEE_FORMAT_RADIX_IPOW_LT_0
fn step_19() -> Unit raise {
  let t62 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_0()]))
  let t61 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t60 = @tactics.match_mp_tac(@common.ipow_lt_0())
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t60), t61), t62)
  ieee_format_radix_ipow_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ e : Int, real_of_num(0) < ipow(real_of_num(ieee_r(fmt)), e)"), t63))
}

///|
let ieee_format_radix_ipow_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_IPOW_LT_0")

///|
/// `IEEE_FORMAT_RADIX_IPOW_LT_0`
pub fn ieee_format_radix_ipow_lt_0() -> @kernel.Thm {
  ieee_format_radix_ipow_lt_0_c.get()
}

///|
/// IEEE_FORMAT_RADIX_IPOW_NEQ_0
fn step_20() -> Unit raise {
  let t67 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_0()]))
  let t66 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t65 = @tactics.match_mp_tac(@common.ipow_lt_0())
  let t64 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))")))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t64), t65), t66), t67)
  ieee_format_radix_ipow_neq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ e : Int, !(ipow(real_of_num(ieee_r(fmt)), e) == real_of_num(0))"), t68))
}

///|
let ieee_format_radix_ipow_neq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_IPOW_NEQ_0")

///|
/// `IEEE_FORMAT_RADIX_IPOW_NEQ_0`
pub fn ieee_format_radix_ipow_neq_0() -> @kernel.Thm {
  ieee_format_radix_ipow_neq_0_c.get()
}

///|
/// IEEE_FORMAT_RADIX_IPOW_ADD_EXP
fn step_21() -> Unit raise {
  let t70 = @simp.rewrite_tac(@list.List([ieee_format_radix_ne_0()]))
  let t69 = @tactics.match_mp_tac(@common.ipow_add_exp())
  let t71 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t69), t70)
  ieee_format_radix_ipow_add_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ u : Int, ∀ v : Int, ipow(real_of_num(ieee_r(fmt)), u) * ipow(real_of_num(ieee_r(fmt)), v) == ipow(real_of_num(ieee_r(fmt)), u + v)"), t71))
}

///|
let ieee_format_radix_ipow_add_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_RADIX_IPOW_ADD_EXP")

///|
/// `IEEE_FORMAT_RADIX_IPOW_ADD_EXP`
pub fn ieee_format_radix_ipow_add_exp() -> @kernel.Thm {
  ieee_format_radix_ipow_add_exp_c.get()
}

///|
/// IEEE_FORMAT_EMIN_LE_EMAX
fn step_22() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([ieee_format_valid()]))
  let t74 = @tactics.match_mp_tac(ieee_format_valid_imp_emin_le_emax())
  let t73 = @simp.once_rewrite_tac(@list.List([ieee_format_split()]))
  let t72 = @simp.rewrite_tac(@list.List([@ieee.ieee_emax()]))
  let t76 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.ieee_emin()]))), t72), t73), t74), t75)
  ieee_format_emin_le_emax_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ieee_emin(fmt) <= ieee_emax(fmt)"), t76))
}

///|
let ieee_format_emin_le_emax_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_EMIN_LE_EMAX")

///|
/// `IEEE_FORMAT_EMIN_LE_EMAX`
pub fn ieee_format_emin_le_emax() -> @kernel.Thm {
  ieee_format_emin_le_emax_c.get()
}

///|
/// IEEE_FORMAT_TO_FFORMAT
fn step_23() -> Unit raise {
  let t85 = @simp.asm_rewrite_tac(@list.List([]))
  let t84 = @simp.rewrite_tac(@list.List([@fixed.fr(), @fixed.fp(), @fixed.fe()]))
  let t82 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_0()]))
  let t81 = @simp.rewrite_tac(@list.List([ieee_format_radix_even()]))
  let t80 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_1()]))
  let t83 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.is_valid_fformat()])), t80), t81), t82), @tactics.all_tac])
  let t79 = @tactics.subgoal_then(@term_syntax.parse_term("is_valid_fformat((ieee_r((fmt : Ieee_format)), ieee_p(fmt), ieee_emin(fmt)))"), fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x77
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@fixed.fformat_typbij()]))(thm))
  })
  let t86 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.ieee_to_fformat()]))), t79), t83), t84), t85)
  ieee_format_to_fformat_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, fr(ieee_to_fformat(fmt)) == ieee_r(fmt) && fp(ieee_to_fformat(fmt)) == ieee_p(fmt) && fe(ieee_to_fformat(fmt)) == ieee_emin(fmt)"), t86))
}

///|
let ieee_format_to_fformat_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_TO_FFORMAT")

///|
/// `IEEE_FORMAT_TO_FFORMAT`
pub fn ieee_format_to_fformat() -> @kernel.Thm {
  ieee_format_to_fformat_c.get()
}

///|
/// IEEE_FORMAT_TO_FLFORMAT
fn step_24() -> Unit raise {
  let t95 = @simp.asm_rewrite_tac(@list.List([]))
  let t94 = @simp.rewrite_tac(@list.List([@float.flr(), @float.flp()]))
  let t92 = @simp.rewrite_tac(@list.List([ieee_format_prec_lt_1()]))
  let t91 = @simp.rewrite_tac(@list.List([ieee_format_radix_even()]))
  let t90 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_1()]))
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.is_valid_flformat()])), t90), t91), t92), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("is_valid_flformat((ieee_r((fmt : Ieee_format)), ieee_p(fmt)))"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x87
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@float.flformat_typbij()]))(thm))
  })
  let t96 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.ieee_to_flformat()]))), t89), t93), t94), t95)
  ieee_format_to_flformat_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, flr(ieee_to_flformat(fmt)) == ieee_r(fmt) && flp(ieee_to_flformat(fmt)) == ieee_p(fmt)"), t96))
}

///|
let ieee_format_to_flformat_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_TO_FLFORMAT")

///|
/// `IEEE_FORMAT_TO_FLFORMAT`
pub fn ieee_format_to_flformat() -> @kernel.Thm {
  ieee_format_to_flformat_c.get()
}

///|
/// IEEE_FORMAT_DISJ_EXP
fn step_25() -> Unit raise {
  let t97 = @simp.rewrite_tac(@list.List([ieee_format_emin_le_emax()]))
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Int) <= (b : Int) → a == b || a < b")))), t97)
  ieee_format_disj_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ieee_emin(fmt) == ieee_emax(fmt) || ieee_emin(fmt) < ieee_emax(fmt)"), t98))
}

///|
let ieee_format_disj_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_FORMAT_DISJ_EXP")

///|
/// `IEEE_FORMAT_DISJ_EXP`
pub fn ieee_format_disj_exp() -> @kernel.Thm {
  ieee_format_disj_exp_c.get()
}

///|
/// IEEE_RADIX_EXP_PREC_LT_1
fn step_26() -> Unit raise {
  let t101 = @simp.rewrite_tac(@list.List([ieee_format_prec_ne_0()]))
  let t100 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_1()]))
  let t99 = @simp.rewrite_tac(@list.List([@arith.exp_mono_lt()]))
  let t102 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("ieee_p((fmt : Ieee_format))"), @arith.exp_one()))]))), t99), t100), t101)
  ieee_radix_exp_prec_lt_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, 1 < EXP(ieee_r(fmt), ieee_p(fmt))"), t102))
}

///|
let ieee_radix_exp_prec_lt_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_RADIX_EXP_PREC_LT_1")

///|
/// `IEEE_RADIX_EXP_PREC_LT_1`
pub fn ieee_radix_exp_prec_lt_1() -> @kernel.Thm {
  ieee_radix_exp_prec_lt_1_c.get()
}

///|
/// IEEE_MAX_IEEE_LE_0
fn step_27() -> Unit raise {
  let t114 = @simp.rewrite_tac(@list.List([ieee_format_radix_ipow_le_0()]))
  let t113 = @simp.rewrite_tac(@list.List([ieee_radix_exp_prec_lt_1()]))
  let t112 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 1 <= x")))
  let t111 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t110 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= (x : Real) - real_of_num(1)) == (real_of_num(1) <= x)"))]))
  let t108 = @simp.rewrite_tac(@list.List([ieee_radix_exp_prec_lt_1()]))
  let t107 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 1 <= x")))
  let t106 = @tactics.match_mp_tac(@real.real_of_num_sub())
  let t109 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()])), t106), t107), t108), @tactics.all_tac])
  let t115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(EXP(ieee_r((fmt : Ieee_format)), ieee_p(fmt)) - 1) == real_of_num(EXP(ieee_r(fmt), ieee_p(fmt))) - real_of_num(1)"), fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x104
    @simp.rewrite_tac(@list.List([thm]))
  }), t109), t110), t111), t112), t113), t114])
  let t103 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t116 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.max_ieee()]))), t103), @tactics.conj_tac), t115)
  ieee_max_ieee_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, real_of_num(0) <= max_ieee(fmt)"), t116))
}

///|
let ieee_max_ieee_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_MAX_IEEE_LE_0")

///|
/// `IEEE_MAX_IEEE_LE_0`
pub fn ieee_max_ieee_le_0() -> @kernel.Thm {
  ieee_max_ieee_le_0_c.get()
}

///|
/// IEEE_MAX_IEEE_IS_IEEE
fn step_28() -> Unit raise {
  let t208 = @simp.rewrite_tac(@list.List([ieee_format_emin_le_emax()]))
  let t204 = @simp.rewrite_tac(@list.List([ieee_format_radix_ne_0()]))
  let t203 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t202 = @simp.rewrite_tac(@list.List([@arith.exp_lt_0()]))
  let t205 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → x - 1 < x"))), t202), @tactics.disj1_tac), t203), t204)
  let t201 = @simp.rewrite_tac(@list.List([ieee_format_radix_le_2()]))
  let t200 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t199 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(1) <= (x : Real) - real_of_num(1)) == (real_of_num(2) <= x)"))]))
  let t197 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_1()]))
  let t196 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t195 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(1) < (x : Real) → real_of_num(1) <= x")))
  let t194 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t198 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x193 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x187 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s188 = @equal.rator_conv(x187)
      fn(x189 : @kernel.Term) -> @kernel.Thm raise {
        s188(x189)
      }
    })((fn(x190 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s191 = @equal.once_depth_conv(x190)
      fn(x192 : @kernel.Term) -> @kernel.Thm raise {
        s191(x192)
      }
    })(x193))
  }, @list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("ieee_p((fmt : Ieee_format)) - 1"), @real.real_pow_one()))])), t194), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t195), t196), t197), @tactics.all_tac])
  let t186 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t185 = @simp.gen_rewrite_tac(fn(x184 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x178 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s179 = @equal.rator_conv(x178)
      fn(x180 : @kernel.Term) -> @kernel.Thm raise {
        s179(x180)
      }
    })((fn(x181 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s182 = @equal.once_depth_conv(x181)
      fn(x183 : @kernel.Term) -> @kernel.Thm raise {
        s182(x183)
      }
    })(x184))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(1) == real_of_num(1) * real_of_num(1)"))]))
  let t177 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_sub_ldistrib())]))
  let t176 = @simp.gen_rewrite_tac(fn(x175 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x171 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x165 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s166 = @equal.rand_conv(x165)
        fn(x167 : @kernel.Term) -> @kernel.Thm raise {
          s166(x167)
        }
      })((fn(x168 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s169 = @equal.rand_conv(x168)
        fn(x170 : @kernel.Term) -> @kernel.Thm raise {
          s169(x170)
        }
      })(x171))
    })((fn(x172 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s173 = @equal.once_depth_conv(x172)
      fn(x174 : @kernel.Term) -> @kernel.Thm raise {
        s173(x174)
      }
    })(x175))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == x * real_of_num(1)"))]))
  let t164 = @simp.rewrite_tac(@list.List([@real.real_pow_1()]))
  let t163 = @simp.rewrite_tac(@list.List([@real.real_pow_add()]))
  let t161 = @simp.rewrite_tac(@list.List([ieee_format_prec_le_1()]))
  let t162 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → n == n - 1 + 1"))), t161), @tactics.all_tac])
  let t160 = @tactics.subgoal_then(@term_syntax.parse_term("ieee_p((fmt : Ieee_format)) == ieee_p(fmt) - 1 + 1"), fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_2 = x147
    @simp.gen_rewrite_tac(fn(x159 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x155 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x149 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s150 = @equal.rand_conv(x149)
          fn(x151 : @kernel.Term) -> @kernel.Thm raise {
            s150(x151)
          }
        })((fn(x152 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s153 = @equal.rator_conv(x152)
          fn(x154 : @kernel.Term) -> @kernel.Thm raise {
            s153(x154)
          }
        })(x155))
      })((fn(x156 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s157 = @equal.once_depth_conv(x156)
        fn(x158 : @kernel.Term) -> @kernel.Thm raise {
          s157(x158)
        }
      })(x159))
    }, @list.List([thm_2]))
  })
  let t146 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow())]))
  let t145 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) <= (y : Real) - real_of_num(1)) == (real_of_num(1) <= y - x)"))]))
  let t143 = @simp.rewrite_tac(@list.List([ieee_format_radix_lt_1()]))
  let t142 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 1 <= x")))
  let t141 = @simp.rewrite_tac(@list.List([@arith.exp_mono_le()]))
  let t140 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("ieee_p((fmt : Ieee_format))"), @arith.exp_one()))]))
  let t139 = @tactics.match_mp_tac(@real.real_of_num_sub())
  let t144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()])), t139), t140), t141), @tactics.disj1_tac), t142), t143), @tactics.all_tac])
  let t138 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(EXP(ieee_r((fmt : Ieee_format)), ieee_p(fmt)) - 1) == real_of_num(EXP(ieee_r(fmt), ieee_p(fmt))) - real_of_num(1)"), fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm_1 = x136
    @simp.rewrite_tac(@list.List([thm_1]))
  })
  let t206 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())])), t138), t144), t145), t146), t160), t162), t163), t164), t176), t177), t185), t186), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), @tactics.conj_tac), t198), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t199), t200), t201), t205])
  let t135 = @simp.rewrite_tac(@list.List([ieee_format_to_flformat()]))
  let t134 = @tactics.match_mp_tac(@float_thms.float_greatest_e_of())
  let t207 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(ieee_format_to_flformat())])), t134), t135), @tactics.conj_tac), t206), @tactics.all_tac])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e(ieee_to_flformat((fmt : Ieee_format)), real_of_num(EXP(ieee_r(fmt), ieee_p(fmt)) - 1) * ipow(real_of_num(ieee_r(fmt)), ieee_emax(fmt) - int_of_num(ieee_p(fmt)) + int_of_num(1))) == ieee_emax(fmt)"), fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x131
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t130 = @simp.rewrite_tac(@list.List([@ieee.max_ieee()]))
  let t128 = @simp.rewrite_tac(@list.List([@ieee.max_ieee()]))
  let t127 = @simp.rewrite_tac(@list.List([ieee_format_to_flformat()]))
  let t125 = @bool.spec(@term_syntax.parse_term("(fmt : Ieee_format)"), ieee_max_ieee_le_0())
  let t126 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(t125)]))
  let t123 = @simp.rewrite_tac(@list.List([ieee_radix_exp_prec_lt_1()]))
  let t122 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → x - 1 < x")))
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([ieee_format_to_flformat()])), t122), t123), @tactics.all_tac])
  let t120 = @simp.rewrite_tac(@list.List([ieee_radix_exp_prec_lt_1()]))
  let t121 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 0 < x - 1"))), t120), @tactics.all_tac])
  let t119 = @simp.rewrite_tac(@list.List([@float.is_frac_and_exp()]))
  let t118 = @tactics.exists_tac(@term_syntax.parse_term("ieee_emax((fmt : Ieee_format))"))
  let t129 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("EXP(ieee_r((fmt : Ieee_format)), ieee_p(fmt)) - 1")), t118), t119), @tactics.conj_tac), t121), @tactics.conj_tac), t124), t126), t127), t128), @tactics.all_tac])
  let t117 = @simp.rewrite_tac(@list.List([@float.is_float()]))
  let t209 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@ieee.is_ieee()]))), @tactics.disj2_tac), @tactics.disj1_tac), t117), @tactics.conj_tac), t129), t130), t133), t207), t208), @int.arith_tac)
  ieee_max_ieee_is_ieee_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, is_ieee(fmt, max_ieee(fmt))"), t209))
}

///|
let ieee_max_ieee_is_ieee_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_MAX_IEEE_IS_IEEE")

///|
/// `IEEE_MAX_IEEE_IS_IEEE`
pub fn ieee_max_ieee_is_ieee() -> @kernel.Thm {
  ieee_max_ieee_is_ieee_c.get()
}

///|
/// IEEE_ROUND_NEAR_ABS_ERR
fn step_29() -> Unit raise {
  let t235 = @simp.rewrite_tac(@list.List([@fixed_thms.fformat_radix_ipow_lt_0()]))
  let t236 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.finf()])), t235), @int.asm_arith_tac])
  let t234 = @tactics.exists_tac(@term_syntax.parse_term("finf(ieee_to_fformat((fmt : Ieee_format)))"))
  let t233 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t232 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < abs((x : Real)) → !(x == real_of_num(0))")))
  let t231 = @tactics.match_mp_tac(@float_thms.float_rd_near_abs_err())
  let t229 = @simp.rewrite_tac(@list.List([ieee_format_to_flformat()]))
  let t228 = @simp.rewrite_tac(@list.List([@float_thms.flformat_to_fformat_2()]))
  let t230 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.fulp()])), t228), t229), @tactics.all_tac])
  let t227 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(ieee_r((fmt : Ieee_format))), greatest_e(ieee_to_flformat(fmt), (x : Real)) - int_of_num(ieee_p(fmt)) + int_of_num(1)) == fulp(to_fformat(ieee_to_flformat(fmt), greatest_e(ieee_to_flformat(fmt), x)))"), fn(x225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x225
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t224 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((x : Real) - (y : Real)) == abs(y - x)"))]))
  let t223 = @simp.asm_rewrite_tac(@list.List([]))
  let t222 = @simp.rewrite_tac(@list.List([@ieee.ieee_exp()]))
  let t237 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t222), t223), t224), t227), t230), t231), t232), t233), t234), @tactics.conj_tac), t236)
  let t221 = @simp.asm_rewrite_tac(@list.List([]))
  let t220 = @tactics.match_mp_tac(@fixed_thms.fixed_rd_nearest_abs_error())
  let t219 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((x : Real) - (y : Real)) == abs(y - x)"))]))
  let t218 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.fulp())]))
  let t217 = @simp.once_rewrite_tac(@list.List([@equal.gsym(ieee_format_to_fformat())]))
  let t216 = @simp.asm_rewrite_tac(@list.List([]))
  let t238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ieee.ieee_exp()])), t216), t217), t218), t219), t220), t221), t237])
  let t215 = @simp.rewrite_tac(@list.List([@ieee.ieee_round()]))
  let t214 = @tactics.disch_then(fn(x211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s212 = ((x210 : @kernel.Thm) => @tactics.label_tac("absxthresh", x210))(x211)
    fn(x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s212(x213)
    }
  })
  let t239 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t214), t215), @class.cond_cases_tac), t238)
  ieee_round_near_abs_err_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ x : Real, abs(x) <= ieee_threshold(fmt) → abs(x - ieee_round(fmt, To_near, x)) <= ipow(real_of_num(ieee_r(fmt)), ieee_exp(fmt, x) - int_of_num(ieee_p(fmt)) + int_of_num(1)) / real_of_num(2)"), t239))
}

///|
let ieee_round_near_abs_err_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_ROUND_NEAR_ABS_ERR")

///|
/// `IEEE_ROUND_NEAR_ABS_ERR`
pub fn ieee_round_near_abs_err() -> @kernel.Thm {
  ieee_round_near_abs_err_c.get()
}

///|
/// IEEE_ROUND_ZERO_ABS_ERR
fn step_30() -> Unit raise {
  let t265 = @simp.rewrite_tac(@list.List([@fixed_thms.fformat_radix_ipow_lt_0()]))
  let t266 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.finf()])), t265), @int.asm_arith_tac])
  let t264 = @tactics.exists_tac(@term_syntax.parse_term("finf(ieee_to_fformat((fmt : Ieee_format)))"))
  let t263 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t262 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < abs((x : Real)) → !(x == real_of_num(0))")))
  let t261 = @tactics.match_mp_tac(@float_thms.float_rd_zero_abs_err())
  let t259 = @simp.rewrite_tac(@list.List([ieee_format_to_flformat()]))
  let t258 = @simp.rewrite_tac(@list.List([@float_thms.flformat_to_fformat_2()]))
  let t260 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.fulp()])), t258), t259), @tactics.all_tac])
  let t257 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(ieee_r((fmt : Ieee_format))), greatest_e(ieee_to_flformat(fmt), (x : Real)) - int_of_num(ieee_p(fmt)) + int_of_num(1)) == fulp(to_fformat(ieee_to_flformat(fmt), greatest_e(ieee_to_flformat(fmt), x)))"), fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let thm = x255
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t254 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((x : Real) - (y : Real)) == abs(y - x)"))]))
  let t253 = @simp.asm_rewrite_tac(@list.List([]))
  let t252 = @simp.rewrite_tac(@list.List([@ieee.ieee_exp()]))
  let t267 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t252), t253), t254), t257), t260), t261), t262), t263), t264), @tactics.conj_tac), t266)
  let t251 = @simp.asm_rewrite_tac(@list.List([]))
  let t250 = @tactics.match_mp_tac(@fixed_thms.fixed_rd_zero_abs_error())
  let t249 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((x : Real) - (y : Real)) == abs(y - x)"))]))
  let t248 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.fulp())]))
  let t247 = @simp.once_rewrite_tac(@list.List([@equal.gsym(ieee_format_to_fformat())]))
  let t246 = @simp.asm_rewrite_tac(@list.List([]))
  let t268 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ieee.ieee_exp()])), t246), t247), t248), t249), t250), t251), t267])
  let t245 = @simp.rewrite_tac(@list.List([@ieee.ieee_round()]))
  let t244 = @tactics.disch_then(fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s242 = ((x240 : @kernel.Thm) => @tactics.label_tac("absxthresh", x240))(x241)
    fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s242(x243)
    }
  })
  let t269 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t244), t245), @class.cond_cases_tac), t268)
  ieee_round_zero_abs_err_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ x : Real, abs(x) <= ieee_threshold(fmt) → abs(x - ieee_round(fmt, To_zero, x)) <= ipow(real_of_num(ieee_r(fmt)), ieee_exp(fmt, x) - int_of_num(ieee_p(fmt)) + int_of_num(1))"), t269))
}

///|
let ieee_round_zero_abs_err_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_ROUND_ZERO_ABS_ERR")

///|
/// `IEEE_ROUND_ZERO_ABS_ERR`
pub fn ieee_round_zero_abs_err() -> @kernel.Thm {
  ieee_round_zero_abs_err_c.get()
}

///|
/// IEEE_ROUND_NEAR_REL_ERR
fn step_31() -> Unit raise {
  let t279 = @simp.rewrite_tac(@list.List([@fixed_thms.fformat_radix_ipow_lt_0()]))
  let t280 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.finf()])), t279), @int.asm_arith_tac])
  let t278 = @tactics.exists_tac(@term_syntax.parse_term("finf(ieee_to_fformat((fmt : Ieee_format)))"))
  let t277 = @tactics.match_mp_tac(@realarith.real_lt_trans())
  let t276 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < abs((x : Real)) → !(x == real_of_num(0))")))
  let t275 = @tactics.match_mp_tac(@float_thms.float_rd_near_rel_error())
  let t274 = @simp.rewrite_tac(@list.List([@ieee.ieee_eps()]))
  let t273 = @simp.asm_rewrite_tac(@list.List([]))
  let t272 = @simp.rewrite_tac(@list.List([@ieee.ieee_round()]))
  let t271 = @tactics.disch_then((x270 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absxlow", "absxhi"]), x270))
  let t281 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t271), t272), t273), t274), t275), t276), t277), t278), @tactics.conj_tac), t280)
  ieee_round_near_rel_err_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ x : Real, !(abs(x) <= finf(ieee_to_fformat(fmt))) && abs(x) <= ieee_threshold(fmt) → rerror(x, ieee_round(fmt, To_near, x)) <= ieee_eps(fmt)"), t281))
}

///|
let ieee_round_near_rel_err_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_ROUND_NEAR_REL_ERR")

///|
/// `IEEE_ROUND_NEAR_REL_ERR`
pub fn ieee_round_near_rel_err_v1() -> @kernel.Thm {
  ieee_round_near_rel_err_v1_c.get()
}

///|
/// IEEE_ROUND_NEAR_REL_ERR
fn step_32() -> Unit raise {
  let t287 = @simp.asm_rewrite_tac(@list.List([]))
  let t286 = @tactics.match_mp_tac(@fixed_thms.fixed_rd_nearest_rel_error())
  let t285 = @simp.asm_rewrite_tac(@list.List([]))
  let t284 = @simp.rewrite_tac(@list.List([@ieee.ieee_round()]))
  let t283 = @tactics.disch_then((x282 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["absxlow", "absxhi"]), x282))
  let t288 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t283), t284), t285), t286), t287)
  ieee_round_near_rel_err_c.set(@tactics.prove(@term_syntax.parse_term("∀ fmt : Ieee_format, ∀ x : Real, abs(x) <= finf(ieee_to_fformat(fmt)) && !(x == real_of_num(0)) → rerror(x, ieee_round(fmt, To_near, x)) <= real_of_num(1)"), t288))
}

///|
let ieee_round_near_rel_err_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IEEE_ROUND_NEAR_REL_ERR")

///|
/// `IEEE_ROUND_NEAR_REL_ERR`
pub fn ieee_round_near_rel_err() -> @kernel.Thm {
  ieee_round_near_rel_err_c.get()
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
}
