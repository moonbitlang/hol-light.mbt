// Translated from upstream Tutorial/Tactics_and_tacticals.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Tactics_and_tacticals")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Tutorial/Tactics_and_tacticals.ml:1
fn step_1() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("2 <= (n : Num) && n <= 2 → (f : ((Num, Num)) -> Num)((2, 2)) + n < f((n, n)) + 7")))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:2
fn step_2() -> Unit raise {
  ignore(@tactics.e(@tactics.disch_tac))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:3
fn step_3() -> Unit raise {
  ignore(@tactics.b())
}

///|
/// Tutorial/Tactics_and_tacticals.ml:4
fn step_4() -> Unit raise {
  ignore(@tactics.e(@tactics.conv_tac(@simp.rewrite_conv(@list.List([@arith.thm("LE_ANTISYM")])))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:5
fn step_5() -> Unit raise {
  ignore(@tactics.e(@simp.simp_tac(@list.List([]))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:6
fn step_6() -> Unit raise {
  ignore(@tactics.e(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:7
fn step_7() -> Unit raise {
  ignore(@tactics.e(@tactics.disch_tac))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:8
fn step_8() -> Unit raise {
  ignore(@tactics.e(@simp.asm_rewrite_tac(@list.List([]))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:9
fn step_9() -> Unit raise {
  ignore(@tactics.e(@tactics.conv_tac(@int.arith_rule)))
}

///|
/// trivial
fn step_10() -> Unit raise {
  thm_store.set("trivial#v1", @tactics.top_thm())
}

///|
/// Tutorial/Tactics_and_tacticals.ml:12
fn step_11() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("2 <= (n : Num) && n <= 2 → (f : ((Num, Num)) -> Num)((2, 2)) + n < f((n, n)) + 7")))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:13
fn step_12() -> Unit raise {
  ignore(@tactics.e(@tactics.conv_tac(@simp.rewrite_conv(@list.List([@arith.thm("LE_ANTISYM")])))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:14
fn step_13() -> Unit raise {
  ignore(@tactics.e(@simp.simp_tac(@list.List([]))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:15
fn step_14() -> Unit raise {
  ignore(@tactics.e(@simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:16
fn step_15() -> Unit raise {
  ignore(@tactics.e(@tactics.disch_tac))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:17
fn step_16() -> Unit raise {
  ignore(@tactics.e(@simp.asm_rewrite_tac(@list.List([]))))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:18
fn step_17() -> Unit raise {
  ignore(@tactics.e(@tactics.conv_tac(@int.arith_rule)))
}

///|
/// trivial
fn step_18() -> Unit raise {
  thm_store.set("trivial#v2", @tactics.top_thm())
}

///|
/// Tutorial/Tactics_and_tacticals.ml:21
fn step_19() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("2 <= (n : Num) && n <= 2 → (f : ((Num, Num)) -> Num)((2, 2)) + n < f((n, n)) + 7")))
}

///|
/// Tutorial/Tactics_and_tacticals.ml:22
fn step_20() -> Unit raise {
  let t4 = @tactics.conv_tac(@int.arith_rule)
  let t3 = @simp.asm_rewrite_tac(@list.List([]))
  let t2 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t1 = @simp.simp_tac(@list.List([]))
  ignore(@tactics.e(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@simp.rewrite_conv(@list.List([@arith.thm("LE_ANTISYM")]))), t1), t2), @tactics.disch_tac), t3), t4)))
}

///|
/// trivial
fn step_21() -> Unit raise {
  thm_store.set("trivial#v3", @tactics.top_thm())
}

///|
/// trivial
fn step_22() -> Unit raise {
  let t8 = @tactics.conv_tac(@int.arith_rule)
  let t7 = @simp.asm_rewrite_tac(@list.List([]))
  let t6 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t5 = @simp.simp_tac(@list.List([]))
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@simp.rewrite_conv(@list.List([@arith.thm("LE_ANTISYM")]))), t5), t6), @tactics.disch_tac), t7), t8)
  thm_store.set("trivial#v4", @tactics.prove(@term_syntax.parse_term("2 <= (n : Num) && n <= 2 → (f : ((Num, Num)) -> Num)((2, 2)) + n < f((n, n)) + 7"), t9))
}

///|
/// trivial
fn step_23() -> Unit raise {
  let t12 = @term_syntax.parse_term("-(y : Real)")
  let t13 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t12]), @realax.thm("REAL_LE_MUL")))
  let t10 = @term_syntax.parse_term("(y : Real)")
  let t11 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-(x : Real)"), t10]), @realax.thm("REAL_LE_MUL")))
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t11), t13), @calc_rat.real_arith_tac)
  thm_store.set("trivial#v5", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x * y → (real_of_num(0) < x) == (real_of_num(0) < y)"), t14))
}

///|
/// trivial
fn step_24() -> Unit raise {
  let t16 = @term_syntax.parse_term("(y : Real)")
  let t17 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-(x : Real)"), t16]), @realax.thm("REAL_LE_MUL")))
  let t15 = @tactics.repeat_tac(@tactics.gen_tac)
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_WLOG_LE")), @tactics.conj_tac), t15), t17), @calc_rat.real_arith_tac)
  thm_store.set("trivial", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x * y → (real_of_num(0) < x) == (real_of_num(0) < y)"), t18))
}

///|
/// SUM_OF_NUMBERS
fn step_25() -> Unit raise {
  let t19 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@iterate.thm("NSUM_CLAUSES_NUMSEG")]))), @int.arith_tac)
  thm_store.set("SUM_OF_NUMBERS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, nsum(op_dot_dot(1, n), (i : Num) => i) == DIV(n * (n + 1), 2)"), t19))
}

///|
/// SUM_OF_SQUARES
fn step_26() -> Unit raise {
  let t20 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@iterate.thm("NSUM_CLAUSES_NUMSEG")]))), @int.arith_tac)
  thm_store.set("SUM_OF_SQUARES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, nsum(op_dot_dot(1, n), (i : Num) => i * i) == DIV(n * ((n + 1) * (2 * n + 1)), 6)"), t20))
}

///|
/// SUM_OF_CUBES
fn step_27() -> Unit raise {
  let t21 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@iterate.thm("NSUM_CLAUSES_NUMSEG")]))), @int.arith_tac)
  thm_store.set("SUM_OF_CUBES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, nsum(op_dot_dot(1, n), (i : Num) => i * (i * i)) == DIV(n * (n * ((n + 1) * (n + 1))), 4)"), t21))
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
}
