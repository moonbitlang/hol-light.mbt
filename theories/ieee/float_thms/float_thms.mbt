// Translated from upstream IEEE/float_thms.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("IEEE/float_thms")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// FLFORMAT_SPLIT
fn step_1() -> Unit raise {
  thm_store.set("FLFORMAT_SPLIT", @class.taut(@term_syntax.parse_term("∀ fmt : Flformat, dest_flformat(fmt) == (FST(dest_flformat(fmt)), SND(dest_flformat(fmt)))")))
}

///|
/// FLFORMAT_VALID_IMP_RADIX_LT_1
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@float.thm("is_valid_flformat")]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), @int.arith_tac)
  thm_store.set("FLFORMAT_VALID_IMP_RADIX_LT_1", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, is_valid_flformat((r, p)) → 1 < FST((r, p))"), t2))
}

///|
/// FLFORMAT_VALID_IMP_RADIX_EVEN
fn step_3() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([]))
  let t3 = @simp.rewrite_tac(@list.List([@float.thm("is_valid_flformat")]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3), t4)
  thm_store.set("FLFORMAT_VALID_IMP_RADIX_EVEN", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, is_valid_flformat((r, p)) → EVEN(FST((r, p)))"), t5))
}

///|
/// FLFORMAT_VALID_IMP_PREC_LT_1
fn step_4() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  let t6 = @simp.rewrite_tac(@list.List([@float.thm("is_valid_flformat")]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6), t7)
  thm_store.set("FLFORMAT_VALID_IMP_PREC_LT_1", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Num, is_valid_flformat((r, p)) → 1 < SND((r, p))"), t8))
}

///|
/// FLFORMAT_VALID
fn step_5() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([@float.thm("flformat_typbij")]))
  thm_store.set("FLFORMAT_VALID", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, is_valid_flformat(dest_flformat(fmt))"), t9))
}

///|
/// FLFORMAT_RADIX_LT_1
fn step_6() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_VALID")]))
  let t11 = @tactics.match_mp_tac(thm_store.get("FLFORMAT_VALID_IMP_RADIX_LT_1"))
  let t10 = @simp.once_rewrite_tac(@list.List([thm_store.get("FLFORMAT_SPLIT")]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@float.thm("flr")]))), t10), t11), t12)
  thm_store.set("FLFORMAT_RADIX_LT_1", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, 1 < flr(fmt)"), t13))
}

///|
/// FLFORMAT_RADIX_LT_0
fn step_7() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 0 < x")))), t14)
  thm_store.set("FLFORMAT_RADIX_LT_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, 0 < flr(fmt)"), t15))
}

///|
/// FLFORMAT_RADIX_NE_0
fn step_8() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_0")]))
  let t16 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → !(x == 0)")))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))), t16), t17)
  thm_store.set("FLFORMAT_RADIX_NE_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, !(real_of_num(flr(fmt)) == real_of_num(0))"), t18))
}

///|
/// FLFORMAT_RADIX_EVEN
fn step_9() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_VALID")]))
  let t20 = @tactics.match_mp_tac(thm_store.get("FLFORMAT_VALID_IMP_RADIX_EVEN"))
  let t19 = @simp.once_rewrite_tac(@list.List([thm_store.get("FLFORMAT_SPLIT")]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@float.thm("flr")]))), t19), t20), t21)
  thm_store.set("FLFORMAT_RADIX_EVEN", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, EVEN(flr(fmt))"), t22))
}

///|
/// FLFORMAT_RADIX_LE_2
fn step_10() -> Unit raise {
  let t33 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_EVEN")]))
  let t32 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))(thm_store.get("FLFORMAT_RADIX_NE_0"))]))
  let t28 = @int.arith_rule(@term_syntax.parse_term("ODD(1)"))
  let t29 = @tactics.assume_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@arith.thm("NOT_EVEN"))]))(t28))
  let t30 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("evenx", fn(x26 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let evenx = x26
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(x : Num) == 1"))]))(evenx))
  }), t29), @int.asm_arith_tac), @int.asm_arith_tac])
  let t25 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 1"))
  let t24 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 0"))
  let t31 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then((x23 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "evenx"]), x23))), t24), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t25), t30), @tactics.all_tac])
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, !(x == 0) && EVEN(x) → 2 <= x"), @tactics.match_mp_tac)), t31), t32), t33)
  thm_store.set("FLFORMAT_RADIX_LE_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, 2 <= flr(fmt)"), t34))
}

///|
/// FLFORMAT_PREC_LT_1
fn step_11() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_VALID")]))
  let t36 = @tactics.match_mp_tac(thm_store.get("FLFORMAT_VALID_IMP_PREC_LT_1"))
  let t35 = @simp.once_rewrite_tac(@list.List([thm_store.get("FLFORMAT_SPLIT")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@float.thm("flp")]))), t35), t36), t37)
  thm_store.set("FLFORMAT_PREC_LT_1", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, 1 < flp(fmt)"), t38))
}

///|
/// FLFORMAT_PREC_LT_0
fn step_12() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_1")]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 0 < x")))), t39)
  thm_store.set("FLFORMAT_PREC_LT_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, 0 < flp(fmt)"), t40))
}

///|
/// FLFORMAT_PREC_MINUS_1
fn step_13() -> Unit raise {
  let t43 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_0")]))
  let t42 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == (0 < n)"))]))
  let t41 = @simp.rewrite_tac(@list.List([@int.thm("INT_OF_NUM_LE")]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(int_of_num(0) <= (x : Int) - int_of_num(1)) == (int_of_num(1) <= x)"))])), t41), t42), t43)
  thm_store.set("FLFORMAT_PREC_MINUS_1", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, int_of_num(0) <= int_of_num(flp(fmt)) - int_of_num(1)"), t44))
}

///|
/// FLFORMAT_PREC_IPOW_EQ_EXP
fn step_14() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_0")]))
  let t45 = @tactics.match_mp_tac(@common.thm("IPOW_EQ_EXP_P"))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t45), t46)
  thm_store.set("FLFORMAT_PREC_IPOW_EQ_EXP", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ipow(real_of_num(flr(fmt)), int_of_num(flp(fmt)) - int_of_num(1)) == real_of_num(EXP(flr(fmt), flp(fmt) - 1))"), t47))
}

///|
/// FLFORMAT_PREC_EXP_EQ_IPOW
fn step_15() -> Unit raise {
  let t54 = @simp.rewrite_tac(@list.List([@int.thm("NUM_OF_INT_OF_NUM")]))
  let t53 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")])), @int.arith_tac), @tactics.all_tac])
  let t52 = @tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= int_of_num((n : Num))"), fn(x50 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x50
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t49 = @simp.rewrite_tac(@list.List([@common.thm("ipow")]))
  let t48 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_OF_NUM_POW"))]))
  let t55 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t48), t49), t52), t53), t54)
  thm_store.set("FLFORMAT_PREC_EXP_EQ_IPOW", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ n : Num, real_of_num(EXP(flr(fmt), n)) == ipow(real_of_num(flr(fmt)), int_of_num(n))"), t55))
}

///|
/// FLFORMAT_RADIX_IPOW_LE_0
fn step_16() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_0")]))
  let t58 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t57 = @tactics.match_mp_tac(@common.thm("IPOW_LT_0"))
  let t56 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t56), t57), t58), t59)
  thm_store.set("FLFORMAT_RADIX_IPOW_LE_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ e : Int, real_of_num(0) <= ipow(real_of_num(flr(fmt)), e)"), t60))
}

///|
/// FLFORMAT_RADIX_IPOW_LT_0
fn step_17() -> Unit raise {
  let t63 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_0")]))
  let t62 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t61 = @tactics.match_mp_tac(@common.thm("IPOW_LT_0"))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t61), t62), t63)
  thm_store.set("FLFORMAT_RADIX_IPOW_LT_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ e : Int, real_of_num(0) < ipow(real_of_num(flr(fmt)), e)"), t64))
}

///|
/// FLFORMAT_RADIX_IPOW_NEQ_0
fn step_18() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_0")]))
  let t67 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t66 = @tactics.match_mp_tac(@common.thm("IPOW_LT_0"))
  let t65 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))")))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t65), t66), t67), t68)
  thm_store.set("FLFORMAT_RADIX_IPOW_NEQ_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ e : Int, !(ipow(real_of_num(flr(fmt)), e) == real_of_num(0))"), t69))
}

///|
/// FLFORMAT_RADIX_IPOW_ADD_EXP
fn step_19() -> Unit raise {
  let t71 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t70 = @tactics.match_mp_tac(@common.thm("IPOW_ADD_EXP"))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t70), t71)
  thm_store.set("FLFORMAT_RADIX_IPOW_ADD_EXP", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ u : Int, ∀ v : Int, ipow(real_of_num(flr(fmt)), u) * ipow(real_of_num(flr(fmt)), v) == ipow(real_of_num(flr(fmt)), u + v)"), t72))
}

///|
/// FLFORMAT_TO_FFORMAT
fn step_20() -> Unit raise {
  let t87 = @tactics.use_then("valid", fn(x85 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let valid = x85
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed.thm("fformat_typbij")]))(valid)]))
  })
  let t83 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_0")]))
  let t82 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_EVEN")]))
  let t81 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t84 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("is_valid_fformat")])), t81), t82), t83), @tactics.all_tac])
  let t80 = @tactics.subgoal_then(@term_syntax.parse_term("is_valid_fformat((flr((fmt : Flformat)), flp(fmt), (e : Int)))"), (x77 : @kernel.Thm) => @tactics.label_tac("valid", x77))
  let t75 = @simp.rewrite_tac(@list.List([@fixed.thm("fr"), @fixed.thm("fp"), @fixed.thm("fe")]))
  let t74 = @simp.rewrite_tac(@list.List([@float.thm("to_fformat")]))
  let t73 = @tactics.exists_tac(@term_syntax.parse_term("mk_fformat((flr((fmt : Flformat)), flp(fmt), (e : Int)))"))
  let t88 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t73), t74), t75), t80), t84), t87)
  thm_store.set("FLFORMAT_TO_FFORMAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ e : Int, ∃ fmt' : Fformat, to_fformat(fmt, e) == fmt' && fr(fmt') == flr(fmt) && fp(fmt') == flp(fmt) && fe(fmt') == e"), t88))
}

///|
/// FLFORMAT_TO_FFORMAT_2
fn step_21() -> Unit raise {
  let t98 = @simp.asm_rewrite_tac(@list.List([]))
  let t97 = @simp.rewrite_tac(@list.List([@fixed.thm("fr"), @fixed.thm("fp"), @fixed.thm("fe")]))
  let t95 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_0")]))
  let t94 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_EVEN")]))
  let t93 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t96 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("is_valid_fformat")])), t93), t94), t95), @tactics.all_tac])
  let t92 = @tactics.subgoal_then(@term_syntax.parse_term("is_valid_fformat((flr((fmt : Flformat)), flp(fmt), (e : Int)))"), fn(x90 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x90
    @tactics.assume_tac(@simp.rewrite_rule(@list.List([@fixed.thm("fformat_typbij")]))(thm))
  })
  let t89 = @simp.rewrite_tac(@list.List([@float.thm("to_fformat")]))
  let t99 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t89), t92), t96), t97), t98)
  thm_store.set("FLFORMAT_TO_FFORMAT_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ e : Int, fr(to_fformat(fmt, e)) == flr(fmt) && fp(to_fformat(fmt, e)) == flp(fmt) && fe(to_fformat(fmt, e)) == e"), t99))
}

///|
/// FLOAT_IPOW_LE_REAL
fn step_22() -> Unit raise {
  let t100 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_LE_2"))
  let t101 = @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@drule.match_mp(@common.thm("IPOW_LE_REAL"))(t100)])))
  thm_store.set("FLOAT_IPOW_LE_REAL", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ z : Real, ∃ e : Int, z <= ipow(real_of_num(flr(fmt)), e)"), t101))
}

///|
/// FLOAT_IPOW_LE_REAL_2
fn step_23() -> Unit raise {
  let t105 = @tactics.disch_then(fn(x102 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x102
    let t104 = @bool.conj(thm, @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_LE_2")))
    @simp.rewrite_tac(@list.List([@drule.match_mp(@common.thm("IPOW_LE_REAL_2"))(t104)]))
  })
  let t106 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t105)
  thm_store.set("FLOAT_IPOW_LE_REAL_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ z : Real, real_of_num(0) < z → (∃ e : Int, ipow(real_of_num(flr(fmt)), e) <= z)"), t106))
}

///|
/// `dump_float_defn`
pub fn dump_float_defn(x107 : @kernel.Thm) -> @tactics.Tactic raise {
  let isfloat = x107
  let t117 = @tactics.use_then("isfracexp", fn(x115 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isfracexp = x115
    @common.label_conjuncts_tac(@list.List(["fgt0", "fltrp", "absxeq"]), @simp.rewrite_rule(@list.List([@float.thm("is_frac_and_exp")]))(isfracexp))
  })
  let t113 = @simp.rewrite_rule(@list.List([@float.thm("is_float")]))(isfloat)
  let t114 = @tactics.choose_then(@tactics.choose_then((x110 : @kernel.Thm) => @tactics.label_tac("isfracexp", x110)))(t113)
  @tactics.then_tac(@tactics.then_tac(@tactics.label_tac("isfloat", isfloat), t114), t117)
}

///|
/// FLOAT_NEG
fn step_24() -> Unit raise {
  let t120 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t119 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t118 = @simp.rewrite_tac(@list.List([@float.thm("is_float")]))
  let t121 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t118), t119), t120)
  thm_store.set("FLOAT_NEG", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) == is_float(fmt, -x)"), t121))
}

///|
/// FLOAT_NOT_ZERO
fn step_25() -> Unit raise {
  let t129 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t130 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))"))), t129)
  let t131 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")])), @int.asm_arith_tac), t130])
  let t128 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t127 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t126 = @simp.asm_rewrite_tac(@list.List([]))
  let t125 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((f : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t124 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) == y && !(y == real_of_num(0)) → !(x == real_of_num(0))")))
  let t123 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_ZERO"))]))
  let t122 = @tactics.disch_then(dump_float_defn)
  let t132 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t122), t123), t124), t125), t126), t127), t128), @tactics.conj_tac), t131)
  thm_store.set("FLOAT_NOT_ZERO", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) → !(x == real_of_num(0))"), t132))
}

///|
/// is_greatest_e
fn step_26() -> Unit raise {
  thm_store.set("is_greatest_e", @define.define_(@term_syntax.parse_term("(is_greatest_e : (Flformat, Real, Int) -> Bool)((fmt : Flformat), (x : Real), (e : Int)) == (ipow(real_of_num(flr(fmt)), e) <= abs(x) && (∀ e' : Int, ipow(real_of_num(flr(fmt)), e') <= abs(x) → e' <= e))")))
}

///|
/// FLOAT_GREATEST_E_EXISTS
fn step_27() -> Unit raise {
  let t180 = @tactics.use_then("biggest", fn(x178 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let biggest = x178
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(biggest)]))
  })
  let t181 = @list.List([@tactics.use_then("inset", fn(x176 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let inset = x176
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(inset)]))
  }), t180])
  let t175 = @tactics.use_then("issupint", fn(x173 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let issupint = x173
    @common.label_conjuncts_tac(@list.List(["inset", "biggest"]), @simp.rewrite_rule(@list.List([@common.thm("is_sup_int")]))(issupint))
  })
  let t172 = @simp.asm_rewrite_tac(@list.List([]))
  let t171 = @simp.rewrite_tac(@list.List([@float.thm("greatest_e"), thm_store.get("is_greatest_e")]))
  let t170 = @tactics.exists_tac(@term_syntax.parse_term("(e' : Int)"))
  let t169 = @tactics.use_then("neqempty", fn(x162 : @kernel.Thm) -> (@tactics.Tactic) {
    let neqempty = x162
    @tactics.use_then("bound", fn(x164 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let bound = x164
      let t167 = @bool.conj(neqempty, bound)
      let t168 = @drule.match_mp(@common.thm("SUP_INT_BOUNDED"))(t167)
      @tactics.choose_then((x166 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["supint", "issupint"]), x166))(t168)
    })
  })
  let t160 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LE_2")]))
  let t159 = @tactics.exists_tac(@term_syntax.parse_term("flr((fmt : Flformat))"))
  let t158 = @tactics.match_mp_tac(@common.thm("IPOW_MONOTONE"))
  let t157 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t156 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int)"))
  let t155 = @term_syntax.parse_term("abs((x : Real))")
  let t161 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.choose_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t155]), thm_store.get("FLOAT_IPOW_LE_REAL"))), t156), @tactics.gen_tac), t157), @tactics.disch_tac), t158), t159), t160), @int.asm_arith_tac), @tactics.all_tac])
  let t153 = @tactics.choose_then((x150 : @kernel.Thm) => @tactics.label_tac("bound", x150))
  let t154 = @tactics.subgoal_then(@term_syntax.parse_term("∃ b : Int, ∀ e : Int, IN(e, {(e : Int) | ipow(real_of_num(flr((fmt : Flformat))), e) <= abs((x : Real))}) → e <= b"), t153)
  let t147 = @tactics.use_then("xneq0", fn(x144 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x144
    let t146 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → real_of_num(0) < abs(x)")))(xneq0)
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("FLOAT_IPOW_LE_REAL_2"))(t146)]))
  })
  let t143 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t148 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))])), t143), t147), @tactics.all_tac])
  let t142 = @tactics.subgoal_then(@term_syntax.parse_term("!({(e : Int) | ipow(real_of_num(flr((fmt : Flformat))), e) <= abs((x : Real))} == {})"), (x139 : @kernel.Thm) => @tactics.label_tac("neqempty", x139))
  let t137 = @tactics.disch_then((x134 : @kernel.Thm) => @tactics.label_tac("xneq0", x134))
  let t182 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t137), t142), t148), t154), t161), t169), t170), t171), t172), t175), @tactics.conj_tac), t181)
  thm_store.set("FLOAT_GREATEST_E_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ e : Int, greatest_e(fmt, x) == e && is_greatest_e(fmt, x, e))"), t182))
}

///|
/// `dump_ge_info`
pub fn dump_ge_info(x183 : @kernel.Thm, x184 : String) -> @tactics.Tactic raise {
  let xneq0 = x183
  let lbl = x184
  let concat : (String) -> String raise = fn(x186 : String) -> String {
    let s = x186
    (@list.List([lbl, s])).to_array().join("")
  }
  let t195 = @tactics.use_then(concat("gebig"), fn(x191 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let gebig = x191
    let t194 = @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_e")]))(gebig)
    let t193 = concat("gebig2")
    @common.label_conjuncts_tac(@list.List([concat("gebig1"), t193]), t194)
  })
  let t190 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_GREATEST_E_EXISTS")))(xneq0)
  let t187 = concat("gebig")
  let t188 = @list.List([concat("geeq"), t187])
  @tactics.then_tac(@tactics.choose_then((x189 : @kernel.Thm) => @common.label_conjuncts_tac(t188, x189))(t190), t195)
}

///|
/// `dump_fl_ge_info`
pub fn dump_fl_ge_info(x196 : @kernel.Thm, x197 : String) -> @tactics.Tactic raise {
  let isfloat = x196
  let lbl = x197
  dump_ge_info(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO")))(isfloat), lbl)
}

///|
/// FLOAT_GREATEST_E_UNIQUE
fn step_28() -> Unit raise {
  let t221 = @simp.asm_rewrite_tac(@list.List([]))
  let t222 = @list.List([@tactics.then_tac(@tactics.use_then("e1big", fn(x219 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let e1big = x219
    @tactics.match_mp_tac(e1big)
  }), t221), @tactics.all_tac])
  let t218 = @tactics.subgoal_then(@term_syntax.parse_term("(e2 : Int) <= (e1 : Int)"), (x215 : @kernel.Thm) => @tactics.assume_tac(x215))
  let t213 = @simp.asm_rewrite_tac(@list.List([]))
  let t214 = @list.List([@tactics.then_tac(@tactics.use_then("e2big", fn(x211 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let e2big = x211
    @tactics.match_mp_tac(e2big)
  }), t213), @tactics.all_tac])
  let t210 = @tactics.subgoal_then(@term_syntax.parse_term("(e1 : Int) <= (e2 : Int)"), (x207 : @kernel.Thm) => @tactics.assume_tac(x207))
  let t206 = @tactics.use_then("e2ge", fn(x204 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let e2ge = x204
    @common.label_conjuncts_tac(@list.List(["e2leqx", "e2big"]), @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_e")]))(e2ge))
  })
  let t203 = @tactics.use_then("e1ge", fn(x201 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let e1ge = x201
    @common.label_conjuncts_tac(@list.List(["e1leqx", "e1big"]), @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_e")]))(e1ge))
  })
  let t200 = @tactics.disch_then((x199 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["e1ge", "e2ge"]), x199))
  let t223 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t200), t203), t206), t210), t214), t218), t222), @int.asm_arith_tac)
  thm_store.set("FLOAT_GREATEST_E_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ e1 : Int, ∀ e2 : Int, is_greatest_e(fmt, x, e1) && is_greatest_e(fmt, x, e2) → e1 == e2"), t223))
}

///|
/// FLOAT_GREATEST_E_NEG
fn step_29() -> Unit raise {
  let t247 = @simp.asm_rewrite_tac(@list.List([]))
  let t246 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t245 = @simp.asm_rewrite_tac(@list.List([]))
  let t244 = @tactics.use_then("xneq0", fn(x242 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x242
    dump_ge_info(xneq0, "x")
  })
  let t241 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_e")]))
  let t240 = @simp.asm_rewrite_tac(@list.List([]))
  let t239 = @tactics.use_then("negxneq0", fn(x237 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let negxneq0 = x237
    dump_ge_info(negxneq0, "negx")
  })
  let t236 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(x : Real) == real_of_num(0))"), (x233 : @kernel.Thm) => @tactics.label_tac("negxneq0", x233))
  let t231 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real)"))
  let t230 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t229 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_E_UNIQUE"))
  let t228 = @tactics.disch_then((x225 : @kernel.Thm) => @tactics.label_tac("xneq0", x225))
  let t248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t228), t229), t230), t231), t236), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t239), t240), t241), t244), t245), t246), t247)
  thm_store.set("FLOAT_GREATEST_E_NEG", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → greatest_e(fmt, -x) == greatest_e(fmt, x)"), t248))
}

///|
/// is_greatest_m
fn step_30() -> Unit raise {
  thm_store.set("is_greatest_m", @define.define_(@term_syntax.parse_term("(is_greatest_m : (Flformat, Real, Num) -> Bool)((fmt : Flformat), (x : Real), (m : Num)) == (real_of_num(m) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) <= abs(x) && (∀ m' : Num, real_of_num(m') * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) <= abs(x) → m' <= m))")))
}

///|
/// FLOAT_GREATEST_M_EXISTS
fn step_31() -> Unit raise {
  let t356 = @tactics.use_then("bound", fn(x352 : @kernel.Thm) -> (@tactics.Tactic) {
    let bound_1 = x352
    @tactics.use_then("inset", fn(x354 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let inset_1 = x354
      @simp.rewrite_tac(@list.List([@drule.match_mp(bound_1)(inset_1)]))
    })
  })
  let t357 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("oneins", fn(x348 : @kernel.Thm) -> (@tactics.Tactic) {
    let oneins = x348
    @tactics.use_then("biggest", fn(x350 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let biggest_1 = x350
      @simp.rewrite_tac(@list.List([@drule.match_mp(biggest_1)(oneins)]))
    })
  }), t356]))
  let t347 = @tactics.use_then("biggest", fn(x345 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let biggest = x345
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(biggest)]))
  })
  let t358 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("inset", fn(x343 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let inset = x343
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(inset)]))
  }), t347])), t357])
  let t342 = @tactics.use_then("issupnum", fn(x340 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let issupnum = x340
    @common.label_conjuncts_tac(@list.List(["inset", "biggest"]), @simp.rewrite_rule(@list.List([@common.thm("is_sup_num")]))(issupnum))
  })
  let t339 = @simp.asm_rewrite_tac(@list.List([]))
  let t338 = @simp.rewrite_tac(@list.List([@float.thm("greatest_m"), thm_store.get("is_greatest_m")]))
  let t337 = @tactics.exists_tac(@term_syntax.parse_term("(n' : Num)"))
  let t336 = @tactics.use_then("neqempty", fn(x329 : @kernel.Thm) -> (@tactics.Tactic) {
    let neqempty = x329
    @tactics.use_then("bound2", fn(x331 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let bound2 = x331
      let t334 = @bool.conj(neqempty, bound2)
      let t335 = @drule.match_mp(@common.thm("SUP_NUM_BOUNDED"))(t334)
      @tactics.choose_then((x333 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["supnum", "issupnum"]), x333))(t335)
    })
  })
  let t328 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x324 : @kernel.Thm) -> (@tactics.Tactic) {
    let thm = x324
    @tactics.use_then("bound", fn(x326 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let bound = x326
      @tactics.assume_tac(@drule.match_mp(bound)(thm))
    })
  })), @int.asm_arith_tac), @tactics.all_tac])
  let t323 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, IN(m, {(m : Num) | real_of_num(m) * ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) <= abs(x)}) → m <= flr(fmt)"), (x320 : @kernel.Thm) => @tactics.label_tac("bound2", x320))
  let t316 = @tactics.use_then("eplus1", fn(x312 : @kernel.Thm) -> (@tactics.Tactic) {
    let eplus1 = x312
    @tactics.use_then("isge", fn(x314 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let isge_1 = x314
      @tactics.label_tac("eplus1leqe", @drule.match_mp(@bool.conjunct2(@simp.rewrite_rule(@list.List([thm_store.get("is_greatest_e")]))(isge_1)))(eplus1))
    })
  })
  let t310 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t309 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t308 = @simp.asm_rewrite_tac(@list.List([]))
  let t307 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t306 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ z : Real, real_of_num(0) <= z && (a : Real) + z <= (b : Real) → a <= b")))
  let t303 = @kernel.assume_rule(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)) + (k : Num)) * ipow(real_of_num(flr(fmt)), (e : Int)) <= abs((x : Real))"))
  let t304 = @simp.rewrite_rule(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))(t303)
  let t305 = @tactics.assume_tac(@simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) + (b : Real)) * (c : Real) == a * c + b * c"))]))(t304))
  let t302 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t301 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t300 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t311 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@common.thm("IPOW_ADD_EXP"))(t300))])), t301), t302), t305), t306), t307), t308), t309), t310), @int.arith_tac), @tactics.all_tac])
  let t299 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e : Int) + int_of_num(1)) <= abs((x : Real))"), (x296 : @kernel.Thm) => @tactics.label_tac("eplus1", x296))
  let t294 = @simp.asm_rewrite_tac(@list.List([]))
  let t293 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num) - flr((fmt : Flformat))")), @int.asm_arith_tac), @tactics.all_tac])
  let t317 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (m : Num) == flr((fmt : Flformat)) + k"), @tactics.choose_tac), t293), t294), @tactics.disch_tac), t299), t311), t316), @int.asm_arith_tac)])
  let t292 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) < flr((fmt : Flformat))"))
  let t291 = @simp.asm_rewrite_tac(@list.List([]))
  let t290 = @tactics.use_then("xneq0", fn(x285 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x285
    let t288 = @drule.match_mp(thm_store.get("FLOAT_GREATEST_E_EXISTS"))(xneq0_1)
    let t289 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), t288)
    @tactics.choose_then((x287 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["geeq", "isge"]), x287))(t289)
  })
  let t318 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))), t290), t291), t292), t317), @tactics.all_tac])
  let t284 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, IN(m, {(m : Num) | real_of_num(m) * ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) <= abs(x)}) → m < flr(fmt)"), (x281 : @kernel.Thm) => @tactics.label_tac("bound", x281))
  let t278 = @simp.asm_rewrite_tac(@list.List([]))
  let t277 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t279 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))])), t277), t278), @tactics.all_tac])
  let t276 = @tactics.subgoal_then(@term_syntax.parse_term("!({(m : Num) | real_of_num(m) * ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) <= abs(x)} == {})"), (x273 : @kernel.Thm) => @tactics.label_tac("neqempty", x273))
  let t270 = @tactics.use_then("isge", fn(x267 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isge = x267
    let t269 = @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_e")]))(isge)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t269)]))
  })
  let t266 = @simp.asm_rewrite_tac(@list.List([]))
  let t265 = @tactics.use_then("xneq0", fn(x260 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x260
    let t263 = @drule.match_mp(thm_store.get("FLOAT_GREATEST_E_EXISTS"))(xneq0)
    let t264 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), t263)
    @tactics.choose_then((x262 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["geeq", "isge"]), x262))(t264)
  })
  let t259 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(1) * (x : Real) == x"))]))
  let t271 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t259), t265), t266), t270), @tactics.all_tac])
  let t258 = @tactics.subgoal_then(@term_syntax.parse_term("IN(1, {(m : Num) | real_of_num(m) * ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) <= abs(x)})"), (x255 : @kernel.Thm) => @tactics.label_tac("oneins", x255))
  let t253 = @tactics.disch_then((x250 : @kernel.Thm) => @tactics.label_tac("xneq0", x250))
  let t359 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t253), t258), t271), t276), t279), t284), t318), t323), t328), t336), t337), t338), t339), t342), @tactics.conj_tac), t358)
  thm_store.set("FLOAT_GREATEST_M_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ m : Num, greatest_m(fmt, x) == m && is_greatest_m(fmt, x, m) && 1 <= m && m < flr(fmt))"), t359))
}

///|
/// `dump_gm_info`
pub fn dump_gm_info(x360 : @kernel.Thm, x361 : String) -> @tactics.Tactic raise {
  let xneq0 = x360
  let lbl = x361
  let concat : (String) -> String raise = fn(x363 : String) -> String {
    let s = x363
    (@list.List([lbl, s])).to_array().join("")
  }
  let t374 = @tactics.use_then(concat("gmbig"), fn(x370 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let gmbig = x370
    let t373 = @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_m")]))(gmbig)
    let t372 = concat("gmbig2")
    @common.label_conjuncts_tac(@list.List([concat("gmbig1"), t372]), t373)
  })
  let t369 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_GREATEST_M_EXISTS")))(xneq0)
  let t364 = concat("gmltr")
  let t365 = concat("gmgeq1")
  let t366 = concat("gmbig")
  let t367 = @list.List([concat("gmeq"), t366, t365, t364])
  @tactics.then_tac(@tactics.choose_then((x368 : @kernel.Thm) => @common.label_conjuncts_tac(t367, x368))(t369), t374)
}

///|
/// `dump_fl_gm_info`
pub fn dump_fl_gm_info(x375 : @kernel.Thm, x376 : String) -> @tactics.Tactic raise {
  let isfloat = x375
  let lbl = x376
  dump_gm_info(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO")))(isfloat), lbl)
}

///|
/// FLOAT_GREATEST_M_UNIQUE
fn step_32() -> Unit raise {
  let t400 = @simp.asm_rewrite_tac(@list.List([]))
  let t401 = @list.List([@tactics.then_tac(@tactics.use_then("m1big", fn(x398 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let m1big = x398
    @tactics.match_mp_tac(m1big)
  }), t400), @tactics.all_tac])
  let t397 = @tactics.subgoal_then(@term_syntax.parse_term("(m2 : Num) <= (m1 : Num)"), (x394 : @kernel.Thm) => @tactics.assume_tac(x394))
  let t392 = @simp.asm_rewrite_tac(@list.List([]))
  let t393 = @list.List([@tactics.then_tac(@tactics.use_then("m2big", fn(x390 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let m2big = x390
    @tactics.match_mp_tac(m2big)
  }), t392), @tactics.all_tac])
  let t389 = @tactics.subgoal_then(@term_syntax.parse_term("(m1 : Num) <= (m2 : Num)"), (x386 : @kernel.Thm) => @tactics.assume_tac(x386))
  let t385 = @tactics.use_then("m2ge", fn(x383 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let m2ge = x383
    @common.label_conjuncts_tac(@list.List(["m2leqx", "m2big"]), @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_m")]))(m2ge))
  })
  let t382 = @tactics.use_then("m1ge", fn(x380 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let m1ge = x380
    @common.label_conjuncts_tac(@list.List(["m1leqx", "m1big"]), @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_m")]))(m1ge))
  })
  let t379 = @tactics.disch_then((x378 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["m1ge", "m2ge"]), x378))
  let t402 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t379), t382), t385), t389), t393), t397), t401), @int.asm_arith_tac)
  thm_store.set("FLOAT_GREATEST_M_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ m1 : Num, ∀ m2 : Num, is_greatest_m(fmt, x, m1) && is_greatest_m(fmt, x, m2) → m1 == m2"), t402))
}

///|
/// FLOAT_GREATEST_M_NEG
fn step_33() -> Unit raise {
  let t429 = @simp.asm_rewrite_tac(@list.List([]))
  let t428 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t427 = @simp.asm_rewrite_tac(@list.List([]))
  let t426 = @tactics.use_then("xneq0", fn(x424 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x424
    dump_gm_info(xneq0_1, "x")
  })
  let t423 = @tactics.use_then("xneq0", fn(x421 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x421
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("FLOAT_GREATEST_E_NEG"))(xneq0)]))
  })
  let t420 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_m")]))
  let t419 = @simp.asm_rewrite_tac(@list.List([]))
  let t418 = @tactics.use_then("negxneq0", fn(x416 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let negxneq0 = x416
    dump_gm_info(negxneq0, "negx")
  })
  let t415 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(x : Real) == real_of_num(0))"), (x412 : @kernel.Thm) => @tactics.label_tac("negxneq0", x412))
  let t410 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real)"))
  let t409 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t408 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_M_UNIQUE"))
  let t407 = @tactics.disch_then((x404 : @kernel.Thm) => @tactics.label_tac("xneq0", x404))
  let t430 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t407), t408), t409), t410), t415), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t418), t419), t420), t423), t426), t427), t428), t429)
  thm_store.set("FLOAT_GREATEST_M_NEG", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → greatest_m(fmt, -x) == greatest_m(fmt, x)"), t430))
}

///|
/// `old_dump_ge_gm_info`
pub fn old_dump_ge_gm_info(x431 : @kernel.Thm) -> @tactics.Tactic raise {
  let xneq0 = x431
  let t455 = @tactics.remove_then("gmbig2", fn(x451 : @kernel.Thm) -> (@tactics.Tactic) {
    let gmbig2 = x451
    @tactics.use_then("geeq", fn(x453 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let geeq_1 = x453
      @tactics.label_tac("gmbig", @simp.rewrite_rule(@list.List([geeq_1]))(gmbig2))
    })
  })
  let t450 = @tactics.remove_then("gmleqx2", fn(x446 : @kernel.Thm) -> (@tactics.Tactic) {
    let gmleqx2 = x446
    @tactics.use_then("geeq", fn(x448 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let geeq = x448
      @tactics.label_tac("gmleqx", @simp.rewrite_rule(@list.List([geeq]))(gmleqx2))
    })
  })
  let t445 = @tactics.remove_then("isgm", fn(x443 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isgm = x443
    @common.label_conjuncts_tac(@list.List(["gmleqx2", "gmbig2"]), @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_m")]))(isgm))
  })
  let t440 = @drule.match_mp(thm_store.get("FLOAT_GREATEST_M_EXISTS"))(xneq0)
  let t441 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), t440)
  let t442 = @tactics.choose_then((x439 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["gmeq", "isgm", "gmgeq1", "gmltr"]), x439))(t441)
  let t438 = @tactics.remove_then("isge", fn(x436 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isge = x436
    @common.label_conjuncts_tac(@list.List(["geleqx", "gebig"]), @simp.rewrite_rule(@list.List([thm_store.get("is_greatest_e")]))(isge))
  })
  let t434 = @drule.match_mp(thm_store.get("FLOAT_GREATEST_E_EXISTS"))(xneq0)
  let t435 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), t434)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.choose_then((x433 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["geeq", "isge"]), x433))(t435), t438), t442), t445), t450), t455)
}

///|
/// `dump_flformat_conv`
pub fn dump_flformat_conv(x456 : @kernel.Term) -> @tactics.Tactic raise {
  let expterm = x456
  let t459 = @bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), expterm]), thm_store.get("FLFORMAT_TO_FFORMAT"))
  @tactics.choose_then((x458 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["fmteq", "fmteqr", "fmteqp", "fmteqe"]), x458))(t459)
}

///|
/// FLOAT_GREATEST_R_EXISTS
fn step_34() -> Unit raise {
  let t500 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t499 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) + b == (a + real_of_num(1)) * b"))]))
  let t498 = @tactics.use_then("gmbig", fn(x495 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let gmbig_1 = x495
    let t497 = @int.arith_rule(@term_syntax.parse_term("!((m : Num) + 1 <= m)"))
    @tactics.label_tac("mplus1", @drule.match_mp(@simp.once_rewrite_rule(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))(gmbig_1))(t497))
  })
  let t494 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) - (y : Real) < (z : Real)) == (x < y + z)"))]))
  let t493 = @simp.asm_rewrite_tac(@list.List([]))
  let t492 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t491 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) + real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) == -x - real_of_num(m) * ipow(real_of_num(flr(fmt)), e)"), fn(x489 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x489
    @simp.rewrite_tac(@list.List([thm_1]))
  })
  let t488 = @simp.rewrite_tac(@list.List([]))
  let t487 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) + real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t501 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t487), t488), t491), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t492), t493), t494), t498), t499), t500), @int.asm_arith_tac)
  let t486 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t485 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) + b == (a + real_of_num(1)) * b"))]))
  let t484 = @tactics.use_then("gmbig", fn(x481 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let gmbig = x481
    let t483 = @int.arith_rule(@term_syntax.parse_term("!((m : Num) + 1 <= m)"))
    @tactics.label_tac("mplus1", @drule.match_mp(@simp.once_rewrite_rule(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))(gmbig))(t483))
  })
  let t480 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) - (y : Real) < (z : Real)) == (x < y + z)"))]))
  let t479 = @simp.asm_rewrite_tac(@list.List([]))
  let t478 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t477 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) - real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) == x - real_of_num(m) * ipow(real_of_num(flr(fmt)), e)"), fn(x475 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x475
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t474 = @simp.rewrite_tac(@list.List([]))
  let t473 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) - real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t502 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t473), t474), t477), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t478), t479), t480), t484), t485), t486), @int.asm_arith_tac), t501])
  let t472 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t471 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t470 = @simp.asm_rewrite_tac(@list.List([]))
  let t469 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t468 = @simp.asm_rewrite_tac(@list.List([]))
  let t467 = @tactics.use_then("xneq0", fn(x465 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x465
    old_dump_ge_gm_info(xneq0)
  })
  let t464 = @tactics.disch_then((x461 : @kernel.Thm) => @tactics.label_tac("xneq0", x461))
  let t503 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t464), t467), t468), t469), t470), t471), t472), t502)
  thm_store.set("FLOAT_GREATEST_R_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ y : Real, greatest_r(fmt, x) == y && abs(y) < finf(to_fformat(fmt, greatest_e(fmt, x))))"), t503))
}

///|
/// FLOAT_GREATEST_R_NEG
fn step_35() -> Unit raise {
  let t513 = @tactics.use_then("xneq0", fn(x510 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x510
    let t512 = @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("FLOAT_GREATEST_M_NEG"))(xneq0)]))
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("FLOAT_GREATEST_E_NEG"))(xneq0)])), t512)
  })
  let t509 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t508 = @tactics.disch_then((x505 : @kernel.Thm) => @tactics.label_tac("xneq0", x505))
  let t514 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t508), t509), t513), @class.cond_cases_tac), @list.List([@int.asm_arith_tac, @int.asm_arith_tac]))
  thm_store.set("FLOAT_GREATEST_R_NEG", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → greatest_r(fmt, -x) == -greatest_r(fmt, x)"), t514))
}

///|
/// `dump_gr_info`
pub fn dump_gr_info(x515 : @kernel.Thm, x516 : String) -> @tactics.Tactic raise {
  let xneq0 = x515
  let lbl = x516
  let concat : (String) -> String raise = fn(x518 : String) -> String {
    let s = x518
    (@list.List([lbl, s])).to_array().join("")
  }
  let t522 = @drule.match_mp(thm_store.get("FLOAT_GREATEST_R_EXISTS"))(xneq0)
  let t523 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), t522)
  let t519 = concat("grleq")
  let t520 = @list.List([concat("greq"), t519])
  @tactics.choose_then((x521 : @kernel.Thm) => @common.label_conjuncts_tac(t520, x521))(t523)
}

///|
/// `dump_fl_gr_info`
pub fn dump_fl_gr_info(x524 : @kernel.Thm, x525 : String) -> @tactics.Tactic raise {
  let isfloat = x524
  let lbl = x525
  dump_gr_info(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO")))(isfloat), lbl)
}

///|
/// FLOAT_GREATEST_R_LE_0
fn step_36() -> Unit raise {
  let t545 = @simp.asm_rewrite_tac(@list.List([]))
  let t544 = @tactics.use_then("xneq0", fn(x542 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x542
    dump_gm_info(xneq0, "x")
  })
  let t541 = @tactics.use_then("xgeq0", fn(x532 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgeq0 = x532
    @simp.gen_rewrite_tac(fn(x540 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x534 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s535 = @equal.rand_conv(x534)
        fn(x536 : @kernel.Term) -> @kernel.Thm raise {
          s535(x536)
        }
      })((fn(x537 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s538 = @equal.once_depth_conv(x537)
        fn(x539 : @kernel.Term) -> @kernel.Thm raise {
          s538(x539)
        }
      })(x540))
    }, @list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(xgeq0)]))
  })
  let t531 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= (z : Real) - (w : Real)) == (w <= z)"))]))
  let t530 = @simp.asm_rewrite_tac(@list.List([]))
  let t529 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t528 = @tactics.disch_then((x527 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "xgeq0"]), x527))
  let t546 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t528), t529), t530), t531), t541), t544), t545)
  thm_store.set("FLOAT_GREATEST_R_LE_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) && real_of_num(0) <= x → real_of_num(0) <= greatest_r(fmt, x)"), t546))
}

///|
/// FLOAT_GREATEST_R_LE_0_2
fn step_37() -> Unit raise {
  let t565 = @simp.asm_rewrite_tac(@list.List([]))
  let t564 = @tactics.use_then("xneq0", fn(x562 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x562
    dump_gm_info(xneq0, "x")
  })
  let t561 = @tactics.use_then("xgeq0", fn(x552 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgeq0 = x552
    @simp.gen_rewrite_tac(fn(x560 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x554 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s555 = @equal.rand_conv(x554)
        fn(x556 : @kernel.Term) -> @kernel.Thm raise {
          s555(x556)
        }
      })((fn(x557 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s558 = @equal.once_depth_conv(x557)
        fn(x559 : @kernel.Term) -> @kernel.Thm raise {
          s558(x559)
        }
      })(x560))
    }, @list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → -x == abs(x)")))(xgeq0)]))
  })
  let t551 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((z : Real) + (w : Real) <= real_of_num(0)) == (w <= -z)"))]))
  let t550 = @simp.asm_rewrite_tac(@list.List([]))
  let t549 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t548 = @tactics.disch_then((x547 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "xgeq0"]), x547))
  let t566 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t548), t549), t550), t551), t561), t564), t565)
  thm_store.set("FLOAT_GREATEST_R_LE_0_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) && !(real_of_num(0) <= x) → greatest_r(fmt, x) <= real_of_num(0)"), t566))
}

///|
/// `old_dump_ge_gm_gr_info`
pub fn old_dump_ge_gm_gr_info(x567 : @kernel.Thm) -> @tactics.Tactic raise {
  let xneq0 = x567
  let t583 = @tactics.remove_then("grleq2", fn(x576 : @kernel.Thm) -> (@tactics.Tactic) {
    let grleq2 = x576
    @tactics.use_then("fmteq", fn(x578 : @kernel.Thm) -> (@tactics.Tactic) {
      let fmteq = x578
      @tactics.use_then("geeq", fn(x580 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let geeq_1 = x580
        let t582 = @simp.rewrite_rule(@list.List([geeq_1]))(grleq2)
        @tactics.label_tac("grleq", @simp.rewrite_rule(@list.List([fmteq]))(t582))
      })
    })
  })
  let t575 = @tactics.use_then("geeq", fn(x573 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let geeq = x573
    dump_flformat_conv(@kernel.rand(@kernel.concl(geeq)))
  })
  let t570 = @drule.match_mp(thm_store.get("FLOAT_GREATEST_R_EXISTS"))(xneq0)
  let t571 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), t570)
  let t572 = @tactics.choose_then((x569 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["greq", "grleq2"]), x569))(t571)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(old_dump_ge_gm_info(xneq0), t572), t575), t583)
}

///|
/// FLOAT_NORMALIZE_REAL
fn step_38() -> Unit raise {
  let t593 = @simp.asm_rewrite_tac(@list.List([]))
  let t592 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t591 = @tactics.use_then("xneq0", fn(x589 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x589
    old_dump_ge_gm_gr_info(xneq0)
  })
  let t588 = @tactics.disch_then((x585 : @kernel.Thm) => @tactics.label_tac("xneq0", x585))
  let t594 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t588), t591), t592), t593), @int.arith_tac)
  thm_store.set("FLOAT_NORMALIZE_REAL", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (if real_of_num(0) <= x { x == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + greatest_r(fmt, x) } else { x == -(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + greatest_r(fmt, x) })"), t594))
}

///|
/// FLOAT_NORM_FRAC
fn step_39() -> Unit raise {
  let t721 = @simp.asm_rewrite_tac(@list.List([]))
  let t720 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) * (inv(y) * (z : Real)) == y * inv(y) * (x * z)"))]))
  let t718 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t717 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t716 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t715 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")]))
  let t714 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))
  let t719 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_MUL_RINV")), t714), t715), t716), @tactics.disj1_tac), t717), t718), @tactics.all_tac])
  let t713 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(EXP(flr((fmt : Flformat)), (n : Num))) * inv(real_of_num(EXP(flr(fmt), n))) == real_of_num(1)"), (x710 : @kernel.Thm) => @tactics.assume_tac(x710))
  let t709 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t707 = @simp.rewrite_tac(@list.List([@int.thm("NUM_OF_INT_OF_NUM")]))
  let t706 = @simp.asm_rewrite_tac(@list.List([]))
  let t708 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("int_of_num(0) <= int_of_num((n : Num))"), fn(x700 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x700
    let t705 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP")))(thm_2)
    @tactics.choose_then((x702 : @kernel.Thm) => @tactics.assume_tac(x702))(t705)
  }), @list.List([@int.arith_tac, @tactics.all_tac])), t706), t707), @tactics.all_tac])
  let t699 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), int_of_num((n : Num))) == real_of_num(EXP(flr(fmt), n))"), fn(x697 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x697
    @simp.rewrite_tac(@list.List([thm_1]))
  })
  let t696 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("--int_of_num((n : Num)) == int_of_num(n)"))]))
  let t694 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t695 = @simp.gen_rewrite_tac(fn(x693 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x689 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x685 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x681 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x675 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s676 = @equal.rand_conv(x675)
            fn(x677 : @kernel.Term) -> @kernel.Thm raise {
              s676(x677)
            }
          })((fn(x678 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s679 = @equal.rand_conv(x678)
            fn(x680 : @kernel.Term) -> @kernel.Thm raise {
              s679(x680)
            }
          })(x681))
        })((fn(x682 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s683 = @equal.rator_conv(x682)
          fn(x684 : @kernel.Term) -> @kernel.Thm raise {
            s683(x684)
          }
        })(x685))
      })((fn(x686 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s687 = @equal.rand_conv(x686)
        fn(x688 : @kernel.Term) -> @kernel.Thm raise {
          s687(x688)
        }
      })(x689))
    })((fn(x690 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s691 = @equal.once_depth_conv(x690)
      fn(x692 : @kernel.Term) -> @kernel.Thm raise {
        s691(x692)
      }
    })(x693))
  }, @list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_INV_NEG")))(t694)]))
  let t673 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t674 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t673))]))
  let t722 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num((n : Num)) - int_of_num(flp((fmt : Flformat))) + int_of_num(1) == -int_of_num(n) + (e - int_of_num(flp(fmt)) + int_of_num(1))"))])), t674), t695), t696), t699), t708), t709), t713), t719), t720), t721), @int.arith_tac)
  let t668 = @tactics.use_then("npltn", fn(x664 : @kernel.Thm) -> (@tactics.Tactic) {
    let npltn = x664
    @tactics.use_then("nsmall", fn(x666 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let nsmall = x666
      @simp.rewrite_tac(@list.List([@drule.match_mp(nsmall)(npltn)]))
    })
  })
  let t663 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) < (b : Num)) == !(b <= a)"))]))
  let t662 = @tactics.subgoal_then(@term_syntax.parse_term("(n' : Num) < (n : Num)"), (x659 : @kernel.Thm) => @tactics.label_tac("npltn", x659))
  let t669 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(n'' : Num) == flp((fmt : Flformat)) - 1"), fn(x656 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x656
    @simp.rewrite_tac(@list.List([thm]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t662), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t663), t668)
  let t655 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t670 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))])), t655), t669])
  let t654 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT_LCANCEL")]))
  let t653 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)"))]))
  let t652 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t651 = @simp.asm_rewrite_tac(@list.List([]))
  let t647 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t648 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (a : Num) → !(a == 0)")))(t647)
  let t649 = @drule.match_mp(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool)) == (!a → b)"))]))(@nums.thm("num_CASES")))(t648)
  let t650 = @tactics.choose_then((x644 : @kernel.Thm) => @tactics.label_tac("peqpp", x644))(t649)
  let t642 = @kernel.assume_rule(@term_syntax.parse_term("∃ n' : Num, (n : Num) == SUC(n')"))
  let t671 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.choose_then((x639 : @kernel.Thm) => @tactics.label_tac("neqnp", x639))(t642), t650), t651), t652), t653), t654), @tactics.conj_tac), t670)
  let t637 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t672 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t637), @int.asm_arith_tac), t671])
  let t723 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.disj_cases_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @nums.thm("num_CASES"))), t672), t722]))
  let t636 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t635 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t634 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_LT_0")]))
  let t633 = @simp.asm_rewrite_tac(@list.List([]))
  let t724 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")])), t633), t634), @tactics.disj1_tac), t635), t636), t723])
  let t632 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t631 = @simp.asm_rewrite_tac(@list.List([]))
  let t630 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int) - int_of_num((n : Num))"))
  let t629 = @tactics.exists_tac(@term_syntax.parse_term("(f : Num) * EXP(flr((fmt : Flformat)), (n : Num))"))
  let t628 = @tactics.remove_then("nexist", fn(x624 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let nexist = x624
    let t627 = @drule.match_mp(@simp.rewrite_rule(@list.List([@wf.thm("WF")]))(@wf.thm("WF_num")))(nexist)
    @tactics.choose_then((x626 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["expn", "nsmall"]), x626))(t627)
  })
  let t622 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_LCANCEL")]))
  let t621 = @simp.gen_rewrite_tac(fn(x620 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x614 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s615 = @equal.rand_conv(x614)
      fn(x616 : @kernel.Term) -> @kernel.Thm raise {
        s615(x616)
      }
    })((fn(x617 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s618 = @equal.once_depth_conv(x617)
      fn(x619 : @kernel.Term) -> @kernel.Thm raise {
        s618(x619)
      }
    })(x620))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) * (m : Num) == m * n"))]))
  let t613 = @simp.gen_rewrite_tac(fn(x612 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x608 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x602 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s603 = @equal.rator_conv(x602)
        fn(x604 : @kernel.Term) -> @kernel.Thm raise {
          s603(x604)
        }
      })((fn(x605 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s606 = @equal.rand_conv(x605)
        fn(x607 : @kernel.Term) -> @kernel.Thm raise {
          s606(x607)
        }
      })(x608))
    })((fn(x609 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s610 = @equal.once_depth_conv(x609)
      fn(x611 : @kernel.Term) -> @kernel.Thm raise {
        s610(x611)
      }
    })(x612))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) == n * 1"))]))
  let t601 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t623 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("flp((fmt : Flformat)) - 1")), t601), t613), t621), t622), @tactics.disj2_tac), @int.asm_arith_tac), @tactics.all_tac])
  let t600 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, EXP(flr((fmt : Flformat)), flp(fmt) - 1) <= (f : Num) * EXP(flr(fmt), n)"), (x597 : @kernel.Thm) => @tactics.label_tac("nexist", x597))
  let t595 = @tactics.disch_then(dump_float_defn)
  let t725 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t595), t600), t623), t628), t629), t630), t631), t632), @tactics.conj_tac), t724)
  thm_store.set("FLOAT_NORM_FRAC", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) → (∃ f : Num, ∃ e : Int, EXP(flr(fmt), flp(fmt) - 1) <= f && is_frac_and_exp(fmt, x, f, e))"), t725))
}

///|
/// FLOAT_NORM_M
fn step_40() -> Unit raise {
  let t760 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t761 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (n : Num) → SUC(n - 1) == n")))(t760)]))
  let t759 = @simp.gen_rewrite_tac(fn(x758 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x752 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s753 = @equal.rand_conv(x752)
      fn(x754 : @kernel.Term) -> @kernel.Thm raise {
        s753(x754)
      }
    })((fn(x755 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s756 = @equal.once_depth_conv(x755)
      fn(x757 : @kernel.Term) -> @kernel.Thm raise {
        s756(x757)
      }
    })(x758))
  }, @list.List([@equal.gsym(@arith.thm("EXP"))]))
  let t751 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("LT_MULT_RCANCEL"))]))
  let t750 = @tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1)"))
  let t762 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ a : Num, (x : Num) < (y : Num) && !(a == 0) → x < y"))), t750), t751), t759), t761), @int.asm_arith_tac)
  let t749 = @tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1) - (f' : Num)"))
  let t748 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ b : Num, (a : Num) < b && b <= (c : Num) → a < c")))
  let t747 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (b : Num)) == (0 < b)"))]))
  let t746 = @tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1)"))
  let t763 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@common.thm("NUM_LE_MUL_1")), t746), t747), t748), t749), @int.asm_arith_tac), t762])
  let t745 = @simp.asm_rewrite_tac(@list.List([]))
  let t744 = @tactics.exists_tac(@term_syntax.parse_term("(f' : Num)"))
  let t743 = @tactics.exists_tac(@term_syntax.parse_term("(e : Int)"))
  let t742 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t740 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t739 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t738 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t737 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")]))
  let t741 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("DIVMOD_EXIST")), t737), t738), @tactics.disj1_tac), t739), t740), @tactics.all_tac])
  let t735 = @tactics.choose_then(@tactics.choose_then((x734 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["feqmfp", "fpleq"]), x734)))
  let t736 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, ∃ f' : Num, (f : Num) == m * EXP(flr((fmt : Flformat)), flp(fmt) - 1) + f' && f' < EXP(flr(fmt), flp(fmt) - 1)"), t735)
  let t733 = @tactics.remove_then("isfracexp", fn(x731 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isfracexp = x731
    @common.label_conjuncts_tac(@list.List(["fpos", "fleqrp", "absxeq"]), @simp.rewrite_rule(@list.List([@float.thm("is_frac_and_exp")]))(isfracexp))
  })
  let t730 = @tactics.disch_then(fn(x726 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x726
    let t729 = @drule.match_mp(thm_store.get("FLOAT_NORM_FRAC"))(thm)
    @tactics.choose_then(@tactics.choose_then((x728 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["flow", "isfracexp"]), x728)))(t729)
  })
  let t764 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t730), t733), t736), t741), t742), t743), t744), t745), @tactics.conj_tac), t763)
  thm_store.set("FLOAT_NORM_M", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) → (∃ m : Num, ∃ e : Int, ∃ f' : Num, f' < EXP(flr(fmt), flp(fmt) - 1) && 1 <= m && m < flr(fmt) && abs(x) == real_of_num(m * EXP(flr(fmt), flp(fmt) - 1) + f') * ipow(real_of_num(flr(fmt)), e - int_of_num(flp(fmt)) + int_of_num(1)))"), t764))
}

///|
/// FLOAT_NORM_GREATEST
fn step_41() -> Unit raise {
  let t938 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t937 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t936 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t935 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t934 = @simp.gen_rewrite_tac(fn(x933 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x927 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s928 = @equal.rand_conv(x927)
      fn(x929 : @kernel.Term) -> @kernel.Thm raise {
        s928(x929)
      }
    })((fn(x930 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s931 = @equal.once_depth_conv(x930)
      fn(x932 : @kernel.Term) -> @kernel.Thm raise {
        s931(x932)
      }
    })(x933))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t926 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t939 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t926))])), t934), t935), t936), t937), t938), @int.asm_arith_tac)
  let t923 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e' : Int) - e + int_of_num(1)) == e'"))]))
  let t921 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t922 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t921)]))
  let t920 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t918 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t919 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t918))]))
  let t924 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))])), t919), t920), t922), t923)
  let t915 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e' : Int) - e + int_of_num(1)) == e'"))]))
  let t913 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t914 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t913)]))
  let t912 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t916 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t912))])), t914), t915), @int.arith_tac)
  let t911 = @simp.asm_rewrite_tac(@list.List([]))
  let t910 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t909 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t917 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_RMUL")), t909), t910), t911), t916])
  let t908 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(EXP(flr((fmt : Flformat)), flp(fmt) - 1)) * ipow(real_of_num(flr(fmt)), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t925 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ b : Real, (a : Real) < b && b == (c : Real) → a < c"))), t908), @tactics.conj_tac), t917), t924])
  let t907 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Real) < (b : Real) && (c : Real) == (d : Real) → c + a < d + b")))
  let t906 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t905 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t940 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t905), t906), t907), @tactics.conj_tac), t925), t939])
  let t904 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num) + 1) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t941 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ b : Real, (a : Real) < b && b <= (d : Real) → a < d"))), t904), @tactics.conj_tac), t940), @tactics.all_tac])
  let t903 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < ipow(real_of_num(flr((fmt : Flformat))), (e : Int) + int_of_num(1))"), (x900 : @kernel.Thm) => @tactics.assume_tac(x900))
  let t897 = @simp.asm_rewrite_tac(@list.List([]))
  let t895 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t894 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → 1 <= x")))
  let t896 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")])), t894), t895), @int.asm_arith_tac])
  let t898 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_MONOTONE_2")), @tactics.conj_tac), t896), t897])
  let t893 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e' : Int))"))
  let t899 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t893), @tactics.conj_tac), t898), @tactics.all_tac])
  let t942 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e : Int) + int_of_num(1)) <= abs((x : Real))"), (x890 : @kernel.Thm) => @tactics.assume_tac(x890)), t899), t903), t941), @int.asm_arith_tac)
  let t884 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e' : Int) - e + int_of_num(1)) == e'"))]))
  let t882 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t883 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t882)]))
  let t881 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t879 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t880 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t879))]))
  let t885 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))])), t880), t881), t883), t884)
  let t876 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e' : Int) - e + int_of_num(1)) == e'"))]))
  let t874 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t875 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t874)]))
  let t873 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t877 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t873))])), t875), t876), @int.arith_tac)
  let t872 = @simp.asm_rewrite_tac(@list.List([]))
  let t871 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t870 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t878 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_RMUL")), t870), t871), t872), t877])
  let t869 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(EXP(flr((fmt : Flformat)), flp(fmt) - 1)) * ipow(real_of_num(flr(fmt)), (e' : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t886 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ b : Real, (a : Real) < b && b == (c : Real) → a < c"))), t869), @tactics.conj_tac), t878), t885])
  let t868 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Real) < (b : Real) && (c : Real) == (d : Real) → c + a < d + b")))
  let t867 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t866 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t887 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t866), t867), t868), @tactics.conj_tac), t886), @tactics.all_tac])
  let t865 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < real_of_num((m : Num) + 1) * ipow(real_of_num(flr((fmt : Flformat))), (e' : Int))"), (x862 : @kernel.Thm) => @tactics.assume_tac(x862))
  let t860 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t859 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t858 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t857 = @simp.asm_rewrite_tac(@list.List([]))
  let t856 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m' : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e' : Int))"))
  let t861 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t856), t857), t858), t859), t860), @int.asm_arith_tac), @tactics.all_tac])
  let t888 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num) + 1) * ipow(real_of_num(flr((fmt : Flformat))), (e' : Int)) <= abs((x : Real))"), (x853 : @kernel.Thm) => @tactics.assume_tac(x853)), t861), t865), t887), @int.asm_arith_tac)
  let t889 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t888])
  let t852 = @tactics.use_then("mleqabs", fn(x847 : @kernel.Thm) -> (@tactics.Tactic) {
    let mleqabs = x847
    @tactics.use_then("gmbig", fn(x849 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let gmbig = x849
      let t851 = @drule.match_mp(gmbig)(mleqabs)
      @tactics.disj_cases_tac(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(e : Num) <= (b : Num) → e == b || e < b")))(t851))
    })
  })
  let t841 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t842 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")])), @int.arith_tac), t841])
  let t843 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t842)
  let t840 = @simp.asm_rewrite_tac(@list.List([]))
  let t839 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Int) - int_of_num(1) + ((e : Int) - x + int_of_num(1)) == e"))]))
  let t837 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t838 = @simp.rewrite_tac(@list.List([@drule.match_mp(@common.thm("IPOW_ADD_EXP"))(t837)]))
  let t836 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t834 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t835 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t834))]))
  let t844 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))])), t835), t836), t838), t839), t840), t843])
  let t833 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Real) == (b : Real) && real_of_num(0) <= (c : Real) → a <= b + c")))
  let t832 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t845 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))])), t832), t833), @tactics.conj_tac), t844), @int.asm_arith_tac])
  let t831 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num) * EXP(flr((fmt : Flformat)), flp(fmt) - 1) + (f' : Num)) * ipow(real_of_num(flr(fmt)), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t846 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t831), @tactics.conj_tac), t845), @tactics.all_tac])
  let t943 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e' : Int)) <= abs((x : Real))"), (x828 : @kernel.Thm) => @tactics.label_tac("mleqabs", x828)), t846), t852), t889), t942])
  let t826 = @tactics.use_then("eleqabs", fn(x821 : @kernel.Thm) -> (@tactics.Tactic) {
    let eleqabs = x821
    @tactics.use_then("gebig", fn(x823 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let gebig = x823
      let t825 = @drule.match_mp(gebig)(eleqabs)
      @tactics.disj_cases_tac(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(e : Int) <= (b : Int) → e == b || e < b")))(t825))
    })
  })
  let t813 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t814 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")])), @int.arith_tac), t813])
  let t815 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t814)
  let t812 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Int) - int_of_num(1) + ((e : Int) - x + int_of_num(1)) == e"))]))
  let t810 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t811 = @simp.rewrite_tac(@list.List([@drule.match_mp(@common.thm("IPOW_ADD_EXP"))(t810)]))
  let t809 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t807 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t808 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t807))]))
  let t816 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))])), t808), t809), t811), t812), t815])
  let t806 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Real) == (b : Real) && real_of_num(0) <= (c : Real) → a <= b + c")))
  let t805 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t817 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))])), t805), t806), @tactics.conj_tac), t816), @int.asm_arith_tac])
  let t804 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num) * EXP(flr((fmt : Flformat)), flp(fmt) - 1) + (f' : Num)) * ipow(real_of_num(flr(fmt)), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t818 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t804), @tactics.conj_tac), t817)
  let t802 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t801 = @simp.asm_rewrite_tac(@list.List([]))
  let t803 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")])), t801), t802])
  let t800 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t819 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x799 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x795 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x789 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s790 = @equal.rator_conv(x789)
        fn(x791 : @kernel.Term) -> @kernel.Thm raise {
          s790(x791)
        }
      })((fn(x792 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s793 = @equal.rand_conv(x792)
        fn(x794 : @kernel.Term) -> @kernel.Thm raise {
          s793(x794)
        }
      })(x795))
    })((fn(x796 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s797 = @equal.once_depth_conv(x796)
      fn(x798 : @kernel.Term) -> @kernel.Thm raise {
        s797(x798)
      }
    })(x799))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))])), t800), @tactics.conj_tac), t803), t818])
  let t788 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t820 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t788), @tactics.conj_tac), t819), @tactics.all_tac])
  let t787 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((x : Real))"), (x784 : @kernel.Thm) => @tactics.label_tac("eleqabs", x784))
  let t782 = @tactics.use_then("xneq0", fn(x780 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x780
    old_dump_ge_gm_info(xneq0)
  })
  let t779 = @tactics.use_then("isfloat", fn(x777 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isfloat_1 = x777
    @tactics.label_tac("xneq0", @drule.match_mp(thm_store.get("FLOAT_NOT_ZERO"))(isfloat_1))
  })
  let t776 = @simp.asm_rewrite_tac(@list.List([]))
  let t775 = @tactics.exists_tac(@term_syntax.parse_term("(f' : Num)"))
  let t774 = @tactics.use_then("isfloat", fn(x770 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isfloat = x770
    let t773 = @drule.match_mp(thm_store.get("FLOAT_NORM_M"))(isfloat)
    @tactics.choose_then(@tactics.choose_then(@tactics.choose_then((x772 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["fpleqrp", "mgeq1", "mltr", "absxeq"]), x772))))(t773)
  })
  let t769 = @tactics.disch_then((x766 : @kernel.Thm) => @tactics.label_tac("isfloat", x766))
  let t944 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t769), t774), t775), t776), t779), t782), t787), t820), t826), t943)
  thm_store.set("FLOAT_NORM_GREATEST", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) → (∃ f' : Num, f' < EXP(flr(fmt), flp(fmt) - 1) && abs(x) == real_of_num(greatest_m(fmt, x) * EXP(flr(fmt), flp(fmt) - 1) + f') * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x) - int_of_num(flp(fmt)) + int_of_num(1)))"), t944))
}

///|
/// FLOAT_NORMALIZE_FLOAT
fn step_42() -> Unit raise {
  let t1054 = @tactics.use_then("isfloat", fn(x1051 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isfloat_1 = x1051
    let t1053 = @drule.match_mp(thm_store.get("FLOAT_NOT_ZERO"))(isfloat_1)
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(t1053)]))
  })
  let t1046 = @list.List([@int.arith_tac, @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))])
  let t1045 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t1044 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(-x) == x")))
  let t1047 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1044), t1045), @tactics.conj_tac), t1046)
  let t1048 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t1047])
  let t1043 = @simp.rewrite_tac(@list.List([@fixed.thm("is_frac")]))
  let t1042 = @tactics.exists_tac(@term_syntax.parse_term("(f' : Num)"))
  let t1041 = @simp.rewrite_tac(@list.List([@fixed.thm("is_fixed")]))
  let t1039 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t1037 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1038 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1037)]))
  let t1036 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1034 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1035 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1034))]))
  let t1033 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1032 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) + (b : Real) == (c : Real) + b) == (a == c)"))]))
  let t1031 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t1030 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t1029 = @simp.asm_rewrite_tac(@list.List([]))
  let t1028 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(a : Real) + (b : Real) == -(c : Real)) == (a == b + c)"))]))
  let t1040 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == -abs(x)"), fn(x1007 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_3 = x1007
    @simp.gen_rewrite_tac(fn(x1027 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1023 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x1019 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x1015 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x1009 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s1010 = @equal.rator_conv(x1009)
              fn(x1011 : @kernel.Term) -> @kernel.Thm raise {
                s1010(x1011)
              }
            })((fn(x1012 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s1013 = @equal.rand_conv(x1012)
              fn(x1014 : @kernel.Term) -> @kernel.Thm raise {
                s1013(x1014)
              }
            })(x1015))
          })((fn(x1016 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s1017 = @equal.rator_conv(x1016)
            fn(x1018 : @kernel.Term) -> @kernel.Thm raise {
              s1017(x1018)
            }
          })(x1019))
        })((fn(x1020 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1021 = @equal.rand_conv(x1020)
          fn(x1022 : @kernel.Term) -> @kernel.Thm raise {
            s1021(x1022)
          }
        })(x1023))
      })((fn(x1024 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1025 = @equal.once_depth_conv(x1024)
        fn(x1026 : @kernel.Term) -> @kernel.Thm raise {
          s1025(x1026)
        }
      })(x1027))
    }, @list.List([thm_3]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1028), t1029), t1030), t1031), t1032), t1033), t1035), t1036), t1038), t1039), @tactics.all_tac])
  let t1006 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) + real_of_num(greatest_m((fmt : Flformat), x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) == -(real_of_num((f' : Num)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x) - int_of_num(flp(fmt)) + int_of_num(1)))"), fn(x1004 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x1004
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t1003 = @simp.asm_rewrite_tac(@list.List([]))
  let t1049 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("greatest_r")])), t1003), t1006), t1040), t1041), t1042), t1043), @tactics.conj_tac), t1048)
  let t1000 = @list.List([@int.arith_tac, @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))])
  let t999 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t998 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))
  let t1001 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t998), t999), @tactics.conj_tac), t1000)
  let t1002 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t1001])
  let t997 = @simp.rewrite_tac(@list.List([@fixed.thm("is_frac")]))
  let t996 = @tactics.exists_tac(@term_syntax.parse_term("(f' : Num)"))
  let t995 = @simp.rewrite_tac(@list.List([@fixed.thm("is_fixed")]))
  let t993 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t991 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t992 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t991)]))
  let t990 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t988 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t989 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t988))]))
  let t987 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t986 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) + (b : Real) == (c : Real) + b) == (a == c)"))]))
  let t985 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t984 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t983 = @simp.asm_rewrite_tac(@list.List([]))
  let t982 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) - (b : Real) == (c : Real)) == (a == b + c)"))]))
  let t994 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == abs(x)"), fn(x961 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x961
    @simp.gen_rewrite_tac(fn(x981 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x977 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x973 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x969 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x963 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s964 = @equal.rator_conv(x963)
              fn(x965 : @kernel.Term) -> @kernel.Thm raise {
                s964(x965)
              }
            })((fn(x966 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s967 = @equal.rand_conv(x966)
              fn(x968 : @kernel.Term) -> @kernel.Thm raise {
                s967(x968)
              }
            })(x969))
          })((fn(x970 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s971 = @equal.rator_conv(x970)
            fn(x972 : @kernel.Term) -> @kernel.Thm raise {
              s971(x972)
            }
          })(x973))
        })((fn(x974 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s975 = @equal.rand_conv(x974)
          fn(x976 : @kernel.Term) -> @kernel.Thm raise {
            s975(x976)
          }
        })(x977))
      })((fn(x978 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s979 = @equal.once_depth_conv(x978)
        fn(x980 : @kernel.Term) -> @kernel.Thm raise {
          s979(x980)
        }
      })(x981))
    }, @list.List([thm_1]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t982), t983), t984), t985), t986), t987), t989), t990), t992), t993), @tactics.all_tac])
  let t960 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) - real_of_num(greatest_m((fmt : Flformat), x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) == real_of_num((f' : Num)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x) - int_of_num(flp(fmt)) + int_of_num(1))"), fn(x958 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x958
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t957 = @simp.asm_rewrite_tac(@list.List([]))
  let t1050 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("greatest_r")])), t957), t960), t994), t995), t996), t997), @tactics.conj_tac), t1002), t1049])
  let t956 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t955 = @simp.asm_rewrite_tac(@list.List([]))
  let t954 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1055 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("isfloat", fn(x950 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let isfloat = x950
    let t953 = @drule.match_mp(thm_store.get("FLOAT_NORM_GREATEST"))(isfloat)
    @tactics.choose_then((x952 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["fltrp", "absxeq"]), x952))(t953)
  }), t954), t955), t956), t1050), t1054])
  let t949 = @tactics.disch_then((x946 : @kernel.Thm) => @tactics.label_tac("isfloat", x946))
  let t1056 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t949), @tactics.conj_tac), t1055)
  thm_store.set("FLOAT_NORMALIZE_FLOAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) → is_fixed(to_fformat(fmt, greatest_e(fmt, x)), greatest_r(fmt, x)) && (if real_of_num(0) <= x { x == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + greatest_r(fmt, x) } else { x == -(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + greatest_r(fmt, x) })"), t1056))
}

///|
/// `real_normalize`
pub fn real_normalize(x1057 : @kernel.Thm, x1058 : @kernel.Thm, x1059 : String) -> @tactics.Tactic raise {
  let xneq0 = x1057
  let signthm = x1058
  let lbl = x1059
  let concat : (String) -> String raise = fn(x1061 : String) -> String {
    let s = x1061
    (@list.List([lbl, s])).to_array().join("")
  }
  let t1066 = @tactics.remove_then(concat("normed2"), fn(x1063 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let normed2 = x1063
    let t1065 = @simp.rewrite_rule(@list.List([signthm]))(normed2)
    @tactics.label_tac(concat("normed"), t1065)
  })
  let t1062 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0)
  @tactics.then_tac(@tactics.label_tac(concat("normed2"), t1062), t1066)
}

///|
/// `float_normalize`
pub fn float_normalize(x1067 : @kernel.Thm, x1068 : @kernel.Thm, x1069 : String) -> @tactics.Tactic raise {
  let isfloat = x1067
  let signthm = x1068
  let lbl = x1069
  let concat : (String) -> String raise = fn(x1071 : String) -> String {
    let s = x1071
    (@list.List([lbl, s])).to_array().join("")
  }
  let t1077 = @tactics.remove_then(concat("normed2"), fn(x1074 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let normed2 = x1074
    let t1076 = @simp.rewrite_rule(@list.List([signthm]))(normed2)
    @tactics.label_tac(concat("normed"), t1076)
  })
  let t1073 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_FLOAT")))(isfloat)
  let t1072 = concat("normed2")
  @tactics.then_tac(@common.label_conjuncts_tac(@list.List([concat("grfixed"), t1072]), t1073), t1077)
}

///|
/// FLOAT_EQ_IPOW
fn step_43() -> Unit raise {
  let t1173 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1172 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1171 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1174 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1171), t1172), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1173)
  let t1170 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1169 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1168 = @simp.asm_rewrite_tac(@list.List([]))
  let t1167 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t1167), t1168), t1169), t1170), @int.arith_tac), t1174])
  let t1166 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num) + 1) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t1165 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1163 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t1162 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t1161 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < x + (y : Real)) == (real_of_num(0) < y)"))]))
  let t1164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("mrleq", fn(x1159 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let mrleq_1 = x1159
    @simp.rewrite_tac(@list.List([@equal.gsym(mrleq_1)]))
  }), t1161), t1162), t1163), @tactics.all_tac])
  let t1158 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t1157 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) < y && y <= (z : Real) → x < z")))
  let t1156 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((i : Real) <= (j : Real)) == (j < i)"))]))
  let t1176 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))), @tactics.disch_tac), t1156), t1157), t1158), @tactics.conj_tac), t1164), t1165), t1166), @tactics.conj_tac), t1175)
  let t1177 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t1176])
  let t1155 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_m")]))
  let t1154 = @simp.asm_rewrite_tac(@list.List([]))
  let t1153 = @tactics.use_then("xneq0", fn(x1151 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x1151
    dump_gm_info(xneq0_1, "x")
  })
  let t1150 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1149 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t1148 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_M_UNIQUE"))
  let t1147 = @simp.asm_rewrite_tac(@list.List([]))
  let t1142 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_LT_0"))
  let t1143 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 1 <= x")))(t1142)]))
  let t1141 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_MONOTONE_2")), t1141), t1143), @int.asm_arith_tac)
  let t1140 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1139 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1138 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1137 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1136 = @simp.gen_rewrite_tac(fn(x1135 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1129 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1130 = @equal.rand_conv(x1129)
      fn(x1131 : @kernel.Term) -> @kernel.Thm raise {
        s1130(x1131)
      }
    })((fn(x1132 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1133 = @equal.once_depth_conv(x1132)
      fn(x1134 : @kernel.Term) -> @kernel.Thm raise {
        s1133(x1134)
      }
    })(x1135))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t1128 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t1126 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1127 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1126))]))
  let t1125 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1124 = @simp.asm_rewrite_tac(@list.List([]))
  let t1123 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1145 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t1123), t1124), t1125), t1127), t1128), t1136), t1137), t1138), t1139), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1140), t1144])
  let t1122 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e : Int) + int_of_num(1))"))
  let t1121 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1119 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t1118 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t1117 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) < x + (y : Real)) == (real_of_num(0) < y)"))]))
  let t1120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("mrleq", fn(x1115 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let mrleq = x1115
    @simp.rewrite_tac(@list.List([@equal.gsym(mrleq)]))
  }), t1117), t1118), t1119), @tactics.all_tac])
  let t1114 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t1113 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) < y && y <= (z : Real) → x < z")))
  let t1112 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((i : Real) <= (j : Real)) == (j < i)"))]))
  let t1111 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1108 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1107 = @simp.asm_rewrite_tac(@list.List([]))
  let t1106 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1105 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1109 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1104 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1100 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1094 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1095 = @equal.rator_conv(x1094)
        fn(x1096 : @kernel.Term) -> @kernel.Thm raise {
          s1095(x1096)
        }
      })((fn(x1097 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1098 = @equal.rand_conv(x1097)
        fn(x1099 : @kernel.Term) -> @kernel.Thm raise {
          s1098(x1099)
        }
      })(x1100))
    })((fn(x1101 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1102 = @equal.once_depth_conv(x1101)
      fn(x1103 : @kernel.Term) -> @kernel.Thm raise {
        s1102(x1103)
      }
    })(x1104))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))])), t1105), t1106), t1107), t1108), @int.arith_tac])
  let t1093 = @simp.asm_rewrite_tac(@list.List([]))
  let t1092 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t1110 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t1092), t1093), @tactics.conj_tac), t1109), @tactics.all_tac])
  let t1091 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_e")]))
  let t1090 = @simp.asm_rewrite_tac(@list.List([]))
  let t1089 = @tactics.use_then("xneq0", fn(x1087 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x1087
    dump_ge_info(xneq0, "x")
  })
  let t1086 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1085 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t1146 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_E_UNIQUE")), t1085), t1086), t1089), t1090), t1091), @tactics.conj_tac), t1110), @tactics.gen_tac), t1111), @tactics.disch_tac), t1112), t1113), t1114), @tactics.conj_tac), t1120), t1121), t1122), @tactics.conj_tac), t1145), @tactics.all_tac])
  let t1084 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"), (x1081 : @kernel.Thm) => @tactics.label_tac("xgeeqe", x1081))
  let t1079 = @tactics.disch_then((x1078 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "mgeq1", "mltr", "mrleq", "absxeq"]), x1078))
  let t1178 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1079), t1084), t1146), t1147), t1148), t1149), t1150), t1153), t1154), t1155), @tactics.conj_tac), t1177)
  thm_store.set("FLOAT_EQ_IPOW", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ e : Int, ∀ m : Num, !(x == real_of_num(0)) && 1 <= m && m < flr(fmt) && abs(x) == real_of_num(m) * ipow(real_of_num(flr(fmt)), e) → greatest_e(fmt, x) == e && greatest_m(fmt, x) == m"), t1178))
}

///|
/// FLOAT_EQ_IPOW_R_0
fn step_44() -> Unit raise {
  let t1188 = @simp.asm_rewrite_tac(@list.List([]))
  let t1187 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t1185 = @simp.asm_rewrite_tac(@list.List([]))
  let t1186 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_EQ_IPOW")), t1185), @tactics.all_tac])
  let t1184 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int) && greatest_m(fmt, x) == (m : Num)"), (x1181 : @kernel.Thm) => @tactics.assume_tac(x1181))
  let t1180 = @tactics.disch_then((x1179 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "mgeq1", "mltr", "mrleq", "absxeq"]), x1179))
  let t1189 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1180), t1184), t1186), t1187), t1188), @int.asm_arith_tac)
  thm_store.set("FLOAT_EQ_IPOW_R_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ e : Int, ∀ m : Num, !(x == real_of_num(0)) && 1 <= m && m < flr(fmt) && abs(x) == real_of_num(m) * ipow(real_of_num(flr(fmt)), e) → greatest_r(fmt, x) == real_of_num(0)"), t1189))
}

///|
/// FLOAT_BETWEEN
fn step_45() -> Unit raise {
  let t1274 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1273 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1275 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), t1273), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1274)
  let t1272 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1271 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1270 = @simp.asm_rewrite_tac(@list.List([]))
  let t1269 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1276 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t1269), t1270), t1271), t1272), @int.arith_tac), t1275])
  let t1268 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num) + 1) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t1267 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1266 = @simp.asm_rewrite_tac(@list.List([]))
  let t1265 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t1264 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) < y && y <= (z : Real) → x < z")))
  let t1263 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((i : Real) <= (j : Real)) == (j < i)"))]))
  let t1277 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))), @tactics.disch_tac), t1263), t1264), t1265), t1266), t1267), t1268), @tactics.conj_tac), t1276)
  let t1278 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1277])
  let t1262 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_m")]))
  let t1261 = @simp.asm_rewrite_tac(@list.List([]))
  let t1260 = @tactics.use_then("xneq0", fn(x1258 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x1258
    dump_gm_info(xneq0_1, "x")
  })
  let t1257 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1256 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t1255 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_M_UNIQUE"))
  let t1254 = @simp.asm_rewrite_tac(@list.List([]))
  let t1247 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_LT_0"))
  let t1248 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 1 <= x")))(t1247)]))
  let t1246 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1249 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_MONOTONE_2")), t1246), t1248), @int.asm_arith_tac)
  let t1245 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1244 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1243 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1242 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1241 = @simp.gen_rewrite_tac(fn(x1240 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1234 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1235 = @equal.rand_conv(x1234)
      fn(x1236 : @kernel.Term) -> @kernel.Thm raise {
        s1235(x1236)
      }
    })((fn(x1237 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1238 = @equal.once_depth_conv(x1237)
      fn(x1239 : @kernel.Term) -> @kernel.Thm raise {
        s1238(x1239)
      }
    })(x1240))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t1233 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t1231 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1232 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1231))]))
  let t1230 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1229 = @simp.asm_rewrite_tac(@list.List([]))
  let t1228 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1250 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t1228), t1229), t1230), t1232), t1233), t1241), t1242), t1243), t1244), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1245), t1249])
  let t1227 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e : Int) + int_of_num(1))"))
  let t1226 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1225 = @simp.asm_rewrite_tac(@list.List([]))
  let t1224 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t1223 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, (x : Real) < y && y <= (z : Real) → x < z")))
  let t1222 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((i : Real) <= (j : Real)) == (j < i)"))]))
  let t1251 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))), @tactics.disch_tac), t1222), t1223), t1224), t1225), t1226), t1227), @tactics.conj_tac), t1250)
  let t1221 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1220 = @simp.asm_rewrite_tac(@list.List([]))
  let t1219 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1218 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1217 = @simp.gen_rewrite_tac(fn(x1216 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1212 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1206 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1207 = @equal.rator_conv(x1206)
        fn(x1208 : @kernel.Term) -> @kernel.Thm raise {
          s1207(x1208)
        }
      })((fn(x1209 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1210 = @equal.rand_conv(x1209)
        fn(x1211 : @kernel.Term) -> @kernel.Thm raise {
          s1210(x1211)
        }
      })(x1212))
    })((fn(x1213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1214 = @equal.once_depth_conv(x1213)
      fn(x1215 : @kernel.Term) -> @kernel.Thm raise {
        s1214(x1215)
      }
    })(x1216))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))]))
  let t1205 = @simp.asm_rewrite_tac(@list.List([]))
  let t1204 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t1252 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t1204), t1205), t1217), t1218), t1219), t1220), t1221), t1251])
  let t1203 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_e")]))
  let t1202 = @simp.asm_rewrite_tac(@list.List([]))
  let t1201 = @tactics.use_then("xneq0", fn(x1199 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x1199
    dump_ge_info(xneq0, "x")
  })
  let t1198 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1197 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t1253 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_E_UNIQUE")), t1197), t1198), t1201), t1202), t1203), @tactics.conj_tac), t1252), @tactics.all_tac])
  let t1196 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"), (x1193 : @kernel.Thm) => @tactics.label_tac("xgeeqe", x1193))
  let t1191 = @tactics.disch_then((x1190 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "mgeq1", "mltr", "mrleq", "absxleq"]), x1190))
  let t1279 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1191), t1196), t1253), t1254), t1255), t1256), t1257), t1260), t1261), t1262), @tactics.conj_tac), t1278)
  thm_store.set("FLOAT_BETWEEN", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ e : Int, ∀ m : Num, !(x == real_of_num(0)) && 1 <= m && m < flr(fmt) && real_of_num(m) * ipow(real_of_num(flr(fmt)), e) <= abs(x) && abs(x) < real_of_num(m) * ipow(real_of_num(flr(fmt)), e) + finf(to_fformat(fmt, e)) → greatest_e(fmt, x) == e && greatest_m(fmt, x) == m"), t1279))
}

///|
/// FLOAT_RD_IS_FLOAT
fn step_46() -> Unit raise {
  let t1901 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t1899 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1900 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1899))]))
  let t1898 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x1896 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_17 = x1896
    dump_gm_info(xneq0_17, "x")
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t1895 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) + 1 == flr((fmt : Flformat))"), fn(x1893 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x1893
    @simp.rewrite_tac(@list.List([thm_1]))
  })
  let t1892 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1890 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1891 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1890)]))
  let t1888 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1889 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1888))]))
  let t1887 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1886 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1885 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1884 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1883 = @simp.asm_rewrite_tac(@list.List([]))
  let t1881 = @simp.asm_rewrite_tac(@list.List([]))
  let t1880 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1879 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1877 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_RADIX_NE_0"))
  let t1878 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr(to_fformat((fmt : Flformat), (e : Int))))"), @common.thm("IPOW_ADD_EXP")))(t1877)]))
  let t1875 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_PREC_LT_0"))
  let t1876 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr(to_fformat((fmt : Flformat), (e : Int)))"), @common.thm("IPOW_EQ_EXP_P")))(t1875))]))
  let t1874 = @simp.asm_rewrite_tac(@list.List([]))
  let t1873 = @tactics.use_then("froundfixed", fn(x1871 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundfixed_5 = x1871
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_FF_REP")))(froundfixed_5)]))
  })
  let t1882 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("frleq0", fn(x1869 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frleq0_5 = x1869
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → -x == abs(x)")))(frleq0_5)]))
  }), t1873), t1874), t1876), t1878), t1879), t1880), t1881), @tactics.all_tac])
  let t1868 = @tactics.subgoal_then(@term_syntax.parse_term("-fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) == ipow(real_of_num(flr(fmt)), e)"), (x1865 : @kernel.Thm) => @tactics.label_tac("froundeq", x1865))
  let t1863 = @tactics.use_then("mgeq0", fn(x1858 : @kernel.Thm) -> (@tactics.Tactic) {
    let mgeq0_5 = x1858
    @tactics.use_then("frleq0", fn(x1860 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let frleq0_4 = x1860
      let t1862 = @bool.conj(mgeq0_5, frleq0_4)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && (y : Real) <= real_of_num(0) → abs(-x + y) == x + -y")))(t1862)]))
    })
  })
  let t1854 = @simp.asm_rewrite_tac(@list.List([]))
  let t1853 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t1855 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t1853), t1854)
  let t1852 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1851 = @tactics.use_then("xgreq", fn(x1849 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_7 = x1849
    @simp.rewrite_tac(@list.List([xgreq_7]))
  })
  let t1848 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1856 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x1846 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_16 = x1846
    dump_gr_info(xneq0_16, "x")
  }), t1848), t1851), t1852), @int.asm_arith_tac), t1855])
  let t1857 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2")), @tactics.conj_tac), t1856), @tactics.all_tac])
  let t1845 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) <= real_of_num(0)"), (x1842 : @kernel.Thm) => @tactics.label_tac("frleq0", x1842))
  let t1839 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1838 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1840 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1838), t1839), @int.arith_tac), @tactics.all_tac])
  let t1837 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x1834 : @kernel.Thm) => @tactics.label_tac("mgeq0", x1834))
  let t1832 = @simp.asm_rewrite_tac(@list.List([]))
  let t1831 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1829 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_0")]))
  let t1828 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) - 1 < x) == (0 < x)"))]))
  let t1827 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LE_2")]))
  let t1830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_EXP")])), t1827), @tactics.disj1_tac), t1828), t1829), @tactics.all_tac])
  let t1825 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1824 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1823 = @tactics.match_mp_tac(@common.thm("EXP_LE_1"))
  let t1826 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (x : Num) → 0 < x"))), t1823), t1824), t1825), @tactics.all_tac])
  let t1822 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t1821 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) + int_of_num(1)"))
  let t1902 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1)")), t1821), t1822), @tactics.conj_tac), t1826), @tactics.conj_tac), t1830), t1831), @pair.let_tac), t1832), t1837), t1840), t1845), t1857), t1863), t1868), t1882), t1883), t1884), t1885), t1886), t1887), t1889), t1891), t1892), t1895), t1898), t1900), t1901), @int.arith_tac)
  let t1820 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1818 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1819 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1818)]))
  let t1816 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1817 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1816))]))
  let t1815 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1814 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1813 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1812 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1811 = @simp.asm_rewrite_tac(@list.List([]))
  let t1809 = @simp.asm_rewrite_tac(@list.List([]))
  let t1808 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1807 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1805 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_RADIX_NE_0"))
  let t1806 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr(to_fformat((fmt : Flformat), (e : Int))))"), @common.thm("IPOW_ADD_EXP")))(t1805)]))
  let t1803 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_PREC_LT_0"))
  let t1804 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr(to_fformat((fmt : Flformat), (e : Int)))"), @common.thm("IPOW_EQ_EXP_P")))(t1803))]))
  let t1802 = @simp.asm_rewrite_tac(@list.List([]))
  let t1801 = @tactics.use_then("froundfixed", fn(x1799 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundfixed_4 = x1799
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_FF_REP")))(froundfixed_4)]))
  })
  let t1810 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("frleq0", fn(x1797 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frleq0_3 = x1797
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → -x == abs(x)")))(frleq0_3)]))
  }), t1801), t1802), t1804), t1806), t1807), t1808), t1809), @tactics.all_tac])
  let t1796 = @tactics.subgoal_then(@term_syntax.parse_term("-fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) == ipow(real_of_num(flr(fmt)), e)"), (x1793 : @kernel.Thm) => @tactics.label_tac("froundeq", x1793))
  let t1791 = @tactics.use_then("mgeq0", fn(x1786 : @kernel.Thm) -> (@tactics.Tactic) {
    let mgeq0_4 = x1786
    @tactics.use_then("frleq0", fn(x1788 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let frleq0_2 = x1788
      let t1790 = @bool.conj(mgeq0_4, frleq0_2)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && (y : Real) <= real_of_num(0) → abs(-x + y) == x + -y")))(t1790)]))
    })
  })
  let t1782 = @simp.asm_rewrite_tac(@list.List([]))
  let t1781 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t1783 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t1781), t1782)
  let t1780 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1779 = @tactics.use_then("xgreq", fn(x1777 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_6 = x1777
    @simp.rewrite_tac(@list.List([xgreq_6]))
  })
  let t1776 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1784 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x1774 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_15 = x1774
    dump_gr_info(xneq0_15, "x")
  }), t1776), t1779), t1780), @int.asm_arith_tac), t1783])
  let t1785 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2")), @tactics.conj_tac), t1784), @tactics.all_tac])
  let t1773 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) <= real_of_num(0)"), (x1770 : @kernel.Thm) => @tactics.label_tac("frleq0", x1770))
  let t1767 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1766 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1768 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1766), t1767), @int.arith_tac), @tactics.all_tac])
  let t1765 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x1762 : @kernel.Thm) => @tactics.label_tac("mgeq0", x1762))
  let t1760 = @simp.asm_rewrite_tac(@list.List([]))
  let t1759 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1754 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1755 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → SUC(x - 1) == x")))(t1754)]))
  let t1756 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP"))])), t1755)
  let t1753 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1752 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1751 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t1750 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")]))
  let t1757 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT_RCANCEL")])), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1750), t1751), @tactics.disj1_tac), t1752), t1753), t1756])
  let t1749 = @tactics.exists_tac(@term_syntax.parse_term("flr((fmt : Flformat)) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t1758 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z"))), t1749), @tactics.conj_tac), t1757), @tactics.all_tac])
  let t1747 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1746 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1745 = @tactics.match_mp_tac(@common.thm("EXP_LE_1"))
  let t1744 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (x : Num) → 0 < x")))
  let t1743 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) + 1"))]))
  let t1742 = @simp.asm_rewrite_tac(@list.List([]))
  let t1741 = @tactics.use_then("xneq0", fn(x1739 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_14 = x1739
    dump_gm_info(xneq0_14, "x")
  })
  let t1748 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")])), t1741), t1742), t1743), t1744), t1745), t1746), t1747), @tactics.all_tac])
  let t1738 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t1737 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1903 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(greatest_m((fmt : Flformat), (x : Real)) + 1) * EXP(flr(fmt), flp(fmt) - 1)")), t1737), t1738), @tactics.conj_tac), t1748), @tactics.conj_tac), t1758), t1759), @pair.let_tac), t1760), t1765), t1768), t1773), t1785), t1791), t1796), t1810), t1811), t1812), t1813), t1814), t1815), t1817), t1819), t1820), t1902])
  let t1904 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) < flr(fmt) - 1")), t1903)
  let t1736 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1735 = @tactics.use_then("fmteq", fn(x1733 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq_5 = x1733
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteq_5)]))
  })
  let t1732 = @tactics.use_then("xgreq", fn(x1730 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_5 = x1730
    @simp.rewrite_tac(@list.List([xgreq_5]))
  })
  let t1729 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1728 = @tactics.use_then("xneq0", fn(x1726 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_13 = x1726
    dump_gr_info(xneq0_13, "x")
  })
  let t1725 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_IS_FIXED"))
  let t1724 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_FF_REP"))
  let t1723 = @tactics.use_then("fmteqe", fn(x1721 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqe_1 = x1721
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqe_1)]))
  })
  let t1720 = @tactics.use_then("fmteqp", fn(x1718 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqp_3 = x1718
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqp_3)]))
  })
  let t1717 = @tactics.use_then("fmteqr", fn(x1715 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqr_3 = x1715
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqr_3)]))
  })
  let t1714 = @tactics.use_then("fmteq", fn(x1712 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq_4 = x1712
    @simp.rewrite_tac(@list.List([fmteq_4]))
  })
  let t1711 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1710 = @tactics.use_then("frleq0", fn(x1697 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frleq0_1 = x1697
    @simp.gen_rewrite_tac(fn(x1709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1705 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x1699 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1700 = @equal.rator_conv(x1699)
          fn(x1701 : @kernel.Term) -> @kernel.Thm raise {
            s1700(x1701)
          }
        })((fn(x1702 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1703 = @equal.rand_conv(x1702)
          fn(x1704 : @kernel.Term) -> @kernel.Thm raise {
            s1703(x1704)
          }
        })(x1705))
      })((fn(x1706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1707 = @equal.once_depth_conv(x1706)
        fn(x1708 : @kernel.Term) -> @kernel.Thm raise {
          s1707(x1708)
        }
      })(x1709))
    }, @list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → -x == abs(x)")))(frleq0_1)]))
  })
  let t1696 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_EQ_ADD_LCANCEL")]))
  let t1695 = @tactics.use_then("mgeq0", fn(x1690 : @kernel.Thm) -> (@tactics.Tactic) {
    let mgeq0_3 = x1690
    @tactics.use_then("frleq0", fn(x1692 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let frleq0 = x1692
      let t1694 = @bool.conj(mgeq0_3, frleq0)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && (y : Real) <= real_of_num(0) → abs(-x + y) == x + -y")))(t1694)]))
    })
  })
  let t1686 = @simp.asm_rewrite_tac(@list.List([]))
  let t1685 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t1687 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t1685), t1686)
  let t1684 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1683 = @tactics.use_then("xgreq", fn(x1681 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_4 = x1681
    @simp.rewrite_tac(@list.List([xgreq_4]))
  })
  let t1680 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x1678 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_12 = x1678
    dump_gr_info(xneq0_12, "x")
  }), t1680), t1683), t1684), @int.asm_arith_tac), t1687])
  let t1689 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2")), @tactics.conj_tac), t1688), @tactics.all_tac])
  let t1677 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) <= real_of_num(0)"), (x1674 : @kernel.Thm) => @tactics.label_tac("frleq0", x1674))
  let t1671 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1670 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1672 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1670), t1671), @int.arith_tac), @tactics.all_tac])
  let t1669 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x1666 : @kernel.Thm) => @tactics.label_tac("mgeq0", x1666))
  let t1664 = @simp.asm_rewrite_tac(@list.List([]))
  let t1663 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1661 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1662 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1661)]))
  let t1660 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1658 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1659 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1658))]))
  let t1657 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1656 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + (y : Real)) * (z : Real) == x * z + y * z"))]))
  let t1655 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t1654 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1649 = @simp.rewrite_rule(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))(thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1650 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("(0 < (x : Num)) == (SUC(x - 1) == x)"))]))(t1649)]))
  let t1648 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP"))]))
  let t1646 = @simp.rewrite_rule(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))(thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1647 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) == (x - 1 + 1 == x)"))]))(t1646)]))
  let t1651 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) - 1) * (z : Num) + z == (n - 1 + 1) * z"))])), t1647), t1648), t1650)
  let t1645 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("ff(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), fround(to_fformat(fmt, greatest_e(fmt, x)), (mode : Roundmode), greatest_r(fmt, x))) < EXP(fr(to_fformat(fmt, greatest_e(fmt, x))), fp(to_fformat(fmt, greatest_e(fmt, x))) - 1)"))]))
  let t1644 = @tactics.use_then("fmteq", fn(x1642 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq_3 = x1642
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteq_3)]))
  })
  let t1641 = @tactics.use_then("fmteqp", fn(x1639 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqp_2 = x1639
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqp_2)]))
  })
  let t1638 = @tactics.use_then("fmteqr", fn(x1636 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqr_2 = x1636
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqr_2)]))
  })
  let t1635 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1634 = @simp.asm_rewrite_tac(@list.List([]))
  let t1652 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("LET_ADD2")), t1634), t1635), t1638), t1641), t1644), t1645), t1651])
  let t1633 = @tactics.exists_tac(@term_syntax.parse_term("(flr((fmt : Flformat)) - 1) * EXP(flr(fmt), flp(fmt) - 1) + EXP(flr(fmt), flp(fmt) - 1)"))
  let t1632 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z")))
  let t1630 = @tactics.use_then("xneq0", fn(x1628 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_11 = x1628
    dump_gm_info(xneq0_11, "x")
  })
  let t1631 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL")])), @tactics.disj1_tac), t1630), @int.asm_arith_tac), @tactics.all_tac])
  let t1653 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1) <= (flr(fmt) - 1) * EXP(flr(fmt), flp(fmt) - 1)"), (x1625 : @kernel.Thm) => @tactics.label_tac("mtimes", x1625)), t1631), t1632), t1633), @tactics.conj_tac), t1652), @tactics.all_tac])
  let t1622 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1621 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1620 = @tactics.match_mp_tac(@common.thm("EXP_LE_1"))
  let t1619 = @simp.asm_rewrite_tac(@list.List([]))
  let t1618 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(0 < (x : Num)) == (1 <= x)"))]))
  let t1617 = @simp.asm_rewrite_tac(@list.List([]))
  let t1616 = @tactics.use_then("xneq0", fn(x1614 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_10 = x1614
    dump_gm_info(xneq0_10, "x")
  })
  let t1613 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")]))
  let t1623 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 0 < x + (y : Num)"))), t1613), t1616), t1617), t1618), t1619), t1620), t1621), t1622), @tactics.all_tac])
  let t1612 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t1611 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1905 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1) + ff(to_fformat(fmt, greatest_e(fmt, x)), fround(to_fformat(fmt, greatest_e(fmt, x)), (mode : Roundmode), greatest_r(fmt, x)))")), t1611), t1612), @tactics.conj_tac), t1623), @tactics.conj_tac), t1653), t1654), @pair.let_tac), t1655), t1656), t1657), t1659), t1660), t1662), t1663), t1664), t1669), t1672), t1677), t1689), t1695), t1696), t1710), t1711), t1714), t1717), t1720), t1723), t1724), t1725), t1728), t1729), t1732), t1735), t1736), @int.asm_arith_tac), t1904])
  let t1610 = @tactics.use_then("froundfixed", fn(x1607 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundfixed_3 = x1607
    let t1609 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))"), @fixed_thms.thm("FIXED_FF_LE")))(froundfixed_3)
    @tactics.disj_cases_tac(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (y : Num) → x < y || x == y")))(t1609))
  })
  let t1605 = @simp.asm_rewrite_tac(@list.List([]))
  let t1604 = @tactics.use_then("xneq0", fn(x1602 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_9 = x1602
    dump_gr_info(xneq0_9, "x")
  })
  let t1606 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_IS_FIXED")), t1604), t1605), @int.asm_arith_tac), @tactics.all_tac])
  let t1601 = @tactics.subgoal_then(@term_syntax.parse_term("is_fixed(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), fround(to_fformat(fmt, greatest_e(fmt, x)), (mode : Roundmode), greatest_r(fmt, x)))"), (x1598 : @kernel.Thm) => @tactics.label_tac("froundfixed", x1598))
  let t1596 = @simp.rewrite_tac(@list.List([@float.thm("is_float")]))
  let t1590 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t1588 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1589 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1588))]))
  let t1587 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x1585 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x1585
    dump_gm_info(xneq0_8, "x")
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t1584 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) + 1 == flr((fmt : Flformat))"), fn(x1582 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x1582
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t1581 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1579 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1580 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1579)]))
  let t1577 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1578 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1577))]))
  let t1576 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1575 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1574 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1573 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1572 = @simp.asm_rewrite_tac(@list.List([]))
  let t1570 = @simp.asm_rewrite_tac(@list.List([]))
  let t1569 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1568 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1566 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_RADIX_NE_0"))
  let t1567 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr(to_fformat((fmt : Flformat), (e : Int))))"), @common.thm("IPOW_ADD_EXP")))(t1566)]))
  let t1564 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_PREC_LT_0"))
  let t1565 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr(to_fformat((fmt : Flformat), (e : Int)))"), @common.thm("IPOW_EQ_EXP_P")))(t1564))]))
  let t1563 = @simp.asm_rewrite_tac(@list.List([]))
  let t1562 = @tactics.use_then("froundfixed", fn(x1560 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundfixed_2 = x1560
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_FF_REP")))(froundfixed_2)]))
  })
  let t1571 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("frgeq0", fn(x1558 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frgeq0_5 = x1558
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(frgeq0_5)]))
  }), t1562), t1563), t1565), t1567), t1568), t1569), t1570), @tactics.all_tac])
  let t1557 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) == ipow(real_of_num(flr(fmt)), e)"), (x1554 : @kernel.Thm) => @tactics.label_tac("froundeq", x1554))
  let t1552 = @tactics.use_then("mgeq0", fn(x1547 : @kernel.Thm) -> (@tactics.Tactic) {
    let mgeq0_2 = x1547
    @tactics.use_then("frgeq0", fn(x1549 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let frgeq0_4 = x1549
      let t1551 = @bool.conj(mgeq0_2, frgeq0_4)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → abs(x + y) == x + y")))(t1551)]))
    })
  })
  let t1543 = @simp.asm_rewrite_tac(@list.List([]))
  let t1542 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t1544 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t1542), t1543)
  let t1541 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1540 = @tactics.use_then("xgreq", fn(x1538 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_3 = x1538
    @simp.rewrite_tac(@list.List([xgreq_3]))
  })
  let t1537 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1545 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x1535 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x1535
    dump_gr_info(xneq0_7, "x")
  }), t1537), t1540), t1541), @int.asm_arith_tac), t1544])
  let t1546 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0")), @tactics.conj_tac), t1545), @tactics.all_tac])
  let t1534 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real))"), (x1531 : @kernel.Thm) => @tactics.label_tac("frgeq0", x1531))
  let t1528 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1527 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1529 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1527), t1528), @int.arith_tac), @tactics.all_tac])
  let t1526 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x1523 : @kernel.Thm) => @tactics.label_tac("mgeq0", x1523))
  let t1521 = @simp.asm_rewrite_tac(@list.List([]))
  let t1520 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1518 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_0")]))
  let t1517 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) - 1 < x) == (0 < x)"))]))
  let t1516 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LE_2")]))
  let t1519 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_EXP")])), t1516), @tactics.disj1_tac), t1517), t1518), @tactics.all_tac])
  let t1514 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1513 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1512 = @tactics.match_mp_tac(@common.thm("EXP_LE_1"))
  let t1515 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (x : Num) → 0 < x"))), t1512), t1513), t1514), @tactics.all_tac])
  let t1511 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t1510 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) + int_of_num(1)"))
  let t1591 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1)")), t1510), t1511), @tactics.conj_tac), t1515), @tactics.conj_tac), t1519), t1520), @pair.let_tac), t1521), t1526), t1529), t1534), t1546), t1552), t1557), t1571), t1572), t1573), t1574), t1575), t1576), t1578), t1580), t1581), t1584), t1587), t1589), t1590), @int.arith_tac)
  let t1509 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1507 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1508 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1507)]))
  let t1505 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1506 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1505))]))
  let t1504 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1503 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1502 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t1501 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) + y == (x + real_of_num(1)) * y"))]))
  let t1500 = @simp.asm_rewrite_tac(@list.List([]))
  let t1498 = @simp.asm_rewrite_tac(@list.List([]))
  let t1497 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1496 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1494 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_RADIX_NE_0"))
  let t1495 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(fr(to_fformat((fmt : Flformat), (e : Int))))"), @common.thm("IPOW_ADD_EXP")))(t1494)]))
  let t1492 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FFORMAT_PREC_LT_0"))
  let t1493 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("fr(to_fformat((fmt : Flformat), (e : Int)))"), @common.thm("IPOW_EQ_EXP_P")))(t1492))]))
  let t1491 = @simp.asm_rewrite_tac(@list.List([]))
  let t1490 = @tactics.use_then("froundfixed", fn(x1488 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundfixed_1 = x1488
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_FF_REP")))(froundfixed_1)]))
  })
  let t1499 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("frgeq0", fn(x1486 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frgeq0_3 = x1486
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(frgeq0_3)]))
  }), t1490), t1491), t1493), t1495), t1496), t1497), t1498), @tactics.all_tac])
  let t1485 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real)) == ipow(real_of_num(flr(fmt)), e)"), (x1482 : @kernel.Thm) => @tactics.label_tac("froundeq", x1482))
  let t1480 = @tactics.use_then("mgeq0", fn(x1475 : @kernel.Thm) -> (@tactics.Tactic) {
    let mgeq0_1 = x1475
    @tactics.use_then("frgeq0", fn(x1477 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let frgeq0_2 = x1477
      let t1479 = @bool.conj(mgeq0_1, frgeq0_2)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → abs(x + y) == x + y")))(t1479)]))
    })
  })
  let t1471 = @simp.asm_rewrite_tac(@list.List([]))
  let t1470 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t1472 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t1470), t1471)
  let t1469 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1468 = @tactics.use_then("xgreq", fn(x1466 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_2 = x1466
    @simp.rewrite_tac(@list.List([xgreq_2]))
  })
  let t1465 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1473 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x1463 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_6 = x1463
    dump_gr_info(xneq0_6, "x")
  }), t1465), t1468), t1469), @int.asm_arith_tac), t1472])
  let t1474 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0")), @tactics.conj_tac), t1473), @tactics.all_tac])
  let t1462 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real))"), (x1459 : @kernel.Thm) => @tactics.label_tac("frgeq0", x1459))
  let t1456 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1455 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1457 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1455), t1456), @int.arith_tac), @tactics.all_tac])
  let t1454 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x1451 : @kernel.Thm) => @tactics.label_tac("mgeq0", x1451))
  let t1449 = @simp.asm_rewrite_tac(@list.List([]))
  let t1448 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1443 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1444 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → SUC(x - 1) == x")))(t1443)]))
  let t1445 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP"))])), t1444)
  let t1442 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1441 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1440 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t1439 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")]))
  let t1446 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT_RCANCEL")])), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1439), t1440), @tactics.disj1_tac), t1441), t1442), t1445])
  let t1438 = @tactics.exists_tac(@term_syntax.parse_term("flr((fmt : Flformat)) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t1447 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z"))), t1438), @tactics.conj_tac), t1446), @tactics.all_tac])
  let t1436 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1435 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1434 = @tactics.match_mp_tac(@common.thm("EXP_LE_1"))
  let t1433 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (x : Num) → 0 < x")))
  let t1432 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) + 1"))]))
  let t1431 = @simp.asm_rewrite_tac(@list.List([]))
  let t1430 = @tactics.use_then("xneq0", fn(x1428 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_5 = x1428
    dump_gm_info(xneq0_5, "x")
  })
  let t1437 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")])), t1430), t1431), t1432), t1433), t1434), t1435), t1436), @tactics.all_tac])
  let t1427 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t1426 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1592 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(greatest_m((fmt : Flformat), (x : Real)) + 1) * EXP(flr(fmt), flp(fmt) - 1)")), t1426), t1427), @tactics.conj_tac), t1437), @tactics.conj_tac), t1447), t1448), @pair.let_tac), t1449), t1454), t1457), t1462), t1474), t1480), t1485), t1499), t1500), t1501), t1502), t1503), t1504), t1506), t1508), t1509), t1591])
  let t1593 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) < flr(fmt) - 1")), t1592)
  let t1425 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1424 = @tactics.use_then("fmteq", fn(x1422 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq_2 = x1422
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteq_2)]))
  })
  let t1421 = @tactics.use_then("xgreq", fn(x1419 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x1419
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t1418 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1417 = @tactics.use_then("xneq0", fn(x1415 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x1415
    dump_gr_info(xneq0_4, "x")
  })
  let t1414 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_IS_FIXED"))
  let t1413 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_FF_REP"))
  let t1412 = @tactics.use_then("fmteqe", fn(x1410 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqe = x1410
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqe)]))
  })
  let t1409 = @tactics.use_then("fmteqp", fn(x1407 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqp_1 = x1407
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqp_1)]))
  })
  let t1406 = @tactics.use_then("fmteqr", fn(x1404 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqr_1 = x1404
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqr_1)]))
  })
  let t1403 = @tactics.use_then("fmteq", fn(x1401 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq_1 = x1401
    @simp.rewrite_tac(@list.List([fmteq_1]))
  })
  let t1400 = dump_flformat_conv(@term_syntax.parse_term("(e : Int)"))
  let t1399 = @tactics.use_then("frgeq0", fn(x1386 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frgeq0_1 = x1386
    @simp.gen_rewrite_tac(fn(x1398 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1394 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x1388 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1389 = @equal.rator_conv(x1388)
          fn(x1390 : @kernel.Term) -> @kernel.Thm raise {
            s1389(x1390)
          }
        })((fn(x1391 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1392 = @equal.rand_conv(x1391)
          fn(x1393 : @kernel.Term) -> @kernel.Thm raise {
            s1392(x1393)
          }
        })(x1394))
      })((fn(x1395 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1396 = @equal.once_depth_conv(x1395)
        fn(x1397 : @kernel.Term) -> @kernel.Thm raise {
          s1396(x1397)
        }
      })(x1398))
    }, @list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(frgeq0_1)]))
  })
  let t1385 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_EQ_ADD_LCANCEL")]))
  let t1384 = @tactics.use_then("mgeq0", fn(x1379 : @kernel.Thm) -> (@tactics.Tactic) {
    let mgeq0 = x1379
    @tactics.use_then("frgeq0", fn(x1381 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let frgeq0 = x1381
      let t1383 = @bool.conj(mgeq0, frgeq0)
      @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → abs(x + y) == x + y")))(t1383)]))
    })
  })
  let t1375 = @simp.asm_rewrite_tac(@list.List([]))
  let t1374 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t1376 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t1374), t1375)
  let t1373 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t1372 = @tactics.use_then("xgreq", fn(x1370 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x1370
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t1369 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t1377 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x1367 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x1367
    dump_gr_info(xneq0_3, "x")
  }), t1369), t1372), t1373), @int.asm_arith_tac), t1376])
  let t1378 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0")), @tactics.conj_tac), t1377), @tactics.all_tac])
  let t1366 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= fround(to_fformat((fmt : Flformat), (e : Int)), (mode : Roundmode), (y : Real))"), (x1363 : @kernel.Thm) => @tactics.label_tac("frgeq0", x1363))
  let t1360 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t1359 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t1361 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1359), t1360), @int.arith_tac), @tactics.all_tac])
  let t1358 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x1355 : @kernel.Thm) => @tactics.label_tac("mgeq0", x1355))
  let t1353 = @simp.asm_rewrite_tac(@list.List([]))
  let t1352 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Int) - int_of_num(1) + ((e : Int) - i + int_of_num(1)) == e"))]))
  let t1350 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1351 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t1350)]))
  let t1349 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t1347 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1348 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t1347))]))
  let t1346 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t1345 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + (y : Real)) * (z : Real) == x * z + y * z"))]))
  let t1344 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t1343 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1338 = @simp.rewrite_rule(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))(thm_store.get("FLFORMAT_PREC_LT_0"))
  let t1339 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("(0 < (x : Num)) == (SUC(x - 1) == x)"))]))(t1338)]))
  let t1337 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP"))]))
  let t1335 = @simp.rewrite_rule(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))(thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t1336 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) == (x - 1 + 1 == x)"))]))(t1335)]))
  let t1340 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) - 1) * (z : Num) + z == (n - 1 + 1) * z"))])), t1336), t1337), t1339)
  let t1334 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("ff(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), fround(to_fformat(fmt, greatest_e(fmt, x)), (mode : Roundmode), greatest_r(fmt, x))) < EXP(fr(to_fformat(fmt, greatest_e(fmt, x))), fp(to_fformat(fmt, greatest_e(fmt, x))) - 1)"))]))
  let t1333 = @tactics.use_then("fmteq", fn(x1331 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq = x1331
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteq)]))
  })
  let t1330 = @tactics.use_then("fmteqp", fn(x1328 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqp = x1328
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqp)]))
  })
  let t1327 = @tactics.use_then("fmteqr", fn(x1325 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqr = x1325
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqr)]))
  })
  let t1324 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1323 = @simp.asm_rewrite_tac(@list.List([]))
  let t1341 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("LET_ADD2")), t1323), t1324), t1327), t1330), t1333), t1334), t1340])
  let t1322 = @tactics.exists_tac(@term_syntax.parse_term("(flr((fmt : Flformat)) - 1) * EXP(flr(fmt), flp(fmt) - 1) + EXP(flr(fmt), flp(fmt) - 1)"))
  let t1321 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z")))
  let t1319 = @tactics.use_then("xneq0", fn(x1317 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x1317
    dump_gm_info(xneq0_2, "x")
  })
  let t1320 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL")])), @tactics.disj1_tac), t1319), @int.asm_arith_tac), @tactics.all_tac])
  let t1342 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1) <= (flr(fmt) - 1) * EXP(flr(fmt), flp(fmt) - 1)"), (x1314 : @kernel.Thm) => @tactics.label_tac("mtimes", x1314)), t1320), t1321), t1322), @tactics.conj_tac), t1341), @tactics.all_tac])
  let t1311 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t1310 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t1309 = @tactics.match_mp_tac(@common.thm("EXP_LE_1"))
  let t1308 = @simp.asm_rewrite_tac(@list.List([]))
  let t1307 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(0 < (x : Num)) == (1 <= x)"))]))
  let t1306 = @simp.asm_rewrite_tac(@list.List([]))
  let t1305 = @tactics.use_then("xneq0", fn(x1303 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x1303
    dump_gm_info(xneq0_1, "x")
  })
  let t1302 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")]))
  let t1312 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 0 < x + (y : Num)"))), t1302), t1305), t1306), t1307), t1308), t1309), t1310), t1311), @tactics.all_tac])
  let t1301 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t1300 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t1594 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1) + ff(to_fformat(fmt, greatest_e(fmt, x)), fround(to_fformat(fmt, greatest_e(fmt, x)), (mode : Roundmode), greatest_r(fmt, x)))")), t1300), t1301), @tactics.conj_tac), t1312), @tactics.conj_tac), t1342), t1343), @pair.let_tac), t1344), t1345), t1346), t1348), t1349), t1351), t1352), t1353), t1358), t1361), t1366), t1378), t1384), t1385), t1399), t1400), t1403), t1406), t1409), t1412), t1413), t1414), t1417), t1418), t1421), t1424), t1425), @int.asm_arith_tac), t1593])
  let t1299 = @tactics.use_then("froundfixed", fn(x1296 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundfixed = x1296
    let t1298 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))"), @fixed_thms.thm("FIXED_FF_LE")))(froundfixed)
    @tactics.disj_cases_tac(@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (y : Num) → x < y || x == y")))(t1298))
  })
  let t1294 = @simp.asm_rewrite_tac(@list.List([]))
  let t1293 = @tactics.use_then("xneq0", fn(x1291 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x1291
    dump_gr_info(xneq0, "x")
  })
  let t1295 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_IS_FIXED")), t1293), t1294), @int.asm_arith_tac), @tactics.all_tac])
  let t1290 = @tactics.subgoal_then(@term_syntax.parse_term("is_fixed(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), fround(to_fformat(fmt, greatest_e(fmt, x)), (mode : Roundmode), greatest_r(fmt, x)))"), (x1287 : @kernel.Thm) => @tactics.label_tac("froundfixed", x1287))
  let t1595 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("is_float")])), t1290), t1295), t1299), t1594), @tactics.all_tac])
  let t1285 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t1284 = @tactics.disch_then((x1281 : @kernel.Thm) => @tactics.label_tac("xneq0", x1281))
  let t1906 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1284), t1285), t1595), t1596), t1601), t1606), t1610), t1905)
  thm_store.set("FLOAT_RD_IS_FLOAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ mode : Roundmode, !(x == real_of_num(0)) → is_float(fmt, flround(fmt, mode, x))"), t1906))
}

///|
/// CLOSER_BETWEEN_3
fn step_47() -> Unit raise {
  let t1907 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t1908 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1907), @int.arith_tac)
  thm_store.set("CLOSER_BETWEEN_3", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, x < y && y <= a → closer(y, x, a)"), t1908))
}

///|
/// CLOSER_BETWEEN_4
fn step_48() -> Unit raise {
  let t1909 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t1910 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1909), @int.arith_tac)
  thm_store.set("CLOSER_BETWEEN_4", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, ∀ z : Real, closer(x, y, a) && (closer(z, x, a) || !closer(x, z, a)) → closer(z, y, a)"), t1910))
}

///|
/// CLOSER_BETWEEN_5
fn step_49() -> Unit raise {
  let t1911 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t1912 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1911), @int.arith_tac)
  thm_store.set("CLOSER_BETWEEN_5", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, a <= y && y < x → closer(y, x, a)"), t1912))
}

///|
/// fl_is_closest
fn step_50() -> Unit raise {
  thm_store.set("fl_is_closest", @define.define_(@term_syntax.parse_term("(fl_is_closest : (Flformat, Real, Real) -> Bool)((fmt : Flformat), (x : Real), (y : Real)) == (∀ s : Real, is_float(fmt, s) && !(s == y) → closer(y, s, x) || !closer(s, y, x))")))
}

///|
/// FLOAT_RD_NEAREST_CLOSEST
fn step_51() -> Unit raise {
  let t2580 = @tactics.use_then("sneq", fn(x2578 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sneq_1 = x2578
    @simp.rewrite_tac(@list.List([sneq_1]))
  })
  let t2577 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"))]))
  let t2576 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))]))
  let t2575 = @tactics.use_then("xgreq", fn(x2573 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_23 = x2573
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_23)]))
  })
  let t2572 = @tactics.use_then("froundeq", fn(x2570 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_15 = x2570
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_15)]))
  })
  let t2569 = @tactics.use_then("sgegm", fn(x2567 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgegm_5 = x2567
    @simp.rewrite_tac(@list.List([sgegm_5]))
  })
  let t2566 = @tactics.use_then("snormed", fn(x2564 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let snormed_1 = x2564
    @simp.rewrite_tac(@list.List([@equal.gsym(snormed_1)]))
  })
  let t2581 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real)) == (-(real_of_num(greatest_m((fmt : Flformat), (s : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, s))) + x == -(real_of_num(greatest_m(fmt, s)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, s))) + y)"))])), t2566), t2569), t2572), t2575), t2576), t2577), t2580)
  let t2563 = @tactics.use_then("sgrfixed", fn(x2561 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgrfixed_1 = x2561
    @simp.rewrite_tac(@list.List([sgrfixed_1]))
  })
  let t2560 = @tactics.use_then("sgegm", fn(x2558 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgegm_4 = x2558
    @simp.rewrite_tac(@list.List([@equal.gsym(sgegm_4)]))
  })
  let t2557 = @simp.asm_rewrite_tac(@list.List([]))
  let t2556 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2582 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t2556), t2557), t2560), t2563), t2581])
  let t2555 = @tactics.use_then("closest", fn(x2553 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_7 = x2553
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_7))
  })
  let t2552 = @tactics.use_then("froundeq", fn(x2550 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_14 = x2550
    @simp.rewrite_tac(@list.List([froundeq_14]))
  })
  let t2549 = @tactics.use_then("xgreq", fn(x2547 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_22 = x2547
    @simp.rewrite_tac(@list.List([xgreq_22]))
  })
  let t2546 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t2545 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t2544 = @tactics.use_then("xgrleq", fn(x2539 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_7 = x2539
    let t2542 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_7)
    let t2543 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2542)
    @tactics.choose_then((x2541 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2541))(t2543)
  })
  let t2538 = @tactics.use_then("xgreq", fn(x2536 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_21 = x2536
    @simp.rewrite_tac(@list.List([xgreq_21]))
  })
  let t2535 = @tactics.use_then("xneq0", fn(x2533 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_19 = x2533
    dump_gr_info(xneq0_19, "x")
  })
  let t2532 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2531 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2530 = @simp.asm_rewrite_tac(@list.List([]))
  let t2529 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2528 = @tactics.use_then("sgegm", fn(x2526 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgegm_3 = x2526
    @simp.rewrite_tac(@list.List([sgegm_3]))
  })
  let t2525 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t2524 = @tactics.use_then("sfloat", fn(x2517 : @kernel.Thm) -> (@tactics.Tactic) {
    let sfloat_1 = x2517
    @tactics.use_then("sleq0", fn(x2519 : @kernel.Thm) -> (@tactics.Tactic) {
      let sleq0_1 = x2519
      @tactics.use_then("sneq0", fn(x2521 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let sneq0 = x2521
        let t2523 = @bool.conj(sneq0, sleq0_1)
        float_normalize(sfloat_1, @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((s : Real) == real_of_num(0)) && s <= real_of_num(0) → !(real_of_num(0) <= s)")))(t2523), "s")
      })
    })
  })
  let t2513 = @simp.asm_rewrite_tac(@list.List([]))
  let t2514 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("xgmeq", fn(x2511 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_11 = x2511
    @simp.rewrite_tac(@list.List([@equal.gsym(xgmeq_11)]))
  }), t2513), @int.asm_arith_tac)
  let t2510 = @simp.asm_rewrite_tac(@list.List([]))
  let t2515 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xgmeq", fn(x2508 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_10 = x2508
    @simp.rewrite_tac(@list.List([@equal.gsym(xgmeq_10)]))
  }), t2510), @int.asm_arith_tac), t2514])
  let t2507 = @simp.asm_rewrite_tac(@list.List([]))
  let t2506 = @tactics.use_then("xgmeq", fn(x2504 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_9 = x2504
    @simp.rewrite_tac(@list.List([xgmeq_9]))
  })
  let t2503 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t2502 = @tactics.use_then("xneq0", fn(x2500 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_18 = x2500
    dump_gm_info(xneq0_18, "x")
  })
  let t2499 = @tactics.use_then("sleq0", fn(x2497 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sleq0 = x2497
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(s : Real) <= real_of_num(0) → abs(s) == -s")))(sleq0)]))
  })
  let t2496 = @simp.asm_rewrite_tac(@list.List([]))
  let t2516 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), t2496), t2499), t2502), t2503), t2506), t2507), @tactics.conj_tac), t2515), @tactics.all_tac])
  let t2495 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (s : Real)) == (e : Int) && greatest_m(fmt, s) == (m : Num)"), (x2492 : @kernel.Thm) => @tactics.label_tac("sgegm", x2492))
  let t2488 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t2487 = @tactics.use_then("xgmgeq1", fn(x2485 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmgeq1_1 = x2485
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (m' : Num) → 0 < m'")))(xgmgeq1_1)]))
  })
  let t2484 = @tactics.use_then("xgmeq", fn(x2482 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_8 = x2482
    @simp.rewrite_tac(@list.List([xgmeq_8]))
  })
  let t2481 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t2480 = @tactics.use_then("xneq0", fn(x2478 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_17 = x2478
    dump_gm_info(xneq0_17, "x")
  })
  let t2477 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t2476 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2489 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (x : Real) → -x < real_of_num(0)"))), t2476), t2477), t2480), t2481), t2484), t2487), t2488), @int.asm_arith_tac])
  let t2475 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)))"))
  let t2474 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, y < real_of_num(0) && (s : Real) <= y → s < real_of_num(0)")))
  let t2490 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Real) < real_of_num(0) → !(s == real_of_num(0))"))), t2474), t2475), @tactics.conj_tac), t2489), @tactics.all_tac])
  let t2473 = @tactics.subgoal_then(@term_syntax.parse_term("!((s : Real) == real_of_num(0))"), (x2470 : @kernel.Thm) => @tactics.label_tac("sneq0", x2470))
  let t2466 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t2465 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t2464 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t2467 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → -x <= real_of_num(0)"))), t2464), t2465), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t2466)])
  let t2463 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)))"))
  let t2468 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t2463), @tactics.conj_tac), t2467), @tactics.all_tac])
  let t2462 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Real) <= real_of_num(0)"), (x2459 : @kernel.Thm) => @tactics.label_tac("sleq0", x2459))
  let t2454 = @simp.asm_rewrite_tac(@list.List([]))
  let t2453 = @tactics.use_then("xgreq", fn(x2451 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_20 = x2451
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_20)]))
  })
  let t2450 = @tactics.use_then("froundeq", fn(x2448 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_13 = x2448
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_13)]))
  })
  let t2455 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")])), t2450), t2453), t2454)
  let t2447 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FINF_IN_FIXED")]))
  let t2456 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@fixed_thms.thm("FIXED_NEG_SYM"))])), t2447), t2455])
  let t2446 = @tactics.use_then("closest", fn(x2444 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_6 = x2444
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_6))
  })
  let t2443 = @tactics.use_then("froundeq", fn(x2441 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_12 = x2441
    @simp.rewrite_tac(@list.List([froundeq_12]))
  })
  let t2440 = @tactics.use_then("xgreq", fn(x2438 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_19 = x2438
    @simp.rewrite_tac(@list.List([xgreq_19]))
  })
  let t2437 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t2436 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t2435 = @tactics.use_then("xgrleq", fn(x2430 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_6 = x2430
    let t2433 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_6)
    let t2434 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2433)
    @tactics.choose_then((x2432 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2432))(t2434)
  })
  let t2429 = @tactics.use_then("xgreq", fn(x2427 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_18 = x2427
    @simp.rewrite_tac(@list.List([xgreq_18]))
  })
  let t2426 = @tactics.use_then("xneq0", fn(x2424 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_16 = x2424
    dump_gr_info(xneq0_16, "x")
  })
  let t2423 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2422 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) - (y : Real) - (x + (z : Real)) == -y - z"))]))
  let t2421 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2420 = @simp.asm_rewrite_tac(@list.List([]))
  let t2419 = @tactics.use_then("xnormed", fn(x2417 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_7 = x2417
    @simp.once_rewrite_tac(@list.List([xnormed_7]))
  })
  let t2416 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2415 = @simp.asm_rewrite_tac(@list.List([]))
  let t2413 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2414 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2413), @int.arith_tac), @tactics.all_tac])
  let t2457 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == -finf(to_fformat(fmt, e))")), t2414), t2415), t2416), t2419), t2420), t2421), t2422), t2423), t2426), t2429), t2435), t2436), t2437), t2440), t2443), t2446), @tactics.conj_tac), t2456), @tactics.all_tac])
  let t2412 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == -(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) - finf(to_fformat(fmt, e))"))
  let t2404 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == -finf(to_fformat(fmt, e)))"))]))
  let t2403 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))]))
  let t2402 = @tactics.use_then("xgreq", fn(x2400 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_17 = x2400
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_17)]))
  })
  let t2399 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"))]))
  let t2398 = @tactics.use_then("froundeq", fn(x2396 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_11 = x2396
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_11)]))
  })
  let t2405 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")])), t2398), t2399), t2402), t2403), t2404)
  let t2406 = @list.List([@simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FINF_IN_FIXED")])), t2405])
  let t2395 = @tactics.use_then("closest", fn(x2393 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_5 = x2393
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_5))
  })
  let t2392 = @tactics.use_then("froundeq", fn(x2390 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_10 = x2390
    @simp.rewrite_tac(@list.List([froundeq_10]))
  })
  let t2389 = @tactics.use_then("xgrleq", fn(x2384 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_5 = x2384
    let t2387 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_5)
    let t2388 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2387)
    @tactics.choose_then((x2386 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2386))(t2388)
  })
  let t2383 = @tactics.use_then("xgreq", fn(x2381 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_16 = x2381
    @simp.rewrite_tac(@list.List([xgreq_16]))
  })
  let t2380 = @tactics.use_then("xneq0", fn(x2378 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_15 = x2378
    dump_gr_info(xneq0_15, "x")
  })
  let t2377 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2376 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) - (y : Real) - (x + (z : Real)) == -y - z"))]))
  let t2375 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2372 = @kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))
  let t2373 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t2372)
  let t2374 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")), t2373))]))
  let t2371 = @tactics.use_then("xnormed", fn(x2369 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_6 = x2369
    @simp.once_rewrite_tac(@list.List([xnormed_6]))
  })
  let t2407 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t2371), t2374), t2375), t2376), t2377), t2380), t2383), t2389), t2392), t2395), @tactics.conj_tac), t2406)
  let t2368 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2408 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2368), @int.arith_tac), t2407])
  let t2409 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == -finf(to_fformat(fmt, e))")), t2408)
  let t2367 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t2366 = @tactics.use_then("ypleq0", fn(x2364 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypleq0 = x2364
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → x == -abs(x)")))(ypleq0)]))
  })
  let t2363 = @tactics.use_then("xgreq", fn(x2361 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_15 = x2361
    @simp.rewrite_tac(@list.List([xgreq_15]))
  })
  let t2359 = @tactics.use_then("xgmbig1", fn(x2357 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmbig1_3 = x2357
    @simp.rewrite_tac(@list.List([xgmbig1_3]))
  })
  let t2356 = @tactics.use_then("xgmeq", fn(x2354 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_7 = x2354
    @simp.rewrite_tac(@list.List([xgmeq_7]))
  })
  let t2352 = @kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)"))
  let t2353 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t2352))]))
  let t2351 = @tactics.use_then("xneq0", fn(x2349 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_14 = x2349
    dump_gm_info(xneq0_14, "x")
  })
  let t2348 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) <= -(y : Real)) == (y <= x)"))]))
  let t2347 = @tactics.use_then("xlt0", fn(x2345 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xlt0_2 = x2345
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → x == -abs(x)")))(xlt0_2)]))
  })
  let t2344 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + (y : Real) <= real_of_num(0)) == (x <= -y)"))]))
  let t2343 = @simp.asm_rewrite_tac(@list.List([]))
  let t2342 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t2360 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xgreq", fn(x2340 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_14 = x2340
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_14)]))
  }), t2342), t2343), t2344), t2347), t2348), t2351), t2353), t2356), t2359), @tactics.all_tac])
  let t2339 = @tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) <= real_of_num(0)"), (x2336 : @kernel.Thm) => @tactics.label_tac("ypleq0", x2336))
  let t2334 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t2333 = @tactics.use_then("xneq0", fn(x2331 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_13 = x2331
    dump_gr_info(xneq0_13, "x")
  })
  let t2330 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + (y : Real) <= x + (z : Real)) == (y <= z)"))]))
  let t2329 = @simp.asm_rewrite_tac(@list.List([]))
  let t2328 = @tactics.use_then("xnormed", fn(x2326 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_5 = x2326
    @simp.once_rewrite_tac(@list.List([xnormed_5]))
  })
  let t2325 = @simp.asm_rewrite_tac(@list.List([]))
  let t2410 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_3")), t2325), t2328), t2329), t2330), t2333), t2334), t2339), t2360), t2363), t2366), t2367), @int.asm_arith_tac), t2409])
  let t2324 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) - finf(to_fformat(fmt, e))"))
  let t2411 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_4"))), t2324), @tactics.conj_tac), t2410), @tactics.all_tac])
  let t2323 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) < -(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) - finf(to_fformat(fmt, e))"))
  let t2315 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == real_of_num(0))"))]))
  let t2314 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))]))
  let t2313 = @tactics.use_then("xgreq", fn(x2311 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_13 = x2311
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_13)]))
  })
  let t2310 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"))]))
  let t2309 = @tactics.use_then("froundeq", fn(x2307 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_9 = x2307
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_9)]))
  })
  let t2316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")])), t2309), t2310), t2313), t2314), t2315)
  let t2317 = @list.List([@simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_ZERO_IN_FIXED")])), t2316])
  let t2306 = @tactics.use_then("closest", fn(x2304 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_4 = x2304
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_4))
  })
  let t2303 = @tactics.use_then("froundeq", fn(x2301 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_8 = x2301
    @simp.rewrite_tac(@list.List([froundeq_8]))
  })
  let t2300 = @tactics.use_then("xgrleq", fn(x2295 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_4 = x2295
    let t2298 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_4)
    let t2299 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2298)
    @tactics.choose_then((x2297 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2297))(t2299)
  })
  let t2294 = @tactics.use_then("xgreq", fn(x2292 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_12 = x2292
    @simp.rewrite_tac(@list.List([xgreq_12]))
  })
  let t2291 = @tactics.use_then("xneq0", fn(x2289 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_12 = x2289
    dump_gr_info(xneq0_12, "x")
  })
  let t2288 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2287 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) - (x + (z : Real)) == real_of_num(0) - z"))]))
  let t2286 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2283 = @kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))
  let t2284 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t2283)
  let t2285 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")), t2284))]))
  let t2282 = @tactics.use_then("xnormed", fn(x2280 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_4 = x2280
    @simp.once_rewrite_tac(@list.List([xnormed_4]))
  })
  let t2318 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t2282), t2285), t2286), t2287), t2288), t2291), t2294), t2300), t2303), t2306), @tactics.conj_tac), t2317)
  let t2279 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2319 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2279), @int.arith_tac), t2318])
  let t2320 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == real_of_num(0)")), t2319)
  let t2278 = @tactics.use_then("xgmbig1", fn(x2276 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmbig1_2 = x2276
    @simp.rewrite_tac(@list.List([xgmbig1_2]))
  })
  let t2275 = @tactics.use_then("xgmeq", fn(x2273 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_6 = x2273
    @simp.rewrite_tac(@list.List([xgmeq_6]))
  })
  let t2271 = @kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)"))
  let t2272 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t2271))]))
  let t2270 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) <= -(y : Real)) == (y <= x)"))]))
  let t2269 = @tactics.use_then("xlt0", fn(x2267 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xlt0_1 = x2267
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real)) → x == -abs(x)")))(xlt0_1)]))
  })
  let t2266 = @tactics.use_then("xneq0", fn(x2263 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_11 = x2263
    let t2265 = dump_gm_info(xneq0_11, "x")
    @tactics.then_tac(dump_ge_info(xneq0_11, "x"), t2265)
  })
  let t2262 = @simp.asm_rewrite_tac(@list.List([]))
  let t2321 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_5")), t2262), t2266), t2269), t2270), t2272), t2275), t2278), t2320])
  let t2261 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)))"))
  let t2322 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_4"))), t2261), @tactics.conj_tac), t2321), @tactics.all_tac])
  let t2260 = @class.asm_cases_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) < (s : Real)"))
  let t2259 = @tactics.disch_then((x2258 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sfloat", "sneq"]), x2258))
  let t2257 = @simp.rewrite_tac(@list.List([thm_store.get("fl_is_closest")]))
  let t2256 = @simp.rewrite_tac(@list.List([]))
  let t2255 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) + fround(to_fformat(fmt, e), To_near, (y : Real))"))
  let t2254 = @tactics.use_then("xneq0", fn(x2250 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0_10 = x2250
    @tactics.use_then("xlt0", fn(x2252 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let xlt0 = x2252
      real_normalize(xneq0_10, xlt0, "x")
    })
  })
  let t2583 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("xlt0", @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))), t2254), t2255), t2256), t2257), @tactics.gen_tac), t2259), t2260), t2322), t2323), t2411), t2412), t2457), t2462), t2468), t2473), t2490), t2495), t2516), t2524), t2525), t2528), t2529), t2530), t2531), t2532), t2535), t2538), t2544), t2545), t2546), t2549), t2552), t2555), @tactics.conj_tac), t2582)
  let t2247 = @tactics.use_then("sneq", fn(x2245 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sneq = x2245
    @simp.rewrite_tac(@list.List([sneq]))
  })
  let t2244 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"))]))
  let t2243 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))]))
  let t2242 = @tactics.use_then("xgreq", fn(x2240 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_11 = x2240
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_11)]))
  })
  let t2239 = @tactics.use_then("froundeq", fn(x2237 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_7 = x2237
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_7)]))
  })
  let t2236 = @tactics.use_then("sgegm", fn(x2234 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgegm_2 = x2234
    @simp.rewrite_tac(@list.List([sgegm_2]))
  })
  let t2233 = @tactics.use_then("snormed", fn(x2231 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let snormed = x2231
    @simp.rewrite_tac(@list.List([@equal.gsym(snormed)]))
  })
  let t2248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real)) == (real_of_num(greatest_m((fmt : Flformat), (s : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, s)) + x == real_of_num(greatest_m(fmt, s)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, s)) + y)"))])), t2233), t2236), t2239), t2242), t2243), t2244), t2247)
  let t2230 = @tactics.use_then("sgrfixed", fn(x2228 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgrfixed = x2228
    @simp.rewrite_tac(@list.List([sgrfixed]))
  })
  let t2227 = @tactics.use_then("sgegm", fn(x2225 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgegm_1 = x2225
    @simp.rewrite_tac(@list.List([@equal.gsym(sgegm_1)]))
  })
  let t2224 = @simp.asm_rewrite_tac(@list.List([]))
  let t2223 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2249 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t2223), t2224), t2227), t2230), t2248])
  let t2222 = @tactics.use_then("closest", fn(x2220 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_3 = x2220
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_3))
  })
  let t2219 = @tactics.use_then("froundeq", fn(x2217 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_6 = x2217
    @simp.rewrite_tac(@list.List([froundeq_6]))
  })
  let t2216 = @tactics.use_then("xgreq", fn(x2214 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_10 = x2214
    @simp.rewrite_tac(@list.List([xgreq_10]))
  })
  let t2213 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t2212 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t2211 = @tactics.use_then("xgrleq", fn(x2206 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_3 = x2206
    let t2209 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_3)
    let t2210 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2209)
    @tactics.choose_then((x2208 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2208))(t2210)
  })
  let t2205 = @tactics.use_then("xgreq", fn(x2203 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_9 = x2203
    @simp.rewrite_tac(@list.List([xgreq_9]))
  })
  let t2202 = @tactics.use_then("xneq0", fn(x2198 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0_9 = x2198
    @tactics.use_then("xgeq0", fn(x2200 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let _ = x2200
      dump_gr_info(xneq0_9, "x")
    })
  })
  let t2197 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2196 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2195 = @simp.asm_rewrite_tac(@list.List([]))
  let t2194 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2193 = @tactics.use_then("sgegm", fn(x2191 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgegm = x2191
    @simp.rewrite_tac(@list.List([sgegm]))
  })
  let t2190 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t2189 = @tactics.use_then("sfloat", fn(x2185 : @kernel.Thm) -> (@tactics.Tactic) {
    let sfloat = x2185
    @tactics.use_then("sgeq0", fn(x2187 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let sgeq0_1 = x2187
      float_normalize(sfloat, sgeq0_1, "s")
    })
  })
  let t2181 = @simp.asm_rewrite_tac(@list.List([]))
  let t2182 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("xgmeq", fn(x2179 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_5 = x2179
    @simp.rewrite_tac(@list.List([@equal.gsym(xgmeq_5)]))
  }), t2181), @int.asm_arith_tac)
  let t2178 = @simp.asm_rewrite_tac(@list.List([]))
  let t2183 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xgmeq", fn(x2176 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_4 = x2176
    @simp.rewrite_tac(@list.List([@equal.gsym(xgmeq_4)]))
  }), t2178), @int.asm_arith_tac), t2182])
  let t2175 = @simp.asm_rewrite_tac(@list.List([]))
  let t2174 = @tactics.use_then("xgmeq", fn(x2172 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_3 = x2172
    @simp.rewrite_tac(@list.List([xgmeq_3]))
  })
  let t2171 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t2170 = @tactics.use_then("xneq0", fn(x2168 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x2168
    dump_gm_info(xneq0_8, "x")
  })
  let t2167 = @tactics.use_then("sgeq0", fn(x2165 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sgeq0 = x2165
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (s : Real) → abs(s) == s")))(sgeq0)]))
  })
  let t2164 = @simp.asm_rewrite_tac(@list.List([]))
  let t2184 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), t2164), t2167), t2170), t2171), t2174), t2175), @tactics.conj_tac), t2183), @tactics.all_tac])
  let t2163 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (s : Real)) == (e : Int) && greatest_m(fmt, s) == (m : Num)"), (x2160 : @kernel.Thm) => @tactics.label_tac("sgegm", x2160))
  let t2156 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t2155 = @tactics.use_then("xgmgeq1", fn(x2153 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmgeq1 = x2153
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (m' : Num) → 0 < m'")))(xgmgeq1)]))
  })
  let t2152 = @tactics.use_then("xgmeq", fn(x2150 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_2 = x2150
    @simp.rewrite_tac(@list.List([xgmeq_2]))
  })
  let t2149 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t2148 = @tactics.use_then("xneq0", fn(x2146 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x2146
    dump_gm_info(xneq0_7, "x")
  })
  let t2145 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t2157 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), t2145), t2148), t2149), t2152), t2155), t2156), @int.asm_arith_tac])
  let t2144 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t2143 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Real, real_of_num(0) < y && y <= (s : Real) → real_of_num(0) < s")))
  let t2158 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) < (s : Real) → !(s == real_of_num(0))"))), t2143), t2144), @tactics.conj_tac), t2157), @tactics.all_tac])
  let t2142 = @tactics.subgoal_then(@term_syntax.parse_term("!((s : Real) == real_of_num(0))"), (x2139 : @kernel.Thm) => @tactics.label_tac("sneq0", x2139))
  let t2135 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t2134 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t2136 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t2134), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t2135), @int.asm_arith_tac])
  let t2133 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t2137 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t2133), @tactics.conj_tac), t2136), @tactics.all_tac])
  let t2132 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (s : Real)"), (x2129 : @kernel.Thm) => @tactics.label_tac("sgeq0", x2129))
  let t2124 = @simp.asm_rewrite_tac(@list.List([]))
  let t2123 = @tactics.use_then("xgreq", fn(x2121 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_8 = x2121
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_8)]))
  })
  let t2120 = @tactics.use_then("froundeq", fn(x2118 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_5 = x2118
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_5)]))
  })
  let t2125 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")])), t2120), t2123), t2124)
  let t2126 = @list.List([@simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FINF_IN_FIXED")])), t2125])
  let t2117 = @tactics.use_then("closest", fn(x2115 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_2 = x2115
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_2))
  })
  let t2114 = @tactics.use_then("froundeq", fn(x2112 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_4 = x2112
    @simp.rewrite_tac(@list.List([froundeq_4]))
  })
  let t2111 = @tactics.use_then("xgreq", fn(x2109 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_7 = x2109
    @simp.rewrite_tac(@list.List([xgreq_7]))
  })
  let t2108 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t2107 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t2106 = @tactics.use_then("xgrleq", fn(x2101 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_2 = x2101
    let t2104 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_2)
    let t2105 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2104)
    @tactics.choose_then((x2103 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2103))(t2105)
  })
  let t2100 = @tactics.use_then("xgreq", fn(x2098 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_6 = x2098
    @simp.rewrite_tac(@list.List([xgreq_6]))
  })
  let t2097 = @tactics.use_then("xneq0", fn(x2093 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0_6 = x2093
    @tactics.use_then("xgeq0", fn(x2095 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let _ = x2095
      dump_gr_info(xneq0_6, "x")
    })
  })
  let t2092 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2091 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2090 = @simp.asm_rewrite_tac(@list.List([]))
  let t2089 = @tactics.use_then("xnormed", fn(x2087 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_3 = x2087
    @simp.once_rewrite_tac(@list.List([xnormed_3]))
  })
  let t2086 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2085 = @simp.asm_rewrite_tac(@list.List([]))
  let t2083 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2084 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2083), @int.arith_tac), @tactics.all_tac])
  let t2127 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == finf(to_fformat(fmt, e))")), t2084), t2085), t2086), t2089), t2090), t2091), t2092), t2097), t2100), t2106), t2107), t2108), t2111), t2114), t2117), @tactics.conj_tac), t2126), @tactics.all_tac])
  let t2082 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t2074 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == finf(to_fformat(fmt, e)))"))]))
  let t2073 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))]))
  let t2072 = @tactics.use_then("xgreq", fn(x2070 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_5 = x2070
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_5)]))
  })
  let t2069 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"))]))
  let t2068 = @tactics.use_then("froundeq", fn(x2066 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_3 = x2066
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_3)]))
  })
  let t2075 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")])), t2068), t2069), t2072), t2073), t2074)
  let t2076 = @list.List([@simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FINF_IN_FIXED")])), t2075])
  let t2065 = @tactics.use_then("closest", fn(x2063 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest_1 = x2063
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest_1))
  })
  let t2062 = @tactics.use_then("froundeq", fn(x2060 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_2 = x2060
    @simp.rewrite_tac(@list.List([froundeq_2]))
  })
  let t2059 = @tactics.use_then("xgrleq", fn(x2054 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_1 = x2054
    let t2057 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq_1)
    let t2058 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t2057)
    @tactics.choose_then((x2056 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x2056))(t2058)
  })
  let t2053 = @tactics.use_then("xgreq", fn(x2051 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_4 = x2051
    @simp.rewrite_tac(@list.List([xgreq_4]))
  })
  let t2050 = @tactics.use_then("xneq0", fn(x2046 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0_5 = x2046
    @tactics.use_then("xgeq0", fn(x2048 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let _ = x2048
      dump_gr_info(xneq0_5, "x")
    })
  })
  let t2045 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t2044 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t2041 = @kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))
  let t2042 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t2041)
  let t2043 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")), t2042))]))
  let t2040 = @tactics.use_then("xnormed", fn(x2038 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_2 = x2038
    @simp.once_rewrite_tac(@list.List([xnormed_2]))
  })
  let t2077 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t2040), t2043), t2044), t2045), t2050), t2053), t2059), t2062), t2065), @tactics.conj_tac), t2076)
  let t2037 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t2078 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2037), @int.arith_tac), t2077])
  let t2079 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == finf(to_fformat(fmt, e))")), t2078)
  let t2036 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t2035 = @tactics.use_then("ypgeq0", fn(x2033 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypgreq0 = x2033
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(ypgreq0)]))
  })
  let t2032 = @tactics.use_then("xgreq", fn(x2030 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_3 = x2030
    @simp.rewrite_tac(@list.List([xgreq_3]))
  })
  let t2028 = @tactics.use_then("xgmbig1", fn(x2026 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmbig1_1 = x2026
    @simp.rewrite_tac(@list.List([xgmbig1_1]))
  })
  let t2025 = @tactics.use_then("xgmeq", fn(x2023 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_1 = x2023
    @simp.rewrite_tac(@list.List([xgmeq_1]))
  })
  let t2021 = @kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)"))
  let t2022 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t2021))]))
  let t2020 = @tactics.use_then("xneq0", fn(x2018 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x2018
    dump_gm_info(xneq0_4, "x")
  })
  let t2017 = @tactics.use_then("xgeq0", fn(x2015 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgeq0_3 = x2015
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(xgeq0_3)]))
  })
  let t2014 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= (x : Real) - (y : Real)) == (y <= x)"))]))
  let t2013 = @simp.asm_rewrite_tac(@list.List([]))
  let t2012 = @simp.rewrite_tac(@list.List([@float.thm("greatest_r")]))
  let t2029 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xgreq", fn(x2010 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_2 = x2010
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_2)]))
  }), t2012), t2013), t2014), t2017), t2020), t2022), t2025), t2028), @tactics.all_tac])
  let t2009 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)"), (x2006 : @kernel.Thm) => @tactics.label_tac("ypgeq0", x2006))
  let t2004 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t2003 = @tactics.use_then("xneq0", fn(x2001 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x2001
    dump_gr_info(xneq0_3, "x")
  })
  let t2000 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + (y : Real) <= x + (z : Real)) == (y <= z)"))]))
  let t1999 = @simp.asm_rewrite_tac(@list.List([]))
  let t1998 = @tactics.use_then("xnormed", fn(x1996 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_1 = x1996
    @simp.once_rewrite_tac(@list.List([xnormed_1]))
  })
  let t1995 = @simp.asm_rewrite_tac(@list.List([]))
  let t2080 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_5")), t1995), t1998), t1999), t2000), t2003), t2004), t2009), t2029), t2032), t2035), t2036), @int.asm_arith_tac), t2079])
  let t1994 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t2081 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_4"))), t1994), @tactics.conj_tac), t2080), @tactics.all_tac])
  let t1993 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e)) < (s : Real)"))
  let t1985 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == real_of_num(0))"))]))
  let t1984 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))]))
  let t1983 = @tactics.use_then("xgreq", fn(x1981 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x1981
    @simp.rewrite_tac(@list.List([@equal.gsym(xgreq_1)]))
  })
  let t1980 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)"))]))
  let t1979 = @tactics.use_then("froundeq", fn(x1977 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq_1 = x1977
    @simp.rewrite_tac(@list.List([@equal.gsym(froundeq_1)]))
  })
  let t1986 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")])), t1979), t1980), t1983), t1984), t1985)
  let t1987 = @list.List([@simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_ZERO_IN_FIXED")])), t1986])
  let t1976 = @tactics.use_then("closest", fn(x1974 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let closest = x1974
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("is_closest")]))(closest))
  })
  let t1973 = @tactics.use_then("froundeq", fn(x1971 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq = x1971
    @simp.rewrite_tac(@list.List([froundeq]))
  })
  let t1970 = @tactics.use_then("xgrleq", fn(x1965 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq = x1965
    let t1968 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y")))(xgrleq)
    let t1969 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NEAREST_CLOSEST"))(t1968)
    @tactics.choose_then((x1967 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "froundfixed", "closest"]), x1967))(t1969)
  })
  let t1964 = @tactics.use_then("xgreq", fn(x1962 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x1962
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t1961 = @tactics.use_then("xneq0", fn(x1957 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0_2 = x1957
    @tactics.use_then("xgeq0", fn(x1959 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let _ = x1959
      dump_gr_info(xneq0_2, "x")
    })
  })
  let t1956 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t1955 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) - (x + (z : Real)) == real_of_num(0) - z"))]))
  let t1954 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (y : Real) - (x + (z : Real)) == y - z"))]))
  let t1951 = @kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)"))
  let t1952 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t1951)
  let t1953 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")), t1952))]))
  let t1950 = @tactics.use_then("xnormed", fn(x1948 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed = x1948
    @simp.once_rewrite_tac(@list.List([xnormed]))
  })
  let t1988 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t1950), t1953), t1954), t1955), t1956), t1961), t1964), t1970), t1973), t1976), @tactics.conj_tac), t1987)
  let t1947 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t1989 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1947), @int.arith_tac), t1988])
  let t1990 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), To_near, (y : Real)) == real_of_num(0)")), t1989)
  let t1946 = @tactics.use_then("xgmbig1", fn(x1944 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmbig1 = x1944
    @simp.rewrite_tac(@list.List([xgmbig1]))
  })
  let t1943 = @tactics.use_then("xgmeq", fn(x1941 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq = x1941
    @simp.rewrite_tac(@list.List([xgmeq]))
  })
  let t1939 = @kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)"))
  let t1940 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.conj(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")), t1939))]))
  let t1938 = @tactics.use_then("xgeq0", fn(x1936 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgeq0_1 = x1936
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → x == abs(x)")))(xgeq0_1)]))
  })
  let t1935 = @tactics.use_then("xneq0", fn(x1932 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x1932
    let t1934 = dump_gm_info(xneq0_1, "x")
    @tactics.then_tac(dump_ge_info(xneq0_1, "x"), t1934)
  })
  let t1931 = @simp.asm_rewrite_tac(@list.List([]))
  let t1991 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_3")), t1931), t1935), t1938), t1940), t1943), t1946), t1990])
  let t1930 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t1992 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(thm_store.get("CLOSER_BETWEEN_4"))), t1930), @tactics.conj_tac), t1991), @tactics.all_tac])
  let t1929 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t1928 = @tactics.disch_then((x1927 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sfloat", "sneq"]), x1927))
  let t1926 = @simp.rewrite_tac(@list.List([thm_store.get("fl_is_closest")]))
  let t1925 = @simp.rewrite_tac(@list.List([]))
  let t1924 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + fround(to_fformat(fmt, e), To_near, (y : Real))"))
  let t1923 = @tactics.use_then("xneq0", fn(x1919 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0 = x1919
    @tactics.use_then("xgeq0", fn(x1921 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let xgeq0 = x1921
      real_normalize(xneq0, xgeq0, "x")
    })
  })
  let t2584 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("xgeq0", @kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))), t1923), t1924), t1925), t1926), @tactics.gen_tac), t1928), t1929), t1992), t1993), t2081), t2082), t2127), t2132), t2137), t2142), t2158), t2163), t2184), t2189), t2190), t2193), t2194), t2195), t2196), t2197), t2202), t2205), t2211), t2212), t2213), t2216), t2219), t2222), @tactics.conj_tac), t2249), t2583])
  let t1918 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t1917 = @tactics.disch_then((x1914 : @kernel.Thm) => @tactics.label_tac("xneq0", x1914))
  let t2585 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1917), t1918), @pair.let_tac), @class.cond_cases_tac), t2584)
  thm_store.set("FLOAT_RD_NEAREST_CLOSEST", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ z : Real, flround(fmt, To_near, x) == z && fl_is_closest(fmt, x, z))"), t2585))
}

///|
/// FLOAT_M_POW_E_IS_FLOAT
fn step_52() -> Unit raise {
  let t2636 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t2634 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t2635 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t2634)]))
  let t2633 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t2631 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t2632 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@common.thm("IPOW_EQ_EXP_P"))(t2631))]))
  let t2630 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t2629 = @tactics.use_then("mgeq0", fn(x2627 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let mgeq0 = x2627
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(mgeq0)]))
  })
  let t2625 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t2624 = @tactics.use_then("xneq0", fn(x2622 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x2622
    dump_gm_info(xneq0_2, "x")
  })
  let t2621 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t2626 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t2621), t2624), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2625), @tactics.all_tac])
  let t2620 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x2617 : @kernel.Thm) => @tactics.label_tac("mgeq0", x2617))
  let t2611 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t2612 = @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → SUC(x - 1) == x")))(t2611)]))
  let t2613 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP"))])), t2612)
  let t2610 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2609 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2608 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t2607 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")]))
  let t2606 = @simp.asm_rewrite_tac(@list.List([]))
  let t2605 = @tactics.use_then("xneq0", fn(x2603 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x2603
    dump_gm_info(xneq0_1, "x")
  })
  let t2614 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT_RCANCEL")])), t2605), t2606), t2607), t2608), @tactics.disj1_tac), t2609), t2610), t2613])
  let t2602 = @tactics.exists_tac(@term_syntax.parse_term("flr((fmt : Flformat)) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t2615 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z"))), t2602), @tactics.conj_tac), t2614), @tactics.all_tac])
  let t2598 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2597 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2599 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP_LT_0")])), @tactics.disj1_tac), t2597), t2598)
  let t2600 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x2595 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x2595
    dump_gm_info(xneq0, "x")
  }), @int.asm_arith_tac), t2599])
  let t2601 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")])), @tactics.conj_tac), t2600), @tactics.all_tac])
  let t2594 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2593 = @tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t2592 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t2591 = @simp.rewrite_tac(@list.List([@float.thm("is_float")]))
  let t2590 = @tactics.disch_then((x2587 : @kernel.Thm) => @tactics.label_tac("xneq0", x2587))
  let t2637 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2590), t2591), t2592), t2593), t2594), @tactics.conj_tac), t2601), @tactics.conj_tac), t2615), t2620), t2626), t2629), t2630), t2632), t2633), t2635), t2636)
  thm_store.set("FLOAT_M_POW_E_IS_FLOAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → is_float(fmt, real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)))"), t2637))
}

///|
/// FLOAT_NEG_IS_FLOAT
fn step_53() -> Unit raise {
  let t2640 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs(-(x : Real)) == abs(x)"))]))
  let t2639 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t2638 = @simp.rewrite_tac(@list.List([@float.thm("is_float")]))
  let t2641 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2638), t2639), t2640)
  thm_store.set("FLOAT_NEG_IS_FLOAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, is_float(fmt, x) == is_float(fmt, -x)"), t2641))
}

///|
/// FLOAT_PLUS_FIXED_IS_FLOAT
fn step_54() -> Unit raise {
  let t2898 = @tactics.use_then("zisfixed", fn(x2896 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let zisfixed_2 = x2896
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))"), @fixed_thms.thm("FIXED_FF_REP")))(zisfixed_2)]))
  })
  let t2895 = @tactics.use_then("fmteq", fn(x2893 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq_1 = x2893
    @simp.once_rewrite_tac(@list.List([@equal.gsym(fmteq_1)]))
  })
  let t2892 = @tactics.use_then("fmteqe", fn(x2879 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqe = x2879
    @simp.gen_rewrite_tac(fn(x2891 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2887 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x2881 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2882 = @equal.rand_conv(x2881)
          fn(x2883 : @kernel.Term) -> @kernel.Thm raise {
            s2882(x2883)
          }
        })((fn(x2884 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2885 = @equal.rand_conv(x2884)
          fn(x2886 : @kernel.Term) -> @kernel.Thm raise {
            s2885(x2886)
          }
        })(x2887))
      })((fn(x2888 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2889 = @equal.once_depth_conv(x2888)
        fn(x2890 : @kernel.Term) -> @kernel.Thm raise {
          s2889(x2890)
        }
      })(x2891))
    }, @list.List([@equal.gsym(fmteqe)]))
  })
  let t2878 = @tactics.use_then("fmteqp", fn(x2876 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqp_1 = x2876
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqp_1)]))
  })
  let t2875 = @tactics.use_then("fmteqr", fn(x2873 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqr_1 = x2873
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqr_1)]))
  })
  let t2872 = @simp.asm_rewrite_tac(@list.List([]))
  let t2871 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2870 = @tactics.subgoal_then(@term_syntax.parse_term("(z : Real) == abs(z)"), fn(x2857 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_3 = x2857
    @simp.gen_rewrite_tac(fn(x2869 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2865 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x2859 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2860 = @equal.rator_conv(x2859)
          fn(x2861 : @kernel.Term) -> @kernel.Thm raise {
            s2860(x2861)
          }
        })((fn(x2862 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2863 = @equal.rand_conv(x2862)
          fn(x2864 : @kernel.Term) -> @kernel.Thm raise {
            s2863(x2864)
          }
        })(x2865))
      })((fn(x2866 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2867 = @equal.once_depth_conv(x2866)
        fn(x2868 : @kernel.Term) -> @kernel.Thm raise {
          s2867(x2868)
        }
      })(x2869))
    }, @list.List([thm_3]))
  })
  let t2856 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_EQ_ADD_LCANCEL")]))
  let t2855 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t2854 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (z : Real) + z == (x + real_of_num(1)) * z"))]))
  let t2853 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t2851 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t2852 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t2851)]))
  let t2850 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t2848 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t2849 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t2848))]))
  let t2847 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t2846 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) + (b : Real)) * (c : Real) == a * c + b * c"))]))
  let t2845 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t2844 = @simp.asm_rewrite_tac(@list.List([]))
  let t2840 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t2839 = @list.List([@tactics.then_tac(@tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))), @int.asm_arith_tac), @tactics.all_tac])
  let t2841 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("flp((fmt : Flformat)) == SUC(flp(fmt) - 1)"), fn(x2830 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x2830
    @simp.gen_rewrite_tac(fn(x2838 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2832 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2833 = @equal.rand_conv(x2832)
        fn(x2834 : @kernel.Term) -> @kernel.Thm raise {
          s2833(x2834)
        }
      })((fn(x2835 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2836 = @equal.once_depth_conv(x2835)
        fn(x2837 : @kernel.Term) -> @kernel.Thm raise {
          s2836(x2837)
        }
      })(x2838))
    }, @list.List([thm_2]))
  }), t2839), t2840)
  let t2827 = @tactics.use_then("xneq0", fn(x2825 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x2825
    dump_gm_info(xneq0_3, "x")
  })
  let t2824 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL")]))
  let t2828 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) * (n : Num) + n == (m + 1) * n"))])), t2824), @tactics.disj1_tac), t2827), @int.asm_arith_tac)
  let t2823 = @tactics.use_then("fflt", fn(x2821 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fflt = x2821
    @simp.rewrite_tac(@list.List([fflt]))
  })
  let t2820 = @tactics.use_then("fmteq", fn(x2818 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteq = x2818
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteq)]))
  })
  let t2817 = @tactics.use_then("fmteqp", fn(x2815 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqp = x2815
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqp)]))
  })
  let t2814 = @tactics.use_then("fmteqr", fn(x2812 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let fmteqr = x2812
    @simp.rewrite_tac(@list.List([@equal.gsym(fmteqr)]))
  })
  let t2811 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2810 = @simp.rewrite_tac(@list.List([@arith.thm("LT_ADD_LCANCEL")]))
  let t2809 = @tactics.use_then("zisfixed", fn(x2804 : @kernel.Thm) -> (@tactics.Tactic) {
    let zisfixed_1 = x2804
    @tactics.use_then("abszlt", fn(x2806 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let abszlt = x2806
      let t2808 = @bool.conj(zisfixed_1, abszlt)
      @tactics.label_tac("fflt", @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))"), @fixed_thms.thm("FIXED_FF_LT")))(t2808))
    })
  })
  let t2803 = @list.List([@tactics.then_tac(@tactics.use_then("zisfixed", fn(x2799 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let zisfixed = x2799
    let t2801 = @bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))"), @fixed_thms.thm("FIXED_FINF_BOUNDS"))
    let t2802 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(t2801)
    @tactics.assume_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t2802))(zisfixed))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t2829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs((z : Real)) < finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), (x2796 : @kernel.Thm) => @tactics.label_tac("abszlt", x2796)), t2803), t2809), t2810), t2811), t2814), t2817), t2820), t2823), t2828])
  let t2794 = @tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1) + EXP(flr(fmt), flp(fmt) - 1)"))
  let t2842 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y <= (z : Num) → x < z"))), t2794), @tactics.conj_tac), t2829), t2841])
  let t2793 = @tactics.exists_tac(@term_syntax.parse_term("flr((fmt : Flformat)) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t2843 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z"))), t2793), @tactics.conj_tac), t2842), @tactics.all_tac])
  let t2789 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2788 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2790 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP_LT_0")])), @tactics.disj1_tac), t2788), t2789)
  let t2791 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x2786 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x2786
    dump_gm_info(xneq0_2, "x")
  }), @int.asm_arith_tac), t2790])
  let t2785 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")]))
  let t2792 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (x : Num) → 0 < x + (y : Num)"))), t2785), @tactics.conj_tac), t2791), @tactics.all_tac])
  let t2784 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2783 = @tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) * EXP(flr(fmt), flp(fmt) - 1) + ff(to_fformat(fmt, greatest_e(fmt, x)), (z : Real))"))
  let t2781 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD")]))
  let t2780 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (z : Real) + z == (x + real_of_num(1)) * z"))]))
  let t2779 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t2777 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t2778 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t2777)]))
  let t2776 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))
  let t2774 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t2775 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t2774))]))
  let t2773 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t2772 = @simp.asm_rewrite_tac(@list.List([]))
  let t2771 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2770 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t2769 = @simp.asm_rewrite_tac(@list.List([]))
  let t2765 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t2764 = @list.List([@tactics.then_tac(@tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))), @int.asm_arith_tac), @tactics.all_tac])
  let t2766 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("flp((fmt : Flformat)) == SUC(flp(fmt) - 1)"), fn(x2755 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x2755
    @simp.gen_rewrite_tac(fn(x2763 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2757 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2758 = @equal.rand_conv(x2757)
        fn(x2759 : @kernel.Term) -> @kernel.Thm raise {
          s2758(x2759)
        }
      })((fn(x2760 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2761 = @equal.once_depth_conv(x2760)
        fn(x2762 : @kernel.Term) -> @kernel.Thm raise {
          s2761(x2762)
        }
      })(x2763))
    }, @list.List([thm_1]))
  }), t2764), t2765)
  let t2752 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2751 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2750 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t2753 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")])), t2750), @tactics.disj1_tac), t2751), t2752)
  let t2754 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x2748 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x2748
    dump_gm_info(xneq0_1, "x")
  }), @int.asm_arith_tac), t2753])
  let t2767 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT_RCANCEL")])), @tactics.conj_tac), t2754), t2766])
  let t2747 = @tactics.exists_tac(@term_syntax.parse_term("flr((fmt : Flformat)) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t2768 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ y : Num, (x : Num) < y && y == (z : Num) → x < z"))), t2747), @tactics.conj_tac), t2767), @tactics.all_tac])
  let t2743 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2742 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2744 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP_LT_0")])), @tactics.disj1_tac), t2742), t2743)
  let t2745 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x2740 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x2740
    dump_gm_info(xneq0, "x")
  }), @int.asm_arith_tac), t2744])
  let t2746 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_MULT")])), @tactics.conj_tac), t2745), @tactics.all_tac])
  let t2739 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2738 = @tactics.exists_tac(@term_syntax.parse_term("(greatest_m((fmt : Flformat), (x : Real)) + 1) * EXP(flr(fmt), flp(fmt) - 1)"))
  let t2736 = @simp.gen_rewrite_tac(fn(x2735 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2731 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2725 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2726 = @equal.rator_conv(x2725)
        fn(x2727 : @kernel.Term) -> @kernel.Thm raise {
          s2726(x2727)
        }
      })((fn(x2728 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2729 = @equal.rand_conv(x2728)
        fn(x2730 : @kernel.Term) -> @kernel.Thm raise {
          s2729(x2730)
        }
      })(x2731))
    })((fn(x2732 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2733 = @equal.once_depth_conv(x2732)
      fn(x2734 : @kernel.Term) -> @kernel.Thm raise {
        s2733(x2734)
      }
    })(x2735))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Int) + (b : Int) == b + a"))]))
  let t2723 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t2724 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t2723)]))
  let t2722 = @simp.gen_rewrite_tac(fn(x2721 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2717 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2713 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x2709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x2703 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s2704 = @equal.rator_conv(x2703)
            fn(x2705 : @kernel.Term) -> @kernel.Thm raise {
              s2704(x2705)
            }
          })((fn(x2706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s2707 = @equal.rand_conv(x2706)
            fn(x2708 : @kernel.Term) -> @kernel.Thm raise {
              s2707(x2708)
            }
          })(x2709))
        })((fn(x2710 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2711 = @equal.rator_conv(x2710)
          fn(x2712 : @kernel.Term) -> @kernel.Thm raise {
            s2711(x2712)
          }
        })(x2713))
      })((fn(x2714 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2715 = @equal.rand_conv(x2714)
        fn(x2716 : @kernel.Term) -> @kernel.Thm raise {
          s2715(x2716)
        }
      })(x2717))
    })((fn(x2718 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2719 = @equal.once_depth_conv(x2718)
      fn(x2720 : @kernel.Term) -> @kernel.Thm raise {
        s2719(x2720)
      }
    })(x2721))
  }, @list.List([@equal.gsym(@common.thm("IPOW_TO_1"))]))
  let t2702 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) - real_of_num(1)) * (z : Real) + z == x * z"))]))
  let t2701 = @list.List([@tactics.then_tac(@tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_LT_1"))), @int.asm_arith_tac), @tactics.all_tac])
  let t2700 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= flr((fmt : Flformat))"), fn(x2698 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x2698
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@real.thm("REAL_OF_NUM_SUB"))(thm))]))
  })
  let t2697 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t2695 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t2696 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t2695)]))
  let t2693 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t2694 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("flr((fmt : Flformat))"), @common.thm("IPOW_EQ_EXP_P")))(t2693))]))
  let t2692 = @simp.asm_rewrite_tac(@list.List([]))
  let t2691 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t2690 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t2689 = @simp.asm_rewrite_tac(@list.List([]))
  let t2687 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2686 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2685 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t2684 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")]))
  let t2683 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t2682 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT_RCANCEL")]))
  let t2681 = @simp.gen_rewrite_tac(fn(x2680 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2676 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2670 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2671 = @equal.rator_conv(x2670)
        fn(x2672 : @kernel.Term) -> @kernel.Thm raise {
          s2671(x2672)
        }
      })((fn(x2673 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2674 = @equal.rand_conv(x2673)
        fn(x2675 : @kernel.Term) -> @kernel.Thm raise {
          s2674(x2675)
        }
      })(x2676))
    })((fn(x2677 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2678 = @equal.once_depth_conv(x2677)
      fn(x2679 : @kernel.Term) -> @kernel.Thm raise {
        s2678(x2679)
      }
    })(x2680))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) == 1 * n"))]))
  let t2669 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t2668 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_PREC_LT_0"))
  let t2688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x2667 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2661 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2662 = @equal.rand_conv(x2661)
      fn(x2663 : @kernel.Term) -> @kernel.Thm raise {
        s2662(x2663)
      }
    })((fn(x2664 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2665 = @equal.once_depth_conv(x2664)
      fn(x2666 : @kernel.Term) -> @kernel.Thm raise {
        s2665(x2666)
      }
    })(x2667))
  }, @list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (n : Num) → n == SUC(n - 1)")))(t2668)])), t2669), t2681), t2682), t2683), t2684), t2685), @tactics.disj1_tac), t2686), t2687), @tactics.all_tac])
  let t2659 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t2658 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t2660 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP_LT_0")])), @tactics.disj1_tac), t2658), t2659), @tactics.all_tac])
  let t2657 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) + int_of_num(1)"))
  let t2737 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1)")), t2657), @tactics.conj_tac), t2660), @tactics.conj_tac), t2688), t2689), t2690), t2691), t2692), t2694), t2696), t2697), t2700), t2701), t2702), t2722), t2724), t2736), @int.arith_tac), @tactics.all_tac])
  let t2782 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == flr(fmt) - 1")), t2737), t2738), t2739), @tactics.conj_tac), t2746), @tactics.conj_tac), t2768), t2769), t2770), t2771), t2772), t2773), t2775), t2776), t2778), t2779), t2780), t2781), @tactics.all_tac])
  let t2656 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Real) == finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"))
  let t2654 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t2653 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t2652 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t2651 = @simp.asm_rewrite_tac(@list.List([]))
  let t2655 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → abs(x + y) == x + y")))), t2651), t2652), t2653), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t2654), @tactics.all_tac])
  let t2650 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, abs(real_of_num(m) * ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) + (z : Real)) == real_of_num(m) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + z"), (x2647 : @kernel.Thm) => @tactics.label_tac("mgeq0", x2647))
  let t2645 = @simp.rewrite_tac(@list.List([@float.thm("is_frac_and_exp")]))
  let t2644 = @simp.rewrite_tac(@list.List([@float.thm("is_float")]))
  let t2643 = @tactics.disch_then((x2642 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "zgeq0", "zisfixed"]), x2642))
  let t2899 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2643), t2644), t2645), t2650), t2655), t2656), t2782), t2783), t2784), @tactics.conj_tac), t2792), @tactics.conj_tac), t2843), t2844), t2845), t2846), t2847), t2849), t2850), t2852), t2853), t2854), t2855), t2856), t2870), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2871), t2872), t2875), t2878), t2892), t2895), t2898)
  thm_store.set("FLOAT_PLUS_FIXED_IS_FLOAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ z : Real, !(x == real_of_num(0)) && real_of_num(0) <= z && is_fixed(to_fformat(fmt, greatest_e(fmt, x)), z) → is_float(fmt, real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + z)"), t2899))
}

///|
/// FLOAT_PLUS_FIXED_IS_FLOAT_2
fn step_55() -> Unit raise {
  let t2919 = @simp.asm_rewrite_tac(@list.List([]))
  let t2918 = @tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT"))
  let t2917 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(-(x : Real) + (z : Real)) == x + -z"))]))
  let t2916 = @simp.once_rewrite_tac(@list.List([thm_store.get("FLOAT_NEG_IS_FLOAT")]))
  let t2915 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= -(z : Real)"), (x2912 : @kernel.Thm) => @tactics.label_tac("negzgeq0", x2912))
  let t2910 = @list.List([@tactics.use_then("zisfixed", fn(x2907 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let zisfixed = x2907
    let t2909 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_NEG_SYM"))
    @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t2909)]))(zisfixed)]))
  }), @tactics.all_tac])
  let t2906 = @tactics.subgoal_then(@term_syntax.parse_term("is_fixed(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), -(z : Real))"), (x2903 : @kernel.Thm) => @tactics.label_tac("negzfixed", x2903))
  let t2901 = @tactics.disch_then((x2900 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "zlt0", "zisfixed"]), x2900))
  let t2920 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2901), t2906), t2910), t2915), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2916), t2917), t2918), t2919)
  thm_store.set("FLOAT_PLUS_FIXED_IS_FLOAT_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ z : Real, !(x == real_of_num(0)) && !(real_of_num(0) <= z) && is_fixed(to_fformat(fmt, greatest_e(fmt, x)), z) → is_float(fmt, -(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + z)"), t2920))
}

///|
/// FLOAT_REVERSE_NORMALIZE_FLOAT
fn step_56() -> Unit raise {
  let t3260 = @simp.asm_rewrite_tac(@list.List([]))
  let t3259 = @tactics.match_mp_tac(thm_store.get("FLOAT_NORMALIZE_FLOAT"))
  let t3258 = @tactics.use_then("ygegmeq", fn(x3256 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ygegmeq = x3256
    @simp.rewrite_tac(@list.List([@equal.gsym(ygegmeq)]))
  })
  let t3255 = @tactics.exists_tac(@term_syntax.parse_term("greatest_r((fmt : Flformat), (y : Real))"))
  let t3254 = @simp.asm_simp_tac(@list.List([]))
  let t3252 = @simp.asm_rewrite_tac(@list.List([]))
  let t3250 = @simp.asm_rewrite_tac(@list.List([]))
  let t3251 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x3248 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_14 = x3248
    dump_gm_info(xneq0_14, "x")
  }), t3250), @tactics.all_tac])
  let t3246 = @simp.asm_rewrite_tac(@list.List([]))
  let t3247 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x3244 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_13 = x3244
    dump_gm_info(xneq0_13, "x")
  }), t3246), @tactics.all_tac])
  let t3242 = @simp.asm_rewrite_tac(@list.List([]))
  let t3243 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO"))), t3242), @tactics.all_tac])
  let t3253 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), @tactics.conj_tac), t3243), @tactics.conj_tac), t3247), @tactics.conj_tac), t3251), t3252), @tactics.all_tac])
  let t3241 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y : Real)) == greatest_e(fmt, (x : Real)) && greatest_m(fmt, y) == greatest_m(fmt, x)"), (x3238 : @kernel.Thm) => @tactics.label_tac("ygegmeq", x3238))
  let t3231 = @kernel.assume_rule(@term_syntax.parse_term("!closer(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + -finf(to_fformat(fmt, greatest_e(fmt, x))), (y : Real), x)"))
  let t3232 = @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3231)), @int.asm_arith_tac)
  let t3230 = @kernel.assume_rule(@term_syntax.parse_term("closer((y : Real), -(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + -finf(to_fformat(fmt, greatest_e(fmt, x))), x)"))
  let t3233 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3230)), @int.asm_arith_tac), t3232])
  let t3229 = @tactics.use_then("yisclosest", fn(x3222 : @kernel.Thm) -> (@tactics.Tactic) {
    let yisclosest_3 = x3222
    @tactics.use_then("misfloat", fn(x3224 : @kernel.Thm) -> (@tactics.Tactic) {
      let misfloat_3 = x3224
      @tactics.use_then("mneq", fn(x3226 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let mneq_3 = x3226
        let t3228 = @bool.conj(misfloat_3, mneq_3)
        @tactics.disj_cases_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_3))(t3228))
      })
    })
  })
  let t3220 = @simp.asm_rewrite_tac(@list.List([]))
  let t3219 = @tactics.use_then("xneq0", fn(x3217 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_12 = x3217
    dump_gr_info(xneq0_12, "x")
  })
  let t3216 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + ((y : Real) - -(-x + (z : Real))) == y - -z"))]))
  let t3215 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + ((y : Real) - (x + (z : Real))) == y - z"))]))
  let t3214 = @tactics.use_then("xnormed", fn(x3189 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_3 = x3189
    @simp.gen_rewrite_tac(fn(x3213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3209 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3205 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3201 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(x3191 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s3192 = @equal.rator_conv(x3191)
                fn(x3193 : @kernel.Term) -> @kernel.Thm raise {
                  s3192(x3193)
                }
              })((fn(x3194 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s3195 = @equal.rand_conv(x3194)
                fn(x3196 : @kernel.Term) -> @kernel.Thm raise {
                  s3195(x3196)
                }
              })(x3197))
            })((fn(x3198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3199 = @equal.rand_conv(x3198)
              fn(x3200 : @kernel.Term) -> @kernel.Thm raise {
                s3199(x3200)
              }
            })(x3201))
          })((fn(x3202 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3203 = @equal.rand_conv(x3202)
            fn(x3204 : @kernel.Term) -> @kernel.Thm raise {
              s3203(x3204)
            }
          })(x3205))
        })((fn(x3206 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3207 = @equal.rand_conv(x3206)
          fn(x3208 : @kernel.Term) -> @kernel.Thm raise {
            s3207(x3208)
          }
        })(x3209))
      })((fn(x3210 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3211 = @equal.once_depth_conv(x3210)
        fn(x3212 : @kernel.Term) -> @kernel.Thm raise {
          s3211(x3212)
        }
      })(x3213))
    }, @list.List([xnormed_3]))
  })
  let t3188 = @tactics.use_then("xnormed", fn(x3171 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_2 = x3171
    @simp.gen_rewrite_tac(fn(x3187 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3183 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3179 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3173 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3174 = @equal.rand_conv(x3173)
            fn(x3175 : @kernel.Term) -> @kernel.Thm raise {
              s3174(x3175)
            }
          })((fn(x3176 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3177 = @equal.rand_conv(x3176)
            fn(x3178 : @kernel.Term) -> @kernel.Thm raise {
              s3177(x3178)
            }
          })(x3179))
        })((fn(x3180 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3181 = @equal.rand_conv(x3180)
          fn(x3182 : @kernel.Term) -> @kernel.Thm raise {
            s3181(x3182)
          }
        })(x3183))
      })((fn(x3184 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3185 = @equal.once_depth_conv(x3184)
        fn(x3186 : @kernel.Term) -> @kernel.Thm raise {
          s3185(x3186)
        }
      })(x3187))
    }, @list.List([xnormed_2]))
  })
  let t3221 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3168 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_11 = x3168
    let t3170 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_11)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t3170))
  }), t3188), t3214), t3215), t3216), t3219), t3220), @int.asm_arith_tac), @tactics.all_tac])
  let t3167 = @tactics.subgoal_then(@term_syntax.parse_term("abs(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (-finf(to_fformat(fmt, greatest_e(fmt, x))) - x)) == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (finf(to_fformat(fmt, greatest_e(fmt, x))) - -x)"), (x3164 : @kernel.Thm) => @tactics.assume_tac(x3164))
  let t3163 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + -finf(to_fformat(fmt, greatest_e(fmt, x))) == (y : Real))"), (x3160 : @kernel.Thm) => @tactics.label_tac("mneq", x3160))
  let t3155 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_FINF_IN_FIXED"))
  let t3156 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3155)]))
  let t3154 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t3153 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) <= -(x : Real)) == (real_of_num(0) < x)"))]))
  let t3157 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t3153), t3154), t3156])
  let t3152 = @simp.asm_rewrite_tac(@list.List([]))
  let t3158 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT_2")), t3152), @tactics.conj_tac), t3157), @tactics.all_tac])
  let t3151 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), -(real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + -finf(to_fformat(fmt, greatest_e(fmt, x))))"), (x3148 : @kernel.Thm) => @tactics.label_tac("misfloat", x3148))
  let t3143 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t3144 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t3143)
  let t3141 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t3140 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t3142 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3138 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_10 = x3138
    dump_gm_info(xneq0_10, "x")
  }), t3140), @int.asm_arith_tac), t3141])
  let t3137 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t3145 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3137), @tactics.conj_tac), t3142), t3144])
  let t3146 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LT_ADD")), @tactics.conj_tac), t3145), @tactics.all_tac])
  let t3234 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x)))"), (x3134 : @kernel.Thm) => @tactics.assume_tac(x3134)), t3146), t3151), t3158), t3163), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3167), t3221), t3229), t3233)
  let t3131 = @kernel.assume_rule(@term_syntax.parse_term("!closer(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x))), (y : Real), x)"))
  let t3132 = @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3131)), @int.asm_arith_tac)
  let t3130 = @kernel.assume_rule(@term_syntax.parse_term("closer((y : Real), real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x))), x)"))
  let t3133 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3130)), @int.asm_arith_tac), t3132])
  let t3129 = @tactics.use_then("yisclosest", fn(x3122 : @kernel.Thm) -> (@tactics.Tactic) {
    let yisclosest_2 = x3122
    @tactics.use_then("misfloat", fn(x3124 : @kernel.Thm) -> (@tactics.Tactic) {
      let misfloat_2 = x3124
      @tactics.use_then("mneq", fn(x3126 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let mneq_2 = x3126
        let t3128 = @bool.conj(misfloat_2, mneq_2)
        @tactics.disj_cases_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_2))(t3128))
      })
    })
  })
  let t3120 = @simp.asm_rewrite_tac(@list.List([]))
  let t3119 = @tactics.use_then("xneq0", fn(x3117 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_9 = x3117
    dump_gr_info(xneq0_9, "x")
  })
  let t3116 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + ((y : Real) - (x + (z : Real))) == y - z"))]))
  let t3115 = @tactics.use_then("xnormed", fn(x3090 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_1 = x3090
    @simp.gen_rewrite_tac(fn(x3114 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3110 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3102 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3098 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(x3092 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s3093 = @equal.rator_conv(x3092)
                fn(x3094 : @kernel.Term) -> @kernel.Thm raise {
                  s3093(x3094)
                }
              })((fn(x3095 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s3096 = @equal.rand_conv(x3095)
                fn(x3097 : @kernel.Term) -> @kernel.Thm raise {
                  s3096(x3097)
                }
              })(x3098))
            })((fn(x3099 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3100 = @equal.rand_conv(x3099)
              fn(x3101 : @kernel.Term) -> @kernel.Thm raise {
                s3100(x3101)
              }
            })(x3102))
          })((fn(x3103 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3104 = @equal.rand_conv(x3103)
            fn(x3105 : @kernel.Term) -> @kernel.Thm raise {
              s3104(x3105)
            }
          })(x3106))
        })((fn(x3107 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3108 = @equal.rand_conv(x3107)
          fn(x3109 : @kernel.Term) -> @kernel.Thm raise {
            s3108(x3109)
          }
        })(x3110))
      })((fn(x3111 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3112 = @equal.once_depth_conv(x3111)
        fn(x3113 : @kernel.Term) -> @kernel.Thm raise {
          s3112(x3113)
        }
      })(x3114))
    }, @list.List([xnormed_1]))
  })
  let t3089 = @tactics.use_then("xnormed", fn(x3072 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed = x3072
    @simp.gen_rewrite_tac(fn(x3088 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3084 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3080 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3074 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3075 = @equal.rand_conv(x3074)
            fn(x3076 : @kernel.Term) -> @kernel.Thm raise {
              s3075(x3076)
            }
          })((fn(x3077 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3078 = @equal.rand_conv(x3077)
            fn(x3079 : @kernel.Term) -> @kernel.Thm raise {
              s3078(x3079)
            }
          })(x3080))
        })((fn(x3081 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3082 = @equal.rand_conv(x3081)
          fn(x3083 : @kernel.Term) -> @kernel.Thm raise {
            s3082(x3083)
          }
        })(x3084))
      })((fn(x3085 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3086 = @equal.once_depth_conv(x3085)
        fn(x3087 : @kernel.Term) -> @kernel.Thm raise {
          s3086(x3087)
        }
      })(x3088))
    }, @list.List([xnormed]))
  })
  let t3121 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3069 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x3069
    let t3071 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_8)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t3071))
  }), t3089), t3115), t3116), t3119), t3120), @int.asm_arith_tac), @tactics.all_tac])
  let t3068 = @tactics.subgoal_then(@term_syntax.parse_term("abs(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (finf(to_fformat(fmt, greatest_e(fmt, x))) - x)) == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (finf(to_fformat(fmt, greatest_e(fmt, x))) - x)"), (x3065 : @kernel.Thm) => @tactics.assume_tac(x3065))
  let t3064 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x))) == (y : Real))"), (x3061 : @kernel.Thm) => @tactics.label_tac("mneq", x3061))
  let t3056 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_FINF_IN_FIXED"))
  let t3057 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3056)]))
  let t3055 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LE_0")]))
  let t3058 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t3055), t3057])
  let t3054 = @simp.asm_rewrite_tac(@list.List([]))
  let t3059 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT")), t3054), @tactics.conj_tac), t3058), @tactics.all_tac])
  let t3053 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x))))"), (x3050 : @kernel.Thm) => @tactics.label_tac("misfloat", x3050))
  let t3045 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LE_0")]))
  let t3046 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("finf")])), t3045)
  let t3043 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t3044 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x3041 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x3041
    dump_gm_info(xneq0_7, "x")
  }), @int.asm_arith_tac), t3043])
  let t3040 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3047 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3040), @tactics.conj_tac), t3044), t3046])
  let t3048 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD")), @tactics.conj_tac), t3047), @tactics.all_tac])
  let t3235 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x)))"), (x3037 : @kernel.Thm) => @tactics.assume_tac(x3037)), t3048), t3053), t3059), t3064), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3068), t3121), t3129), t3133), t3234])
  let t3236 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)")), t3235), @tactics.all_tac])
  let t3036 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) < real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x)))"), (x3033 : @kernel.Thm) => @tactics.label_tac("absyupper", x3033))
  let t3026 = @kernel.assume_rule(@term_syntax.parse_term("!closer(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))), (y : Real), x)"))
  let t3027 = @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3026)), @int.asm_arith_tac)
  let t3025 = @kernel.assume_rule(@term_syntax.parse_term("closer((y : Real), -(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))), x)"))
  let t3028 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3025)), @int.asm_arith_tac), t3027])
  let t3024 = @tactics.use_then("yisclosest", fn(x3017 : @kernel.Thm) -> (@tactics.Tactic) {
    let yisclosest_1 = x3017
    @tactics.use_then("misfloat", fn(x3019 : @kernel.Thm) -> (@tactics.Tactic) {
      let misfloat_1 = x3019
      @tactics.use_then("mneq", fn(x3021 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let mneq_1 = x3021
        let t3023 = @bool.conj(misfloat_1, mneq_1)
        @tactics.disj_cases_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_1))(t3023))
      })
    })
  })
  let t3016 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) == (y : Real))"), (x3013 : @kernel.Thm) => @tactics.label_tac("mneq", x3013))
  let t3010 = @simp.asm_rewrite_tac(@list.List([]))
  let t3011 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3008 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_6 = x3008
    dump_gm_info(xneq0_6, "x")
  }), t3010), @int.asm_arith_tac), @tactics.all_tac])
  let t3007 = @tactics.subgoal_then(@term_syntax.parse_term("abs(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) - x) == -x - real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x3004 : @kernel.Thm) => @tactics.assume_tac(x3004))
  let t3003 = @tactics.use_then("xneq0", fn(x3000 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_5 = x3000
    let t3002 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_M_POW_E_IS_FLOAT")))(xneq0_5)
    @tactics.label_tac("misfloat", @simp.once_rewrite_rule(@list.List([thm_store.get("FLOAT_NEG_IS_FLOAT")]))(t3002))
  })
  let t2997 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t2996 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t2998 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x2994 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x2994
    dump_gm_info(xneq0_4, "x")
  }), t2996), @int.asm_arith_tac), t2997])
  let t2993 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2999 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2993), @tactics.conj_tac), t2998), @tactics.all_tac])
  let t3029 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x2990 : @kernel.Thm) => @tactics.assume_tac(x2990)), t2999), t3003), t3007), t3011), t3016), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3024), t3028)
  let t2987 = @kernel.assume_rule(@term_syntax.parse_term("!closer(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)), (y : Real), x)"))
  let t2988 = @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t2987)), @int.asm_arith_tac)
  let t2986 = @kernel.assume_rule(@term_syntax.parse_term("closer((y : Real), real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)), x)"))
  let t2989 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t2986)), @int.asm_arith_tac), t2988])
  let t2985 = @tactics.use_then("yisclosest", fn(x2978 : @kernel.Thm) -> (@tactics.Tactic) {
    let yisclosest = x2978
    @tactics.use_then("misfloat", fn(x2980 : @kernel.Thm) -> (@tactics.Tactic) {
      let misfloat = x2980
      @tactics.use_then("mneq", fn(x2982 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let mneq = x2982
        let t2984 = @bool.conj(misfloat, mneq)
        @tactics.disj_cases_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest))(t2984))
      })
    })
  })
  let t2976 = @simp.asm_rewrite_tac(@list.List([]))
  let t2977 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x2974 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x2974
    dump_gm_info(xneq0_3, "x")
  }), t2976), @int.asm_arith_tac), @tactics.all_tac])
  let t2973 = @tactics.subgoal_then(@term_syntax.parse_term("abs(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) - x) == x - real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x2970 : @kernel.Thm) => @tactics.assume_tac(x2970))
  let t2969 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) == (y : Real))"), (x2966 : @kernel.Thm) => @tactics.label_tac("mneq", x2966))
  let t2964 = @tactics.use_then("xneq0", fn(x2962 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x2962
    @tactics.label_tac("misfloat", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_M_POW_E_IS_FLOAT")))(xneq0_2))
  })
  let t2959 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t2960 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x2957 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x2957
    dump_gm_info(xneq0_1, "x")
  }), @int.asm_arith_tac), t2959])
  let t2956 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t2961 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2956), @tactics.conj_tac), t2960), @tactics.all_tac])
  let t3030 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x2953 : @kernel.Thm) => @tactics.assume_tac(x2953)), t2961), t2964), t2969), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2973), t2977), t2985), t2989), t3029])
  let t3031 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)")), t3030), @tactics.all_tac])
  let t2952 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) <= abs((y : Real))"), (x2949 : @kernel.Thm) => @tactics.label_tac("absylower", x2949))
  let t2942 = @simp.once_rewrite_rule(@list.List([@fixed_thms.thm("FIXED_NEG_SYM")]))(@fixed_thms.thm("FIXED_FINF_IN_FIXED"))
  let t2943 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(t2942)
  let t2944 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t2943)]))
  let t2941 = @tactics.exists_tac(@term_syntax.parse_term("-finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"))
  let t2945 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2941), t2944), @int.asm_arith_tac)
  let t2939 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_FINF_IN_FIXED"))
  let t2940 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t2939)]))
  let t2938 = @tactics.exists_tac(@term_syntax.parse_term("finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"))
  let t2946 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2938), t2940), @int.asm_arith_tac), t2945])
  let t2937 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"))
  let t2947 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])), t2937), t2946), @tactics.all_tac])
  let t2936 = @class.asm_cases_tac(@term_syntax.parse_term("abs((y : Real)) == real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x)))"))
  let t2933 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_ZERO_IN_FIXED"))
  let t2934 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t2933)]))
  let t2932 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2931 = @simp.asm_rewrite_tac(@list.List([]))
  let t2930 = @tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO")))
  let t2929 = @simp.asm_rewrite_tac(@list.List([]))
  let t2928 = @tactics.use_then("xneq0", fn(x2926 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x2926
    dump_gm_info(xneq0, "x")
  })
  let t2925 = @simp.asm_rewrite_tac(@list.List([]))
  let t2924 = @tactics.match_mp_tac(thm_store.get("FLOAT_EQ_IPOW"))
  let t2935 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == (b && a)"))]))), t2924), t2925), t2928), t2929), t2930), t2931), @tactics.all_tac])), t2932), t2934), @class.cond_cases_tac), @list.List([@int.asm_arith_tac, @int.asm_arith_tac])), @tactics.all_tac])
  let t2923 = @class.asm_cases_tac(@term_syntax.parse_term("abs((y : Real)) == real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"))
  let t2922 = @tactics.disch_then((x2921 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "yisfloat", "yisclosest"]), x2921))
  let t3261 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2922), t2923), t2935), t2936), t2947), t2952), t3031), t3036), t3236), t3241), t3253), t3254), t3255), t3258), t3259), t3260)
  thm_store.set("FLOAT_REVERSE_NORMALIZE_FLOAT", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ y : Real, !(x == real_of_num(0)) && is_float(fmt, y) && fl_is_closest(fmt, x, y) → (!(abs(y) == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x)))) → greatest_m(fmt, y) == greatest_m(fmt, x) && greatest_e(fmt, y) == greatest_e(fmt, x)) && (∃ z : Real, is_fixed(to_fformat(fmt, greatest_e(fmt, x)), z) && (if real_of_num(0) <= y { y == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + z } else { y == -(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + z }))"), t3261))
}

///|
/// FLOAT_REVERSE_NORMALIZE_LE
fn step_57() -> Unit raise {
  let t3296 = @kernel.assume_rule(@term_syntax.parse_term("!closer(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)), (y : Real), x)"))
  let t3297 = @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3296)), @int.asm_arith_tac)
  let t3295 = @kernel.assume_rule(@term_syntax.parse_term("closer((y : Real), real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)), x)"))
  let t3298 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3295)), @int.asm_arith_tac), t3297])
  let t3294 = @tactics.use_then("yisclosest", fn(x3287 : @kernel.Thm) -> (@tactics.Tactic) {
    let yisclosest = x3287
    @tactics.use_then("misfloat", fn(x3289 : @kernel.Thm) -> (@tactics.Tactic) {
      let misfloat = x3289
      @tactics.use_then("mneq", fn(x3291 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let mneq = x3291
        let t3293 = @bool.conj(misfloat, mneq)
        @tactics.disj_cases_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest))(t3293))
      })
    })
  })
  let t3285 = @simp.asm_rewrite_tac(@list.List([]))
  let t3286 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3283 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x3283
    dump_gm_info(xneq0_2, "x")
  }), t3285), @int.asm_arith_tac), @tactics.all_tac])
  let t3282 = @tactics.subgoal_then(@term_syntax.parse_term("abs(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) - x) == x - real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x3279 : @kernel.Thm) => @tactics.assume_tac(x3279))
  let t3278 = @tactics.label_tac("mneq", @kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) == (y : Real))")))
  let t3277 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) == (y : Real)"))
  let t3276 = @tactics.use_then("xneq0", fn(x3274 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x3274
    @tactics.label_tac("misfloat", @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_M_POW_E_IS_FLOAT")))(xneq0_1))
  })
  let t3271 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t3272 = @list.List([@tactics.then_tac(@tactics.use_then("xneq0", fn(x3269 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x3269
    dump_gm_info(xneq0, "x")
  }), @int.asm_arith_tac), t3271])
  let t3268 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3273 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3268), @tactics.conj_tac), t3272), @tactics.all_tac])
  let t3267 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x3264 : @kernel.Thm) => @tactics.assume_tac(x3264))
  let t3263 = @tactics.disch_then((x3262 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "xgeq0", "yisclosest"]), x3262))
  let t3299 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3263), t3267), t3273), t3276), t3277), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3278), t3282), t3286), t3294), t3298)
  thm_store.set("FLOAT_REVERSE_NORMALIZE_LE", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ y : Real, !(x == real_of_num(0)) && real_of_num(0) <= x && fl_is_closest(fmt, x, y) → real_of_num(0) <= y"), t3299))
}

///|
/// FLOAT_REVERSE_NORMALIZE_LE_2
fn step_58() -> Unit raise {
  let t3336 = @kernel.assume_rule(@term_syntax.parse_term("!closer(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))), (y : Real), x)"))
  let t3337 = @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3336)), @int.asm_arith_tac)
  let t3335 = @kernel.assume_rule(@term_syntax.parse_term("closer((y : Real), -(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))), x)"))
  let t3338 = @list.List([@tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([@common.thm("closer")]))(t3335)), @int.asm_arith_tac), t3337])
  let t3334 = @tactics.use_then("yisclosest", fn(x3327 : @kernel.Thm) -> (@tactics.Tactic) {
    let yisclosest = x3327
    @tactics.use_then("misfloat", fn(x3329 : @kernel.Thm) -> (@tactics.Tactic) {
      let misfloat = x3329
      @tactics.use_then("mneq", fn(x3331 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let mneq = x3331
        let t3333 = @bool.conj(misfloat, mneq)
        @tactics.disj_cases_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest))(t3333))
      })
    })
  })
  let t3326 = @tactics.label_tac("mneq", @kernel.assume_rule(@term_syntax.parse_term("!(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) == (y : Real))")))
  let t3325 = @class.asm_cases_tac(@term_syntax.parse_term("-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) == (y : Real)"))
  let t3323 = @simp.asm_rewrite_tac(@list.List([]))
  let t3324 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3321 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x3321
    dump_gm_info(xneq0_2, "x")
  }), t3323), @int.asm_arith_tac), @tactics.all_tac])
  let t3320 = @tactics.subgoal_then(@term_syntax.parse_term("abs(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) - x) == -x - real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x3317 : @kernel.Thm) => @tactics.assume_tac(x3317))
  let t3316 = @tactics.use_then("xneq0", fn(x3313 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x3313
    let t3315 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_M_POW_E_IS_FLOAT")))(xneq0_1)
    @tactics.label_tac("misfloat", @simp.once_rewrite_rule(@list.List([thm_store.get("FLOAT_NEG_IS_FLOAT")]))(t3315))
  })
  let t3310 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t3309 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t3311 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x3307 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x3307
    dump_gm_info(xneq0, "x")
  }), t3309), @int.asm_arith_tac), t3310])
  let t3306 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t3312 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3306), @tactics.conj_tac), t3311), @tactics.all_tac])
  let t3305 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x3302 : @kernel.Thm) => @tactics.assume_tac(x3302))
  let t3301 = @tactics.disch_then((x3300 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "xlt0", "yisclosest"]), x3300))
  let t3339 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3301), t3305), t3312), t3316), t3320), t3324), t3325), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3326), t3334), t3338)
  thm_store.set("FLOAT_REVERSE_NORMALIZE_LE_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ y : Real, !(x == real_of_num(0)) && !(real_of_num(0) <= x) && fl_is_closest(fmt, x, y) → !(real_of_num(0) <= y)"), t3339))
}

///|
/// CLOSEST_LEMMA_1
fn step_59() -> Unit raise {
  let t3340 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t3341 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3340), @int.arith_tac)
  thm_store.set("CLOSEST_LEMMA_1", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, ∀ z : Real, (closer(x, y, a) || !closer(y, x, a)) && y <= a && z < y → closer(x, z, a)"), t3341))
}

///|
/// CLOSEST_LEMMA_2
fn step_60() -> Unit raise {
  let t3342 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t3343 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3342), @int.arith_tac)
  thm_store.set("CLOSEST_LEMMA_2", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, ∀ y : Real, ∀ z : Real, (closer(x, y, a) || !closer(y, x, a)) && a <= y && y < z → closer(x, z, a)"), t3343))
}

///|
/// FLOAT_IS_CLOSEST_FIXED
fn step_61() -> Unit raise {
  let t4006 = @simp.asm_rewrite_tac(@list.List([]))
  let t4005 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(x : Real) * (y : Real) == -(x * y)"))]))
  let t4007 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((y : Real) + (x : Real) == (z : Real)) == (y == -x + z)"))])), t4005), t4006), @int.asm_arith_tac)
  let t4004 = @simp.asm_rewrite_tac(@list.List([]))
  let t4008 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((y : Real) - (x : Real) == (z : Real)) == (y == x + z)"))])), t4004), @int.asm_arith_tac), t4007])
  let t4009 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("greatest_r")])), @class.cond_cases_tac), t4008)])
  let t4003 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_r((fmt : Flformat), (y : Real)) == (z : Real)"), fn(x4001 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_6 = x4001
    @simp.rewrite_tac(@list.List([thm_6]))
  })
  let t4000 = @simp.asm_rewrite_tac(@list.List([]))
  let t3999 = @tactics.use_then("eqclauses", fn(x3996 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqclauses = x3996
    let t3998 = @kernel.assume_rule(@term_syntax.parse_term("!(abs((y : Real)) == real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x))))"))
    @common.label_conjuncts_tac(@list.List(["ygmeq", "ygeeq"]), @drule.match_mp(eqclauses)(t3998))
  })
  let t3992 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_1")]))
  let t3991 = @simp.asm_rewrite_tac(@list.List([]))
  let t3990 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t3989 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → !(x - 1 == 0)")))
  let t3988 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_EVEN")]))
  let t3987 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXP")]))
  let t3986 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FF_FINF")]))
  let t3983 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_FINF_IN_FIXED"))
  let t3984 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3983)]))
  let t3985 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_FF_NEG")), t3984), @tactics.all_tac])
  let t3982 = @tactics.subgoal_then(@term_syntax.parse_term("ff(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), -finf(to_fformat(fmt, greatest_e(fmt, x)))) == ff(to_fformat(fmt, greatest_e(fmt, x)), finf(to_fformat(fmt, greatest_e(fmt, x))))"), fn(x3980 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_5 = x3980
    @simp.rewrite_tac(@list.List([thm_5]))
  })
  let t3993 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(z : Real) == -finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), fn(x3978 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_4 = x3978
    @simp.rewrite_tac(@list.List([thm_4]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3982), t3985), t3986), t3987), t3988), t3989), t3990), t3991), t3992)
  let t3977 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_1")]))
  let t3976 = @simp.asm_rewrite_tac(@list.List([]))
  let t3975 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t3974 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (x : Num) → !(x - 1 == 0)")))
  let t3973 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_EVEN")]))
  let t3972 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXP")]))
  let t3971 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FF_FINF")]))
  let t3994 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(z : Real) == finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), fn(x3969 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_3 = x3969
    @simp.rewrite_tac(@list.List([thm_3]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3971), t3972), t3973), t3974), t3975), t3976), t3977), t3993])
  let t3968 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"))
  let t3967 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN")]))
  let t3966 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FF_ZERO")]))
  let t3964 = @simp.asm_rewrite_tac(@list.List([]))
  let t3963 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t3962 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t3961 = @simp.asm_rewrite_tac(@list.List([]))
  let t3960 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) + real_of_num(1)) * (z : Real) == x * z + z"))]))
  let t3959 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t3957 = @simp.rewrite_tac(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(greatest_m((fmt : Flformat), (x : Real)) == flr(fmt) - 1)"))]))
  let t3956 = @tactics.use_then("xgmeq", fn(x3954 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq = x3954
    @simp.rewrite_tac(@list.List([@equal.gsym(xgmeq)]))
  })
  let t3953 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t3952 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) < (y : Num) && !(x == y - 1) → x < y - 1")))
  let t3951 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((m : Num) + 1 < flr((fmt : Flformat))) == (m < flr(fmt) - 1)"))]))
  let t3958 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3951), t3952), @tactics.conj_tac), t3953), t3956), t3957), @tactics.all_tac])
  let t3950 = @tactics.use_then("xneq0", fn(x3948 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x3948
    dump_gm_info(xneq0_8, "x")
  })
  let t3946 = @simp.asm_rewrite_tac(@list.List([]))
  let t3947 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO"))), t3946), @tactics.all_tac])
  let t3945 = @tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) + 1"))
  let t3944 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t3943 = @tactics.match_mp_tac(thm_store.get("FLOAT_EQ_IPOW_R_0"))
  let t3941 = @simp.asm_rewrite_tac(@list.List([]))
  let t3940 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t3939 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t3938 = @simp.asm_rewrite_tac(@list.List([]))
  let t3936 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t3935 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (n : Num) → 1 <= n")))
  let t3937 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_OF_NUM_SUB")), t3935), t3936), @tactics.all_tac])
  let t3934 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat))) - real_of_num(1) == real_of_num(flr(fmt) - 1)"), fn(x3932 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x3932
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t3931 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) * (y : Real) == (x - real_of_num(1)) * y + y"))]))
  let t3930 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(1) * ((x : Real) * (y : Real)) == y * x"))]))
  let t3929 = @simp.rewrite_tac(@list.List([@common.thm("IPOW_TO_1")]))
  let t3927 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t3928 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t3927))]))
  let t3926 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")])), @tactics.all_tac])
  let t3924 = @simp.asm_rewrite_tac(@list.List([]))
  let t3925 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO"))), t3924), @tactics.all_tac])
  let t3923 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t3922 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) + int_of_num(1)"))
  let t3942 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_EQ_IPOW_R_0")), t3922), t3923), @tactics.conj_tac), t3925), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), @tactics.conj_tac), t3926), t3928), t3929), t3930), t3931), t3934), t3937), t3938), t3939), t3940), t3941), @tactics.all_tac])
  let t3965 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == flr(fmt) - 1")), t3942), t3943), t3944), t3945), @tactics.conj_tac), t3947), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t3950), @tactics.conj_tac), t3958), t3959), t3960), t3961), t3962), t3963), t3964), @tactics.all_tac])
  let t3995 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("greatest_r((fmt : Flformat), (y : Real)) == real_of_num(0)"), fn(x3920 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x3920
    @simp.rewrite_tac(@list.List([thm_1]))
  }), t3965), t3966), t3967), t3968), t3994), @tactics.all_tac])
  let t3919 = @class.asm_cases_tac(@term_syntax.parse_term("abs((y : Real)) == real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x)))"))
  let t3917 = @simp.asm_rewrite_tac(@list.List([]))
  let t3916 = @tactics.use_then("yisclosest", fn(x3914 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yisclosest_6 = x3914
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_6))
  })
  let t3913 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t3912 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (s : Real) == (y : Real))"), (x3909 : @kernel.Thm) => @tactics.label_tac("sneq", x3909))
  let t3906 = @simp.asm_rewrite_tac(@list.List([]))
  let t3907 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT_2")), t3906), @tactics.all_tac])
  let t3905 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), -(real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (s : Real))"), (x3902 : @kernel.Thm) => @tactics.label_tac("splusfloat", x3902))
  let t3900 = @tactics.use_then("eqy", fn(x3879 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_11 = x3879
    @simp.gen_rewrite_tac(fn(x3899 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3895 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3891 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3887 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3881 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3882 = @equal.rator_conv(x3881)
              fn(x3883 : @kernel.Term) -> @kernel.Thm raise {
                s3882(x3883)
              }
            })((fn(x3884 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3885 = @equal.rand_conv(x3884)
              fn(x3886 : @kernel.Term) -> @kernel.Thm raise {
                s3885(x3886)
              }
            })(x3887))
          })((fn(x3888 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3889 = @equal.rator_conv(x3888)
            fn(x3890 : @kernel.Term) -> @kernel.Thm raise {
              s3889(x3890)
            }
          })(x3891))
        })((fn(x3892 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3893 = @equal.rand_conv(x3892)
          fn(x3894 : @kernel.Term) -> @kernel.Thm raise {
            s3893(x3894)
          }
        })(x3895))
      })((fn(x3896 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3897 = @equal.once_depth_conv(x3896)
        fn(x3898 : @kernel.Term) -> @kernel.Thm raise {
          s3897(x3898)
        }
      })(x3899))
    }, @list.List([eqy_11]))
  })
  let t3878 = @tactics.use_then("eqy", fn(x3861 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_10 = x3861
    @simp.gen_rewrite_tac(fn(x3877 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3873 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3869 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3863 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3864 = @equal.rand_conv(x3863)
            fn(x3865 : @kernel.Term) -> @kernel.Thm raise {
              s3864(x3865)
            }
          })((fn(x3866 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3867 = @equal.rand_conv(x3866)
            fn(x3868 : @kernel.Term) -> @kernel.Thm raise {
              s3867(x3868)
            }
          })(x3869))
        })((fn(x3870 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3871 = @equal.rand_conv(x3870)
          fn(x3872 : @kernel.Term) -> @kernel.Thm raise {
            s3871(x3872)
          }
        })(x3873))
      })((fn(x3874 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3875 = @equal.once_depth_conv(x3874)
        fn(x3876 : @kernel.Term) -> @kernel.Thm raise {
          s3875(x3876)
        }
      })(x3877))
    }, @list.List([eqy_10]))
  })
  let t3860 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + ((b : Real) - (c : Real)) == a + b - c"))]))
  let t3859 = @tactics.subgoal_then(@term_syntax.parse_term("-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (z : Real) == (y : Real)"), (x3856 : @kernel.Thm) => @tactics.label_tac("eqy", x3856))
  let t3854 = @tactics.use_then("xneq0", fn(x3851 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x3851
    let t3853 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_7)
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t3853))]))
  })
  let t3849 = @simp.asm_rewrite_tac(@list.List([]))
  let t3848 = @term_syntax.parse_term("(x : Real)")
  let t3850 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t3848]), thm_store.get("FLOAT_REVERSE_NORMALIZE_LE_2"))), t3849), @tactics.all_tac])
  let t3847 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"), (x3844 : @kernel.Thm) => @tactics.label_tac("ygeq0", x3844))
  let t3842 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((z : Real) - (y : Real)) == abs(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (z - (-(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + y)))"))]))
  let t3841 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t3839 = @simp.asm_rewrite_tac(@list.List([]))
  let t3838 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t3837 = @simp.asm_rewrite_tac(@list.List([]))
  let t3836 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t3835 = @tactics.match_mp_tac(thm_store.get("CLOSEST_LEMMA_2"))
  let t3834 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (s : Real)"), (x3831 : @kernel.Thm) => @tactics.assume_tac(x3831))
  let t3830 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t3840 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == real_of_num(0)")), t3830), t3834), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @tactics.disj1_tac), t3835), t3836), t3837), t3838), t3839), @tactics.all_tac])
  let t3829 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (s : Real)"))
  let t3826 = @simp.asm_rewrite_tac(@list.List([]))
  let t3827 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0")), t3826), @int.asm_arith_tac])
  let t3825 = @simp.asm_rewrite_tac(@list.List([]))
  let t3824 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t3823 = @tactics.match_mp_tac(thm_store.get("CLOSEST_LEMMA_1"))
  let t3821 = @simp.asm_rewrite_tac(@list.List([]))
  let t3820 = @tactics.use_then("yisclosest", fn(x3818 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yisclosest_5 = x3818
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_5))
  })
  let t3817 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t3816 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (s : Real) == (y : Real))"), (x3813 : @kernel.Thm) => @tactics.label_tac("sneq", x3813))
  let t3810 = @simp.asm_rewrite_tac(@list.List([]))
  let t3811 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT")), t3810), @tactics.all_tac])
  let t3809 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (s : Real))"), (x3806 : @kernel.Thm) => @tactics.label_tac("splusfloat", x3806))
  let t3804 = @tactics.use_then("eqy", fn(x3783 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_9 = x3783
    @simp.gen_rewrite_tac(fn(x3803 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3799 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3795 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3791 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3785 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3786 = @equal.rator_conv(x3785)
              fn(x3787 : @kernel.Term) -> @kernel.Thm raise {
                s3786(x3787)
              }
            })((fn(x3788 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3789 = @equal.rand_conv(x3788)
              fn(x3790 : @kernel.Term) -> @kernel.Thm raise {
                s3789(x3790)
              }
            })(x3791))
          })((fn(x3792 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3793 = @equal.rator_conv(x3792)
            fn(x3794 : @kernel.Term) -> @kernel.Thm raise {
              s3793(x3794)
            }
          })(x3795))
        })((fn(x3796 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3797 = @equal.rand_conv(x3796)
          fn(x3798 : @kernel.Term) -> @kernel.Thm raise {
            s3797(x3798)
          }
        })(x3799))
      })((fn(x3800 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3801 = @equal.once_depth_conv(x3800)
        fn(x3802 : @kernel.Term) -> @kernel.Thm raise {
          s3801(x3802)
        }
      })(x3803))
    }, @list.List([eqy_9]))
  })
  let t3782 = @tactics.use_then("eqy", fn(x3765 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_8 = x3765
    @simp.gen_rewrite_tac(fn(x3781 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3777 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3773 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3767 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3768 = @equal.rand_conv(x3767)
            fn(x3769 : @kernel.Term) -> @kernel.Thm raise {
              s3768(x3769)
            }
          })((fn(x3770 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3771 = @equal.rand_conv(x3770)
            fn(x3772 : @kernel.Term) -> @kernel.Thm raise {
              s3771(x3772)
            }
          })(x3773))
        })((fn(x3774 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3775 = @equal.rand_conv(x3774)
          fn(x3776 : @kernel.Term) -> @kernel.Thm raise {
            s3775(x3776)
          }
        })(x3777))
      })((fn(x3778 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3779 = @equal.once_depth_conv(x3778)
        fn(x3780 : @kernel.Term) -> @kernel.Thm raise {
          s3779(x3780)
        }
      })(x3781))
    }, @list.List([eqy_8]))
  })
  let t3764 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (z : Real) == (y : Real)"), (x3761 : @kernel.Thm) => @tactics.label_tac("eqy", x3761))
  let t3759 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + ((b : Real) - (c : Real)) == a + b - c"))]))
  let t3758 = @tactics.use_then("xneq0", fn(x3755 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_6 = x3755
    let t3757 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_6)
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t3757))]))
  })
  let t3753 = @simp.asm_rewrite_tac(@list.List([]))
  let t3752 = @term_syntax.parse_term("(x : Real)")
  let t3754 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t3752]), thm_store.get("FLOAT_REVERSE_NORMALIZE_LE"))), t3753), @tactics.all_tac])
  let t3751 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x3748 : @kernel.Thm) => @tactics.label_tac("ygeq0", x3748))
  let t3746 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((z : Real) - (y : Real)) == abs(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (z - (real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + y)))"))]))
  let t3822 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t3746), t3751), t3754), t3758), t3759), t3764), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3782), t3804), t3809), t3811), t3816), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3817), t3820), t3821), @tactics.all_tac])
  let t3828 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (s : Real)")), t3822), @tactics.disj1_tac), t3823), t3824), t3825), @tactics.conj_tac), t3827), @tactics.all_tac])
  let t3745 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t3744 = @tactics.remove_then("sinfixed", fn(x3741 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sinfixed_2 = x3741
    let t3743 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(sinfixed_2)
    @tactics.label_tac("sfixed", @simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3743))
  })
  let t3740 = @tactics.disch_then((x3739 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sinfixed", "sneqz"]), x3739))
  let t3918 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed_thms.thm("is_closest")])), @tactics.gen_tac), t3740), t3744), t3745), t3828), t3829), t3840), t3841), t3842), t3847), t3850), t3854), t3859), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3860), t3878), t3900), t3905), t3907), t3912), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3913), t3916), t3917), @tactics.all_tac])
  let t3737 = @simp.asm_rewrite_tac(@list.List([]))
  let t3736 = @tactics.use_then("yisclosest", fn(x3734 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yisclosest_4 = x3734
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_4))
  })
  let t3733 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t3732 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) == (y : Real))"), (x3729 : @kernel.Thm) => @tactics.label_tac("sneq", x3729))
  let t3725 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_ZERO_IN_FIXED"))
  let t3726 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3725)]))
  let t3724 = @simp.asm_rewrite_tac(@list.List([]))
  let t3723 = @tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT"))
  let t3722 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == x + real_of_num(0)"))]))
  let t3727 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FLOAT_NEG_IS_FLOAT"))])), t3722), t3723), t3724), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t3726), @tactics.all_tac])
  let t3721 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), -(real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))))"), (x3718 : @kernel.Thm) => @tactics.label_tac("splusfloat", x3718))
  let t3716 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + real_of_num(0) == x"))]))
  let t3715 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (real_of_num(0) - (y : Real)) == x - y"))]))
  let t3714 = @tactics.use_then("eqy", fn(x3693 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_7 = x3693
    @simp.gen_rewrite_tac(fn(x3713 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3705 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3701 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3695 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3696 = @equal.rator_conv(x3695)
              fn(x3697 : @kernel.Term) -> @kernel.Thm raise {
                s3696(x3697)
              }
            })((fn(x3698 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3699 = @equal.rand_conv(x3698)
              fn(x3700 : @kernel.Term) -> @kernel.Thm raise {
                s3699(x3700)
              }
            })(x3701))
          })((fn(x3702 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3703 = @equal.rator_conv(x3702)
            fn(x3704 : @kernel.Term) -> @kernel.Thm raise {
              s3703(x3704)
            }
          })(x3705))
        })((fn(x3706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3707 = @equal.rand_conv(x3706)
          fn(x3708 : @kernel.Term) -> @kernel.Thm raise {
            s3707(x3708)
          }
        })(x3709))
      })((fn(x3710 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3711 = @equal.once_depth_conv(x3710)
        fn(x3712 : @kernel.Term) -> @kernel.Thm raise {
          s3711(x3712)
        }
      })(x3713))
    }, @list.List([eqy_7]))
  })
  let t3692 = @tactics.use_then("eqy", fn(x3675 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_6 = x3675
    @simp.gen_rewrite_tac(fn(x3691 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3687 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3683 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3677 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3678 = @equal.rand_conv(x3677)
            fn(x3679 : @kernel.Term) -> @kernel.Thm raise {
              s3678(x3679)
            }
          })((fn(x3680 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3681 = @equal.rand_conv(x3680)
            fn(x3682 : @kernel.Term) -> @kernel.Thm raise {
              s3681(x3682)
            }
          })(x3683))
        })((fn(x3684 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3685 = @equal.rand_conv(x3684)
          fn(x3686 : @kernel.Term) -> @kernel.Thm raise {
            s3685(x3686)
          }
        })(x3687))
      })((fn(x3688 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3689 = @equal.once_depth_conv(x3688)
        fn(x3690 : @kernel.Term) -> @kernel.Thm raise {
          s3689(x3690)
        }
      })(x3691))
    }, @list.List([eqy_6]))
  })
  let t3674 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + ((b : Real) - (c : Real)) == a + b - c"))]))
  let t3673 = @tactics.subgoal_then(@term_syntax.parse_term("-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (z : Real) == (y : Real)"), (x3670 : @kernel.Thm) => @tactics.label_tac("eqy", x3670))
  let t3668 = @tactics.use_then("xneq0", fn(x3665 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_5 = x3665
    let t3667 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_5)
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t3667))]))
  })
  let t3663 = @simp.asm_rewrite_tac(@list.List([]))
  let t3662 = @term_syntax.parse_term("(x : Real)")
  let t3664 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t3662]), thm_store.get("FLOAT_REVERSE_NORMALIZE_LE_2"))), t3663), @tactics.all_tac])
  let t3661 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"), (x3658 : @kernel.Thm) => @tactics.label_tac("ygeq0", x3658))
  let t3656 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((z : Real) - (y : Real)) == abs(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (z - (-(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + y)))"))]))
  let t3655 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t3653 = @simp.asm_rewrite_tac(@list.List([]))
  let t3652 = @tactics.use_then("yisclosest", fn(x3650 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yisclosest_3 = x3650
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_3))
  })
  let t3649 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t3648 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + real_of_num(0) == (y : Real))"), (x3645 : @kernel.Thm) => @tactics.label_tac("sneq", x3645))
  let t3641 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(@fixed_thms.thm("FIXED_ZERO_IN_FIXED"))
  let t3642 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3641)]))
  let t3640 = @simp.asm_rewrite_tac(@list.List([]))
  let t3643 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT")), t3640), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t3642), @tactics.all_tac])
  let t3639 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + real_of_num(0))"), (x3636 : @kernel.Thm) => @tactics.label_tac("splusfloat", x3636))
  let t3634 = @tactics.use_then("eqy", fn(x3617 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_5 = x3617
    @simp.gen_rewrite_tac(fn(x3633 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3629 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3625 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3619 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3620 = @equal.rand_conv(x3619)
            fn(x3621 : @kernel.Term) -> @kernel.Thm raise {
              s3620(x3621)
            }
          })((fn(x3622 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3623 = @equal.rand_conv(x3622)
            fn(x3624 : @kernel.Term) -> @kernel.Thm raise {
              s3623(x3624)
            }
          })(x3625))
        })((fn(x3626 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3627 = @equal.rand_conv(x3626)
          fn(x3628 : @kernel.Term) -> @kernel.Thm raise {
            s3627(x3628)
          }
        })(x3629))
      })((fn(x3630 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3631 = @equal.once_depth_conv(x3630)
        fn(x3632 : @kernel.Term) -> @kernel.Thm raise {
          s3631(x3632)
        }
      })(x3633))
    }, @list.List([eqy_5]))
  })
  let t3616 = @tactics.use_then("eqy", fn(x3599 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_4 = x3599
    @simp.gen_rewrite_tac(fn(x3615 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3611 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3607 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3601 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3602 = @equal.rator_conv(x3601)
            fn(x3603 : @kernel.Term) -> @kernel.Thm raise {
              s3602(x3603)
            }
          })((fn(x3604 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3605 = @equal.rand_conv(x3604)
            fn(x3606 : @kernel.Term) -> @kernel.Thm raise {
              s3605(x3606)
            }
          })(x3607))
        })((fn(x3608 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3609 = @equal.rator_conv(x3608)
          fn(x3610 : @kernel.Term) -> @kernel.Thm raise {
            s3609(x3610)
          }
        })(x3611))
      })((fn(x3612 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3613 = @equal.once_depth_conv(x3612)
        fn(x3614 : @kernel.Term) -> @kernel.Thm raise {
          s3613(x3614)
        }
      })(x3615))
    }, @list.List([eqy_4]))
  })
  let t3598 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + ((b : Real) - (y : Real)) == a + b - y"))]))
  let t3597 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (z : Real) == (y : Real)"), (x3594 : @kernel.Thm) => @tactics.label_tac("eqy", x3594))
  let t3592 = @tactics.use_then("xneq0", fn(x3589 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x3589
    let t3591 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_4)
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t3591))]))
  })
  let t3587 = @simp.asm_rewrite_tac(@list.List([]))
  let t3586 = @term_syntax.parse_term("(x : Real)")
  let t3588 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t3586]), thm_store.get("FLOAT_REVERSE_NORMALIZE_LE"))), t3587), @tactics.all_tac])
  let t3585 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x3582 : @kernel.Thm) => @tactics.label_tac("ygeq0", x3582))
  let t3654 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((z : Real) - (y : Real)) == abs(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (z - (real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + y)))"))])), t3585), t3588), t3592), t3597), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3598), t3616), t3634), t3639), t3643), t3648), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3649), t3652), t3653), @tactics.all_tac])
  let t3580 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t3738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t3580), t3654), t3655), t3656), t3661), t3664), t3668), t3673), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3674), t3692), t3714), t3715), t3716), t3721), t3727), t3732), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3733), t3736), t3737), @tactics.all_tac])
  let t3579 = @tactics.subgoal_then(@term_syntax.parse_term("closer((z : Real), real_of_num(0), greatest_r((fmt : Flformat), (x : Real))) || !closer(real_of_num(0), z, greatest_r(fmt, x))"), (x3576 : @kernel.Thm) => @tactics.label_tac("zcloser0", x3576))
  let t3573 = @simp.asm_rewrite_tac(@list.List([]))
  let t3572 = @tactics.use_then("yisclosest", fn(x3570 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yisclosest_2 = x3570
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_2))
  })
  let t3569 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t3568 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + ((b : Real) - (c : Real)) == a + b - c"))]))
  let t3567 = @tactics.subgoal_then(@term_syntax.parse_term("!(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (s : Real) == (y : Real))"), (x3564 : @kernel.Thm) => @tactics.label_tac("sneq", x3564))
  let t3561 = @tactics.use_then("sinfixed", fn(x3558 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sinfixed_1 = x3558
    let t3560 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(sinfixed_1)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3560)]))
  })
  let t3557 = @simp.asm_rewrite_tac(@list.List([]))
  let t3562 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT_2")), t3557), t3561), @tactics.all_tac])
  let t3556 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), -(real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (s : Real))"), (x3553 : @kernel.Thm) => @tactics.label_tac("splusfloat", x3553))
  let t3551 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (real_of_num(0) - (y : Real)) == x - y"))]))
  let t3550 = @tactics.use_then("eqy", fn(x3529 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_3 = x3529
    @simp.gen_rewrite_tac(fn(x3549 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3545 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3541 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3537 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3531 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3532 = @equal.rator_conv(x3531)
              fn(x3533 : @kernel.Term) -> @kernel.Thm raise {
                s3532(x3533)
              }
            })((fn(x3534 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3535 = @equal.rand_conv(x3534)
              fn(x3536 : @kernel.Term) -> @kernel.Thm raise {
                s3535(x3536)
              }
            })(x3537))
          })((fn(x3538 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3539 = @equal.rator_conv(x3538)
            fn(x3540 : @kernel.Term) -> @kernel.Thm raise {
              s3539(x3540)
            }
          })(x3541))
        })((fn(x3542 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3543 = @equal.rand_conv(x3542)
          fn(x3544 : @kernel.Term) -> @kernel.Thm raise {
            s3543(x3544)
          }
        })(x3545))
      })((fn(x3546 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3547 = @equal.once_depth_conv(x3546)
        fn(x3548 : @kernel.Term) -> @kernel.Thm raise {
          s3547(x3548)
        }
      })(x3549))
    }, @list.List([eqy_3]))
  })
  let t3528 = @tactics.use_then("eqy", fn(x3511 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_2 = x3511
    @simp.gen_rewrite_tac(fn(x3527 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3523 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3519 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3513 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3514 = @equal.rand_conv(x3513)
            fn(x3515 : @kernel.Term) -> @kernel.Thm raise {
              s3514(x3515)
            }
          })((fn(x3516 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3517 = @equal.rand_conv(x3516)
            fn(x3518 : @kernel.Term) -> @kernel.Thm raise {
              s3517(x3518)
            }
          })(x3519))
        })((fn(x3520 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3521 = @equal.rand_conv(x3520)
          fn(x3522 : @kernel.Term) -> @kernel.Thm raise {
            s3521(x3522)
          }
        })(x3523))
      })((fn(x3524 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3525 = @equal.once_depth_conv(x3524)
        fn(x3526 : @kernel.Term) -> @kernel.Thm raise {
          s3525(x3526)
        }
      })(x3527))
    }, @list.List([eqy_2]))
  })
  let t3510 = @tactics.subgoal_then(@term_syntax.parse_term("-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) == (y : Real)"), (x3507 : @kernel.Thm) => @tactics.label_tac("eqy", x3507))
  let t3505 = @tactics.use_then("xneq0", fn(x3502 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x3502
    let t3504 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_3)
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t3504))]))
  })
  let t3500 = @simp.asm_rewrite_tac(@list.List([]))
  let t3499 = @term_syntax.parse_term("(x : Real)")
  let t3501 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t3499]), thm_store.get("FLOAT_REVERSE_NORMALIZE_LE_2"))), t3500), @tactics.all_tac])
  let t3498 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"), (x3495 : @kernel.Thm) => @tactics.label_tac("ygeq0", x3495))
  let t3493 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((z : Real) - (y : Real)) == abs(-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + (z - (-(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + y)))"))]))
  let t3492 = @simp.rewrite_tac(@list.List([@common.thm("closer")]))
  let t3490 = @simp.asm_rewrite_tac(@list.List([]))
  let t3489 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t3488 = @simp.asm_rewrite_tac(@list.List([]))
  let t3487 = @tactics.match_mp_tac(@fixed_thms.thm("CLOSER_HIGHER"))
  let t3491 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (s : Real)"), (x3484 : @kernel.Thm) => @tactics.assume_tac(x3484)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @tactics.disj1_tac), t3487), t3488), t3489), t3490), @tactics.all_tac])
  let t3483 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (s : Real)"))
  let t3481 = @simp.asm_rewrite_tac(@list.List([]))
  let t3480 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t3479 = @tactics.match_mp_tac(@fixed_thms.thm("CLOSER_LOWER"))
  let t3477 = @simp.asm_rewrite_tac(@list.List([]))
  let t3476 = @tactics.use_then("yisclosest", fn(x3474 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yisclosest_1 = x3474
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([thm_store.get("fl_is_closest")]))(yisclosest_1))
  })
  let t3473 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("closer"))]))
  let t3472 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + ((b : Real) - (c : Real)) == a + b - c"))]))
  let t3471 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (s : Real) == (y : Real))"), (x3468 : @kernel.Thm) => @tactics.label_tac("sneq", x3468))
  let t3465 = @tactics.use_then("sinfixed", fn(x3462 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let sinfixed = x3462
    let t3464 = @simp.rewrite_rule(@list.List([@fixed.thm("fixed")]))(sinfixed)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(t3464)]))
  })
  let t3461 = @simp.asm_rewrite_tac(@list.List([]))
  let t3466 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_PLUS_FIXED_IS_FLOAT")), t3461), t3465), @tactics.all_tac])
  let t3460 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (s : Real))"), (x3457 : @kernel.Thm) => @tactics.label_tac("splusfloat", x3457))
  let t3455 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) + (real_of_num(0) - (y : Real)) == x - y"))]))
  let t3454 = @tactics.use_then("eqy", fn(x3433 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy_1 = x3433
    @simp.gen_rewrite_tac(fn(x3453 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3449 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3445 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3441 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x3435 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3436 = @equal.rator_conv(x3435)
              fn(x3437 : @kernel.Term) -> @kernel.Thm raise {
                s3436(x3437)
              }
            })((fn(x3438 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s3439 = @equal.rand_conv(x3438)
              fn(x3440 : @kernel.Term) -> @kernel.Thm raise {
                s3439(x3440)
              }
            })(x3441))
          })((fn(x3442 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3443 = @equal.rator_conv(x3442)
            fn(x3444 : @kernel.Term) -> @kernel.Thm raise {
              s3443(x3444)
            }
          })(x3445))
        })((fn(x3446 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3447 = @equal.rand_conv(x3446)
          fn(x3448 : @kernel.Term) -> @kernel.Thm raise {
            s3447(x3448)
          }
        })(x3449))
      })((fn(x3450 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3451 = @equal.once_depth_conv(x3450)
        fn(x3452 : @kernel.Term) -> @kernel.Thm raise {
          s3451(x3452)
        }
      })(x3453))
    }, @list.List([eqy_1]))
  })
  let t3432 = @tactics.use_then("eqy", fn(x3415 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqy = x3415
    @simp.gen_rewrite_tac(fn(x3431 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3427 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x3423 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x3417 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3418 = @equal.rand_conv(x3417)
            fn(x3419 : @kernel.Term) -> @kernel.Thm raise {
              s3418(x3419)
            }
          })((fn(x3420 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3421 = @equal.rand_conv(x3420)
            fn(x3422 : @kernel.Term) -> @kernel.Thm raise {
              s3421(x3422)
            }
          })(x3423))
        })((fn(x3424 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s3425 = @equal.rand_conv(x3424)
          fn(x3426 : @kernel.Term) -> @kernel.Thm raise {
            s3425(x3426)
          }
        })(x3427))
      })((fn(x3428 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3429 = @equal.once_depth_conv(x3428)
        fn(x3430 : @kernel.Term) -> @kernel.Thm raise {
          s3429(x3430)
        }
      })(x3431))
    }, @list.List([eqy]))
  })
  let t3414 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) == (y : Real)"), (x3411 : @kernel.Thm) => @tactics.label_tac("eqy", x3411))
  let t3409 = @tactics.use_then("xneq0", fn(x3406 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x3406
    let t3408 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_2)
    @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t3408))]))
  })
  let t3404 = @simp.asm_rewrite_tac(@list.List([]))
  let t3403 = @term_syntax.parse_term("(x : Real)")
  let t3405 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t3403]), thm_store.get("FLOAT_REVERSE_NORMALIZE_LE"))), t3404), @tactics.all_tac])
  let t3402 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x3399 : @kernel.Thm) => @tactics.label_tac("ygeq0", x3399))
  let t3397 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("abs((z : Real) - (y : Real)) == abs(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + (z - (real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + y)))"))]))
  let t3478 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@common.thm("closer")])), t3397), t3402), t3405), t3409), t3414), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3432), t3454), t3455), t3460), t3466), t3471), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3472), t3473), t3476), t3477), @tactics.all_tac])
  let t3482 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (s : Real)")), t3478), @tactics.disj1_tac), t3479), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3480), t3481), @tactics.all_tac])
  let t3396 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t3395 = @tactics.disch_then((x3394 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["sinfixed", "sneq0"]), x3394))
  let t3393 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("is_closest")]))
  let t3392 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN")]))
  let t3391 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FF_ZERO")]))
  let t3389 = @simp.asm_rewrite_tac(@list.List([]))
  let t3388 = @tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NOT_ZERO")))
  let t3387 = @simp.asm_rewrite_tac(@list.List([]))
  let t3386 = @tactics.use_then("xneq0", fn(x3384 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x3384
    dump_gm_info(xneq0_1, "x")
  })
  let t3383 = @simp.asm_rewrite_tac(@list.List([]))
  let t3382 = @tactics.exists_tac(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real))"))
  let t3381 = @tactics.exists_tac(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t3390 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_EQ_IPOW_R_0")), t3381), t3382), t3383), t3386), t3387), t3388), t3389), @tactics.all_tac])
  let t3380 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_r((fmt : Flformat), (y : Real)) == real_of_num(0)"), fn(x3378 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x3378
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t3377 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN")]))
  let t3376 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_FF_ZERO")]))
  let t3375 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == (b && a)"))]))
  let t3374 = @simp.asm_rewrite_tac(@list.List([]))
  let t3372 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_NEQ_0")]))
  let t3371 = @simp.rewrite_tac(@list.List([@fixed.thm("finf")]))
  let t3370 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!(real_of_num(0) == (y : Real)) → !((x : Real) == x + y)")))
  let t3373 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3370), t3371), t3372), @tactics.all_tac])
  let t3369 = @tactics.subgoal_then(@term_syntax.parse_term("!(abs((y : Real)) == real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + finf(to_fformat(fmt, greatest_e(fmt, x))))"), (x3366 : @kernel.Thm) => @tactics.label_tac("absyneq", x3366))
  let t3574 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) == real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x3362 : @kernel.Thm) => @tactics.label_tac("absyeq", x3362)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3369), t3373), t3374), t3375), t3376), t3377), t3380), t3390), t3391), t3392), t3393), @tactics.gen_tac), t3395), t3396), t3482), t3483), t3491), t3492), t3493), t3498), t3501), t3505), t3510), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3528), t3550), t3551), t3556), t3562), t3567), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3568), t3569), t3572), t3573), @tactics.all_tac])
  let t3360 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Real) == real_of_num(0)"))
  let t3359 = @simp.asm_rewrite_tac(@list.List([]))
  let t3358 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real)"))
  let t3357 = @tactics.remove_then("zexists", fn(x3354 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let zexists = x3354
    @tactics.choose_then((x3356 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["zfixed", "ynormed"]), x3356))(zexists)
  })
  let t3353 = @tactics.use_then("xneq0", fn(x3346 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0 = x3346
    @tactics.use_then("yisfloat", fn(x3348 : @kernel.Thm) -> (@tactics.Tactic) {
      let yisfloat = x3348
      @tactics.use_then("yisclosest", fn(x3350 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let yisclosest = x3350
        let t3352 = @bool.conj(xneq0, @bool.conj(yisfloat, yisclosest))
        @common.label_conjuncts_tac(@list.List(["eqclauses", "zexists"]), @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_REVERSE_NORMALIZE_FLOAT")))(t3352))
      })
    })
  })
  let t3345 = @tactics.disch_then((x3344 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "yisfloat", "yisclosest", "yfracexp"]), x3344))
  let t4010 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3345), t3353), t3357), t3358), t3359), t3360), t3574), t3579), t3738), @tactics.conj_tac), t3918), t3919), t3995), t3999), t4000), t4003), t4009)
  thm_store.set("FLOAT_IS_CLOSEST_FIXED", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ y : Real, !(x == real_of_num(0)) && is_float(fmt, y) && fl_is_closest(fmt, x, y) → (∃ z : Real, is_fixed(to_fformat(fmt, greatest_e(fmt, x)), z) && is_closest(to_fformat(fmt, greatest_e(fmt, x)), greatest_r(fmt, x), z) && (if real_of_num(0) <= y { y == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + z } else { y == -(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + z }) && EVEN(ff(to_fformat(fmt, greatest_e(fmt, y)), greatest_r(fmt, y))) == EVEN(ff(to_fformat(fmt, greatest_e(fmt, x)), z)))"), t4010))
}

///|
/// fl_norm_frac
fn step_62() -> Unit raise {
  thm_store.set("fl_norm_frac", @define.define_(@term_syntax.parse_term("(fl_norm_frac : (Flformat, Real) -> Num)((fmt : Flformat), (y : Real)) == greatest_m(fmt, y) * EXP(flr(fmt), flp(fmt) - 1) + ff(to_fformat(fmt, greatest_e(fmt, y)), greatest_r(fmt, y))")))
}

///|
/// fl_to_even
fn step_63() -> Unit raise {
  thm_store.set("fl_to_even", @define.define_(@term_syntax.parse_term("(fl_to_even : (Flformat, Real, Real) -> Bool)((fmt : Flformat), (x : Real), (y : Real)) == (∀ y2 : Real, is_float(fmt, y2) && fl_is_closest(fmt, x, y) && fl_is_closest(fmt, x, y2) && !(y2 == y) → EVEN(fl_norm_frac(fmt, y)))")))
}

///|
/// FLOAT_RD_NEAREST_EVEN
fn step_64() -> Unit raise {
  let t4179 = @simp.asm_rewrite_tac(@list.List([]))
  let t4178 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real)"))
  let t4177 = @tactics.use_then("frtoeven2", fn(x4175 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frtoeven2 = x4175
    @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@fixed_thms.thm("to_even")]))(frtoeven2))
  })
  let t4173 = @simp.asm_rewrite_tac(@list.List([]))
  let t4172 = @tactics.use_then("froundeq", fn(x4170 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let froundeq = x4170
    @simp.rewrite_tac(@list.List([froundeq]))
  })
  let t4174 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("eqzp", fn(x4168 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let eqzp = x4168
    @simp.rewrite_tac(@list.List([@equal.gsym(eqzp)]))
  }), t4172), t4173), @tactics.all_tac])
  let t4167 = @tactics.subgoal_then(@term_syntax.parse_term("to_even(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), greatest_r(fmt, x), (z' : Real))"), (x4164 : @kernel.Thm) => @tactics.label_tac("frtoeven2", x4164))
  let t4161 = @simp.asm_rewrite_tac(@list.List([]))
  let t4160 = @simp.rewrite_tac(@list.List([@equal.gsym(@fixed.thm("is_fixed"))]))
  let t4162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("ff")])), @canon.select_elim_tac), t4160), t4161), @tactics.all_tac])
  let t4159 = @tactics.subgoal_then(@term_syntax.parse_term("is_frac(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), (z' : Real), ff(to_fformat(fmt, greatest_e(fmt, x)), z'))"), (x4156 : @kernel.Thm) => @tactics.label_tac("zfrac", x4156))
  let t4150 = @simp.asm_rewrite_tac(@list.List([]))
  let t4149 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t4148 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4151 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_REVERSE_NORMALIZE_LE_2")), t4148), t4149), t4150), @tactics.all_tac])
  let t4147 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y2 : Real))"), (x4144 : @kernel.Thm) => @tactics.assume_tac(x4144))
  let t4142 = @simp.asm_rewrite_tac(@list.List([]))
  let t4141 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t4140 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4143 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_REVERSE_NORMALIZE_LE_2")), t4140), t4141), t4142), @tactics.all_tac])
  let t4152 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= flround((fmt : Flformat), To_near, (x : Real)))"), (x4137 : @kernel.Thm) => @tactics.assume_tac(x4137)), t4143), t4147), t4151), @int.asm_arith_tac)
  let t4135 = @simp.asm_rewrite_tac(@list.List([]))
  let t4134 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t4133 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_REVERSE_NORMALIZE_LE")), t4133), t4134), t4135), @tactics.all_tac])
  let t4132 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y2 : Real)"), (x4129 : @kernel.Thm) => @tactics.assume_tac(x4129))
  let t4127 = @simp.asm_rewrite_tac(@list.List([]))
  let t4126 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t4125 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4128 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_REVERSE_NORMALIZE_LE")), t4125), t4126), t4127), @tactics.all_tac])
  let t4153 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= flround((fmt : Flformat), To_near, (x : Real))"), (x4122 : @kernel.Thm) => @tactics.assume_tac(x4122)), t4128), t4132), t4136), @int.asm_arith_tac), t4152])
  let t4154 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)")), t4153), @tactics.all_tac])
  let t4121 = @tactics.subgoal_then(@term_syntax.parse_term("!((z : Real) == (z' : Real))"), (x4118 : @kernel.Thm) => @tactics.label_tac("zneq", x4118))
  let t4115 = @simp.asm_rewrite_tac(@list.List([]))
  let t4114 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4116 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t4114), t4115), @tactics.all_tac])
  let t4113 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Real), fixed(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))))"), (x4110 : @kernel.Thm) => @tactics.label_tac("zpinfixed", x4110))
  let t4108 = @tactics.use_then("grbnd", fn(x4104 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let grbnd = x4104
    let t4107 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))"), @fixed_thms.thm("FIXED_RD_NEAREST_EVEN")))(grbnd)
    @tactics.choose_then((x4106 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["froundeq", "frisfixed", "frtoeven"]), x4106))(t4107)
  })
  let t4102 = @tactics.use_then("xneq0", fn(x4097 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x4097
    let t4101 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_GREATEST_R_EXISTS")))(xneq0_2)
    @tactics.choose_then(fn(x4099 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let thm = x4099
      @simp.rewrite_tac(@list.List([thm]))
    })(t4101)
  })
  let t4103 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y"))), t4102), @tactics.all_tac])
  let t4096 = @tactics.subgoal_then(@term_syntax.parse_term("abs(greatest_r((fmt : Flformat), (x : Real))) <= finf(to_fformat(fmt, greatest_e(fmt, x)))"), (x4093 : @kernel.Thm) => @tactics.label_tac("grbnd", x4093))
  let t4091 = @simp.asm_rewrite_tac(@list.List([]))
  let t4090 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_LT_1")]))
  let t4089 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) - 1 == 0) == (1 < x)"))]))
  let t4088 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_EVEN")]))
  let t4087 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXP")]))
  let t4086 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_MULT")]))
  let t4085 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_ADD")]))
  let t4084 = @simp.rewrite_tac(@list.List([thm_store.get("fl_norm_frac")]))
  let t4080 = @simp.asm_rewrite_tac(@list.List([]))
  let t4078 = @simp.asm_rewrite_tac(@list.List([]))
  let t4079 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), @pair.let_tac), t4078), @tactics.all_tac])
  let t4077 = @tactics.subgoal_then(@term_syntax.parse_term("-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + fround(to_fformat(fmt, greatest_e(fmt, x)), To_near, greatest_r(fmt, x)) == flround(fmt, To_near, x)"), (x4074 : @kernel.Thm) => @tactics.assume_tac(x4074))
  let t4072 = @simp.asm_rewrite_tac(@list.List([]))
  let t4071 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t4070 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4073 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_REVERSE_NORMALIZE_LE_2")), t4070), t4071), t4072), @tactics.all_tac])
  let t4069 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= flround((fmt : Flformat), To_near, (x : Real)))"), (x4066 : @kernel.Thm) => @tactics.assume_tac(x4066))
  let t4081 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real)) == (-(real_of_num(greatest_m((fmt : Flformat), x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + x == -(real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) + y)"))])), t4069), t4073), t4077), t4079), t4080), @int.asm_arith_tac)
  let t4065 = @simp.asm_rewrite_tac(@list.List([]))
  let t4063 = @simp.asm_rewrite_tac(@list.List([]))
  let t4064 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), @pair.let_tac), t4063), @tactics.all_tac])
  let t4062 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + fround(to_fformat(fmt, greatest_e(fmt, x)), To_near, greatest_r(fmt, x)) == flround(fmt, To_near, x)"), (x4059 : @kernel.Thm) => @tactics.assume_tac(x4059))
  let t4057 = @simp.asm_rewrite_tac(@list.List([]))
  let t4056 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t4055 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4058 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_REVERSE_NORMALIZE_LE")), t4055), t4056), t4057), @tactics.all_tac])
  let t4054 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= flround((fmt : Flformat), To_near, (x : Real))"), (x4051 : @kernel.Thm) => @tactics.assume_tac(x4051))
  let t4082 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Real) == (y : Real)) == (real_of_num(greatest_m((fmt : Flformat), x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + x == real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) + y)"))])), t4054), t4058), t4062), t4064), t4065), @int.asm_arith_tac), t4081])
  let t4083 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)")), t4082), @tactics.all_tac])
  let t4050 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))), To_near, greatest_r(fmt, x)) == (z' : Real)"), (x4047 : @kernel.Thm) => @tactics.label_tac("eqzp", x4047))
  let t4045 = @tactics.use_then("xneq0", fn(x4036 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0_1 = x4036
    @tactics.use_then("roundfloat", fn(x4038 : @kernel.Thm) -> (@tactics.Tactic) {
      let roundfloat = x4038
      @tactics.use_then("roundclose", fn(x4040 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let roundclose = x4040
        let t4043 = @bool.conj(xneq0_1, @bool.conj(roundfloat, roundclose))
        let t4044 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_IS_CLOSEST_FIXED")))(t4043)
        @tactics.choose_then((x4042 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["zfixed", "zeq", "zclose", "zfrac"]), x4042))(t4044)
      })
    })
  })
  let t4035 = @tactics.use_then("xneq0", fn(x4026 : @kernel.Thm) -> (@tactics.Tactic) {
    let xneq0 = x4026
    @tactics.use_then("y2float", fn(x4028 : @kernel.Thm) -> (@tactics.Tactic) {
      let y2float = x4028
      @tactics.use_then("y2close", fn(x4030 : @kernel.Thm) -> (@tactics.Tactic) raise {
        let y2close = x4030
        let t4033 = @bool.conj(xneq0, @bool.conj(y2float, y2close))
        let t4034 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_IS_CLOSEST_FIXED")))(t4033)
        @tactics.choose_then((x4032 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["zpfixed", "zpeq", "zpclose", "zpfrac"]), x4032))(t4034)
      })
    })
  })
  let t4024 = @simp.asm_rewrite_tac(@list.List([]))
  let t4025 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_RD_IS_FLOAT")), t4024), @tactics.all_tac])
  let t4023 = @tactics.subgoal_then(@term_syntax.parse_term("is_float((fmt : Flformat), flround(fmt, To_near, (x : Real)))"), (x4020 : @kernel.Thm) => @tactics.label_tac("roundfloat", x4020))
  let t4018 = @tactics.disch_then((x4017 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["y2float", "roundclose", "y2close", "y2neq"]), x4017))
  let t4016 = @simp.rewrite_tac(@list.List([thm_store.get("fl_to_even")]))
  let t4015 = @tactics.disch_then((x4012 : @kernel.Thm) => @tactics.label_tac("xneq0", x4012))
  let t4180 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4015), t4016), @tactics.gen_tac), t4018), t4023), t4025), t4035), t4045), t4050), t4083), t4084), t4085), t4086), t4087), t4088), t4089), t4090), t4091), t4096), t4103), t4108), t4113), t4116), t4121), t4154), t4159), t4162), t4167), t4174), t4177), t4178), t4179)
  thm_store.set("FLOAT_RD_NEAREST_EVEN", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → fl_to_even(fmt, x, flround(fmt, To_near, x))"), t4180))
}

///|
/// fl_to_zero
fn step_65() -> Unit raise {
  thm_store.set("fl_to_zero", @define.define_(@term_syntax.parse_term("(fl_to_zero : (Flformat, Real, Real) -> Bool)((fmt : Flformat), (x : Real), (y : Real)) == (if real_of_num(0) <= x { real_of_num(0) <= y && y <= x && (∀ y' : Real, is_float(fmt, y') && y' <= x → y' <= y) } else { y <= real_of_num(0) && x <= y && (∀ y' : Real, is_float(fmt, y') && x <= y' → y <= y') })")))
}

///|
/// FLOAT_RD_ZERO_EXISTS
fn step_66() -> Unit raise {
  let t4747 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FIXED_RD_EQ_0")]))
  let t4746 = @tactics.use_then("yeq0", fn(x4744 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yeq0 = x4744
    @simp.rewrite_tac(@list.List([yeq0]))
  })
  let t4748 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y''"), t4746), t4747), @tactics.all_tac])
  let t4743 = @tactics.subgoal_then(@term_syntax.parse_term("(y'' : Real) == real_of_num(0)"), fn(x4741 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_4 = x4741
    @simp.rewrite_tac(@list.List([thm_4]))
  })
  let t4740 = @simp.asm_rewrite_tac(@list.List([]))
  let t4739 = @tactics.use_then("frtozero", fn(x4734 : @kernel.Thm) -> (@tactics.Tactic) {
    let frtozero_2 = x4734
    @tactics.use_then("ygeq0", fn(x4736 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ygeq0_3 = x4736
      let t4738 = @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_zero")]))(frtozero_2)
      @common.label_conjuncts_tac(@list.List(["frgeq0", "frleqx", "frclose"]), @simp.rewrite_rule(@list.List([ygeq0_3]))(t4738))
    })
  })
  let t4733 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Real) == real_of_num(0)"), (x4730 : @kernel.Thm) => @tactics.label_tac("yeq0", x4730))
  let t4749 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x4726 : @kernel.Thm) => @tactics.label_tac("ygeq0", x4726)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4733), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4739), t4740), t4743), t4748), @int.asm_arith_tac)
  let t4724 = @simp.asm_rewrite_tac(@list.List([]))
  let t4723 = @simp.expand_tac("e")
  let t4722 = @simp.asm_rewrite_tac(@list.List([]))
  let t4721 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4720 = @simp.rewrite_tac(@list.List([@fixed.thm("fixed")]))
  let t4719 = @tactics.use_then("frclose", fn(x4717 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frclose_1 = x4717
    @tactics.match_mp_tac(frclose_1)
  })
  let t4716 = @simp.asm_rewrite_tac(@list.List([]))
  let t4750 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("frtozero", fn(x4713 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frtozero_1 = x4713
    let t4715 = @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_zero")]))(frtozero_1)
    @common.label_conjuncts_tac(@list.List(["frgeq0", "frleqx", "frclose"]), @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"))]))(t4715))
  }), t4716), t4719), t4720), t4721), t4722), t4723), t4724), t4749])
  let t4712 = @class.asm_cases_tac(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"))
  let t4710 = @simp.asm_rewrite_tac(@list.List([]))
  let t4709 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4711 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4709), t4710), @tactics.all_tac])
  let t4708 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Real) <= real_of_num(0)"), (x4705 : @kernel.Thm) => @tactics.label_tac("yleq0", x4705))
  let t4703 = @tactics.use_then("absyleq", fn(x4699 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_1 = x4699
    let t4702 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_ZERO_EXISTS")))(absyleq_1)
    @tactics.choose_then((x4701 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frtozero"]), x4701))(t4702)
  })
  let t4697 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t4696 = @simp.expand_tac("y")
  let t4698 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4694 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_19 = x4694
    dump_gr_info(xneq0_19, "x")
  }), t4696), t4697), @int.asm_arith_tac), @tactics.all_tac])
  let t4693 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x4690 : @kernel.Thm) => @tactics.label_tac("absyleq", x4690))
  let t4687 = @simp.asm_rewrite_tac(@list.List([]))
  let t4686 = @tactics.use_then("xnormed", fn(x4684 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed_1 = x4684
    @simp.rewrite_tac(@list.List([@equal.gsym(xnormed_1)]))
  })
  let t4683 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t4682 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t4681 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t4680 = @tactics.use_then("xneq0", fn(x4677 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_18 = x4677
    let t4679 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_18)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t4679))
  })
  let t4676 = @tactics.use_then("ypnorm", fn(x4674 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypnorm_1 = x4674
    @simp.once_rewrite_tac(@list.List([@equal.gsym(ypnorm_1)]))
  })
  let t4673 = @tactics.use_then("ype", fn(x4664 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ype_3 = x4664
    @simp.gen_rewrite_tac(fn(x4672 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4666 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4667 = @equal.rand_conv(x4666)
        fn(x4668 : @kernel.Term) -> @kernel.Thm raise {
          s4667(x4668)
        }
      })((fn(x4669 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4670 = @equal.once_depth_conv(x4669)
        fn(x4671 : @kernel.Term) -> @kernel.Thm raise {
          s4670(x4671)
        }
      })(x4672))
    }, @list.List([@equal.gsym(ype_3)]))
  })
  let t4663 = @tactics.use_then("ypm", fn(x4654 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypm_3 = x4654
    @simp.gen_rewrite_tac(fn(x4662 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4656 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4657 = @equal.rand_conv(x4656)
        fn(x4658 : @kernel.Term) -> @kernel.Thm raise {
          s4657(x4658)
        }
      })((fn(x4659 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4660 = @equal.once_depth_conv(x4659)
        fn(x4661 : @kernel.Term) -> @kernel.Thm raise {
          s4660(x4661)
        }
      })(x4662))
    }, @list.List([@equal.gsym(ypm_3)]))
  })
  let t4688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)))"), @real.thm("REAL_LE_LADD")))])), t4663), t4673), t4676), t4680), t4681), t4682), t4683), t4686), t4687), @tactics.all_tac])
  let t4653 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Real) <= greatest_r((fmt : Flformat), (y' : Real))"), (x4650 : @kernel.Thm) => @tactics.label_tac("yleqgryp", x4650))
  let t4648 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4647 = @tactics.use_then("ypm", fn(x4645 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypm_2 = x4645
    @simp.rewrite_tac(@list.List([ypm_2]))
  })
  let t4644 = @tactics.use_then("ype", fn(x4642 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ype_2 = x4642
    @simp.rewrite_tac(@list.List([ype_2]))
  })
  let t4641 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t4640 = @tactics.use_then("ypfloat", fn(x4635 : @kernel.Thm) -> (@tactics.Tactic) {
    let ypfloat_1 = x4635
    @tactics.use_then("yplt0", fn(x4637 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let yplt0 = x4637
      let t4639 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_FLOAT"))(ypfloat_1)
      @common.label_conjuncts_tac(@list.List(["remfloat", "ypnorm"]), @simp.rewrite_rule(@list.List([yplt0]))(t4639))
    })
  })
  let t4634 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y' : Real))"), (x4631 : @kernel.Thm) => @tactics.label_tac("yplt0", x4631))
  let t4628 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t4627 = @tactics.use_then("xgmeq", fn(x4625 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_4 = x4625
    @simp.rewrite_tac(@list.List([xgmeq_4]))
  })
  let t4624 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t4623 = @tactics.use_then("xneq0", fn(x4621 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_17 = x4621
    dump_gm_info(xneq0_17, "x")
  })
  let t4620 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t4629 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), t4620), t4623), t4624), t4627), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4628), @tactics.all_tac])
  let t4619 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x4616 : @kernel.Thm) => @tactics.assume_tac(x4616))
  let t4613 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t4612 = @tactics.use_then("xgmeq", fn(x4610 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_3 = x4610
    @simp.rewrite_tac(@list.List([xgmeq_3]))
  })
  let t4609 = @simp.expand_tac("m")
  let t4608 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t4614 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), t4608), t4609), t4612), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4613), @int.asm_arith_tac])
  let t4607 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t4606 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ z : Real, real_of_num(0) < z && (y : Real) <= -z → !(y == real_of_num(0))")))
  let t4605 = @simp.asm_rewrite_tac(@list.List([]))
  let t4604 = @simp.expand_tac("m'")
  let t4603 = @simp.asm_rewrite_tac(@list.List([]))
  let t4602 = @tactics.use_then("xgmeq", fn(x4600 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_2 = x4600
    @simp.rewrite_tac(@list.List([xgmeq_2]))
  })
  let t4599 = @simp.expand_tac("m")
  let t4598 = @tactics.use_then("xneq0", fn(x4596 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_16 = x4596
    dump_gm_info(xneq0_16, "x")
  })
  let t4615 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), t4598), t4599), t4602), t4603), t4604), t4605), t4606), t4607), @tactics.conj_tac), t4614), @tactics.all_tac])
  let t4595 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y' : Real)) == (e : Int) && greatest_m(fmt, y') == (m : Num)"), (x4594 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ype", "ypm"]), x4594))
  let t4592 = @tactics.use_then("xgrleq", fn(x4590 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq_1 = x4590
    @simp.rewrite_tac(@list.List([xgrleq_1]))
  })
  let t4587 = @simp.asm_rewrite_tac(@list.List([]))
  let t4586 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4588 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y''"), t4586), t4587), @tactics.all_tac])
  let t4589 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y'' : Real) <= real_of_num(0)"), (x4583 : @kernel.Thm) => @tactics.assume_tac(x4583)), t4588), @int.asm_arith_tac), @tactics.all_tac])
  let t4582 = @tactics.subgoal_then(@term_syntax.parse_term("-(y'' : Real) == abs(y'')"), fn(x4580 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_3 = x4580
    @simp.once_rewrite_tac(@list.List([thm_3]))
  })
  let t4579 = @tactics.use_then("xgreq", fn(x4577 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_8 = x4577
    @simp.rewrite_tac(@list.List([xgreq_8]))
  })
  let t4576 = @simp.expand_tac("e")
  let t4575 = @simp.expand_tac("y")
  let t4574 = @tactics.use_then("xneq0", fn(x4572 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_15 = x4572
    dump_gr_info(xneq0_15, "x")
  })
  let t4571 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_LADD")]))
  let t4570 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(-(z : Real) + (y : Real)) == z + -y"))]))
  let t4569 = @simp.asm_rewrite_tac(@list.List([]))
  let t4568 = @tactics.use_then("xneq0", fn(x4565 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_14 = x4565
    let t4567 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_14)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t4567)]))
  })
  let t4564 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) == -x"), fn(x4562 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x4562
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t4561 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t4593 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS")), t4561), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4564), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4568), t4569), t4570), t4571), t4574), t4575), t4576), t4579), t4582), t4589), t4592), @tactics.all_tac])
  let t4560 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y' : Real)) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"), (x4557 : @kernel.Thm) => @tactics.label_tac("absyplt", x4557))
  let t4554 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t4553 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4555 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t4553), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t4554), @tactics.all_tac])
  let t4552 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x4549 : @kernel.Thm) => @tactics.assume_tac(x4549))
  let t4548 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((y' : Real))"), (x4545 : @kernel.Thm) => @tactics.label_tac("absypgeq", x4545))
  let t4543 = @simp.asm_rewrite_tac(@list.List([]))
  let t4751 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4543), @pair.let_tac), t4548), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4552), t4555), t4560), t4593), t4595), t4615), t4619), t4629), t4634), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4640), t4641), t4644), t4647), t4648), t4653), t4688), t4693), t4698), t4703), t4708), t4711), t4712), t4750)
  let t4540 = @simp.asm_rewrite_tac(@list.List([]))
  let t4539 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4541 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4539), t4540)
  let t4538 = @tactics.use_then("xgreq", fn(x4536 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_7 = x4536
    @simp.rewrite_tac(@list.List([xgreq_7]))
  })
  let t4535 = @simp.expand_tac("e")
  let t4534 = @simp.expand_tac("y")
  let t4542 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4532 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_13 = x4532
    dump_gr_info(xneq0_13, "x")
  }), t4534), t4535), t4538), @int.asm_arith_tac), t4541])
  let t4531 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2"))
  let t4530 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= -(x : Real)) == (x <= real_of_num(0))"))]))
  let t4529 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) && real_of_num(0) <= (z : Real) → x <= y + z")))
  let t4528 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(z : Real) + (y : Real) <= (y' : Real)) == (-y' <= z + -y)"))]))
  let t4527 = @simp.asm_rewrite_tac(@list.List([]))
  let t4752 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4527), @pair.let_tac), t4528), t4529), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4530), t4531), @tactics.conj_tac), t4542), t4751])
  let t4526 = @class.asm_cases_tac(@term_syntax.parse_term("-(real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))) < (y' : Real)"))
  let t4525 = @tactics.disch_then((x4524 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ypfloat", "ypgeqx"]), x4524))
  let t4520 = @tactics.use_then("tozero", fn(x4515 : @kernel.Thm) -> (@tactics.Tactic) {
    let tozero_2 = x4515
    @tactics.use_then("ygeq0", fn(x4517 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ygeq0_2 = x4517
      let t4519 = @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_zero")]))(tozero_2)
      @tactics.assume_tac(@simp.rewrite_rule(@list.List([ygeq0_2]))(t4519))
    })
  })
  let t4521 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x4512 : @kernel.Thm) => @tactics.label_tac("ygeq0", x4512)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4520), @int.asm_arith_tac)
  let t4522 = @list.List([@tactics.use_then("tozero", fn(x4508 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let tozero_1 = x4508
    let t4510 = @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_zero")]))(tozero_1)
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"))]))(t4510)]))
  }), t4521])
  let t4507 = @class.asm_cases_tac(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real))"))
  let t4503 = @simp.asm_rewrite_tac(@list.List([]))
  let t4502 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4504 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4502), t4503)
  let t4501 = @simp.expand_tac("e")
  let t4500 = @tactics.use_then("xgreq", fn(x4498 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_6 = x4498
    @simp.rewrite_tac(@list.List([xgreq_6]))
  })
  let t4497 = @simp.expand_tac("y")
  let t4505 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4495 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_12 = x4495
    dump_gr_info(xneq0_12, "x")
  }), t4497), t4500), t4501), @int.asm_arith_tac), t4504])
  let t4494 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2"))
  let t4506 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y'"), t4494), @tactics.conj_tac), t4505), @tactics.all_tac])
  let t4493 = @tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) <= real_of_num(0)"), (x4490 : @kernel.Thm) => @tactics.label_tac("ypleq0", x4490))
  let t4487 = @simp.asm_rewrite_tac(@list.List([]))
  let t4486 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4488 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4486), t4487), @tactics.all_tac])
  let t4485 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Real) <= real_of_num(0)"), (x4482 : @kernel.Thm) => @tactics.label_tac("ygeq0", x4482))
  let t4480 = @simp.asm_rewrite_tac(@list.List([]))
  let t4479 = @tactics.use_then("yleqfinf", fn(x4475 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yleqfinf_1 = x4475
    let t4478 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_ZERO_EXISTS")))(yleqfinf_1)
    @tactics.choose_then((x4477 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "tozero"]), x4477))(t4478)
  })
  let t4473 = @tactics.use_then("xgreq", fn(x4471 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_5 = x4471
    @simp.rewrite_tac(@list.List([xgreq_5]))
  })
  let t4470 = @simp.expand_tac("e")
  let t4469 = @simp.expand_tac("y")
  let t4474 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4467 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_11 = x4467
    dump_gr_info(xneq0_11, "x")
  }), t4469), t4470), t4473), @int.asm_arith_tac), @tactics.all_tac])
  let t4466 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x4463 : @kernel.Thm) => @tactics.label_tac("yleqfinf", x4463))
  let t4461 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4460 = @simp.asm_rewrite_tac(@list.List([]))
  let t4459 = @tactics.use_then("xneq0", fn(x4456 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_10 = x4456
    let t4458 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_10)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t4458)]))
  })
  let t4455 = @simp.asm_rewrite_tac(@list.List([]))
  let t4523 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4455), @pair.let_tac), t4459), t4460), t4461), t4466), t4474), t4479), t4480), t4485), t4488), t4493), t4506), t4507), t4522), @tactics.all_tac])
  let t4449 = @simp.asm_rewrite_tac(@list.List([]))
  let t4448 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4450 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4448), t4449)
  let t4447 = @simp.expand_tac("e")
  let t4446 = @tactics.use_then("xgreq", fn(x4444 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_4 = x4444
    @simp.rewrite_tac(@list.List([xgreq_4]))
  })
  let t4443 = @simp.expand_tac("y")
  let t4451 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4441 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_9 = x4441
    dump_gr_info(xneq0_9, "x")
  }), t4443), t4446), t4447), @int.asm_arith_tac), t4450])
  let t4440 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2"))
  let t4452 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(real_of_num(0) <= -(x : Real)) == (x <= real_of_num(0))"))])), t4440), @tactics.conj_tac), t4451)
  let t4439 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t4438 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4453 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t4438), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t4439), t4452])
  let t4437 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t4436 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(z : Real) + (y : Real) <= real_of_num(0)) == (real_of_num(0) <= z + -y)"))]))
  let t4435 = @simp.asm_rewrite_tac(@list.List([]))
  let t4454 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4435), @pair.let_tac), t4436), t4437), @tactics.conj_tac), t4453), @tactics.all_tac])
  let t4431 = @simp.asm_rewrite_tac(@list.List([]))
  let t4430 = @simp.expand_tac("e")
  let t4429 = @simp.asm_rewrite_tac(@list.List([]))
  let t4428 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4427 = @simp.rewrite_tac(@list.List([@fixed.thm("fixed")]))
  let t4426 = @tactics.use_then("frclose", fn(x4424 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frclose = x4424
    @tactics.match_mp_tac(frclose)
  })
  let t4423 = @simp.asm_rewrite_tac(@list.List([]))
  let t4422 = @tactics.use_then("frtozero", fn(x4417 : @kernel.Thm) -> (@tactics.Tactic) {
    let frtozero = x4417
    @tactics.use_then("ygeq0", fn(x4419 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ygeq0_1 = x4419
      let t4421 = @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_zero")]))(frtozero)
      @common.label_conjuncts_tac(@list.List(["frgeq0", "frleqx", "frclose"]), @simp.rewrite_rule(@list.List([ygeq0_1]))(t4421))
    })
  })
  let t4415 = @simp.asm_rewrite_tac(@list.List([]))
  let t4414 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t4416 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4414), t4415), @tactics.all_tac])
  let t4413 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x4410 : @kernel.Thm) => @tactics.label_tac("ygeq0", x4410))
  let t4408 = @tactics.use_then("absyleq", fn(x4404 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq = x4404
    let t4407 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_ZERO_EXISTS")))(absyleq)
    @tactics.choose_then((x4406 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frtozero"]), x4406))(t4407)
  })
  let t4402 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t4401 = @simp.expand_tac("y")
  let t4403 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4399 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x4399
    dump_gr_info(xneq0_8, "x")
  }), t4401), t4402), @int.asm_arith_tac), @tactics.all_tac])
  let t4398 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x4395 : @kernel.Thm) => @tactics.label_tac("absyleq", x4395))
  let t4392 = @simp.asm_rewrite_tac(@list.List([]))
  let t4391 = @tactics.use_then("xnormed", fn(x4389 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xnormed = x4389
    @simp.rewrite_tac(@list.List([@equal.gsym(xnormed)]))
  })
  let t4388 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t4387 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t4386 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_m((fmt : Flformat), (x : Real)) == (m : Num)")))]))
  let t4385 = @tactics.use_then("xneq0", fn(x4382 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x4382
    let t4384 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_7)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t4384))
  })
  let t4381 = @tactics.use_then("ypnorm", fn(x4379 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypnorm = x4379
    @simp.once_rewrite_tac(@list.List([@equal.gsym(ypnorm)]))
  })
  let t4378 = @tactics.use_then("ype", fn(x4369 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ype_1 = x4369
    @simp.gen_rewrite_tac(fn(x4377 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4371 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4372 = @equal.rator_conv(x4371)
        fn(x4373 : @kernel.Term) -> @kernel.Thm raise {
          s4372(x4373)
        }
      })((fn(x4374 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4375 = @equal.once_depth_conv(x4374)
        fn(x4376 : @kernel.Term) -> @kernel.Thm raise {
          s4375(x4376)
        }
      })(x4377))
    }, @list.List([@equal.gsym(ype_1)]))
  })
  let t4368 = @tactics.use_then("ypm", fn(x4359 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypm_1 = x4359
    @simp.gen_rewrite_tac(fn(x4367 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4361 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4362 = @equal.rator_conv(x4361)
        fn(x4363 : @kernel.Term) -> @kernel.Thm raise {
          s4362(x4363)
        }
      })((fn(x4364 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4365 = @equal.once_depth_conv(x4364)
        fn(x4366 : @kernel.Term) -> @kernel.Thm raise {
          s4365(x4366)
        }
      })(x4367))
    }, @list.List([@equal.gsym(ypm_1)]))
  })
  let t4393 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), @real.thm("REAL_LE_LADD")))])), t4368), t4378), t4381), t4385), t4386), t4387), t4388), t4391), t4392), @tactics.all_tac])
  let t4358 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_r((fmt : Flformat), (y' : Real)) <= (y : Real)"), (x4355 : @kernel.Thm) => @tactics.label_tac("grypleqy", x4355))
  let t4353 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4352 = @tactics.use_then("ypm", fn(x4350 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypm = x4350
    @simp.rewrite_tac(@list.List([ypm]))
  })
  let t4349 = @tactics.use_then("ype", fn(x4347 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ype = x4347
    @simp.rewrite_tac(@list.List([ype]))
  })
  let t4346 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t4345 = @tactics.use_then("ypfloat", fn(x4340 : @kernel.Thm) -> (@tactics.Tactic) {
    let ypfloat = x4340
    @tactics.use_then("ypgeq0", fn(x4342 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ypgeq0 = x4342
      let t4344 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_FLOAT"))(ypfloat)
      @common.label_conjuncts_tac(@list.List(["remfloat", "ypnorm"]), @simp.rewrite_rule(@list.List([ypgeq0]))(t4344))
    })
  })
  let t4339 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)"), (x4336 : @kernel.Thm) => @tactics.label_tac("ypgeq0", x4336))
  let t4332 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t4331 = @tactics.use_then("xgmeq", fn(x4329 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_1 = x4329
    @simp.rewrite_tac(@list.List([xgmeq_1]))
  })
  let t4328 = @simp.expand_tac("m")
  let t4327 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t4333 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), t4327), t4328), t4331), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4332), @int.asm_arith_tac])
  let t4326 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t4325 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ z : Real, real_of_num(0) < z && z <= (y : Real) → !(y == real_of_num(0))")))
  let t4324 = @simp.asm_rewrite_tac(@list.List([]))
  let t4323 = @simp.expand_tac("m'")
  let t4322 = @simp.asm_rewrite_tac(@list.List([]))
  let t4321 = @tactics.use_then("xgmeq", fn(x4319 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq = x4319
    @simp.rewrite_tac(@list.List([xgmeq]))
  })
  let t4318 = @simp.expand_tac("m")
  let t4317 = @tactics.use_then("xneq0", fn(x4315 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_6 = x4315
    dump_gm_info(xneq0_6, "x")
  })
  let t4334 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), t4317), t4318), t4321), t4322), t4323), t4324), t4325), t4326), @tactics.conj_tac), t4333), @tactics.all_tac])
  let t4314 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y' : Real)) == (e : Int) && greatest_m(fmt, y') == (m : Num)"), (x4313 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ype", "ypm"]), x4313))
  let t4311 = @tactics.use_then("xgrleq", fn(x4309 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgrleq = x4309
    @simp.rewrite_tac(@list.List([xgrleq]))
  })
  let t4306 = @simp.asm_rewrite_tac(@list.List([]))
  let t4305 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t4307 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y''"), t4305), t4306), @tactics.all_tac])
  let t4308 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y'' : Real)"), (x4302 : @kernel.Thm) => @tactics.assume_tac(x4302)), t4307), @int.asm_arith_tac), @tactics.all_tac])
  let t4301 = @tactics.subgoal_then(@term_syntax.parse_term("(y'' : Real) == abs(y'')"), fn(x4299 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x4299
    @simp.once_rewrite_tac(@list.List([thm_1]))
  })
  let t4298 = @tactics.use_then("xgreq", fn(x4296 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_3 = x4296
    @simp.rewrite_tac(@list.List([xgreq_3]))
  })
  let t4295 = @simp.expand_tac("e")
  let t4294 = @simp.expand_tac("y")
  let t4293 = @tactics.use_then("xneq0", fn(x4291 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_5 = x4291
    dump_gr_info(xneq0_5, "x")
  })
  let t4290 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_LADD")]))
  let t4289 = @simp.asm_rewrite_tac(@list.List([]))
  let t4288 = @tactics.use_then("xneq0", fn(x4285 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x4285
    let t4287 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_4)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t4287)]))
  })
  let t4284 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) == x"), fn(x4282 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x4282
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t4281 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t4312 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS")), t4281), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4284), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4288), t4289), t4290), t4293), t4294), t4295), t4298), t4301), t4308), t4311), @tactics.all_tac])
  let t4280 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y' : Real)) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"), (x4277 : @kernel.Thm) => @tactics.label_tac("absyplt", x4277))
  let t4274 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t4273 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4275 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t4273), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t4274), @tactics.all_tac])
  let t4272 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"), (x4269 : @kernel.Thm) => @tactics.assume_tac(x4269))
  let t4268 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((y' : Real))"), (x4265 : @kernel.Thm) => @tactics.label_tac("absypgeq", x4265))
  let t4263 = @simp.asm_rewrite_tac(@list.List([]))
  let t4432 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4263), @pair.let_tac), t4268), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4272), t4275), t4280), t4312), t4314), t4334), t4339), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4345), t4346), t4349), t4352), t4353), t4358), t4393), t4398), t4403), t4408), t4413), t4416), t4422), t4423), t4426), t4427), t4428), t4429), t4430), t4431)
  let t4260 = @simp.asm_rewrite_tac(@list.List([]))
  let t4259 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t4261 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4259), t4260)
  let t4258 = @tactics.use_then("xgreq", fn(x4256 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_2 = x4256
    @simp.rewrite_tac(@list.List([xgreq_2]))
  })
  let t4255 = @simp.expand_tac("e")
  let t4254 = @simp.expand_tac("y")
  let t4262 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4252 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x4252
    dump_gr_info(xneq0_3, "x")
  }), t4254), t4255), t4258), @int.asm_arith_tac), t4261])
  let t4251 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0"))
  let t4250 = @simp.asm_rewrite_tac(@list.List([]))
  let t4249 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) && real_of_num(0) <= (z : Real) → x <= y + z")))
  let t4248 = @simp.asm_rewrite_tac(@list.List([]))
  let t4433 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4248), @pair.let_tac), t4249), t4250), t4251), @tactics.conj_tac), t4262), t4432])
  let t4247 = @class.asm_cases_tac(@term_syntax.parse_term("(y' : Real) < real_of_num(greatest_m((fmt : Flformat), (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"))
  let t4246 = @tactics.disch_then((x4245 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ypfloat", "ypleqx"]), x4245))
  let t4243 = @tactics.use_then("tozero", fn(x4238 : @kernel.Thm) -> (@tactics.Tactic) {
    let tozero = x4238
    @tactics.use_then("ygeq0", fn(x4240 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ygeq0 = x4240
      let t4242 = @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_zero")]))(tozero)
      @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([ygeq0]))(t4242)]))
    })
  })
  let t4236 = @simp.asm_rewrite_tac(@list.List([]))
  let t4235 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t4237 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4235), t4236), @tactics.all_tac])
  let t4234 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x4231 : @kernel.Thm) => @tactics.label_tac("ygeq0", x4231))
  let t4229 = @simp.asm_rewrite_tac(@list.List([]))
  let t4228 = @tactics.use_then("yleqfinf", fn(x4224 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let yleqfinf = x4224
    let t4227 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_ZERO_EXISTS")))(yleqfinf)
    @tactics.choose_then((x4226 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "tozero"]), x4226))(t4227)
  })
  let t4222 = @tactics.use_then("xgreq", fn(x4220 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x4220
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t4219 = @simp.expand_tac("e")
  let t4218 = @simp.expand_tac("y")
  let t4223 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4216 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x4216
    dump_gr_info(xneq0_2, "x")
  }), t4218), t4219), t4222), @int.asm_arith_tac), @tactics.all_tac])
  let t4215 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x4212 : @kernel.Thm) => @tactics.label_tac("yleqfinf", x4212))
  let t4210 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4209 = @simp.asm_rewrite_tac(@list.List([]))
  let t4208 = @tactics.use_then("xneq0", fn(x4205 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x4205
    let t4207 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_1)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t4207)]))
  })
  let t4204 = @simp.asm_rewrite_tac(@list.List([]))
  let t4244 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4204), @pair.let_tac), t4208), t4209), t4210), t4215), t4223), t4228), t4229), t4234), t4237), t4243), @tactics.all_tac])
  let t4199 = @simp.asm_rewrite_tac(@list.List([]))
  let t4198 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t4200 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4198), t4199)
  let t4197 = @simp.expand_tac("e")
  let t4196 = @tactics.use_then("xgreq", fn(x4194 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x4194
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t4193 = @simp.expand_tac("y")
  let t4201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4191 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x4191
    dump_gr_info(xneq0, "x")
  }), t4193), t4196), t4197), @int.asm_arith_tac), t4200])
  let t4202 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0")), @tactics.conj_tac), t4201)
  let t4190 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t4189 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4203 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t4189), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t4190), t4202])
  let t4188 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t4187 = @simp.asm_rewrite_tac(@list.List([]))
  let t4434 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4187), @pair.let_tac), t4188), @tactics.conj_tac), t4203), @tactics.all_tac])), @tactics.conj_tac), t4244), @tactics.gen_tac), t4246), t4247), t4433), @tactics.all_tac])
  let t4186 = @simp.rewrite_tac(@list.List([thm_store.get("fl_to_zero")]))
  let t4185 = @tactics.disch_then((x4182 : @kernel.Thm) => @tactics.label_tac("xneq0", x4182))
  let t4753 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4185), t4186), @class.cond_cases_tac), t4434), @tactics.conj_tac), t4454), @tactics.conj_tac), t4523), @tactics.gen_tac), t4525), t4526), t4752)
  thm_store.set("FLOAT_RD_ZERO_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → fl_to_zero(fmt, x, flround(fmt, To_zero, x))"), t4753))
}

///|
/// fl_to_pinf
fn step_67() -> Unit raise {
  thm_store.set("fl_to_pinf", @define.define_(@term_syntax.parse_term("(fl_to_pinf : (Flformat, Real, Real) -> Bool)((fmt : Flformat), (x : Real), (y : Real)) == (x <= y && (∀ y' : Real, is_float(fmt, y') && x <= y' → y <= y'))")))
}

///|
/// FLOAT_RD_PINF_EXISTS
fn step_68() -> Unit raise {
  let t5139 = @tactics.use_then("xleqyp", fn(x5137 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xleqyp_1 = x5137
    @simp.rewrite_tac(@list.List([xleqyp_1]))
  })
  let t5136 = @tactics.use_then("ypnormed", fn(x5134 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypnormed_1 = x5134
    @simp.rewrite_tac(@list.List([@equal.gsym(ypnormed_1)]))
  })
  let t5133 = @tactics.use_then("emeq", fn(x5131 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_5 = x5131
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_5)]))
  })
  let t5130 = @simp.asm_rewrite_tac(@list.List([]))
  let t5129 = @tactics.use_then("xneq0", fn(x5126 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_15 = x5126
    let t5128 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_15)
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5128))]))
  })
  let t5125 = @simp.expand_tac("y")
  let t5124 = @simp.expand_tac("e")
  let t5123 = @simp.expand_tac("m")
  let t5140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) <= (b : Real)) == (-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) + a <= -(real_of_num(m) * ipow(real_of_num(flr(fmt)), e)) + b)"))])), t5123), t5124), t5125), t5129), t5130), t5133), t5136), t5139)
  let t5122 = @simp.asm_rewrite_tac(@list.List([]))
  let t5121 = @tactics.use_then("emeq", fn(x5119 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_4 = x5119
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_4)]))
  })
  let t5118 = @simp.asm_rewrite_tac(@list.List([]))
  let t5117 = @tactics.use_then("ypremfloat", fn(x5115 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypremfloat_1 = x5115
    @simp.rewrite_tac(@list.List([ypremfloat_1]))
  })
  let t5114 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5141 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t5114), t5117), t5118), t5121), t5122), t5140])
  let t5113 = @tactics.use_then("frclose", fn(x5111 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frclose_1 = x5111
    @tactics.match_mp_tac(frclose_1)
  })
  let t5110 = @simp.asm_rewrite_tac(@list.List([]))
  let t5109 = @simp.expand_tac("e")
  let t5108 = @tactics.use_then("frtopinf", fn(x5106 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frtopinf_1 = x5106
    @common.label_conjuncts_tac(@list.List(["frlower", "frclose"]), @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_pinf")]))(frtopinf_1))
  })
  let t5105 = @tactics.use_then("absyleq", fn(x5101 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_3 = x5101
    let t5104 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_PINF_EXISTS"))(absyleq_3)
    @tactics.choose_then((x5103 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frtopinf"]), x5103))(t5104)
  })
  let t5099 = @tactics.use_then("xgreq", fn(x5097 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_6 = x5097
    @simp.rewrite_tac(@list.List([xgreq_6]))
  })
  let t5100 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t5099), @int.asm_arith_tac), @tactics.all_tac])
  let t5096 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), (x5093 : @kernel.Thm) => @tactics.label_tac("absyleq", x5093))
  let t5091 = @tactics.use_then("xneq0", fn(x5089 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_14 = x5089
    dump_gr_info(xneq0_14, "x")
  })
  let t5088 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5087 = @tactics.use_then("emeq", fn(x5085 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_3 = x5085
    @simp.rewrite_tac(@list.List([emeq_3]))
  })
  let t5084 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t5083 = @tactics.use_then("ypfloat", fn(x5078 : @kernel.Thm) -> (@tactics.Tactic) {
    let ypfloat_1 = x5078
    @tactics.use_then("yplt0", fn(x5080 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let yplt0 = x5080
      let t5082 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_FLOAT"))(ypfloat_1)
      @common.label_conjuncts_tac(@list.List(["ypremfloat", "ypnormed"]), @simp.rewrite_rule(@list.List([yplt0]))(t5082))
    })
  })
  let t5077 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y' : Real))"), (x5074 : @kernel.Thm) => @tactics.label_tac("yplt0", x5074))
  let t5071 = @simp.asm_rewrite_tac(@list.List([]))
  let t5070 = @tactics.use_then("xgmeq", fn(x5068 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_2 = x5068
    @simp.rewrite_tac(@list.List([xgmeq_2]))
  })
  let t5067 = @simp.expand_tac("m")
  let t5066 = @simp.asm_rewrite_tac(@list.List([]))
  let t5065 = @tactics.use_then("xneq0", fn(x5063 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_13 = x5063
    dump_gm_info(xneq0_13, "x")
  })
  let t5062 = @simp.asm_rewrite_tac(@list.List([]))
  let t5060 = @simp.asm_rewrite_tac(@list.List([]))
  let t5059 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t5061 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_NOT_ZERO")), t5059), t5060), @tactics.all_tac])
  let t5072 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), @tactics.conj_tac), t5061), t5062), t5065), t5066), t5067), t5070), t5071), @tactics.all_tac])
  let t5058 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y' : Real)) == (e : Int) && greatest_m(fmt, y') == (m : Num)"), (x5055 : @kernel.Thm) => @tactics.label_tac("emeq", x5055))
  let t5051 = @simp.expand_tac("e")
  let t5050 = @tactics.use_then("xgreq", fn(x5048 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_5 = x5048
    @simp.rewrite_tac(@list.List([xgreq_5]))
  })
  let t5047 = @simp.expand_tac("y")
  let t5046 = @tactics.use_then("xneq0", fn(x5044 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_12 = x5044
    dump_gr_info(xneq0_12, "x")
  })
  let t5041 = @simp.asm_rewrite_tac(@list.List([]))
  let t5040 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t5042 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t5040), t5041), @tactics.all_tac])
  let t5043 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y : Real) <= real_of_num(0)"), (x5037 : @kernel.Thm) => @tactics.assume_tac(x5037)), t5042), @int.asm_arith_tac), @tactics.all_tac])
  let t5036 = @tactics.subgoal_then(@term_syntax.parse_term("-(y : Real) == abs(y)"), fn(x5034 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x5034
    @simp.rewrite_tac(@list.List([thm_1]))
  })
  let t5033 = @simp.asm_rewrite_tac(@list.List([]))
  let t5032 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_LADD")]))
  let t5031 = @simp.expand_tac("e")
  let t5030 = @simp.expand_tac("m")
  let t5029 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(-(a : Real) + (b : Real)) == a + -b"))]))
  let t5028 = @tactics.use_then("xneq0", fn(x5018 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_11 = x5018
    let t5027 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_11)
    @simp.gen_rewrite_tac(fn(x5026 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x5020 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s5021 = @equal.rator_conv(x5020)
        fn(x5022 : @kernel.Term) -> @kernel.Thm raise {
          s5021(x5022)
        }
      })((fn(x5023 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s5024 = @equal.once_depth_conv(x5023)
        fn(x5025 : @kernel.Term) -> @kernel.Thm raise {
          s5024(x5025)
        }
      })(x5026))
    }, @list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5027)]))
  })
  let t5052 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) == -x"), fn(x5009 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5009
    @simp.gen_rewrite_tac(fn(x5017 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x5011 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s5012 = @equal.rator_conv(x5011)
        fn(x5013 : @kernel.Term) -> @kernel.Thm raise {
          s5012(x5013)
        }
      })((fn(x5014 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s5015 = @equal.once_depth_conv(x5014)
        fn(x5016 : @kernel.Term) -> @kernel.Thm raise {
          s5015(x5016)
        }
      })(x5017))
    }, @list.List([thm]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5028), t5029), t5030), t5031), t5032), t5033), t5036), t5043), t5046), t5047), t5050), t5051), @int.asm_arith_tac)])
  let t5008 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t5053 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS")), t5008), @tactics.conj_tac), t5052), @tactics.all_tac])
  let t5007 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y' : Real)) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"), (x5004 : @kernel.Thm) => @tactics.label_tac("absylt", x5004))
  let t5001 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t5000 = @tactics.use_then("xneq0", fn(x4998 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_10 = x4998
    dump_gm_info(xneq0_10, "x")
  })
  let t4997 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t4996 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t4995 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) < real_of_num(0)) == (real_of_num(0) < x)"))]))
  let t4994 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)))"))
  let t5002 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LT_TRANS")), t4994), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4995), t4996), t4997), t5000), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5001), @tactics.all_tac])
  let t4993 = @tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) < real_of_num(0)"), (x4990 : @kernel.Thm) => @tactics.assume_tac(x4990))
  let t5142 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((y' : Real))"), (x4987 : @kernel.Thm) => @tactics.label_tac("absygeq", x4987)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4993), t5002), t5007), t5053), t5058), t5072), t5077), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5083), t5084), t5087), t5088), t5091), t5096), t5100), t5105), t5108), t5109), t5110), t5113), @tactics.conj_tac), t5141)
  let t4983 = @simp.asm_rewrite_tac(@list.List([]))
  let t4982 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t4984 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4982), t4983)
  let t4981 = @simp.expand_tac("e")
  let t4980 = @tactics.use_then("xgreq", fn(x4978 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_4 = x4978
    @simp.rewrite_tac(@list.List([xgreq_4]))
  })
  let t4977 = @simp.expand_tac("y")
  let t4985 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4975 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_9 = x4975
    dump_gr_info(xneq0_9, "x")
  }), t4977), t4980), t4981), @int.asm_arith_tac), t4984])
  let t4974 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2"))
  let t4973 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4972 = @simp.gen_rewrite_tac(fn(x4971 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4965 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4966 = @equal.rand_conv(x4965)
      fn(x4967 : @kernel.Term) -> @kernel.Thm raise {
        s4966(x4967)
      }
    })((fn(x4968 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4969 = @equal.once_depth_conv(x4968)
      fn(x4970 : @kernel.Term) -> @kernel.Thm raise {
        s4969(x4970)
      }
    })(x4971))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(z : Real) == z + real_of_num(0)"))]))
  let t4964 = @simp.asm_rewrite_tac(@list.List([]))
  let t4963 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)))"))
  let t5143 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4963), t4964), t4972), t4973), t4974), @tactics.conj_tac), t4985), t5142])
  let t4962 = @class.asm_cases_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) <= (y' : Real)"))
  let t5144 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4962), t5143)
  let t4957 = @tactics.use_then("xleqyp", fn(x4955 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xleqyp = x4955
    @simp.rewrite_tac(@list.List([xleqyp]))
  })
  let t4954 = @tactics.use_then("ypnormed", fn(x4952 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypnormed = x4952
    @simp.rewrite_tac(@list.List([@equal.gsym(ypnormed)]))
  })
  let t4951 = @tactics.use_then("emeq", fn(x4949 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_2 = x4949
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_2)]))
  })
  let t4948 = @simp.asm_rewrite_tac(@list.List([]))
  let t4947 = @tactics.use_then("xneq0", fn(x4944 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x4944
    let t4946 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_8)
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t4946))]))
  })
  let t4943 = @simp.expand_tac("y")
  let t4942 = @simp.expand_tac("e")
  let t4941 = @simp.expand_tac("m")
  let t4958 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) <= (b : Real)) == (real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + a <= real_of_num(m) * ipow(real_of_num(flr(fmt)), e) + b)"))])), t4941), t4942), t4943), t4947), t4948), t4951), t4954), t4957)
  let t4940 = @simp.asm_rewrite_tac(@list.List([]))
  let t4939 = @tactics.use_then("emeq", fn(x4937 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_1 = x4937
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_1)]))
  })
  let t4936 = @simp.asm_rewrite_tac(@list.List([]))
  let t4935 = @tactics.use_then("ypremfloat", fn(x4933 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypremfloat = x4933
    @simp.rewrite_tac(@list.List([ypremfloat]))
  })
  let t4932 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4959 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t4932), t4935), t4936), t4939), t4940), t4958])
  let t4931 = @tactics.use_then("frclose", fn(x4929 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frclose = x4929
    @tactics.match_mp_tac(frclose)
  })
  let t4928 = @simp.asm_rewrite_tac(@list.List([]))
  let t4927 = @simp.expand_tac("e")
  let t4926 = @tactics.use_then("frtopinf", fn(x4924 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frtopinf = x4924
    @common.label_conjuncts_tac(@list.List(["frlower", "frclose"]), @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_pinf")]))(frtopinf))
  })
  let t4923 = @tactics.use_then("absyleq", fn(x4919 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_2 = x4919
    let t4922 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_PINF_EXISTS"))(absyleq_2)
    @tactics.choose_then((x4921 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frtopinf"]), x4921))(t4922)
  })
  let t4917 = @tactics.use_then("xgreq", fn(x4915 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_3 = x4915
    @simp.rewrite_tac(@list.List([xgreq_3]))
  })
  let t4918 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t4917), @int.asm_arith_tac), @tactics.all_tac])
  let t4914 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), (x4911 : @kernel.Thm) => @tactics.label_tac("absyleq", x4911))
  let t4909 = @tactics.use_then("xneq0", fn(x4907 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x4907
    dump_gr_info(xneq0_7, "x")
  })
  let t4906 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4905 = @tactics.use_then("emeq", fn(x4903 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq = x4903
    @simp.rewrite_tac(@list.List([emeq]))
  })
  let t4902 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t4901 = @tactics.use_then("ypfloat", fn(x4896 : @kernel.Thm) -> (@tactics.Tactic) {
    let ypfloat = x4896
    @tactics.use_then("ypgeq0", fn(x4898 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ypgeq0 = x4898
      let t4900 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_FLOAT"))(ypfloat)
      @common.label_conjuncts_tac(@list.List(["ypremfloat", "ypnormed"]), @simp.rewrite_rule(@list.List([ypgeq0]))(t4900))
    })
  })
  let t4895 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)"), (x4892 : @kernel.Thm) => @tactics.label_tac("ypgeq0", x4892))
  let t4889 = @simp.asm_rewrite_tac(@list.List([]))
  let t4888 = @tactics.use_then("xgmeq", fn(x4886 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_1 = x4886
    @simp.rewrite_tac(@list.List([xgmeq_1]))
  })
  let t4885 = @simp.expand_tac("m")
  let t4884 = @simp.asm_rewrite_tac(@list.List([]))
  let t4883 = @tactics.use_then("xneq0", fn(x4881 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_6 = x4881
    dump_gm_info(xneq0_6, "x")
  })
  let t4879 = @simp.asm_rewrite_tac(@list.List([]))
  let t4878 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t4880 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_NOT_ZERO")), t4878), t4879), @tactics.all_tac])
  let t4890 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), @tactics.conj_tac), t4880), t4883), t4884), t4885), t4888), t4889), @tactics.all_tac])
  let t4877 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y' : Real)) == (e : Int) && greatest_m(fmt, y') == (m : Num)"), (x4874 : @kernel.Thm) => @tactics.label_tac("emeq", x4874))
  let t4872 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y' : Real)) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"), (x4869 : @kernel.Thm) => @tactics.label_tac("absylt", x4869))
  let t4865 = @simp.asm_rewrite_tac(@list.List([]))
  let t4864 = @tactics.use_then("xgmeq", fn(x4862 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq = x4862
    @simp.rewrite_tac(@list.List([xgmeq]))
  })
  let t4861 = @simp.expand_tac("e")
  let t4860 = @simp.expand_tac("m")
  let t4866 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4858 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_5 = x4858
    dump_gm_info(xneq0_5, "x")
  }), t4860), t4861), t4864), t4865), @int.asm_arith_tac])
  let t4857 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t4867 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4857), @tactics.conj_tac), t4866), @tactics.all_tac])
  let t4960 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((y' : Real))"), (x4854 : @kernel.Thm) => @tactics.label_tac("absygeq", x4854)), t4867), t4872), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4877), t4890), t4895), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4901), t4902), t4905), t4906), t4909), t4914), t4918), t4923), t4926), t4927), t4928), t4931), @tactics.conj_tac), t4959)
  let t4852 = @tactics.use_then("frfixed", fn(x4850 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frfixed = x4850
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_FINF_BOUNDS")))(frfixed)]))
  })
  let t4848 = @simp.expand_tac("e")
  let t4847 = @tactics.use_then("xgreq", fn(x4845 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_2 = x4845
    @simp.rewrite_tac(@list.List([xgreq_2]))
  })
  let t4844 = @simp.expand_tac("y")
  let t4843 = @tactics.use_then("xneq0", fn(x4841 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x4841
    dump_gr_info(xneq0_4, "x")
  })
  let t4840 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_IS_FIXED"))
  let t4839 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4849 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t4839), t4840), t4843), t4844), t4847), t4848), @int.asm_arith_tac), @tactics.all_tac])
  let t4838 = @tactics.subgoal_then(@term_syntax.parse_term("IN(fround(to_fformat((fmt : Flformat), (e : Int)), To_pinf, (y : Real)), fixed(to_fformat(fmt, e)))"), (x4835 : @kernel.Thm) => @tactics.label_tac("frfixed", x4835))
  let t4833 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4832 = @simp.asm_rewrite_tac(@list.List([]))
  let t4831 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"))
  let t4961 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4831), t4832), t4833), t4838), t4849), t4852), t4960])
  let t4830 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e)) <= (y' : Real)"))
  let t5145 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4830), t4961), t5144])
  let t4829 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t4828 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t4827 = @tactics.disch_then((x4826 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ypfloat", "xleqyp"]), x4826))
  let t4822 = @tactics.use_then("frpinf", fn(x4820 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frpinf_1 = x4820
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed_thms.thm("to_pinf")]))(frpinf_1)]))
  })
  let t4819 = @simp.asm_rewrite_tac(@list.List([]))
  let t4818 = @tactics.use_then("absyleq", fn(x4814 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_1 = x4814
    let t4817 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_PINF_EXISTS")))(absyleq_1)
    @tactics.choose_then((x4816 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frpinf"]), x4816))(t4817)
  })
  let t4812 = @simp.expand_tac("e")
  let t4811 = @tactics.use_then("xgreq", fn(x4809 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x4809
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t4808 = @simp.expand_tac("y")
  let t4813 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4806 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x4806
    dump_gr_info(xneq0_3, "x")
  }), t4808), t4811), t4812), @int.asm_arith_tac), @tactics.all_tac])
  let t4805 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x4802 : @kernel.Thm) => @tactics.label_tac("absyleq", x4802))
  let t4800 = @simp.asm_rewrite_tac(@list.List([]))
  let t4799 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4798 = @simp.expand_tac("e")
  let t4797 = @simp.expand_tac("m")
  let t4796 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t4795 = @tactics.use_then("xneq0", fn(x4792 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x4792
    let t4794 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_2)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t4794))
  })
  let t4823 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t4795), t4796), t4797), t4798), t4799), t4800), t4805), t4813), t4818), t4819), t4822)
  let t4791 = @tactics.use_then("frpinf", fn(x4789 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frpinf = x4789
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed_thms.thm("to_pinf")]))(frpinf)]))
  })
  let t4788 = @simp.asm_rewrite_tac(@list.List([]))
  let t4787 = @tactics.use_then("absyleq", fn(x4783 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq = x4783
    let t4786 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_PINF_EXISTS")))(absyleq)
    @tactics.choose_then((x4785 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frpinf"]), x4785))(t4786)
  })
  let t4781 = @simp.expand_tac("e")
  let t4780 = @tactics.use_then("xgreq", fn(x4778 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x4778
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t4777 = @simp.expand_tac("y")
  let t4782 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x4775 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x4775
    dump_gr_info(xneq0_1, "x")
  }), t4777), t4780), t4781), @int.asm_arith_tac), @tactics.all_tac])
  let t4774 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x4771 : @kernel.Thm) => @tactics.label_tac("absyleq", x4771))
  let t4769 = @simp.asm_rewrite_tac(@list.List([]))
  let t4768 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t4767 = @simp.expand_tac("e")
  let t4766 = @simp.expand_tac("m")
  let t4765 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t4764 = @tactics.use_then("xneq0", fn(x4761 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x4761
    let t4763 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t4763))
  })
  let t4824 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t4764), t4765), t4766), t4767), t4768), t4769), t4774), t4782), t4787), t4788), t4791), t4823])
  let t4760 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t4825 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t4760), t4824), @tactics.all_tac])
  let t4759 = @simp.rewrite_tac(@list.List([thm_store.get("fl_to_pinf")]))
  let t4758 = @tactics.disch_then((x4755 : @kernel.Thm) => @tactics.label_tac("xneq0", x4755))
  let t5146 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4758), t4759), @tactics.conj_tac), t4825), @tactics.gen_tac), t4827), t4828), @pair.let_tac), t4829), t5145)
  thm_store.set("FLOAT_RD_PINF_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → fl_to_pinf(fmt, x, flround(fmt, To_pinf, x))"), t5146))
}

///|
/// fl_to_ninf
fn step_69() -> Unit raise {
  thm_store.set("fl_to_ninf", @define.define_(@term_syntax.parse_term("(fl_to_ninf : (Flformat, Real, Real) -> Bool)((fmt : Flformat), (x : Real), (y : Real)) == (y <= x && (∀ y' : Real, is_float(fmt, y') && y' <= x → y' <= y))")))
}

///|
/// FLOAT_RD_NINF_EXISTS
fn step_70() -> Unit raise {
  let t5517 = @tactics.use_then("xleqyp", fn(x5515 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xleqyp_1 = x5515
    @simp.rewrite_tac(@list.List([xleqyp_1]))
  })
  let t5514 = @tactics.use_then("ypnormed", fn(x5512 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypnormed_1 = x5512
    @simp.rewrite_tac(@list.List([@equal.gsym(ypnormed_1)]))
  })
  let t5511 = @tactics.use_then("emeq", fn(x5509 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_5 = x5509
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_5)]))
  })
  let t5508 = @simp.asm_rewrite_tac(@list.List([]))
  let t5507 = @tactics.use_then("xneq0", fn(x5504 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_14 = x5504
    let t5506 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_14)
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5506))]))
  })
  let t5503 = @simp.expand_tac("y")
  let t5502 = @simp.expand_tac("e")
  let t5501 = @simp.expand_tac("m")
  let t5518 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) <= (b : Real)) == (-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) + a <= -(real_of_num(m) * ipow(real_of_num(flr(fmt)), e)) + b)"))])), t5501), t5502), t5503), t5507), t5508), t5511), t5514), t5517)
  let t5500 = @simp.asm_rewrite_tac(@list.List([]))
  let t5499 = @tactics.use_then("emeq", fn(x5497 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_4 = x5497
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_4)]))
  })
  let t5496 = @simp.asm_rewrite_tac(@list.List([]))
  let t5495 = @tactics.use_then("ypremfloat", fn(x5493 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypremfloat_1 = x5493
    @simp.rewrite_tac(@list.List([ypremfloat_1]))
  })
  let t5492 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5519 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t5492), t5495), t5496), t5499), t5500), t5518])
  let t5491 = @tactics.use_then("frclose", fn(x5489 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frclose_1 = x5489
    @tactics.match_mp_tac(frclose_1)
  })
  let t5488 = @simp.asm_rewrite_tac(@list.List([]))
  let t5487 = @simp.expand_tac("e")
  let t5486 = @tactics.use_then("frtopinf", fn(x5484 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frtopinf_1 = x5484
    @common.label_conjuncts_tac(@list.List(["frlower", "frclose"]), @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_ninf")]))(frtopinf_1))
  })
  let t5483 = @tactics.use_then("absyleq", fn(x5479 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_3 = x5479
    let t5482 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NINF_EXISTS"))(absyleq_3)
    @tactics.choose_then((x5481 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frtopinf"]), x5481))(t5482)
  })
  let t5477 = @tactics.use_then("xgreq", fn(x5475 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_6 = x5475
    @simp.rewrite_tac(@list.List([xgreq_6]))
  })
  let t5478 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t5477), @int.asm_arith_tac), @tactics.all_tac])
  let t5474 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), (x5471 : @kernel.Thm) => @tactics.label_tac("absyleq", x5471))
  let t5469 = @tactics.use_then("xneq0", fn(x5467 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_13 = x5467
    dump_gr_info(xneq0_13, "x")
  })
  let t5466 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5465 = @tactics.use_then("emeq", fn(x5463 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_3 = x5463
    @simp.rewrite_tac(@list.List([emeq_3]))
  })
  let t5462 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t5461 = @tactics.use_then("ypfloat", fn(x5456 : @kernel.Thm) -> (@tactics.Tactic) {
    let ypfloat_1 = x5456
    @tactics.use_then("yplt0", fn(x5458 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let yplt0 = x5458
      let t5460 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_FLOAT"))(ypfloat_1)
      @common.label_conjuncts_tac(@list.List(["ypremfloat", "ypnormed"]), @simp.rewrite_rule(@list.List([yplt0]))(t5460))
    })
  })
  let t5455 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) <= (y' : Real))"), (x5452 : @kernel.Thm) => @tactics.label_tac("yplt0", x5452))
  let t5449 = @simp.asm_rewrite_tac(@list.List([]))
  let t5448 = @tactics.use_then("xgmeq", fn(x5446 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_2 = x5446
    @simp.rewrite_tac(@list.List([xgmeq_2]))
  })
  let t5445 = @simp.expand_tac("m")
  let t5444 = @simp.asm_rewrite_tac(@list.List([]))
  let t5443 = @tactics.use_then("xneq0", fn(x5441 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_12 = x5441
    dump_gm_info(xneq0_12, "x")
  })
  let t5440 = @simp.asm_rewrite_tac(@list.List([]))
  let t5438 = @simp.asm_rewrite_tac(@list.List([]))
  let t5437 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t5439 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_NOT_ZERO")), t5437), t5438), @tactics.all_tac])
  let t5450 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), @tactics.conj_tac), t5439), t5440), t5443), t5444), t5445), t5448), t5449), @tactics.all_tac])
  let t5436 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y' : Real)) == (e : Int) && greatest_m(fmt, y') == (m : Num)"), (x5433 : @kernel.Thm) => @tactics.label_tac("emeq", x5433))
  let t5429 = @simp.asm_rewrite_tac(@list.List([]))
  let t5428 = @tactics.use_then("xgmeq", fn(x5426 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq_1 = x5426
    @simp.rewrite_tac(@list.List([xgmeq_1]))
  })
  let t5425 = @simp.expand_tac("e")
  let t5424 = @simp.expand_tac("m")
  let t5430 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x5422 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_11 = x5422
    dump_gm_info(xneq0_11, "x")
  }), t5424), t5425), t5428), t5429), @int.asm_arith_tac])
  let t5421 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t5431 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5421), @tactics.conj_tac), t5430), @tactics.all_tac])
  let t5420 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((y' : Real))"), (x5417 : @kernel.Thm) => @tactics.label_tac("absygeq", x5417))
  let t5415 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y' : Real)) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"), (x5412 : @kernel.Thm) => @tactics.label_tac("absylt", x5412))
  let t5520 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(y' : Real) < real_of_num(0)"), (x5408 : @kernel.Thm) => @tactics.assume_tac(x5408)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5415), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5420), t5431), t5436), t5450), t5455), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5461), t5462), t5465), t5466), t5469), t5474), t5478), t5483), t5486), t5487), t5488), t5491), @tactics.conj_tac), t5519)
  let t5407 = @tactics.use_then("frinfixed", fn(x5405 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frinfixed = x5405
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_FINF_BOUNDS")))(frinfixed)]))
  })
  let t5403 = @simp.expand_tac("e")
  let t5402 = @tactics.use_then("xgreq", fn(x5400 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_5 = x5400
    @simp.rewrite_tac(@list.List([xgreq_5]))
  })
  let t5399 = @simp.expand_tac("y")
  let t5398 = @tactics.use_then("xneq0", fn(x5396 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_10 = x5396
    dump_gr_info(xneq0_10, "x")
  })
  let t5395 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_IS_FIXED"))
  let t5394 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t5394), t5395), t5398), t5399), t5402), t5403), @int.asm_arith_tac), @tactics.all_tac])
  let t5393 = @tactics.subgoal_then(@term_syntax.parse_term("IN(fround(to_fformat((fmt : Flformat), (e : Int)), To_ninf, (y : Real)), fixed(to_fformat(fmt, e)))"), (x5390 : @kernel.Thm) => @tactics.label_tac("frinfixed", x5390))
  let t5388 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5387 = @simp.asm_rewrite_tac(@list.List([]))
  let t5386 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) + -finf(to_fformat(fmt, e))"))
  let t5521 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5386), t5387), t5388), t5393), t5404), t5407), t5520])
  let t5385 = @class.asm_cases_tac(@term_syntax.parse_term("(y' : Real) <= -(real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))) + -finf(to_fformat(fmt, e))"))
  let t5522 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5385), t5521)
  let t5380 = @tactics.use_then("xleqyp", fn(x5378 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xleqyp = x5378
    @simp.rewrite_tac(@list.List([xleqyp]))
  })
  let t5377 = @tactics.use_then("ypnormed", fn(x5375 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypnormed = x5375
    @simp.rewrite_tac(@list.List([@equal.gsym(ypnormed)]))
  })
  let t5374 = @tactics.use_then("emeq", fn(x5372 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_2 = x5372
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_2)]))
  })
  let t5371 = @simp.asm_rewrite_tac(@list.List([]))
  let t5370 = @tactics.use_then("xneq0", fn(x5367 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_9 = x5367
    let t5369 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_9)
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5369))]))
  })
  let t5366 = @simp.expand_tac("y")
  let t5365 = @simp.expand_tac("e")
  let t5364 = @simp.expand_tac("m")
  let t5381 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Real) <= (b : Real)) == (real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + a <= real_of_num(m) * ipow(real_of_num(flr(fmt)), e) + b)"))])), t5364), t5365), t5366), t5370), t5371), t5374), t5377), t5380)
  let t5363 = @simp.asm_rewrite_tac(@list.List([]))
  let t5362 = @tactics.use_then("emeq", fn(x5360 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq_1 = x5360
    @simp.rewrite_tac(@list.List([@equal.gsym(emeq_1)]))
  })
  let t5359 = @simp.asm_rewrite_tac(@list.List([]))
  let t5358 = @tactics.use_then("ypremfloat", fn(x5356 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let ypremfloat = x5356
    @simp.rewrite_tac(@list.List([ypremfloat]))
  })
  let t5355 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5382 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fixed")])), t5355), t5358), t5359), t5362), t5363), t5381])
  let t5354 = @tactics.use_then("frclose", fn(x5352 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frclose = x5352
    @tactics.match_mp_tac(frclose)
  })
  let t5351 = @simp.asm_rewrite_tac(@list.List([]))
  let t5350 = @simp.expand_tac("e")
  let t5349 = @tactics.use_then("frtopinf", fn(x5347 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frtopinf = x5347
    @common.label_conjuncts_tac(@list.List(["frlower", "frclose"]), @simp.rewrite_rule(@list.List([@fixed_thms.thm("to_ninf")]))(frtopinf))
  })
  let t5346 = @tactics.use_then("absyleq", fn(x5342 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_2 = x5342
    let t5345 = @drule.match_mp(@fixed_thms.thm("FIXED_RD_NINF_EXISTS"))(absyleq_2)
    @tactics.choose_then((x5344 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frtopinf"]), x5344))(t5345)
  })
  let t5340 = @tactics.use_then("xgreq", fn(x5338 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_4 = x5338
    @simp.rewrite_tac(@list.List([xgreq_4]))
  })
  let t5341 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t5340), @int.asm_arith_tac), @tactics.all_tac])
  let t5337 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), (x5334 : @kernel.Thm) => @tactics.label_tac("absyleq", x5334))
  let t5332 = @tactics.use_then("xneq0", fn(x5330 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_8 = x5330
    dump_gr_info(xneq0_8, "x")
  })
  let t5329 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5328 = @tactics.use_then("emeq", fn(x5326 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let emeq = x5326
    @simp.rewrite_tac(@list.List([emeq]))
  })
  let t5325 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t5324 = @tactics.use_then("ypfloat", fn(x5319 : @kernel.Thm) -> (@tactics.Tactic) {
    let ypfloat = x5319
    @tactics.use_then("ypgeq0", fn(x5321 : @kernel.Thm) -> (@tactics.Tactic) raise {
      let ypgeq0 = x5321
      let t5323 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_FLOAT"))(ypfloat)
      @common.label_conjuncts_tac(@list.List(["ypremfloat", "ypnormed"]), @simp.rewrite_rule(@list.List([ypgeq0]))(t5323))
    })
  })
  let t5318 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)"), (x5315 : @kernel.Thm) => @tactics.label_tac("ypgeq0", x5315))
  let t5312 = @simp.asm_rewrite_tac(@list.List([]))
  let t5311 = @tactics.use_then("xgmeq", fn(x5309 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgmeq = x5309
    @simp.rewrite_tac(@list.List([xgmeq]))
  })
  let t5308 = @simp.expand_tac("m")
  let t5307 = @simp.asm_rewrite_tac(@list.List([]))
  let t5306 = @tactics.use_then("xneq0", fn(x5304 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_7 = x5304
    dump_gm_info(xneq0_7, "x")
  })
  let t5302 = @simp.asm_rewrite_tac(@list.List([]))
  let t5301 = @tactics.exists_tac(@term_syntax.parse_term("(fmt : Flformat)"))
  let t5303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_NOT_ZERO")), t5301), t5302), @tactics.all_tac])
  let t5313 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FLOAT_BETWEEN")), @tactics.conj_tac), t5303), t5306), t5307), t5308), t5311), t5312), @tactics.all_tac])
  let t5300 = @tactics.subgoal_then(@term_syntax.parse_term("greatest_e((fmt : Flformat), (y' : Real)) == (e : Int) && greatest_m(fmt, y') == (m : Num)"), (x5297 : @kernel.Thm) => @tactics.label_tac("emeq", x5297))
  let t5293 = @simp.asm_rewrite_tac(@list.List([]))
  let t5292 = @tactics.use_then("xgreq", fn(x5290 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_3 = x5290
    @simp.rewrite_tac(@list.List([xgreq_3]))
  })
  let t5289 = @simp.expand_tac("e")
  let t5288 = @simp.expand_tac("y")
  let t5287 = @tactics.use_then("xneq0", fn(x5285 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_6 = x5285
    dump_gr_info(xneq0_6, "x")
  })
  let t5282 = @simp.asm_rewrite_tac(@list.List([]))
  let t5281 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t5283 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t5281), t5282), @tactics.all_tac])
  let t5284 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), (x5278 : @kernel.Thm) => @tactics.assume_tac(x5278)), t5283), @int.asm_arith_tac), @tactics.all_tac])
  let t5277 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Real) == abs(y)"), fn(x5275 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x5275
    @simp.once_rewrite_tac(@list.List([thm_1]))
  })
  let t5274 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_LADD")]))
  let t5273 = @simp.asm_rewrite_tac(@list.List([]))
  let t5272 = @tactics.use_then("xneq0", fn(x5269 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_5 = x5269
    let t5271 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_5)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5271)]))
  })
  let t5294 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) == x"), fn(x5267 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5267
    @simp.rewrite_tac(@list.List([thm]))
  }), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5272), t5273), t5274), t5277), t5284), t5287), t5288), t5289), t5292), t5293)])
  let t5266 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t5295 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS")), t5266), @tactics.conj_tac), t5294), @tactics.all_tac])
  let t5265 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y' : Real)) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) + finf(to_fformat(fmt, e))"), (x5262 : @kernel.Thm) => @tactics.label_tac("absylt", x5262))
  let t5258 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t5257 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t5259 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t5257), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t5258), @int.asm_arith_tac])
  let t5256 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t5260 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5256), @tactics.conj_tac), t5259), @tactics.all_tac])
  let t5255 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y' : Real)"), (x5252 : @kernel.Thm) => @tactics.assume_tac(x5252))
  let t5383 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= abs((y' : Real))"), (x5249 : @kernel.Thm) => @tactics.label_tac("absygeq", x5249)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5255), t5260), t5265), t5295), t5300), t5313), t5318), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5324), t5325), t5328), t5329), t5332), t5337), t5341), t5346), t5349), t5350), t5351), t5354), @tactics.conj_tac), t5382)
  let t5245 = @simp.asm_rewrite_tac(@list.List([]))
  let t5244 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t5246 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t5244), t5245)
  let t5243 = @tactics.use_then("xgreq", fn(x5241 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_2 = x5241
    @simp.rewrite_tac(@list.List([xgreq_2]))
  })
  let t5240 = @simp.expand_tac("e")
  let t5239 = @simp.expand_tac("y")
  let t5247 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x5237 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_4 = x5237
    dump_gr_info(xneq0_4, "x")
  }), t5239), t5240), t5243), @int.asm_arith_tac), t5246])
  let t5236 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0"))
  let t5235 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5234 = @simp.gen_rewrite_tac(fn(x5233 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5227 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5228 = @equal.rator_conv(x5227)
      fn(x5229 : @kernel.Term) -> @kernel.Thm raise {
        s5228(x5229)
      }
    })((fn(x5230 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5231 = @equal.once_depth_conv(x5230)
      fn(x5232 : @kernel.Term) -> @kernel.Thm raise {
        s5231(x5232)
      }
    })(x5233))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == x + real_of_num(0)"))]))
  let t5226 = @simp.asm_rewrite_tac(@list.List([]))
  let t5225 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t5224 = @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))
  let t5384 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Real) < (b : Real) → a <= b"))), t5224), t5225), t5226), t5234), t5235), t5236), @tactics.conj_tac), t5247), t5383])
  let t5223 = @class.asm_cases_tac(@term_syntax.parse_term("(y' : Real) < real_of_num((m : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int))"))
  let t5523 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5223), t5384), t5522])
  let t5222 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5221 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t5220 = @tactics.disch_then((x5219 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["ypfloat", "xleqyp"]), x5219))
  let t5215 = @tactics.use_then("frpinf", fn(x5213 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frpinf_1 = x5213
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed_thms.thm("to_ninf")]))(frpinf_1)]))
  })
  let t5212 = @simp.asm_rewrite_tac(@list.List([]))
  let t5211 = @tactics.use_then("absyleq", fn(x5207 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq_1 = x5207
    let t5210 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_NINF_EXISTS")))(absyleq_1)
    @tactics.choose_then((x5209 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frpinf"]), x5209))(t5210)
  })
  let t5205 = @simp.expand_tac("e")
  let t5204 = @tactics.use_then("xgreq", fn(x5202 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x5202
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t5201 = @simp.expand_tac("y")
  let t5206 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x5199 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x5199
    dump_gr_info(xneq0_3, "x")
  }), t5201), t5204), t5205), @int.asm_arith_tac), @tactics.all_tac])
  let t5198 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x5195 : @kernel.Thm) => @tactics.label_tac("absyleq", x5195))
  let t5193 = @simp.asm_rewrite_tac(@list.List([]))
  let t5192 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5191 = @simp.expand_tac("e")
  let t5190 = @simp.expand_tac("m")
  let t5189 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t5188 = @tactics.use_then("xneq0", fn(x5185 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x5185
    let t5187 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0_2)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5187))
  })
  let t5216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5188), t5189), t5190), t5191), t5192), t5193), t5198), t5206), t5211), t5212), t5215)
  let t5184 = @tactics.use_then("frpinf", fn(x5182 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let frpinf = x5182
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@fixed_thms.thm("to_ninf")]))(frpinf)]))
  })
  let t5181 = @simp.asm_rewrite_tac(@list.List([]))
  let t5180 = @tactics.use_then("absyleq", fn(x5176 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let absyleq = x5176
    let t5179 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("to_fformat((fmt : Flformat), (e : Int))"), @fixed_thms.thm("FIXED_RD_NINF_EXISTS")))(absyleq)
    @tactics.choose_then((x5178 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["freq", "frfixed", "frpinf"]), x5178))(t5179)
  })
  let t5174 = @simp.expand_tac("e")
  let t5173 = @tactics.use_then("xgreq", fn(x5171 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x5171
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t5170 = @simp.expand_tac("y")
  let t5175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x5168 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x5168
    dump_gr_info(xneq0_1, "x")
  }), t5170), t5173), t5174), @int.asm_arith_tac), @tactics.all_tac])
  let t5167 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) <= finf(to_fformat((fmt : Flformat), (e : Int)))"), (x5164 : @kernel.Thm) => @tactics.label_tac("absyleq", x5164))
  let t5162 = @simp.asm_rewrite_tac(@list.List([]))
  let t5161 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_LADD")]))
  let t5160 = @simp.expand_tac("e")
  let t5159 = @simp.expand_tac("m")
  let t5158 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t5157 = @tactics.use_then("xneq0", fn(x5154 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5154
    let t5156 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLOAT_NORMALIZE_REAL")))(xneq0)
    @tactics.label_tac("xnormed", @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5156))
  })
  let t5217 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5157), t5158), t5159), t5160), t5161), t5162), t5167), t5175), t5180), t5181), t5184), t5216])
  let t5153 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5218 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("flround")])), t5153), t5217), @tactics.all_tac])
  let t5152 = @simp.rewrite_tac(@list.List([thm_store.get("fl_to_ninf")]))
  let t5151 = @tactics.disch_then((x5148 : @kernel.Thm) => @tactics.label_tac("xneq0", x5148))
  let t5524 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5151), t5152), @tactics.conj_tac), t5218), @tactics.gen_tac), t5220), t5221), @pair.let_tac), t5222), t5523)
  thm_store.set("FLOAT_RD_NINF_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → fl_to_ninf(fmt, x, flround(fmt, To_ninf, x))"), t5524))
}

///|
/// FLOAT_RD_NEAR_ABS_ERR
fn step_71() -> Unit raise {
  let t5561 = @simp.expand_tac("e")
  let t5560 = @tactics.use_then("xgreq", fn(x5558 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x5558
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t5557 = @simp.expand_tac("y")
  let t5556 = @tactics.use_then("xneq0", fn(x5554 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x5554
    dump_gr_info(xneq0_3, "x")
  })
  let t5553 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_NEAREST_ABS_ERROR"))
  let t5552 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5551 = @simp.asm_rewrite_tac(@list.List([]))
  let t5550 = @tactics.use_then("xneq0", fn(x5547 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x5547
    let t5549 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_2)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5549)]))
  })
  let t5562 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5550), t5551), t5552), t5553), t5556), t5557), t5560), t5561), @int.asm_arith_tac)
  let t5546 = @simp.expand_tac("e")
  let t5545 = @tactics.use_then("xgreq", fn(x5543 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x5543
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t5542 = @simp.expand_tac("y")
  let t5541 = @tactics.use_then("xneq0", fn(x5539 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x5539
    dump_gr_info(xneq0_1, "x")
  })
  let t5538 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_NEAREST_ABS_ERROR"))
  let t5537 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5536 = @simp.asm_rewrite_tac(@list.List([]))
  let t5535 = @tactics.use_then("xneq0", fn(x5532 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5532
    let t5534 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5534)]))
  })
  let t5563 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5535), t5536), t5537), t5538), t5541), t5542), t5545), t5546), @int.asm_arith_tac), t5562])
  let t5531 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5530 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t5529 = @tactics.disch_then((x5526 : @kernel.Thm) => @tactics.label_tac("xneq0", x5526))
  let t5564 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5529), t5530), t5531), t5563)
  thm_store.set("FLOAT_RD_NEAR_ABS_ERR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → abs(flround(fmt, To_near, x) - x) <= fulp(to_fformat(fmt, greatest_e(fmt, x))) / real_of_num(2)"), t5564))
}

///|
/// FLOAT_RD_ZERO_ABS_ERR
fn step_72() -> Unit raise {
  let t5601 = @simp.expand_tac("e")
  let t5600 = @tactics.use_then("xgreq", fn(x5598 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x5598
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t5597 = @simp.expand_tac("y")
  let t5596 = @tactics.use_then("xneq0", fn(x5594 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x5594
    dump_gr_info(xneq0_3, "x")
  })
  let t5593 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_ZERO_ABS_ERROR"))
  let t5592 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5591 = @simp.asm_rewrite_tac(@list.List([]))
  let t5590 = @tactics.use_then("xneq0", fn(x5587 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x5587
    let t5589 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_2)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5589)]))
  })
  let t5602 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5590), t5591), t5592), t5593), t5596), t5597), t5600), t5601), @int.asm_arith_tac)
  let t5586 = @simp.expand_tac("e")
  let t5585 = @tactics.use_then("xgreq", fn(x5583 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x5583
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t5582 = @simp.expand_tac("y")
  let t5581 = @tactics.use_then("xneq0", fn(x5579 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x5579
    dump_gr_info(xneq0_1, "x")
  })
  let t5578 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_ZERO_ABS_ERROR"))
  let t5577 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5576 = @simp.asm_rewrite_tac(@list.List([]))
  let t5575 = @tactics.use_then("xneq0", fn(x5572 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5572
    let t5574 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5574)]))
  })
  let t5603 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5575), t5576), t5577), t5578), t5581), t5582), t5585), t5586), @int.asm_arith_tac), t5602])
  let t5571 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5570 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t5569 = @tactics.disch_then((x5566 : @kernel.Thm) => @tactics.label_tac("xneq0", x5566))
  let t5604 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5569), t5570), t5571), t5603)
  thm_store.set("FLOAT_RD_ZERO_ABS_ERR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → abs(flround(fmt, To_zero, x) - x) <= fulp(to_fformat(fmt, greatest_e(fmt, x)))"), t5604))
}

///|
/// FLOAT_RD_PINF_ABS_ERR
fn step_73() -> Unit raise {
  let t5641 = @simp.expand_tac("e")
  let t5640 = @tactics.use_then("xgreq", fn(x5638 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x5638
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t5637 = @simp.expand_tac("y")
  let t5636 = @tactics.use_then("xneq0", fn(x5634 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x5634
    dump_gr_info(xneq0_3, "x")
  })
  let t5633 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_PINF_ABS_ERROR"))
  let t5632 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5631 = @simp.asm_rewrite_tac(@list.List([]))
  let t5630 = @tactics.use_then("xneq0", fn(x5627 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x5627
    let t5629 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_2)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5629)]))
  })
  let t5642 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5630), t5631), t5632), t5633), t5636), t5637), t5640), t5641), @int.asm_arith_tac)
  let t5626 = @simp.expand_tac("e")
  let t5625 = @tactics.use_then("xgreq", fn(x5623 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x5623
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t5622 = @simp.expand_tac("y")
  let t5621 = @tactics.use_then("xneq0", fn(x5619 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x5619
    dump_gr_info(xneq0_1, "x")
  })
  let t5618 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_PINF_ABS_ERROR"))
  let t5617 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5616 = @simp.asm_rewrite_tac(@list.List([]))
  let t5615 = @tactics.use_then("xneq0", fn(x5612 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5612
    let t5614 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5614)]))
  })
  let t5643 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5615), t5616), t5617), t5618), t5621), t5622), t5625), t5626), @int.asm_arith_tac), t5642])
  let t5611 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5610 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t5609 = @tactics.disch_then((x5606 : @kernel.Thm) => @tactics.label_tac("xneq0", x5606))
  let t5644 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5609), t5610), t5611), t5643)
  thm_store.set("FLOAT_RD_PINF_ABS_ERR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → abs(flround(fmt, To_pinf, x) - x) <= fulp(to_fformat(fmt, greatest_e(fmt, x)))"), t5644))
}

///|
/// FLOAT_RD_NINF_ABS_ERR
fn step_74() -> Unit raise {
  let t5681 = @simp.expand_tac("e")
  let t5680 = @tactics.use_then("xgreq", fn(x5678 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x5678
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t5677 = @simp.expand_tac("y")
  let t5676 = @tactics.use_then("xneq0", fn(x5674 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x5674
    dump_gr_info(xneq0_3, "x")
  })
  let t5673 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_NINF_ABS_ERROR"))
  let t5672 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5671 = @simp.asm_rewrite_tac(@list.List([]))
  let t5670 = @tactics.use_then("xneq0", fn(x5667 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x5667
    let t5669 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0_2)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!(real_of_num(0) <= (x : Real))"))]))(t5669)]))
  })
  let t5682 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5670), t5671), t5672), t5673), t5676), t5677), t5680), t5681), @int.asm_arith_tac)
  let t5666 = @simp.expand_tac("e")
  let t5665 = @tactics.use_then("xgreq", fn(x5663 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x5663
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t5662 = @simp.expand_tac("y")
  let t5661 = @tactics.use_then("xneq0", fn(x5659 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x5659
    dump_gr_info(xneq0_1, "x")
  })
  let t5658 = @tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_NINF_ABS_ERROR"))
  let t5657 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) - (a + (c : Real)) == b - c"))]))
  let t5656 = @simp.asm_rewrite_tac(@list.List([]))
  let t5655 = @tactics.use_then("xneq0", fn(x5652 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5652
    let t5654 = @drule.match_mp(thm_store.get("FLOAT_NORMALIZE_REAL"))(xneq0)
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))]))(t5654)]))
  })
  let t5683 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @pair.let_tac), t5655), t5656), t5657), t5658), t5661), t5662), t5665), t5666), @int.asm_arith_tac), t5682])
  let t5651 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5650 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t5649 = @tactics.disch_then((x5646 : @kernel.Thm) => @tactics.label_tac("xneq0", x5646))
  let t5684 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5649), t5650), t5651), t5683)
  thm_store.set("FLOAT_RD_NINF_ABS_ERR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → abs(flround(fmt, To_ninf, x) - x) <= fulp(to_fformat(fmt, greatest_e(fmt, x)))"), t5684))
}

///|
/// FLOAT_RD_NEAR_REL_ERROR
fn step_75() -> Unit raise {
  let t5734 = @simp.rewrite_tac(@list.List([@float.thm("fl_eps")]))
  let t5733 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - (p : Int) + int_of_num(1) + -e == int_of_num(1) - p"))]))
  let t5731 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t5732 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t5731)]))
  let t5730 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) == a * c / b"))]))
  let t5729 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_INV")]))
  let t5728 = @simp.once_rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t5726 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t5727 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_INV_NEG")), t5726), @tactics.all_tac])
  let t5725 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) == inv(ipow(real_of_num(flr(fmt)), -greatest_e(fmt, x)))"), fn(x5723 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x5723
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t5722 = @simp.asm_rewrite_tac(@list.List([]))
  let t5721 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t5720 = @simp.rewrite_tac(@list.List([@fixed.thm("fulp")]))
  let t5716 = @simp.asm_rewrite_tac(@list.List([]))
  let t5715 = @tactics.use_then("xneq0", fn(x5713 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5713
    dump_ge_info(xneq0, "x")
  })
  let t5710 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5711 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5710), @int.arith_tac])
  let t5712 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_DIV")), @tactics.conj_tac), t5711), @tactics.all_tac])
  let t5709 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / real_of_num(2)"), fn(x5707 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x5707
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm_1)]))
  })
  let t5717 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_INV_DIV")])), t5709), t5712), t5715), t5716)
  let t5705 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t5704 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5703 = @simp.rewrite_tac(@list.List([@fixed.thm("fulp")]))
  let t5706 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_DIV")), t5703), t5704), @int.arith_tac), t5705])
  let t5702 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t5718 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), t5702), @tactics.conj_tac), t5706), t5717])
  let t5701 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t5719 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_INV"))])), t5701), @tactics.conj_tac), t5718), @tactics.all_tac])
  let t5700 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / real_of_num(2) / ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"))
  let t5699 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5697 = @simp.asm_rewrite_tac(@list.List([]))
  let t5696 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_NEAR_ABS_ERR"))
  let t5695 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"), fn(x5693 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5693
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm)]))
  })
  let t5698 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV")])), t5695), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5696), t5697), @tactics.all_tac])
  let t5692 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / real_of_num(2) / abs(x)"))
  let t5691 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5690 = @simp.rewrite_tac(@list.List([@common.thm("rerror")]))
  let t5689 = @tactics.disch_then((x5686 : @kernel.Thm) => @tactics.label_tac("xneq0", x5686))
  let t5735 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5689), t5690), t5691), t5692), @tactics.conj_tac), t5698), t5699), t5700), @tactics.conj_tac), t5719), t5720), t5721), t5722), t5725), t5727), t5728), t5729), t5730), t5732), t5733), t5734), @int.arith_tac)
  thm_store.set("FLOAT_RD_NEAR_REL_ERROR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → rerror(x, flround(fmt, To_near, x)) <= fl_eps(fmt)"), t5735))
}

///|
/// FLOAT_RD_ZERO_REL_ERROR
fn step_76() -> Unit raise {
  let t5783 = @simp.rewrite_tac(@list.List([@float.thm("fl_eps")]))
  let t5782 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - (p : Int) + int_of_num(1) + -e == int_of_num(1) - p"))]))
  let t5780 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t5781 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t5780)]))
  let t5779 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) == a * c / b"))]))
  let t5778 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_INV")]))
  let t5777 = @simp.once_rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t5775 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t5776 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_INV_NEG")), t5775), @tactics.all_tac])
  let t5774 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) == inv(ipow(real_of_num(flr(fmt)), -greatest_e(fmt, x)))"), fn(x5772 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x5772
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t5771 = @simp.asm_rewrite_tac(@list.List([]))
  let t5770 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t5769 = @simp.rewrite_tac(@list.List([@fixed.thm("fulp")]))
  let t5765 = @simp.asm_rewrite_tac(@list.List([]))
  let t5764 = @tactics.use_then("xneq0", fn(x5762 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5762
    dump_ge_info(xneq0, "x")
  })
  let t5760 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5761 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5760), @tactics.all_tac])
  let t5759 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), fn(x5757 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x5757
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm_1)]))
  })
  let t5766 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_INV_DIV")])), t5759), t5761), t5764), t5765)
  let t5755 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t5754 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5756 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5754), @int.arith_tac), t5755])
  let t5753 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t5767 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), t5753), @tactics.conj_tac), t5756), t5766])
  let t5752 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t5768 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_INV"))])), t5752), @tactics.conj_tac), t5767), @tactics.all_tac])
  let t5751 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"))
  let t5750 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5748 = @simp.asm_rewrite_tac(@list.List([]))
  let t5747 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_ZERO_ABS_ERR"))
  let t5746 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"), fn(x5744 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5744
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm)]))
  })
  let t5749 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV")])), t5746), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5747), t5748), @tactics.all_tac])
  let t5743 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / abs(x)"))
  let t5742 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5741 = @simp.rewrite_tac(@list.List([@common.thm("rerror")]))
  let t5740 = @tactics.disch_then((x5737 : @kernel.Thm) => @tactics.label_tac("xneq0", x5737))
  let t5784 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5740), t5741), t5742), t5743), @tactics.conj_tac), t5749), t5750), t5751), @tactics.conj_tac), t5768), t5769), t5770), t5771), t5774), t5776), t5777), t5778), t5779), t5781), t5782), t5783), @int.arith_tac)
  thm_store.set("FLOAT_RD_ZERO_REL_ERROR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → rerror(x, flround(fmt, To_zero, x)) <= real_of_num(2) * fl_eps(fmt)"), t5784))
}

///|
/// FLOAT_RD_PINF_REL_ERROR
fn step_77() -> Unit raise {
  let t5832 = @simp.rewrite_tac(@list.List([@float.thm("fl_eps")]))
  let t5831 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - (p : Int) + int_of_num(1) + -e == int_of_num(1) - p"))]))
  let t5829 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t5830 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t5829)]))
  let t5828 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) == a * c / b"))]))
  let t5827 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_INV")]))
  let t5826 = @simp.once_rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t5824 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t5825 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_INV_NEG")), t5824), @tactics.all_tac])
  let t5823 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) == inv(ipow(real_of_num(flr(fmt)), -greatest_e(fmt, x)))"), fn(x5821 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x5821
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t5820 = @simp.asm_rewrite_tac(@list.List([]))
  let t5819 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t5818 = @simp.rewrite_tac(@list.List([@fixed.thm("fulp")]))
  let t5814 = @simp.asm_rewrite_tac(@list.List([]))
  let t5813 = @tactics.use_then("xneq0", fn(x5811 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5811
    dump_ge_info(xneq0, "x")
  })
  let t5809 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5810 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5809), @tactics.all_tac])
  let t5808 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), fn(x5806 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x5806
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm_1)]))
  })
  let t5815 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_INV_DIV")])), t5808), t5810), t5813), t5814)
  let t5804 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t5803 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5805 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5803), @int.arith_tac), t5804])
  let t5802 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t5816 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), t5802), @tactics.conj_tac), t5805), t5815])
  let t5801 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t5817 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_INV"))])), t5801), @tactics.conj_tac), t5816), @tactics.all_tac])
  let t5800 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"))
  let t5799 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5797 = @simp.asm_rewrite_tac(@list.List([]))
  let t5796 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_PINF_ABS_ERR"))
  let t5795 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"), fn(x5793 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5793
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm)]))
  })
  let t5798 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV")])), t5795), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5796), t5797), @tactics.all_tac])
  let t5792 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / abs(x)"))
  let t5791 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5790 = @simp.rewrite_tac(@list.List([@common.thm("rerror")]))
  let t5789 = @tactics.disch_then((x5786 : @kernel.Thm) => @tactics.label_tac("xneq0", x5786))
  let t5833 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5789), t5790), t5791), t5792), @tactics.conj_tac), t5798), t5799), t5800), @tactics.conj_tac), t5817), t5818), t5819), t5820), t5823), t5825), t5826), t5827), t5828), t5830), t5831), t5832), @int.arith_tac)
  thm_store.set("FLOAT_RD_PINF_REL_ERROR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → rerror(x, flround(fmt, To_pinf, x)) <= real_of_num(2) * fl_eps(fmt)"), t5833))
}

///|
/// FLOAT_RD_NINF_REL_ERROR
fn step_78() -> Unit raise {
  let t5881 = @simp.rewrite_tac(@list.List([@float.thm("fl_eps")]))
  let t5880 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - (p : Int) + int_of_num(1) + -e == int_of_num(1) - p"))]))
  let t5878 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t5879 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t5878)]))
  let t5877 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) == a * c / b"))]))
  let t5876 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_INV")]))
  let t5875 = @simp.once_rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t5873 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t5874 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@common.thm("IPOW_INV_NEG")), t5873), @tactics.all_tac])
  let t5872 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real))) == inv(ipow(real_of_num(flr(fmt)), -greatest_e(fmt, x)))"), fn(x5870 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_2 = x5870
    @simp.rewrite_tac(@list.List([thm_2]))
  })
  let t5869 = @simp.asm_rewrite_tac(@list.List([]))
  let t5868 = dump_flformat_conv(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real))"))
  let t5867 = @simp.rewrite_tac(@list.List([@fixed.thm("fulp")]))
  let t5863 = @simp.asm_rewrite_tac(@list.List([]))
  let t5862 = @tactics.use_then("xneq0", fn(x5860 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x5860
    dump_ge_info(xneq0, "x")
  })
  let t5858 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5859 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5858), @tactics.all_tac])
  let t5857 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real))))"), fn(x5855 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm_1 = x5855
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm_1)]))
  })
  let t5864 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_INV_DIV")])), t5857), t5859), t5862), t5863)
  let t5853 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t5852 = @simp.rewrite_tac(@list.List([@fixed_thms.thm("FFORMAT_RADIX_IPOW_LT_0")]))
  let t5854 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fixed.thm("fulp")])), t5852), @int.arith_tac), t5853])
  let t5851 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t5865 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), t5851), @tactics.conj_tac), t5854), t5864])
  let t5850 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t5866 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_INV"))])), t5850), @tactics.conj_tac), t5865), @tactics.all_tac])
  let t5849 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"))
  let t5848 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5846 = @simp.asm_rewrite_tac(@list.List([]))
  let t5845 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_NINF_ABS_ERR"))
  let t5844 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"), fn(x5842 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5842
    @simp.rewrite_tac(@list.List([@drule.match_mp(@real.thm("REAL_LE_DIV2_EQ"))(thm)]))
  })
  let t5847 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV")])), t5844), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5845), t5846), @tactics.all_tac])
  let t5841 = @tactics.exists_tac(@term_syntax.parse_term("fulp(to_fformat((fmt : Flformat), greatest_e(fmt, (x : Real)))) / abs(x)"))
  let t5840 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5839 = @simp.rewrite_tac(@list.List([@common.thm("rerror")]))
  let t5838 = @tactics.disch_then((x5835 : @kernel.Thm) => @tactics.label_tac("xneq0", x5835))
  let t5882 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5838), t5839), t5840), t5841), @tactics.conj_tac), t5847), t5848), t5849), @tactics.conj_tac), t5866), t5867), t5868), t5869), t5872), t5874), t5875), t5876), t5877), t5879), t5880), t5881), @int.arith_tac)
  thm_store.set("FLOAT_RD_NINF_REL_ERROR", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → rerror(x, flround(fmt, To_ninf, x)) <= real_of_num(2) * fl_eps(fmt)"), t5882))
}

///|
/// FLOAT_RD_NEAR_REL_DELTA
fn step_79() -> Unit raise {
  let t5897 = @simp.asm_rewrite_tac(@list.List([]))
  let t5896 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_NEAR_REL_ERROR"))
  let t5895 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("rerror"))]))
  let t5893 = @simp.asm_rewrite_tac(@list.List([]))
  let t5894 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_DIV_RMUL"))), t5893), @tactics.all_tac])
  let t5892 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, z / (x : Real) * x == z"), fn(x5890 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5890
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t5889 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t5888 = @tactics.exists_tac(@term_syntax.parse_term("(flround((fmt : Flformat), To_near, (x : Real)) - x) / x"))
  let t5887 = @tactics.disch_then((x5884 : @kernel.Thm) => @tactics.label_tac("xneq0", x5884))
  let t5898 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5887), t5888), t5889), t5892), t5894), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t5895), t5896), t5897)
  thm_store.set("FLOAT_RD_NEAR_REL_DELTA", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ d : Real, flround(fmt, To_near, x) == (real_of_num(1) + d) * x && abs(d) <= fl_eps(fmt))"), t5898))
}

///|
/// FLOAT_RD_ZERO_REL_DELTA
fn step_80() -> Unit raise {
  let t5913 = @simp.asm_rewrite_tac(@list.List([]))
  let t5912 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_ZERO_REL_ERROR"))
  let t5911 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("rerror"))]))
  let t5909 = @simp.asm_rewrite_tac(@list.List([]))
  let t5910 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_DIV_RMUL"))), t5909), @tactics.all_tac])
  let t5908 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, z / (x : Real) * x == z"), fn(x5906 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5906
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t5905 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t5904 = @tactics.exists_tac(@term_syntax.parse_term("(flround((fmt : Flformat), To_zero, (x : Real)) - x) / x"))
  let t5903 = @tactics.disch_then((x5900 : @kernel.Thm) => @tactics.label_tac("xneq0", x5900))
  let t5914 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5903), t5904), t5905), t5908), t5910), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t5911), t5912), t5913)
  thm_store.set("FLOAT_RD_ZERO_REL_DELTA", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ d : Real, flround(fmt, To_zero, x) == (real_of_num(1) + d) * x && abs(d) <= real_of_num(2) * fl_eps(fmt))"), t5914))
}

///|
/// FLOAT_RD_PINF_REL_DELTA
fn step_81() -> Unit raise {
  let t5929 = @simp.asm_rewrite_tac(@list.List([]))
  let t5928 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_PINF_REL_ERROR"))
  let t5927 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("rerror"))]))
  let t5925 = @simp.asm_rewrite_tac(@list.List([]))
  let t5926 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_DIV_RMUL"))), t5925), @tactics.all_tac])
  let t5924 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, z / (x : Real) * x == z"), fn(x5922 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5922
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t5921 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t5920 = @tactics.exists_tac(@term_syntax.parse_term("(flround((fmt : Flformat), To_pinf, (x : Real)) - x) / x"))
  let t5919 = @tactics.disch_then((x5916 : @kernel.Thm) => @tactics.label_tac("xneq0", x5916))
  let t5930 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5919), t5920), t5921), t5924), t5926), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t5927), t5928), t5929)
  thm_store.set("FLOAT_RD_PINF_REL_DELTA", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ d : Real, flround(fmt, To_pinf, x) == (real_of_num(1) + d) * x && abs(d) <= real_of_num(2) * fl_eps(fmt))"), t5930))
}

///|
/// FLOAT_RD_NINF_REL_DELTA
fn step_82() -> Unit raise {
  let t5945 = @simp.asm_rewrite_tac(@list.List([]))
  let t5944 = @tactics.match_mp_tac(thm_store.get("FLOAT_RD_NINF_REL_ERROR"))
  let t5943 = @simp.rewrite_tac(@list.List([@equal.gsym(@common.thm("rerror"))]))
  let t5941 = @simp.asm_rewrite_tac(@list.List([]))
  let t5942 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_DIV_RMUL"))), t5941), @tactics.all_tac])
  let t5940 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, z / (x : Real) * x == z"), fn(x5938 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let thm = x5938
    @simp.rewrite_tac(@list.List([thm]))
  })
  let t5937 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t5936 = @tactics.exists_tac(@term_syntax.parse_term("(flround((fmt : Flformat), To_ninf, (x : Real)) - x) / x"))
  let t5935 = @tactics.disch_then((x5932 : @kernel.Thm) => @tactics.label_tac("xneq0", x5932))
  let t5946 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5935), t5936), t5937), t5940), t5942), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t5943), t5944), t5945)
  thm_store.set("FLOAT_RD_NINF_REL_DELTA", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, !(x == real_of_num(0)) → (∃ d : Real, flround(fmt, To_ninf, x) == (real_of_num(1) + d) * x && abs(d) <= real_of_num(2) * fl_eps(fmt))"), t5946))
}

///|
/// FLOAT_GREATEST_E_OF
fn step_83() -> Unit raise {
  let t6022 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t6021 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t6023 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(1) < (x : Real) → real_of_num(1) <= x"))), t6021), t6022), @int.asm_arith_tac])
  let t6020 = @tactics.match_mp_tac(@common.thm("IPOW_MONOTONE_2"))
  let t6019 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) + ((e2 : Int) - e + int_of_num(1)) == e2 + int_of_num(1)"))]))
  let t6017 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t6018 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t6017)]))
  let t6016 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FLFORMAT_PREC_IPOW_EQ_EXP"))]))
  let t6024 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_PREC_EXP_EQ_IPOW")])), t6016), t6018), t6019), t6020), @tactics.conj_tac), t6023)
  let t6015 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LT_0")]))
  let t6014 = @simp.asm_rewrite_tac(@list.List([]))
  let t6013 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t6025 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_RMUL")), t6013), t6014), t6015), t6024])
  let t6012 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(EXP(flr((fmt : Flformat)), flp(fmt))) * ipow(real_of_num(flr(fmt)), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t6011 = @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))
  let t6010 = @tactics.use_then("leq0", fn(x6008 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let leq0_1 = x6008
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(leq0_1)]))
  })
  let t6006 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t6005 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t6007 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t6005), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t6006), @tactics.all_tac])
  let t6004 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((f : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"), (x6001 : @kernel.Thm) => @tactics.label_tac("leq0", x6001))
  let t5999 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t5998 = @tactics.disch_then((x5995 : @kernel.Thm) => @tactics.label_tac("epgte", x5995))
  let t5993 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t5989 = @simp.asm_rewrite_tac(@list.List([]))
  let t5988 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t5987 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t5986 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t5985 = @tactics.use_then("leq0", fn(x5983 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let leq0 = x5983
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(leq0)]))
  })
  let t5981 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t5980 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t5982 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t5980), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t5981), @tactics.all_tac])
  let t5990 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((f : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"), (x5977 : @kernel.Thm) => @tactics.label_tac("leq0", x5977)), t5982), t5985), t5986), t5987), t5988), t5989)
  let t5975 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e : Int) - int_of_num(1) + ((e2 : Int) - e + int_of_num(1)) == e2"))]))
  let t5973 = @bool.spec(@term_syntax.parse_term("(fmt : Flformat)"), thm_store.get("FLFORMAT_RADIX_NE_0"))
  let t5974 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec(@term_syntax.parse_term("real_of_num(flr((fmt : Flformat)))"), @common.thm("IPOW_ADD_EXP")))(t5973)]))
  let t5991 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FLFORMAT_PREC_IPOW_EQ_EXP"))])), t5974), t5975), @int.arith_tac), t5990])
  let t5972 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(EXP(flr((fmt : Flformat)), flp(fmt) - 1)) * ipow(real_of_num(flr(fmt)), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))"))
  let t5992 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5972), @tactics.conj_tac), t5991), @tactics.all_tac])
  let t5971 = @simp.rewrite_tac(@list.List([thm_store.get("is_greatest_e")]))
  let t5969 = @simp.asm_rewrite_tac(@list.List([]))
  let t5970 = @list.List([@tactics.then_tac(@tactics.use_then("neq0", fn(x5967 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let neq0 = x5967
    dump_ge_info(neq0, "fe")
  }), t5969), @tactics.all_tac])
  let t5965 = @term_syntax.parse_term("real_of_num((f : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1))")
  let t5966 = @tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(fmt : Flformat)"), t5965]), thm_store.get("FLOAT_GREATEST_E_UNIQUE")))
  let t5962 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_NEQ_0")]))
  let t5961 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_NE_0")]))
  let t5960 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))]))
  let t5959 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_LT_0")]))
  let t5958 = @simp.asm_rewrite_tac(@list.List([]))
  let t5957 = @tactics.exists_tac(@term_syntax.parse_term("EXP(flr((fmt : Flformat)), flp(fmt) - 1)"))
  let t5956 = @tactics.match_mp_tac(@arith.thm("LTE_TRANS"))
  let t5955 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (f : Num) → !(f == 0)")))
  let t5963 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")])), t5955), t5956), t5957), t5958), t5959), @tactics.disj1_tac), t5960), t5961), t5962])
  let t5954 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t5964 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")])), t5954), @tactics.conj_tac), t5963), @tactics.all_tac])
  let t5953 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num((f : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e : Int) - int_of_num(flp(fmt)) + int_of_num(1)) == real_of_num(0))"), (x5950 : @kernel.Thm) => @tactics.label_tac("neq0", x5950))
  let t5948 = @tactics.disch_then((x5947 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["fraclo", "frachi"]), x5947))
  let t6026 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5948), t5953), t5964), t5966), @tactics.conj_tac), t5970), t5971), @tactics.conj_tac), t5992), @tactics.gen_tac), t5993), t5998), t5999), t6004), t6007), t6010), t6011), t6012), @tactics.conj_tac), t6025)
  thm_store.set("FLOAT_GREATEST_E_OF", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ e : Int, ∀ f : Num, EXP(flr(fmt), flp(fmt) - 1) <= f && f < EXP(flr(fmt), flp(fmt)) → greatest_e(fmt, real_of_num(f) * ipow(real_of_num(flr(fmt)), e - int_of_num(flp(fmt)) + int_of_num(1))) == e"), t6026))
}

///|
/// FLOAT_RD_LE_0
fn step_84() -> Unit raise {
  let t6052 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t6051 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t6050 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t6049 = @simp.asm_rewrite_tac(@list.List([]))
  let t6048 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t6044 = @simp.asm_rewrite_tac(@list.List([]))
  let t6043 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t6045 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t6043), t6044)
  let t6042 = @tactics.use_then("xgreq", fn(x6040 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x6040
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t6039 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t6038 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t6046 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x6036 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x6036
    dump_gr_info(xneq0, "x")
  }), t6038), t6039), t6042), @int.asm_arith_tac), t6045])
  let t6047 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0")), @tactics.conj_tac), t6046), @tactics.all_tac])
  let t6035 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= fround(to_fformat((fmt : Flformat), (e : Int)), (m : Roundmode), (y : Real))"), (x6032 : @kernel.Thm) => @tactics.label_tac("frgeq0", x6032))
  let t6030 = @simp.asm_rewrite_tac(@list.List([]))
  let t6029 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t6028 = @tactics.disch_then((x6027 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "xgeq0"]), x6027))
  let t6053 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6028), t6029), t6030), @pair.let_tac), t6035), t6047), t6048), t6049), t6050), t6051), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t6052)
  thm_store.set("FLOAT_RD_LE_0", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ m : Roundmode, !(x == real_of_num(0)) && real_of_num(0) <= x → real_of_num(0) <= flround(fmt, m, x)"), t6053))
}

///|
/// FLOAT_RD_LE_0_2
fn step_85() -> Unit raise {
  let t6077 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t6076 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t6078 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")])), t6076), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t6077), @int.asm_arith_tac])
  let t6075 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t6074 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) + (y : Real) <= real_of_num(0)) == (real_of_num(0) <= x + -y)"))]))
  let t6070 = @simp.asm_rewrite_tac(@list.List([]))
  let t6069 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t6071 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t6069), t6070)
  let t6068 = @tactics.use_then("xgreq", fn(x6066 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x6066
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t6065 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e : Int)")))]))
  let t6064 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t6072 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x6062 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x6062
    dump_gr_info(xneq0, "x")
  }), t6064), t6065), t6068), @int.asm_arith_tac), t6071])
  let t6073 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2")), @tactics.conj_tac), t6072), @tactics.all_tac])
  let t6061 = @tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e : Int)), (m : Roundmode), (y : Real)) <= real_of_num(0)"), (x6058 : @kernel.Thm) => @tactics.assume_tac(x6058))
  let t6057 = @simp.asm_rewrite_tac(@list.List([]))
  let t6056 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t6055 = @tactics.disch_then((x6054 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "xlt0"]), x6054))
  let t6079 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6055), t6056), t6057), @pair.let_tac), t6061), t6073), t6074), t6075), @tactics.conj_tac), t6078)
  thm_store.set("FLOAT_RD_LE_0_2", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ m : Roundmode, !(x == real_of_num(0)) && !(real_of_num(0) <= x) → flround(fmt, m, x) <= real_of_num(0)"), t6079))
}

///|
/// FLOAT_RD_MONO
fn step_86() -> Unit raise {
  let t6200 = @simp.asm_rewrite_tac(@list.List([]))
  let t6199 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t6198 = @simp.gen_rewrite_tac(fn(x6197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6191 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6192 = @equal.rator_conv(x6191)
      fn(x6193 : @kernel.Term) -> @kernel.Thm raise {
        s6192(x6193)
      }
    })((fn(x6194 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6195 = @equal.once_depth_conv(x6194)
      fn(x6196 : @kernel.Term) -> @kernel.Thm raise {
        s6195(x6196)
      }
    })(x6197))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == x + real_of_num(0)"))]))
  let t6190 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(-(x : Real) + (y : Real)) == x + -y"))]))
  let t6189 = @tactics.use_then("geq0", fn(x6187 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let geq0_1 = x6187
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → abs(x) == -x")))(geq0_1)]))
  })
  let t6184 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t6183 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t6185 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t6183), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t6184), @int.asm_arith_tac])
  let t6182 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t6186 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) + (y : Real) <= real_of_num(0)) == (real_of_num(0) <= x + -y)"))])), t6182), @tactics.conj_tac), t6185), @tactics.all_tac])
  let t6181 = @tactics.subgoal_then(@term_syntax.parse_term("-(real_of_num((m' : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e' : Int))) + fround(to_fformat(fmt, e'), (m : Roundmode), (y : Real)) <= real_of_num(0)"), (x6178 : @kernel.Thm) => @tactics.label_tac("geq0", x6178))
  let t6173 = @simp.asm_rewrite_tac(@list.List([]))
  let t6172 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0_2"))
  let t6174 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t6172), t6173)
  let t6171 = @simp.asm_rewrite_tac(@list.List([]))
  let t6170 = @tactics.use_then("xgreq", fn(x6168 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq_1 = x6168
    @simp.rewrite_tac(@list.List([xgreq_1]))
  })
  let t6167 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e' : Int)")))]))
  let t6166 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t6165 = @tactics.use_then("xneq0", fn(x6163 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_3 = x6163
    dump_gr_info(xneq0_3, "x")
  })
  let t6175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y"))), t6165), t6166), t6167), t6170), t6171), t6174])
  let t6176 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0_2")), @tactics.conj_tac), t6175), @tactics.all_tac])
  let t6201 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("fround(to_fformat((fmt : Flformat), (e' : Int)), (m : Roundmode), (y : Real)) <= real_of_num(0)"), (x6160 : @kernel.Thm) => @tactics.label_tac("geq0_1", x6160)), t6176), t6181), t6186), t6189), t6190), t6198), t6199), t6200), @int.asm_arith_tac)
  let t6158 = @simp.asm_rewrite_tac(@list.List([]))
  let t6157 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t6156 = @simp.gen_rewrite_tac(fn(x6155 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6149 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6150 = @equal.rator_conv(x6149)
      fn(x6151 : @kernel.Term) -> @kernel.Thm raise {
        s6150(x6151)
      }
    })((fn(x6152 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6153 = @equal.once_depth_conv(x6152)
      fn(x6154 : @kernel.Term) -> @kernel.Thm raise {
        s6153(x6154)
      }
    })(x6155))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == x + real_of_num(0)"))]))
  let t6148 = @tactics.use_then("geq0", fn(x6146 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let geq0 = x6146
    @simp.rewrite_tac(@list.List([@drule.match_mp(@int.arith_rule(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x")))(geq0)]))
  })
  let t6143 = @simp.asm_rewrite_tac(@list.List([]))
  let t6142 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t6141 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t6144 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t6141), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t6142), t6143])
  let t6145 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD")), @tactics.conj_tac), t6144), @tactics.all_tac])
  let t6140 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num((m' : Num)) * ipow(real_of_num(flr((fmt : Flformat))), (e' : Int)) + fround(to_fformat(fmt, e'), (m : Roundmode), (y : Real))"), (x6137 : @kernel.Thm) => @tactics.label_tac("geq0", x6137))
  let t6132 = @simp.asm_rewrite_tac(@list.List([]))
  let t6131 = @tactics.match_mp_tac(thm_store.get("FLOAT_GREATEST_R_LE_0"))
  let t6133 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))])), t6131), t6132)
  let t6130 = @simp.asm_rewrite_tac(@list.List([]))
  let t6129 = @tactics.use_then("xgreq", fn(x6127 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgreq = x6127
    @simp.rewrite_tac(@list.List([xgreq]))
  })
  let t6126 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_e((fmt : Flformat), (x : Real)) == (e' : Int)")))]))
  let t6125 = @simp.rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("greatest_r((fmt : Flformat), (x : Real)) == (y : Real)")))]))
  let t6124 = @tactics.use_then("xneq0", fn(x6122 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_2 = x6122
    dump_gr_info(xneq0_2, "x")
  })
  let t6134 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y"))), t6124), t6125), t6126), t6129), t6130), t6133])
  let t6135 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fixed_thms.thm("FIXED_RD_LE_0")), @tactics.conj_tac), t6134), @tactics.all_tac])
  let t6202 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= fround(to_fformat((fmt : Flformat), (e' : Int)), (m : Roundmode), (y : Real))"), (x6119 : @kernel.Thm) => @tactics.label_tac("geq0_1", x6119)), t6135), t6140), t6145), t6148), t6156), t6157), t6158), t6201])
  let t6117 = @simp.rewrite_tac(@list.List([@float.thm("flround")]))
  let t6113 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_IPOW_LE_0")]))
  let t6112 = @simp.asm_rewrite_tac(@list.List([]))
  let t6111 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t6110 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t6109 = @simp.gen_rewrite_tac(fn(x6108 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6102 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6103 = @equal.rator_conv(x6102)
      fn(x6104 : @kernel.Term) -> @kernel.Thm raise {
        s6103(x6104)
      }
    })((fn(x6105 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6106 = @equal.once_depth_conv(x6105)
      fn(x6107 : @kernel.Term) -> @kernel.Thm raise {
        s6106(x6107)
      }
    })(x6108))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(x : Real) == real_of_num(1) * x"))]))
  let t6101 = @simp.asm_rewrite_tac(@list.List([]))
  let t6114 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x6099 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0_1 = x6099
    dump_gm_info(xneq0_1, "x")
  }), t6101), t6109), t6110), t6111), t6112), t6113)
  let t6098 = @simp.asm_rewrite_tac(@list.List([]))
  let t6097 = @tactics.use_then("xgebig2", fn(x6095 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xgebig2 = x6095
    @tactics.match_mp_tac(xgebig2)
  })
  let t6093 = @simp.rewrite_tac(@list.List([thm_store.get("FLFORMAT_RADIX_LT_1")]))
  let t6092 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t6094 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("real_of_num(1) < (x : Real) → real_of_num(1) <= x"))), t6092), t6093), @tactics.all_tac])
  let t6091 = @tactics.match_mp_tac(@common.thm("IPOW_MONOTONE_2"))
  let t6090 = @simp.asm_rewrite_tac(@list.List([]))
  let t6115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("xneq0", fn(x6088 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let xneq0 = x6088
    dump_ge_info(xneq0, "x")
  }), t6090), t6091), @tactics.conj_tac), t6094), t6097), t6098), t6114])
  let t6087 = @tactics.exists_tac(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), greatest_e(fmt, (x : Real)))"))
  let t6116 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t6087), @tactics.conj_tac), t6115), @tactics.all_tac])
  let t6086 = @tactics.subgoal_then(@term_syntax.parse_term("ipow(real_of_num(flr((fmt : Flformat))), (e : Int)) <= real_of_num(greatest_m(fmt, (x : Real))) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x))"), (x6083 : @kernel.Thm) => @tactics.label_tac("lb1", x6083))
  let t6081 = @tactics.disch_then((x6080 : @kernel.Thm) => @common.label_conjuncts_tac(@list.List(["xneq0", "absxgeq"]), x6080))
  let t6203 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6081), t6086), t6116), t6117), @pair.let_tac), @class.cond_cases_tac), t6202)
  thm_store.set("FLOAT_RD_MONO", @tactics.prove(@term_syntax.parse_term("∀ fmt : Flformat, ∀ x : Real, ∀ e : Int, ∀ m : Roundmode, !(x == real_of_num(0)) && ipow(real_of_num(flr(fmt)), e) <= abs(x) → ipow(real_of_num(flr(fmt)), e) <= abs(flround(fmt, m, x))"), t6203))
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
}
