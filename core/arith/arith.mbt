// Translated from upstream arith.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("arith")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// arith.ml:23
fn step_1() -> Unit {
  @printer.parse_as_infix("<", (12L, "right"))
}

///|
/// arith.ml:24
fn step_2() -> Unit {
  @printer.parse_as_infix("<=", (12L, "right"))
}

///|
/// arith.ml:25
fn step_3() -> Unit {
  @printer.parse_as_infix(">", (12L, "right"))
}

///|
/// arith.ml:26
fn step_4() -> Unit {
  @printer.parse_as_infix(">=", (12L, "right"))
}

///|
/// arith.ml:28
fn step_5() -> Unit {
  @printer.parse_as_infix("+", (16L, "right"))
}

///|
/// arith.ml:29
fn step_6() -> Unit {
  @printer.parse_as_infix("-", (18L, "left"))
}

///|
/// arith.ml:30
fn step_7() -> Unit {
  @printer.parse_as_infix("*", (20L, "right"))
}

///|
/// arith.ml:31
fn step_8() -> Unit {
  @printer.parse_as_infix("EXP", (24L, "left"))
}

///|
/// arith.ml:33
fn step_9() -> Unit {
  @printer.parse_as_infix("DIV", (22L, "left"))
}

///|
/// arith.ml:34
fn step_10() -> Unit {
  @printer.parse_as_infix("MOD", (22L, "left"))
}

///|
/// PRE
fn step_11() -> Unit raise {
  let t1 = @term_syntax.parse_term("(PRE : (Num) -> Num)(0) == 0 && (∀ n : Num, PRE(SUC(n)) == n)")
  thm_store.set("PRE", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t1))
}

///|
/// ADD
fn step_12() -> Unit raise {
  let t2 = @term_syntax.parse_term("(∀ n : Num, (op_plus : (Num, Num) -> Num)(0, n) == n) && (∀ m : Num, ∀ n : Num, op_plus(SUC(m), n) == SUC(op_plus(m, n)))")
  thm_store.set("ADD", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t2))
}

///|
/// ADD_0
fn step_13() -> Unit raise {
  let t3 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD")])),
  )
  thm_store.set("ADD_0", @tactics.prove(@term_syntax.parse_term("∀ m : Num, m + 0 == m"), t3))
}

///|
/// ADD_SUC
fn step_14() -> Unit raise {
  let t4 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD")])),
  )
  thm_store.set("ADD_SUC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m + SUC(n) == SUC(m + n)"), t4),
  )
}

///|
/// ADD_CLAUSES
fn step_15() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("ADD"), thm_store.get("ADD_0"), thm_store.get("ADD_SUC")]))
  thm_store.set("ADD_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, 0 + n == n) && (∀ m : Num, m + 0 == m) && (∀ m : Num, ∀ n : Num, SUC(m) + n == SUC(m + n)) && (∀ m : Num, ∀ n : Num, m + SUC(n) == SUC(m + n))"),
      t5,
    ),
  )
}

///|
/// ADD_SYM
fn step_16() -> Unit raise {
  let t6 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")])),
  )
  thm_store.set("ADD_SYM", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m + n == n + m"), t6))
}

///|
/// ADD_ASSOC
fn step_17() -> Unit raise {
  let t7 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")])),
  )
  thm_store.set("ADD_ASSOC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m + (n + p) == m + n + p"), t7),
  )
}

///|
/// ADD_AC
fn step_18() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([thm_store.get("ADD_ASSOC"), thm_store.get("ADD_SYM")]))
  thm_store.set("ADD_AC",
    @tactics.prove(
      @term_syntax.parse_term("(m : Num) + (n : Num) == n + m && m + n + (p : Num) == m + (n + p) && m + (n + p) == n + (m + p)"),
      t8,
    ),
  )
}

///|
/// ADD_EQ_0
fn step_19() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), @nums.thm("NOT_SUC")]))
  let t10 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t9)
  thm_store.set("ADD_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m + n == 0) == (m == 0 && n == 0)"),
      t10,
    ),
  )
}

///|
/// EQ_ADD_LCANCEL
fn step_20() -> Unit raise {
  let t11 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), @nums.thm("SUC_INJ")])),
  )
  thm_store.set("EQ_ADD_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + n == m + p) == (n == p)"),
      t11,
    ),
  )
}

///|
/// EQ_ADD_RCANCEL
fn step_21() -> Unit raise {
  let t12 = @tactics.match_accept_tac(thm_store.get("EQ_ADD_LCANCEL"))
  let t13 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t12,
  )
  thm_store.set("EQ_ADD_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + p == n + p) == (m == n)"),
      t13,
    ),
  )
}

///|
/// EQ_ADD_LCANCEL_0
fn step_22() -> Unit raise {
  let t14 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), @nums.thm("SUC_INJ")])),
  )
  thm_store.set("EQ_ADD_LCANCEL_0",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m + n == m) == (n == 0)"), t14),
  )
}

///|
/// EQ_ADD_RCANCEL_0
fn step_23() -> Unit raise {
  let t15 = @tactics.match_accept_tac(thm_store.get("EQ_ADD_LCANCEL_0"))
  let t16 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t15,
  )
  thm_store.set("EQ_ADD_RCANCEL_0",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m + n == n) == (m == 0)"), t16),
  )
}

///|
/// BIT0
fn step_24() -> Unit raise {
  let t17 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([@nums.thm("BIT0_DEF"), thm_store.get("ADD_CLAUSES")])),
  )
  thm_store.set("BIT0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, BIT0(n) == n + n"), t17))
}

///|
/// BIT1
fn step_25() -> Unit raise {
  let t18 = @simp.rewrite_tac(@list.List([@nums.thm("BIT1_DEF"), thm_store.get("BIT0")]))
  thm_store.set("BIT1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, BIT1(n) == SUC(n + n)"), t18))
}

///|
/// BIT0_THM
fn step_26() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([@nums.thm("NUMERAL"), thm_store.get("BIT0")]))
  thm_store.set("BIT0_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, NUMERAL(BIT0(n)) == NUMERAL(n) + NUMERAL(n)"),
      t19,
    ),
  )
}

///|
/// BIT1_THM
fn step_27() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([@nums.thm("NUMERAL"), thm_store.get("BIT1")]))
  thm_store.set("BIT1_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, NUMERAL(BIT1(n)) == SUC(NUMERAL(n) + NUMERAL(n))"),
      t20,
    ),
  )
}

///|
/// ONE
fn step_28() -> Unit raise {
  let t21 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("BIT1"),
      @simp.rewrite_rule(@list.List([@nums.thm("NUMERAL")]))(thm_store.get("ADD_CLAUSES")),
      @nums.thm("NUMERAL"),
    ]),
  )
  thm_store.set("ONE", @tactics.prove(@term_syntax.parse_term("1 == SUC(0)"), t21))
}

///|
/// TWO
fn step_29() -> Unit raise {
  let t22 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("BIT0"),
      thm_store.get("BIT1"),
      @simp.rewrite_rule(@list.List([@nums.thm("NUMERAL")]))(thm_store.get("ADD_CLAUSES")),
      @nums.thm("NUMERAL"),
    ]),
  )
  thm_store.set("TWO", @tactics.prove(@term_syntax.parse_term("2 == SUC(1)"), t22))
}

///|
/// ADD1
fn step_30() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([thm_store.get("BIT1_THM"), thm_store.get("ADD_CLAUSES")]))
  thm_store.set("ADD1", @tactics.prove(@term_syntax.parse_term("∀ m : Num, SUC(m) == m + 1"), t23))
}

///|
/// MULT
fn step_31() -> Unit raise {
  let t24 = @term_syntax.parse_term("(∀ n : Num, (op_star : (Num, Num) -> Num)(0, n) == 0) && (∀ m : Num, ∀ n : Num, op_star(SUC(m), n) == op_star(m, n) + n)")
  thm_store.set("MULT", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t24))
}

///|
/// MULT_0
fn step_32() -> Unit raise {
  let t25 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT"), thm_store.get("ADD_CLAUSES")])),
  )
  thm_store.set("MULT_0", @tactics.prove(@term_syntax.parse_term("∀ m : Num, m * 0 == 0"), t25))
}

///|
/// MULT_SUC
fn step_33() -> Unit raise {
  let t26 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT"), thm_store.get("ADD_CLAUSES"), thm_store.get("ADD_ASSOC")])),
  )
  thm_store.set("MULT_SUC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m * SUC(n) == m + m * n"), t26),
  )
}

///|
/// MULT_CLAUSES
fn step_34() -> Unit raise {
  let t27 = @simp.rewrite_tac(
    @list.List([thm_store.get("BIT1_THM"), thm_store.get("MULT"), thm_store.get("MULT_0"), thm_store.get("MULT_SUC"), thm_store.get("ADD_CLAUSES")]),
  )
  thm_store.set("MULT_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, 0 * n == 0) && (∀ m : Num, m * 0 == 0) && (∀ n : Num, 1 * n == n) && (∀ m : Num, m * 1 == m) && (∀ m : Num, ∀ n : Num, SUC(m) * n == m * n + n) && (∀ m : Num, ∀ n : Num, m * SUC(n) == m + m * n)"),
      t27,
    ),
  )
}

///|
/// MULT_SYM
fn step_35() -> Unit raise {
  let t28 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(
      @list.List([thm_store.get("MULT_CLAUSES"), @bool.eqt_intro(@bool.spec_all(thm_store.get("ADD_SYM")))]),
    ),
  )
  thm_store.set("MULT_SYM", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m * n == n * m"), t28))
}

///|
/// LEFT_ADD_DISTRIB
fn step_36() -> Unit raise {
  let t29 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("ADD"), thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_ASSOC")]),
  )
  let t30 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
    t29,
  )
  thm_store.set("LEFT_ADD_DISTRIB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m * (n + p) == m * n + m * p"),
      t30,
    ),
  )
}

///|
/// RIGHT_ADD_DISTRIB
fn step_37() -> Unit raise {
  let t31 = @tactics.match_accept_tac(thm_store.get("LEFT_ADD_DISTRIB"))
  let t32 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM")])),
    t31,
  )
  thm_store.set("RIGHT_ADD_DISTRIB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + n) * p == m * p + n * p"),
      t32,
    ),
  )
}

///|
/// MULT_ASSOC
fn step_38() -> Unit raise {
  let t33 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("RIGHT_ADD_DISTRIB")])),
  )
  thm_store.set("MULT_ASSOC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m * (n * p) == m * n * p"), t33),
  )
}

///|
/// MULT_AC
fn step_39() -> Unit raise {
  let t34 = @meson.meson_tac(@list.List([thm_store.get("MULT_ASSOC"), thm_store.get("MULT_SYM")]))
  thm_store.set("MULT_AC",
    @tactics.prove(
      @term_syntax.parse_term("(m : Num) * (n : Num) == n * m && m * n * (p : Num) == m * (n * p) && m * (n * p) == n * (m * p)"),
      t34,
    ),
  )
}

///|
/// MULT_EQ_0
fn step_40() -> Unit raise {
  let t35 = @simp.rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES"), @nums.thm("NOT_SUC")]),
  )
  let t36 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t35)
  thm_store.set("MULT_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m * n == 0) == (m == 0 || n == 0)"),
      t36,
    ),
  )
}

///|
/// EQ_MULT_LCANCEL
fn step_41() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(
    @list.List([@nums.thm("SUC_INJ"), @equal.gsym(thm_store.get("ADD_ASSOC")), thm_store.get("EQ_ADD_LCANCEL")]),
  )
  let t38 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("ADD_CLAUSES"),
      @equal.gsym(@nums.thm("NOT_SUC")),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t37 = @tactics.repeat_tac(@nums.induct_tac)
  let t40 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @nums.induct_tac,
          @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), @nums.thm("NOT_SUC")])),
        ),
        t37,
      ),
      t38,
    ),
    t39,
  )
  thm_store.set("EQ_MULT_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m * n == m * p) == (m == 0 || n == p)"),
      t40,
    ),
  )
}

///|
/// EQ_MULT_RCANCEL
fn step_42() -> Unit raise {
  let t41 = @tactics.match_accept_tac(thm_store.get("EQ_MULT_LCANCEL"))
  let t42 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM"), @theorems.thm("DISJ_SYM")])),
    t41,
  )
  thm_store.set("EQ_MULT_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m * p == n * p) == (m == n || p == 0)"),
      t42,
    ),
  )
}

///|
/// MULT_2
fn step_43() -> Unit raise {
  let t43 = @tactics.then_tac(
    @tactics.gen_tac,
    @simp.rewrite_tac(
      @list.List([thm_store.get("BIT0_THM"), thm_store.get("MULT_CLAUSES"), thm_store.get("RIGHT_ADD_DISTRIB")]),
    ),
  )
  thm_store.set("MULT_2", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 2 * n == n + n"), t43))
}

///|
/// MULT_EQ_1
fn step_44() -> Unit raise {
  let t46 = @tactics.conv_tac(@class.taut)
  let t45 = @simp.rewrite_tac(
    @list.List([@nums.thm("SUC_INJ"), thm_store.get("ADD_EQ_0"), thm_store.get("MULT_EQ_0")]),
  )
  let t44 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("ADD_CLAUSES"),
      thm_store.get("BIT0_THM"),
      thm_store.get("BIT1_THM"),
      @equal.gsym(@nums.thm("NOT_SUC")),
    ]),
  )
  let t47 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@nums.induct_tac, @nums.induct_tac),
        t44,
      ),
      t45,
    ),
    t46,
  )
  thm_store.set("MULT_EQ_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m * n == 1) == (m == 1 && n == 1)"),
      t47,
    ),
  )
}

///|
/// EXP
fn step_45() -> Unit raise {
  let t48 = @term_syntax.parse_term("(∀ m : Num, (EXP : (Num, Num) -> Num)(m, 0) == 1) && (∀ m : Num, ∀ n : Num, EXP(m, SUC(n)) == m * EXP(m, n))")
  thm_store.set("EXP", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t48))
}

///|
/// EXP_EQ_0
fn step_46() -> Unit raise {
  let t49 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("BIT1_THM"),
      @nums.thm("NOT_SUC"),
      @nums.thm("NOT_SUC"),
      thm_store.get("EXP"),
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("ADD_CLAUSES"),
      thm_store.get("ADD_EQ_0"),
    ]),
  )
  let t50 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t49)
  thm_store.set("EXP_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (EXP(m, n) == 0) == (m == 0 && !(n == 0))"),
      t50,
    ),
  )
}

///|
/// EXP_EQ_1
fn step_47() -> Unit raise {
  let t52 = @tactics.conv_tac(@class.taut)
  let t51 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EXP"), thm_store.get("MULT_EQ_1"), @nums.thm("NOT_SUC")]),
  )
  let t53 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t51,
    ),
    t52,
  )
  thm_store.set("EXP_EQ_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ n : Num, (EXP(x, n) == 1) == (x == 1 || n == 0)"),
      t53,
    ),
  )
}

///|
/// EXP_ZERO
fn step_48() -> Unit raise {
  let t54 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP_EQ_0"), thm_store.get("EXP_EQ_1")]))
  let t55 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac),
    t54,
  )
  thm_store.set("EXP_ZERO",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, EXP(0, n) == (if n == 0 { 1 } else { 0 })"),
      t55,
    ),
  )
}

///|
/// EXP_ADD
fn step_49() -> Unit raise {
  let t56 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EXP"), thm_store.get("ADD_CLAUSES"), thm_store.get("MULT_CLAUSES"), thm_store.get("MULT_AC")]),
  )
  let t57 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      @nums.induct_tac,
    ),
    t56,
  )
  thm_store.set("EXP_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, EXP(m, n + p) == EXP(m, n) * EXP(m, p)"),
      t57,
    ),
  )
}

///|
/// EXP_ONE
fn step_50() -> Unit raise {
  let t58 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP"), thm_store.get("MULT_CLAUSES")])),
  )
  thm_store.set("EXP_ONE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, EXP(1, n) == 1"), t58))
}

///|
/// EXP_1
fn step_51() -> Unit raise {
  let t59 = @simp.rewrite_tac(
    @list.List([thm_store.get("ONE"), thm_store.get("EXP"), thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]),
  )
  thm_store.set("EXP_1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, EXP(n, 1) == n"), t59))
}

///|
/// EXP_2
fn step_52() -> Unit raise {
  let t60 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("BIT0_THM"),
      thm_store.get("BIT1_THM"),
      thm_store.get("EXP"),
      thm_store.get("EXP_ADD"),
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("ADD_CLAUSES"),
    ]),
  )
  thm_store.set("EXP_2", @tactics.prove(@term_syntax.parse_term("∀ n : Num, EXP(n, 2) == n * n"), t60))
}

///|
/// MULT_EXP
fn step_53() -> Unit raise {
  let t61 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP"), thm_store.get("MULT_CLAUSES"), thm_store.get("MULT_AC")])),
  )
  thm_store.set("MULT_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, EXP(m * n, p) == EXP(m, p) * EXP(n, p)"),
      t61,
    ),
  )
}

///|
/// EXP_MULT
fn step_54() -> Unit raise {
  let t64 = @tactics.match_accept_tac(thm_store.get("MULT_SYM"))
  let t65 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("MULT_EXP")])), t64)
  let t63 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP"), thm_store.get("MULT_CLAUSES")]))
  let t66 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv)),
        @nums.induct_tac,
      ),
      t63,
    ),
    t65,
  ])
  let t62 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EXP_ADD"), thm_store.get("EXP"), thm_store.get("MULT_CLAUSES")]),
  )
  let t67 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t62,
    ),
    t66,
  )
  thm_store.set("EXP_MULT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, EXP(m, n * p) == EXP(EXP(m, n), p)"),
      t67,
    ),
  )
}

///|
/// EXP_EXP
fn step_55() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([thm_store.get("EXP_MULT")]))
  thm_store.set("EXP_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ m : Num, ∀ n : Num, EXP(EXP(x, m), n) == EXP(x, m * n)"),
      t68,
    ),
  )
}

///|
/// LE
fn step_56() -> Unit raise {
  let t69 = @term_syntax.parse_term("(∀ m : Num, (op_lt_eq : (Num, Num) -> Bool)(m, 0) == (m == 0)) && (∀ m : Num, ∀ n : Num, op_lt_eq(m, SUC(n)) == (m == SUC(n) || op_lt_eq(m, n)))")
  thm_store.set("LE", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t69))
}

///|
/// LT
fn step_57() -> Unit raise {
  let t70 = @term_syntax.parse_term("(∀ m : Num, (op_lt : (Num, Num) -> Bool)(m, 0) == false) && (∀ m : Num, ∀ n : Num, op_lt(m, SUC(n)) == (m == n || op_lt(m, n)))")
  thm_store.set("LT", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t70))
}

///|
/// GE
fn step_58() -> Unit raise {
  thm_store.set("GE", @pair.new_definition(@term_syntax.parse_term("(op_gt_eq : (Num, Num) -> Bool)((m : Num), (n : Num)) == (n <= m)")))
}

///|
/// GT
fn step_59() -> Unit raise {
  thm_store.set("GT", @pair.new_definition(@term_syntax.parse_term("(op_gt : (Num, Num) -> Bool)((m : Num), (n : Num)) == (n < m)")))
}

///|
/// MAX
fn step_60() -> Unit raise {
  thm_store.set("MAX",
    @pair.new_definition(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (MAX : (Num, Num) -> Num)(m, n) == (if m <= n { n } else { m })"),
    ),
  )
}

///|
/// MIN
fn step_61() -> Unit raise {
  thm_store.set("MIN",
    @pair.new_definition(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (MIN : (Num, Num) -> Num)(m, n) == (if m <= n { m } else { n })"),
    ),
  )
}

///|
/// LE_SUC_LT
fn step_62() -> Unit raise {
  let t71 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("LE"), thm_store.get("LT"), @nums.thm("NOT_SUC"), @nums.thm("SUC_INJ")]),
  )
  let t72 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
    t71,
  )
  thm_store.set("LE_SUC_LT",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (SUC(m) <= n) == (m < n)"), t72),
  )
}

///|
/// LT_SUC_LE
fn step_63() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([thm_store.get("LT")]))
  let t74 = @simp.asm_rewrite_tac(@list.List([]))
  let t73 = @simp.once_rewrite_tac(@list.List([thm_store.get("LT"), thm_store.get("LE")]))
  let t76 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
        t73,
      ),
      t74,
    ),
    t75,
  )
  thm_store.set("LT_SUC_LE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < SUC(n)) == (m <= n)"), t76),
  )
}

///|
/// LE_SUC
fn step_64() -> Unit raise {
  let t77 = @simp.rewrite_tac(@list.List([thm_store.get("LE_SUC_LT"), thm_store.get("LT_SUC_LE")]))
  thm_store.set("LE_SUC",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (SUC(m) <= SUC(n)) == (m <= n)"),
      t77,
    ),
  )
}

///|
/// LT_SUC
fn step_65() -> Unit raise {
  let t78 = @simp.rewrite_tac(@list.List([thm_store.get("LT_SUC_LE"), thm_store.get("LE_SUC_LT")]))
  thm_store.set("LT_SUC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (SUC(m) < SUC(n)) == (m < n)"), t78),
  )
}

///|
/// LE_0
fn step_66() -> Unit raise {
  let t79 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("LE")])),
  )
  thm_store.set("LE_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 0 <= n"), t79))
}

///|
/// LT_0
fn step_67() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([thm_store.get("LT_SUC_LE"), thm_store.get("LE_0")]))
  thm_store.set("LT_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 0 < SUC(n)"), t80))
}

///|
/// LE_REFL
fn step_68() -> Unit raise {
  let t81 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.rewrite_tac(@list.List([thm_store.get("LE")])),
  )
  thm_store.set("LE_REFL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, n <= n"), t81))
}

///|
/// LT_REFL
fn step_69() -> Unit raise {
  let t82 = @simp.rewrite_tac(@list.List([thm_store.get("LT")]))
  let t83 = @tactics.then_tac(
    @tactics.then_tac(
      @nums.induct_tac,
      @simp.asm_rewrite_tac(@list.List([thm_store.get("LT_SUC")])),
    ),
    t82,
  )
  thm_store.set("LT_REFL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n < n)"), t83))
}

///|
/// LT_IMP_NE
fn step_70() -> Unit raise {
  let t84 = @meson.meson_tac(@list.List([thm_store.get("LT_REFL")]))
  thm_store.set("LT_IMP_NE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → !(m == n)"), t84),
  )
}

///|
/// LE_ANTISYM
fn step_71() -> Unit raise {
  let t86 = @simp.rewrite_tac(
    @list.List([thm_store.get("LE"), @nums.thm("NOT_SUC"), @equal.gsym(@nums.thm("NOT_SUC"))]),
  )
  let t85 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), @nums.thm("SUC_INJ")]))
  let t87 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t85),
    t86,
  )
  thm_store.set("LE_ANTISYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m <= n && n <= m) == (m == n)"),
      t87,
    ),
  )
}

///|
/// LT_ANTISYM
fn step_72() -> Unit raise {
  let t89 = @simp.rewrite_tac(@list.List([thm_store.get("LT")]))
  let t88 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LT_SUC")]))
  let t90 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t88),
    t89,
  )
  thm_store.set("LT_ANTISYM",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m < n && n < m)"), t90),
  )
}

///|
/// LET_ANTISYM
fn step_73() -> Unit raise {
  let t92 = @simp.rewrite_tac(@list.List([thm_store.get("LE"), thm_store.get("LT"), @nums.thm("NOT_SUC")]))
  let t91 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), thm_store.get("LT_SUC")]))
  let t93 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t91),
    t92,
  )
  thm_store.set("LET_ANTISYM",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m <= n && n < m)"), t93),
  )
}

///|
/// LTE_ANTISYM
fn step_74() -> Unit raise {
  let t94 = @simp.rewrite_tac(@list.List([thm_store.get("LET_ANTISYM")]))
  let t95 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")])),
    t94,
  )
  thm_store.set("LTE_ANTISYM",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m < n && n <= m)"), t95),
  )
}

///|
/// LE_TRANS
fn step_75() -> Unit raise {
  let t97 = @simp.rewrite_tac(@list.List([thm_store.get("LE"), @nums.thm("NOT_SUC")]))
  let t96 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), thm_store.get("LE_0")]))
  let t98 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t96),
    t97,
  )
  thm_store.set("LE_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m <= n && n <= p → m <= p"),
      t98,
    ),
  )
}

///|
/// LT_TRANS
fn step_76() -> Unit raise {
  let t100 = @simp.rewrite_tac(@list.List([thm_store.get("LT"), @nums.thm("NOT_SUC")]))
  let t99 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LT_SUC"), thm_store.get("LT_0")]))
  let t101 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t99),
    t100,
  )
  thm_store.set("LT_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m < n && n < p → m < p"),
      t101,
    ),
  )
}

///|
/// LET_TRANS
fn step_77() -> Unit raise {
  let t103 = @simp.rewrite_tac(@list.List([thm_store.get("LT"), thm_store.get("LE"), @nums.thm("NOT_SUC")]))
  let t102 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), thm_store.get("LT_SUC"), thm_store.get("LT_0")]))
  let t104 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t102),
    t103,
  )
  thm_store.set("LET_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m <= n && n < p → m < p"),
      t104,
    ),
  )
}

///|
/// LTE_TRANS
fn step_78() -> Unit raise {
  let t106 = @simp.rewrite_tac(@list.List([thm_store.get("LT"), thm_store.get("LE"), @nums.thm("NOT_SUC")]))
  let t105 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), thm_store.get("LT_SUC"), thm_store.get("LT_0")]))
  let t107 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t105),
    t106,
  )
  thm_store.set("LTE_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m < n && n <= p → m < p"),
      t107,
    ),
  )
}

///|
/// LE_CASES
fn step_79() -> Unit raise {
  let t108 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_0"), thm_store.get("LE_SUC")]))
  let t109 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t108)
  thm_store.set("LE_CASES",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n || n <= m"), t109),
  )
}

///|
/// LT_CASES
fn step_80() -> Unit raise {
  let t128 = @simp.rewrite_tac(@list.List([thm_store.get("LT_0")]))
  let t111 = @simp.rewrite_tac(
    @list.List([thm_store.get("LT"), @nums.thm("NOT_SUC"), @equal.gsym(@nums.thm("NOT_SUC"))]),
  )
  let t110 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LT_SUC"), @nums.thm("SUC_INJ")]))
  let t129 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t110),
          t111,
        ),
        fn(
          x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          (fn(
            x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) raise {
            (fn(
              x124 : @kernel.Term,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) raise {
              (fn(
                x122 : @list.List[@kernel.Term],
              ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise) raise {
                (fn(
                  x121 : @kernel.Term,
                ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise) raise {
                  (fn(
                    x117 : @kernel.Term,
                  ) -> ((@kernel.Term) -> ((
                    (@list.List[(String, @kernel.Thm)], @kernel.Term),
                  ) -> (
                    (
                      @list.List[@kernel.Term],
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                    ),
                    @list.List[
                      (@list.List[(String, @kernel.Thm)], @kernel.Term),
                    ],
                    (
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                      @list.List[@kernel.Thm],
                    ) -> @kernel.Thm raise,
                  ) raise) raise) {
                    fn(
                      x118 : @kernel.Term,
                    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                      (
                        @list.List[@kernel.Term],
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                      ),
                      @list.List[
                        (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ],
                      (
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                        @list.List[@kernel.Thm],
                      ) -> @kernel.Thm raise,
                    ) raise) {
                      let s119 = ((x115 : @kernel.Term, x116 : @kernel.Term) => {
                        @lib.curry(
                          fn(
                            x112 : (@kernel.Term, @kernel.Term),
                          ) -> ((
                            (@list.List[(String, @kernel.Thm)], @kernel.Term),
                          ) -> (
                            (
                              @list.List[@kernel.Term],
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                            ),
                            @list.List[
                              (@list.List[(String, @kernel.Thm)], @kernel.Term),
                            ],
                            (
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                              @list.List[@kernel.Thm],
                            ) -> @kernel.Thm raise,
                          ) raise) {
                            let s113 = @tactics.spec_tac(x112.0, x112.1)
                            fn(
                              x114 : (
                                @list.List[(String, @kernel.Thm)],
                                @kernel.Term,
                              ),
                            ) -> (
                              (
                                @list.List[@kernel.Term],
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                              ),
                              @list.List[
                                (
                                  @list.List[(String, @kernel.Thm)],
                                  @kernel.Term,
                                ),
                              ],
                              (
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                                @list.List[@kernel.Thm],
                              ) -> @kernel.Thm raise,
                            ) raise {
                              s113(x114)
                            }
                          },
                          x115,
                          x116,
                        )
                      })(x117, x118)
                      fn(
                        x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ) -> (
                        (
                          @list.List[@kernel.Term],
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                        ),
                        @list.List[
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ],
                        (
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                          @list.List[@kernel.Thm],
                        ) -> @kernel.Thm raise,
                      ) raise {
                        s119(x120)
                      }
                    }
                  })(x121)(x121)
                })(@lib.hd(x122))
              })(
                (fn(x123 : @kernel.Term) -> @list.List[@kernel.Term] {
                  @kernel.frees(x123)
                })(x124),
              )
            })(
              (fn(
                x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> @kernel.Term {
                x125.1
              })(x126),
            )
          })(x127)(x127)
        },
      ),
      @nums.induct_tac,
    ),
    t128,
  )
  thm_store.set("LT_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n || n < m || m == n"),
      t129,
    ),
  )
}

///|
/// LET_CASES
fn step_81() -> Unit raise {
  let t130 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("LE_SUC_LT"), thm_store.get("LT_SUC_LE"), thm_store.get("LE_0")]),
  )
  let t131 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t130)
  thm_store.set("LET_CASES",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n || n < m"), t131),
  )
}

///|
/// LTE_CASES
fn step_82() -> Unit raise {
  let t132 = @tactics.match_accept_tac(thm_store.get("LET_CASES"))
  let t133 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([@theorems.thm("DISJ_SYM")])),
    t132,
  )
  thm_store.set("LTE_CASES",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n || n <= m"), t133),
  )
}

///|
/// LE_LT
fn step_83() -> Unit raise {
  let t135 = @simp.rewrite_tac(@list.List([thm_store.get("LE"), thm_store.get("LT")]))
  let t134 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("LE_SUC"), thm_store.get("LT_SUC"), @nums.thm("SUC_INJ"), thm_store.get("LE_0"), thm_store.get("LT_0")]),
  )
  let t136 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t134),
    t135,
  )
  thm_store.set("LE_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m <= n) == (m < n || m == n)"),
      t136,
    ),
  )
}

///|
/// LT_LE
fn step_84() -> Unit raise {
  let t150 = @simp.asm_rewrite_tac(@list.List([]))
  let t151 = @tactics.then_tac(
    @tactics.disch_then(
      @tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(
        x147 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s148 = @tactics.mp_tac(x147)
        fn(
          x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s148(x149)
        }
      }),
    ),
    t150,
  )
  let t146 = @simp.rewrite_tac(@list.List([thm_store.get("LT_REFL")]))
  let t145 = @tactics.pop_assum(fn(
    x142 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s143 = @tactics.mp_tac(x142)
    fn(
      x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s143(x144)
    }
  })
  let t141 = @tactics.disch_then(fn(
    x138 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s139 = @tactics.subst_all_tac(x138)
    fn(
      x140 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s139(x140)
    }
  })
  let t152 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.disch_tac,
            @simp.asm_rewrite_tac(@list.List([])),
          ),
          t141,
        ),
        t145,
      ),
      t146,
    ),
    t151,
  ])
  let t137 = @tactics.repeat_tac(@tactics.gen_tac)
  let t153 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("LE_LT")])), t137),
      @tactics.eq_tac,
    ),
    t152,
  )
  thm_store.set("LT_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < n) == (m <= n && !(m == n))"),
      t153,
    ),
  )
}

///|
/// NOT_LE
fn step_85() -> Unit raise {
  let t172 = @simp.rewrite_tac(@list.List([thm_store.get("LT_0")]))
  let t155 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("LE"),
      thm_store.get("LT"),
      @nums.thm("NOT_SUC"),
      @equal.gsym(@nums.thm("NOT_SUC")),
      thm_store.get("LE_0"),
    ]),
  )
  let t154 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), thm_store.get("LT_SUC")]))
  let t173 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t154),
          t155,
        ),
        fn(
          x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          (fn(
            x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) raise {
            (fn(
              x168 : @kernel.Term,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) raise {
              (fn(
                x166 : @list.List[@kernel.Term],
              ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise) raise {
                (fn(
                  x165 : @kernel.Term,
                ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise) raise {
                  (fn(
                    x161 : @kernel.Term,
                  ) -> ((@kernel.Term) -> ((
                    (@list.List[(String, @kernel.Thm)], @kernel.Term),
                  ) -> (
                    (
                      @list.List[@kernel.Term],
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                    ),
                    @list.List[
                      (@list.List[(String, @kernel.Thm)], @kernel.Term),
                    ],
                    (
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                      @list.List[@kernel.Thm],
                    ) -> @kernel.Thm raise,
                  ) raise) raise) {
                    fn(
                      x162 : @kernel.Term,
                    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                      (
                        @list.List[@kernel.Term],
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                      ),
                      @list.List[
                        (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ],
                      (
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                        @list.List[@kernel.Thm],
                      ) -> @kernel.Thm raise,
                    ) raise) {
                      let s163 = ((x159 : @kernel.Term, x160 : @kernel.Term) => {
                        @lib.curry(
                          fn(
                            x156 : (@kernel.Term, @kernel.Term),
                          ) -> ((
                            (@list.List[(String, @kernel.Thm)], @kernel.Term),
                          ) -> (
                            (
                              @list.List[@kernel.Term],
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                            ),
                            @list.List[
                              (@list.List[(String, @kernel.Thm)], @kernel.Term),
                            ],
                            (
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                              @list.List[@kernel.Thm],
                            ) -> @kernel.Thm raise,
                          ) raise) {
                            let s157 = @tactics.spec_tac(x156.0, x156.1)
                            fn(
                              x158 : (
                                @list.List[(String, @kernel.Thm)],
                                @kernel.Term,
                              ),
                            ) -> (
                              (
                                @list.List[@kernel.Term],
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                              ),
                              @list.List[
                                (
                                  @list.List[(String, @kernel.Thm)],
                                  @kernel.Term,
                                ),
                              ],
                              (
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                                @list.List[@kernel.Thm],
                              ) -> @kernel.Thm raise,
                            ) raise {
                              s157(x158)
                            }
                          },
                          x159,
                          x160,
                        )
                      })(x161, x162)
                      fn(
                        x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ) -> (
                        (
                          @list.List[@kernel.Term],
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                        ),
                        @list.List[
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ],
                        (
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                          @list.List[@kernel.Thm],
                        ) -> @kernel.Thm raise,
                      ) raise {
                        s163(x164)
                      }
                    }
                  })(x165)(x165)
                })(@lib.hd(x166))
              })(
                (fn(x167 : @kernel.Term) -> @list.List[@kernel.Term] {
                  @kernel.frees(x167)
                })(x168),
              )
            })(
              (fn(
                x169 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> @kernel.Term {
                x169.1
              })(x170),
            )
          })(x171)(x171)
        },
      ),
      @nums.induct_tac,
    ),
    t172,
  )
  thm_store.set("NOT_LE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m <= n) == (n < m)"), t173),
  )
}

///|
/// NOT_LT
fn step_86() -> Unit raise {
  let t192 = @simp.rewrite_tac(@list.List([thm_store.get("LT_0")]))
  let t175 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("LE"),
      thm_store.get("LT"),
      @nums.thm("NOT_SUC"),
      @equal.gsym(@nums.thm("NOT_SUC")),
      thm_store.get("LE_0"),
    ]),
  )
  let t174 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC"), thm_store.get("LT_SUC")]))
  let t193 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t174),
          t175,
        ),
        fn(
          x191 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          (fn(
            x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) raise {
            (fn(
              x188 : @kernel.Term,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) raise {
              (fn(
                x186 : @list.List[@kernel.Term],
              ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise) raise {
                (fn(
                  x185 : @kernel.Term,
                ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise) raise {
                  (fn(
                    x181 : @kernel.Term,
                  ) -> ((@kernel.Term) -> ((
                    (@list.List[(String, @kernel.Thm)], @kernel.Term),
                  ) -> (
                    (
                      @list.List[@kernel.Term],
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                    ),
                    @list.List[
                      (@list.List[(String, @kernel.Thm)], @kernel.Term),
                    ],
                    (
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                      @list.List[@kernel.Thm],
                    ) -> @kernel.Thm raise,
                  ) raise) raise) {
                    fn(
                      x182 : @kernel.Term,
                    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                      (
                        @list.List[@kernel.Term],
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                      ),
                      @list.List[
                        (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ],
                      (
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                        @list.List[@kernel.Thm],
                      ) -> @kernel.Thm raise,
                    ) raise) {
                      let s183 = ((x179 : @kernel.Term, x180 : @kernel.Term) => {
                        @lib.curry(
                          fn(
                            x176 : (@kernel.Term, @kernel.Term),
                          ) -> ((
                            (@list.List[(String, @kernel.Thm)], @kernel.Term),
                          ) -> (
                            (
                              @list.List[@kernel.Term],
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                            ),
                            @list.List[
                              (@list.List[(String, @kernel.Thm)], @kernel.Term),
                            ],
                            (
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                              @list.List[@kernel.Thm],
                            ) -> @kernel.Thm raise,
                          ) raise) {
                            let s177 = @tactics.spec_tac(x176.0, x176.1)
                            fn(
                              x178 : (
                                @list.List[(String, @kernel.Thm)],
                                @kernel.Term,
                              ),
                            ) -> (
                              (
                                @list.List[@kernel.Term],
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                              ),
                              @list.List[
                                (
                                  @list.List[(String, @kernel.Thm)],
                                  @kernel.Term,
                                ),
                              ],
                              (
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                                @list.List[@kernel.Thm],
                              ) -> @kernel.Thm raise,
                            ) raise {
                              s177(x178)
                            }
                          },
                          x179,
                          x180,
                        )
                      })(x181, x182)
                      fn(
                        x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ) -> (
                        (
                          @list.List[@kernel.Term],
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                        ),
                        @list.List[
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ],
                        (
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                          @list.List[@kernel.Thm],
                        ) -> @kernel.Thm raise,
                      ) raise {
                        s183(x184)
                      }
                    }
                  })(x185)(x185)
                })(@lib.hd(x186))
              })(
                (fn(x187 : @kernel.Term) -> @list.List[@kernel.Term] {
                  @kernel.frees(x187)
                })(x188),
              )
            })(
              (fn(
                x189 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> @kernel.Term {
                x189.1
              })(x190),
            )
          })(x191)(x191)
        },
      ),
      @nums.induct_tac,
    ),
    t192,
  )
  thm_store.set("NOT_LT",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m < n) == (n <= m)"), t193),
  )
}

///|
/// LT_IMP_LE
fn step_87() -> Unit raise {
  let t195 = @simp.asm_rewrite_tac(@list.List([]))
  let t194 = @tactics.repeat_tac(@tactics.strip_tac)
  let t196 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("LT_LE")])), t194),
    t195,
  )
  thm_store.set("LT_IMP_LE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → m <= n"), t196),
  )
}

///|
/// EQ_IMP_LE
fn step_88() -> Unit raise {
  let t197 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_REFL")]))
  let t198 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t197)
  thm_store.set("EQ_IMP_LE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m == n → m <= n"), t198),
  )
}

///|
/// LT_NZ
fn step_89() -> Unit raise {
  let t199 = @tactics.conv_tac(@class.taut)
  let t200 = @tactics.then_tac(
    @tactics.then_tac(
      @nums.induct_tac,
      @simp.asm_rewrite_tac(
        @list.List([@nums.thm("NOT_SUC"), thm_store.get("LT"), @theorems.thm("EQ_SYM_EQ")]),
      ),
    ),
    t199,
  )
  thm_store.set("LT_NZ",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, (0 < n) == !(n == 0)"), t200),
  )
}

///|
/// LE_1
fn step_90() -> Unit raise {
  let t201 = @simp.rewrite_tac(
    @list.List([thm_store.get("LT_NZ"), @equal.gsym(thm_store.get("NOT_LT")), thm_store.get("ONE"), thm_store.get("LT")]),
  )
  thm_store.set("LE_1",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, !(n == 0) → 0 < n) && (∀ n : Num, !(n == 0) → 1 <= n) && (∀ n : Num, 0 < n → !(n == 0)) && (∀ n : Num, 0 < n → 1 <= n) && (∀ n : Num, 1 <= n → 0 < n) && (∀ n : Num, 1 <= n → !(n == 0))"),
      t201,
    ),
  )
}

///|
/// LE_EXISTS
fn step_91() -> Unit raise {
  let t225 = @simp.rewrite_tac(
    @list.List([thm_store.get("EQ_ADD_LCANCEL"), @equal.gsym(@theorems.thm("EXISTS_REFL"))]),
  )
  let t224 = @simp.rewrite_tac(@list.List([]))
  let t223 = @tactics.disch_then(fn(
    x220 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s221 = @tactics.subst1_tac(x220)
    fn(
      x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s221(x222)
    }
  })
  let t219 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), @nums.thm("SUC_INJ")]))
  let t226 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.once_rewrite_tac(
                @list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]),
              ),
              @nums.induct_tac,
            ),
            t219,
          ),
          t223,
        ),
        t224,
      ),
      @tactics.disj2_tac,
    ),
    t225,
  )
  let t216 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t215 = @tactics.exists_tac(@term_syntax.parse_term("SUC((d : Num))"))
  let t217 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(
        @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
          x212 : @kernel.Thm,
        ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise) {
          let s213 = @tactics.subst1_tac(x212)
          fn(
            x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
          ) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise {
            s213(x214)
          }
        }),
      ),
      t215,
    ),
    t216,
  )
  let t211 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t218 = @list.List([
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t211),
    t217,
  ])
  let t227 = @tactics.thenl(
    @tactics.eq_tac,
    @list.List([
      @tactics.thenl(
        @tactics.disch_then(
          @tactics.disj_cases_then2(
            fn(
              x205 : @kernel.Thm,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) {
              let s206 = @tactics.subst1_tac(x205)
              fn(
                x207 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise {
                s206(x207)
              }
            },
            fn(
              x208 : @kernel.Thm,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) {
              let s209 = @tactics.mp_tac(x208)
              fn(
                x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise {
                s209(x210)
              }
            },
          ),
        ),
        t218,
      ),
      t226,
    ]),
  )
  let t204 = @simp.rewrite_tac(
    @list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]),
  )
  let t203 = @bool.spec_all(thm_store.get("ADD_EQ_0"))
  let t228 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@equal.conv_rule(@equal.land_conv(@equal.sym_conv), t203)]),
      ),
      t204,
    ),
    t227,
  ])
  let t202 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE")]))
  let t229 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t202,
    ),
    t228,
  )
  thm_store.set("LE_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m <= n) == (∃ d : Num, n == m + d)"),
      t229,
    ),
  )
}

///|
/// LT_EXISTS
fn step_92() -> Unit raise {
  let t252 = @simp.rewrite_tac(
    @list.List([
      @nums.thm("SUC_INJ"),
      thm_store.get("EQ_ADD_LCANCEL"),
      @equal.gsym(@theorems.thm("EXISTS_REFL")),
    ]),
  )
  let t251 = @simp.rewrite_tac(@list.List([]))
  let t250 = @tactics.disch_then(fn(
    x247 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s248 = @tactics.subst1_tac(x247)
    fn(
      x249 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s248(x249)
    }
  })
  let t246 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), @nums.thm("SUC_INJ")]))
  let t253 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.once_rewrite_tac(
                @list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]),
              ),
              @nums.induct_tac,
            ),
            t246,
          ),
          t250,
        ),
        t251,
      ),
      @tactics.disj2_tac,
    ),
    t252,
  )
  let t243 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t242 = @tactics.exists_tac(@term_syntax.parse_term("SUC((d : Num))"))
  let t244 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(
        @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
          x239 : @kernel.Thm,
        ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise) {
          let s240 = @tactics.subst1_tac(x239)
          fn(
            x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
          ) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise {
            s240(x241)
          }
        }),
      ),
      t242,
    ),
    t243,
  )
  let t238 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t245 = @list.List([
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t238),
    t244,
  ])
  let t254 = @list.List([
    @tactics.thenl(
      @tactics.disch_then(
        @tactics.disj_cases_then2(
          fn(
            x232 : @kernel.Thm,
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) {
            let s233 = @tactics.subst1_tac(x232)
            fn(
              x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
            ) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise {
              s233(x234)
            }
          },
          fn(
            x235 : @kernel.Thm,
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) {
            let s236 = @tactics.mp_tac(x235)
            fn(
              x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
            ) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise {
              s236(x237)
            }
          },
        ),
      ),
      t245,
    ),
    t253,
  ])
  let t231 = @simp.asm_rewrite_tac(@list.List([@nums.thm("SUC_INJ")]))
  let t230 = @simp.rewrite_tac(
    @list.List([thm_store.get("LT"), thm_store.get("ADD_CLAUSES"), @equal.gsym(@nums.thm("NOT_SUC"))]),
  )
  let t255 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
          t230,
        ),
        t231,
      ),
      @tactics.eq_tac,
    ),
    t254,
  )
  thm_store.set("LT_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < n) == (∃ d : Num, n == m + SUC(d))"),
      t255,
    ),
  )
}

///|
/// LE_ADD
fn step_93() -> Unit raise {
  let t256 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE"), thm_store.get("ADD_CLAUSES"), thm_store.get("LE_REFL")]))
  let t257 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
    t256,
  )
  thm_store.set("LE_ADD", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= m + n"), t257))
}

///|
/// LE_ADDR
fn step_94() -> Unit raise {
  let t258 = @tactics.match_accept_tac(thm_store.get("LE_ADD"))
  let t259 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t258,
  )
  thm_store.set("LE_ADDR", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, n <= m + n"), t259))
}

///|
/// LT_ADD
fn step_95() -> Unit raise {
  let t260 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("LT_SUC")])),
  )
  thm_store.set("LT_ADD",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < m + n) == (0 < n)"), t260),
  )
}

///|
/// LT_ADDR
fn step_96() -> Unit raise {
  let t261 = @tactics.match_accept_tac(thm_store.get("LT_ADD"))
  let t262 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t261,
  )
  thm_store.set("LT_ADDR",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (n < m + n) == (0 < m)"), t262),
  )
}

///|
/// LE_ADD_LCANCEL
fn step_97() -> Unit raise {
  let t263 = @simp.rewrite_tac(
    @list.List([thm_store.get("LE_EXISTS"), @equal.gsym(thm_store.get("ADD_ASSOC")), thm_store.get("EQ_ADD_LCANCEL")]),
  )
  thm_store.set("LE_ADD_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + n <= m + p) == (n <= p)"),
      t263,
    ),
  )
}

///|
/// LE_ADD_RCANCEL
fn step_98() -> Unit raise {
  let t264 = @tactics.match_accept_tac(thm_store.get("LE_ADD_LCANCEL"))
  let t265 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t264,
  )
  thm_store.set("LE_ADD_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + p <= n + p) == (m <= n)"),
      t265,
    ),
  )
}

///|
/// LT_ADD_LCANCEL
fn step_99() -> Unit raise {
  let t266 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("LT_EXISTS"),
      @equal.gsym(thm_store.get("ADD_ASSOC")),
      thm_store.get("EQ_ADD_LCANCEL"),
      @nums.thm("SUC_INJ"),
    ]),
  )
  thm_store.set("LT_ADD_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + n < m + p) == (n < p)"),
      t266,
    ),
  )
}

///|
/// LT_ADD_RCANCEL
fn step_100() -> Unit raise {
  let t267 = @tactics.match_accept_tac(thm_store.get("LT_ADD_LCANCEL"))
  let t268 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t267,
  )
  thm_store.set("LT_ADD_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + p < n + p) == (m < n)"),
      t268,
    ),
  )
}

///|
/// LE_ADD2
fn step_101() -> Unit raise {
  let t276 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_AC")]))
  let t275 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) + (b : Num)"))
  let t272 = @term_syntax.parse_term("(b : Num)")
  let t270 = @term_syntax.parse_term("(a : Num)")
  let t274 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x271 : @kernel.Thm) => @tactics.x_choose_tac(t270, x271),
      (x273 : @kernel.Thm) => @tactics.x_choose_tac(t272, x273),
    ),
  )
  let t269 = @simp.rewrite_tac(@list.List([thm_store.get("LE_EXISTS")]))
  let t277 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t269),
        t274,
      ),
      t275,
    ),
    t276,
  )
  thm_store.set("LE_ADD2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m <= p && n <= q → m + n <= p + q"),
      t277,
    ),
  )
}

///|
/// LET_ADD2
fn step_102() -> Unit raise {
  let t285 = @simp.asm_rewrite_tac(
    @list.List([@nums.thm("SUC_INJ"), thm_store.get("ADD_CLAUSES"), thm_store.get("ADD_AC")]),
  )
  let t284 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) + (b : Num)"))
  let t281 = @term_syntax.parse_term("(b : Num)")
  let t279 = @term_syntax.parse_term("(a : Num)")
  let t283 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x280 : @kernel.Thm) => @tactics.x_choose_tac(t279, x280),
      (x282 : @kernel.Thm) => @tactics.x_choose_tac(t281, x282),
    ),
  )
  let t278 = @simp.rewrite_tac(@list.List([thm_store.get("LE_EXISTS"), thm_store.get("LT_EXISTS")]))
  let t286 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t278),
        t283,
      ),
      t284,
    ),
    t285,
  )
  thm_store.set("LET_ADD2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m <= p && n < q → m + n < p + q"),
      t286,
    ),
  )
}

///|
/// LTE_ADD2
fn step_103() -> Unit raise {
  let t287 = @tactics.match_accept_tac(thm_store.get("LET_ADD2"))
  let t288 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM"), @theorems.thm("CONJ_SYM")])),
    t287,
  )
  thm_store.set("LTE_ADD2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m < p && n <= q → m + n < p + q"),
      t288,
    ),
  )
}

///|
/// LT_ADD2
fn step_104() -> Unit raise {
  let t292 = @simp.asm_rewrite_tac(@list.List([]))
  let t291 = @tactics.match_mp_tac(thm_store.get("LT_IMP_LE"))
  let t290 = @simp.asm_rewrite_tac(@list.List([]))
  let t289 = @tactics.match_mp_tac(thm_store.get("LTE_ADD2"))
  let t293 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t289),
        t290,
      ),
      t291,
    ),
    t292,
  )
  thm_store.set("LT_ADD2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m < p && n < q → m + n < p + q"),
      t293,
    ),
  )
}

///|
/// LT_MULT
fn step_105() -> Unit raise {
  let t294 = @simp.rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES"), thm_store.get("LT_0")]),
  )
  let t295 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t294)
  thm_store.set("LT_MULT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (0 < m * n) == (0 < m && 0 < n)"),
      t295,
    ),
  )
}

///|
/// LE_MULT2
fn step_106() -> Unit raise {
  let t304 = @simp.rewrite_tac(
    @list.List([thm_store.get("LEFT_ADD_DISTRIB"), thm_store.get("RIGHT_ADD_DISTRIB"), thm_store.get("ADD_ASSOC")]),
  )
  let t303 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LEFT_ADD_DISTRIB")]))
  let t302 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) * (p : Num) + ((m : Num) * (b : Num) + a * b)"))
  let t299 = @term_syntax.parse_term("(b : Num)")
  let t297 = @term_syntax.parse_term("(a : Num)")
  let t301 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x298 : @kernel.Thm) => @tactics.x_choose_tac(t297, x298),
      (x300 : @kernel.Thm) => @tactics.x_choose_tac(t299, x300),
    ),
  )
  let t296 = @simp.rewrite_tac(@list.List([thm_store.get("LE_EXISTS")]))
  let t305 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t296),
          t301,
        ),
        t302,
      ),
      t303,
    ),
    t304,
  )
  thm_store.set("LE_MULT2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m <= n && p <= q → m * p <= n * q"),
      t305,
    ),
  )
}

///|
/// LT_LMULT
fn step_107() -> Unit raise {
  let t308 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EQ_MULT_LCANCEL")]))
  let t307 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_REFL")]))
  let t309 = @list.List([
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LE_MULT2")), t307),
    t308,
  ])
  let t306 = @simp.rewrite_tac(@list.List([thm_store.get("LT_LE")]))
  let t310 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t306),
        @tactics.strip_tac,
      ),
      @tactics.conj_tac,
    ),
    t309,
  )
  thm_store.set("LT_LMULT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, !(m == 0) && n < p → m * n < m * p"),
      t310,
    ),
  )
}

///|
/// LE_MULT_LCANCEL
fn step_108() -> Unit raise {
  let t314 = @simp.asm_rewrite_tac(
    @list.List([
      @equal.gsym(@lib.el(4, @bool.conjuncts_rule(thm_store.get("MULT_CLAUSES")))),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t313 = @simp.rewrite_tac(
    @list.List([thm_store.get("LE"), thm_store.get("LE_ADD_LCANCEL"), @equal.gsym(thm_store.get("ADD_ASSOC"))]),
  )
  let t312 = @simp.rewrite_tac(@list.List([thm_store.get("LE_SUC")]))
  let t311 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("ADD_CLAUSES"),
      thm_store.get("LE_REFL"),
      thm_store.get("LE_0"),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t315 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t311),
        t312,
      ),
      t313,
    ),
    t314,
  )
  thm_store.set("LE_MULT_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m * n <= m * p) == (m == 0 || n <= p)"),
      t315,
    ),
  )
}

///|
/// LE_MULT_RCANCEL
fn step_109() -> Unit raise {
  let t316 = @tactics.match_accept_tac(thm_store.get("LE_MULT_LCANCEL"))
  let t317 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM"), @theorems.thm("DISJ_SYM")])),
    t316,
  )
  thm_store.set("LE_MULT_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m * p <= n * p) == (m <= n || p == 0)"),
      t317,
    ),
  )
}

///|
/// LT_MULT_LCANCEL
fn step_110() -> Unit raise {
  let t321 = @simp.asm_rewrite_tac(
    @list.List([
      @equal.gsym(@lib.el(4, @bool.conjuncts_rule(thm_store.get("MULT_CLAUSES")))),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t320 = @simp.rewrite_tac(
    @list.List([thm_store.get("LT"), thm_store.get("LT_ADD_LCANCEL"), @equal.gsym(thm_store.get("ADD_ASSOC"))]),
  )
  let t319 = @simp.rewrite_tac(@list.List([thm_store.get("LT_SUC")]))
  let t318 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("ADD_CLAUSES"),
      thm_store.get("LT_REFL"),
      thm_store.get("LT_0"),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t322 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t318),
        t319,
      ),
      t320,
    ),
    t321,
  )
  thm_store.set("LT_MULT_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m * n < m * p) == (!(m == 0) && n < p)"),
      t322,
    ),
  )
}

///|
/// LT_MULT_RCANCEL
fn step_111() -> Unit raise {
  let t323 = @tactics.match_accept_tac(thm_store.get("LT_MULT_LCANCEL"))
  let t324 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM"), @theorems.thm("CONJ_SYM")])),
    t323,
  )
  thm_store.set("LT_MULT_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m * p < n * p) == (m < n && !(p == 0))"),
      t324,
    ),
  )
}

///|
/// LT_MULT2
fn step_112() -> Unit raise {
  let t330 = @simp.simp_tac(@list.List([thm_store.get("LT")]))
  let t329 = @tactics.conv_tac(@class.contrapos_conv)
  let t328 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) < (n : Num)"))
  let t327 = @simp.asm_simp_tac(
    @list.List([thm_store.get("LE_MULT_RCANCEL"), thm_store.get("LT_IMP_LE"), thm_store.get("LT_MULT_LCANCEL")]),
  )
  let t326 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) * (p : Num)"))
  let t325 = @tactics.match_mp_tac(thm_store.get("LET_TRANS"))
  let t331 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t325),
            t326,
          ),
          t327,
        ),
        t328,
      ),
      t329,
    ),
    t330,
  )
  thm_store.set("LT_MULT2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m < n && p < q → m * p < n * q"),
      t331,
    ),
  )
}

///|
/// LE_SQUARE_REFL
fn step_113() -> Unit raise {
  let t332 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LE_0"), thm_store.get("LE_ADDR")])),
  )
  thm_store.set("LE_SQUARE_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, n <= n * n"), t332),
  )
}

///|
/// LT_POW2_REFL
fn step_114() -> Unit raise {
  let t337 = @meson.meson_tac(@list.List([thm_store.get("EXP_EQ_0"), thm_store.get("LE_1"), @nums.thm("NOT_SUC")]))
  let t336 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_SUC_LT"), thm_store.get("TWO")]))
  let t335 = @tactics.match_mp_tac(thm_store.get("LTE_ADD2"))
  let t334 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LT")]))
  let t333 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_2"), thm_store.get("ADD1")]))
  let t338 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @nums.induct_tac,
              @simp.rewrite_tac(@list.List([thm_store.get("EXP")])),
            ),
            t333,
          ),
          t334,
        ),
        t335,
      ),
      t336,
    ),
    t337,
  )
  thm_store.set("LT_POW2_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, n < EXP(2, n)"), t338),
  )
}

///|
/// WLOG_LE
fn step_115() -> Unit raise {
  let t339 = @meson.meson_tac(@list.List([thm_store.get("LE_CASES")]))
  thm_store.set("WLOG_LE",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, (P : (Num, Num) -> Bool)(m, n) == P(n, m)) && (∀ m : Num, ∀ n : Num, m <= n → P(m, n)) → (∀ m : Num, ∀ n : Num, P(m, n))"),
      t339,
    ),
  )
}

///|
/// WLOG_LT
fn step_116() -> Unit raise {
  let t340 = @meson.meson_tac(@list.List([thm_store.get("LT_CASES")]))
  thm_store.set("WLOG_LT",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, (P : (Num, Num) -> Bool)(m, m)) && (∀ m : Num, ∀ n : Num, P(m, n) == P(n, m)) && (∀ m : Num, ∀ n : Num, m < n → P(m, n)) → (∀ m : Num, ∀ y : Num, P(m, y))"),
      t340,
    ),
  )
}

///|
/// WLOG_LE_3
fn step_117() -> Unit raise {
  let t341 = @meson.meson_tac(@list.List([thm_store.get("LE_CASES")]))
  thm_store.set("WLOG_LE_3",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num, Num, Num) -> Bool, (∀ x : Num, ∀ y : Num, ∀ z : Num, P(x, y, z) → P(y, x, z) && P(x, z, y)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x <= y && y <= z → P(x, y, z)) → (∀ x : Num, ∀ y : Num, ∀ z : Num, P(x, y, z))"),
      t341,
    ),
  )
}

///|
/// num_WF
fn step_118() -> Unit raise {
  let t343 = @meson.meson_tac(@list.List([thm_store.get("LT")]))
  let t342 = @simp.rewrite_tac(@list.List([thm_store.get("LT"), @theorems.thm("BETA_THM")]))
  let t344 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @tactics.mp_tac(
          @bool.spec(
            @term_syntax.parse_term("(n : Num) => ∀ m : Num, m < n → (P : (Num) -> Bool)(m)"),
            @nums.thm("num_INDUCTION"),
          ),
        ),
      ),
      t342,
    ),
    t343,
  )
  thm_store.set("num_WF",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ n : Num, (∀ m : Num, m < n → P(m)) → P(n)) → (∀ n : Num, P(n))"),
      t344,
    ),
  )
}

///|
/// num_WOP
fn step_119() -> Unit raise {
  let t349 = @meson.asm_meson_tac(@list.List([]))
  let t348 = @tactics.match_mp_tac(thm_store.get("num_WF"))
  let t347 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t346 = @tactics.conv_tac(@class.contrapos_conv)
  let t345 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t350 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
              t345,
            ),
            t346,
          ),
          t347,
        ),
        @tactics.disch_tac,
      ),
      t348,
    ),
    t349,
  )
  thm_store.set("num_WOP",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, (∃ n : Num, P(n)) == (∃ n : Num, P(n) && (∀ m : Num, m < n → !P(m)))"),
      t350,
    ),
  )
}

///|
/// num_MAX
fn step_120() -> Unit raise {
  let t404 = @simp.asm_rewrite_tac(@list.List([]))
  let t403 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t405 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t403),
    t404,
  )
  let t400 = @simp.asm_rewrite_tac(@list.List([]))
  let t399 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == SUC((m : Num))"))
  let t398 = @simp.rewrite_tac(@list.List([thm_store.get("LE")]))
  let t394 = @term_syntax.parse_term("(p : Num)")
  let t397 = @tactics.first_assum(fn(
    x396 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x391 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s392 = @tactics.mp_tac(x391)
      fn(
        x393 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s392(x393)
      }
    })(((x395 : @kernel.Thm) => @bool.spec(t394, x395))(x396))
  })
  let t390 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t389 = @simp.rewrite_tac(@list.List([]))
  let t388 = @tactics.conv_tac(@class.contrapos_conv)
  let t387 = @simp.rewrite_tac(@list.List([thm_store.get("LT")]))
  let t384 = @term_syntax.parse_term("(m : Num)")
  let t401 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.disch_then(
                      @tactics.conjuncts_then2(
                        fn(
                          x378 : @kernel.Thm,
                        ) -> ((
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ) -> (
                          (
                            @list.List[@kernel.Term],
                            (
                              @list.List[(Int64, @kernel.Term)],
                              @list.List[(@kernel.Term, @kernel.Term)],
                              @list.List[(@kernel.HolType, @kernel.HolType)],
                            ),
                          ),
                          @list.List[
                            (@list.List[(String, @kernel.Thm)], @kernel.Term),
                          ],
                          (
                            (
                              @list.List[(Int64, @kernel.Term)],
                              @list.List[(@kernel.Term, @kernel.Term)],
                              @list.List[(@kernel.HolType, @kernel.HolType)],
                            ),
                            @list.List[@kernel.Thm],
                          ) -> @kernel.Thm raise,
                        ) raise) {
                          let s379 = @tactics.assume_tac(x378)
                          fn(
                            x380 : (
                              @list.List[(String, @kernel.Thm)],
                              @kernel.Term,
                            ),
                          ) -> (
                            (
                              @list.List[@kernel.Term],
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                            ),
                            @list.List[
                              (@list.List[(String, @kernel.Thm)], @kernel.Term),
                            ],
                            (
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                              @list.List[@kernel.Thm],
                            ) -> @kernel.Thm raise,
                          ) raise {
                            s379(x380)
                          }
                        },
                        fn(
                          x386 : @kernel.Thm,
                        ) -> ((
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ) -> (
                          (
                            @list.List[@kernel.Term],
                            (
                              @list.List[(Int64, @kernel.Term)],
                              @list.List[(@kernel.Term, @kernel.Term)],
                              @list.List[(@kernel.HolType, @kernel.HolType)],
                            ),
                          ),
                          @list.List[
                            (@list.List[(String, @kernel.Thm)], @kernel.Term),
                          ],
                          (
                            (
                              @list.List[(Int64, @kernel.Term)],
                              @list.List[(@kernel.Term, @kernel.Term)],
                              @list.List[(@kernel.HolType, @kernel.HolType)],
                            ),
                            @list.List[@kernel.Thm],
                          ) -> @kernel.Thm raise,
                        ) raise) raise {
                          (fn(
                            x381 : @kernel.Thm,
                          ) -> ((
                            (@list.List[(String, @kernel.Thm)], @kernel.Term),
                          ) -> (
                            (
                              @list.List[@kernel.Term],
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                            ),
                            @list.List[
                              (@list.List[(String, @kernel.Thm)], @kernel.Term),
                            ],
                            (
                              (
                                @list.List[(Int64, @kernel.Term)],
                                @list.List[(@kernel.Term, @kernel.Term)],
                                @list.List[(@kernel.HolType, @kernel.HolType)],
                              ),
                              @list.List[@kernel.Thm],
                            ) -> @kernel.Thm raise,
                          ) raise) {
                            let s382 = @tactics.mp_tac(x381)
                            fn(
                              x383 : (
                                @list.List[(String, @kernel.Thm)],
                                @kernel.Term,
                              ),
                            ) -> (
                              (
                                @list.List[@kernel.Term],
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                              ),
                              @list.List[
                                (
                                  @list.List[(String, @kernel.Thm)],
                                  @kernel.Term,
                                ),
                              ],
                              (
                                (
                                  @list.List[(Int64, @kernel.Term)],
                                  @list.List[(@kernel.Term, @kernel.Term)],
                                  @list.List[(@kernel.HolType, @kernel.HolType)],
                                ),
                                @list.List[@kernel.Thm],
                              ) -> @kernel.Thm raise,
                            ) raise {
                              s382(x383)
                            }
                          })(
                            ((x385 : @kernel.Thm) => @bool.spec(t384, x385))(
                              x386,
                            ),
                          )
                        },
                      ),
                    ),
                    t387,
                  ),
                  t388,
                ),
                @tactics.disch_tac,
              ),
              t389,
            ),
            t390,
          ),
          t397,
        ),
        t398,
      ),
      t399,
    ),
    t400,
  )
  let t377 = @tactics.pop_assum(fn(
    x374 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s375 = @tactics.accept_tac(x374)
    fn(
      x376 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s375(x376)
    }
  })
  let t373 = @tactics.disch_then(
    @tactics.imp_res_then(fn(
      x370 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s371 = @tactics.subst_all_tac(x370)
      fn(
        x372 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s371(x372)
      }
    }),
  )
  let t402 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("LE"), thm_store.get("LT")])), t373),
      t377,
    ),
    t401,
  ])
  let t368 = @term_syntax.parse_term("(m : Num)")
  let t369 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t368)
  let t367 = @simp.rewrite_tac(
    @list.List([
      @class.taut(
        @term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool) && a) == (a && b → c)"),
      ),
    ]),
  )
  let t366 = @tactics.disch_then(fn(
    x363 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x363
    let t365 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num)")), t365)
  })
  let t359 = @simp.once_rewrite_rule(@list.List([thm_store.get("num_WOP")]))
  let t360 = @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(
    x356 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s357 = @tactics.mp_tac(x356)
    fn(
      x358 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s357(x358)
    }
  })
  let t362 = @tactics.disch_then(fn(
    x361 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t360(t359(x361))
  })
  let t351 = @term_syntax.parse_term("(a : Num)")
  let t406 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.disch_then(
                  @tactics.conjuncts_then2(
                    (x352 : @kernel.Thm) => @tactics.x_choose_tac(t351, x352),
                    fn(
                      x353 : @kernel.Thm,
                    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                      (
                        @list.List[@kernel.Term],
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                      ),
                      @list.List[
                        (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ],
                      (
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                        @list.List[@kernel.Thm],
                      ) -> @kernel.Thm raise,
                    ) raise) {
                      let s354 = @tactics.mp_tac(x353)
                      fn(
                        x355 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ) -> (
                        (
                          @list.List[@kernel.Term],
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                        ),
                        @list.List[
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ],
                        (
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                          @list.List[@kernel.Thm],
                        ) -> @kernel.Thm raise,
                      ) raise {
                        s354(x355)
                      }
                    },
                  ),
                ),
                t362,
              ),
              t366,
            ),
            t367,
          ),
          t369,
        ),
        @nums.induct_tac,
      ),
      t402,
    ),
    t405,
  ])
  let t407 = @tactics.thenl(
    @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
    t406,
  )
  thm_store.set("num_MAX",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ((∃ x : Num, P(x)) && (∃ M : Num, ∀ x : Num, P(x) → x <= M)) == (∃ m : Num, P(m) && (∀ x : Num, P(x) → x <= m))"),
      t407,
    ),
  )
}

///|
/// LE_INDUCT
fn step_121() -> Unit raise {
  let t409 = @simp.asm_simp_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t408 = @tactics.repeat_tac(@tactics.disch_tac)
  let t410 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.gen_tac,
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @meson.meson(
                  @list.List([thm_store.get("LE_EXISTS")]),
                  @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, m <= n → (R : (Num, Num) -> Bool)(m, n)) == (∀ m : Num, ∀ d : Num, R(m, m + d))"),
                ),
              ]),
            ),
          ),
          t408,
        ),
        @tactics.gen_tac,
      ),
      @nums.induct_tac,
    ),
    t409,
  )
  thm_store.set("LE_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num, Num) -> Bool, (∀ m : Num, P(m, m)) && (∀ m : Num, ∀ n : Num, m <= n && P(m, n) → P(m, SUC(n))) → (∀ m : Num, ∀ n : Num, m <= n → P(m, n))"),
      t410,
    ),
  )
}

///|
/// num_INDUCTION_DOWN
fn step_122() -> Unit raise {
  let t426 = @meson.asm_meson_tac(@list.List([thm_store.get("LTE_CASES"), thm_store.get("LT"), thm_store.get("LT_IMP_LE")]))
  let t425 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_EXISTS_THM"),
      @class.taut(@term_syntax.parse_term("!(!(p : Bool) && (q : Bool)) == (q → p)")),
      thm_store.get("NOT_LE"),
    ]),
  )
  let t424 = @simp.once_rewrite_tac(
    @list.List([@class.taut(@term_syntax.parse_term("(!(p : Bool) → (q : Bool)) == (!q → p)"))]),
  )
  let t423 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("(q : Bool) && !(r : Bool) → ((p : Bool) && q) == r → !p")),
  )
  let t417 = @drule.part_match(
    fn(x416 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@equal.lhand(x416))
    },
    thm_store.get("num_MAX"),
  )
  let t412 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([]),
        @term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x)) == !(∃ x : _, !P(x))"),
      ),
    ]),
  )
  let t411 = @tactics.repeat_tac(@tactics.gen_tac)
  let t427 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ADD1"))])),
                  t411,
                ),
                @tactics.strip_tac,
              ),
              t412,
            ),
            fn(
              x422 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
            ) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise {
              (fn(
                x421 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise) raise {
                (fn(
                  x419 : @kernel.Term,
                ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise) raise {
                  (fn(
                    x418 : @kernel.Term,
                  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                    (
                      @list.List[@kernel.Term],
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                    ),
                    @list.List[
                      (@list.List[(String, @kernel.Thm)], @kernel.Term),
                    ],
                    (
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                      @list.List[@kernel.Thm],
                    ) -> @kernel.Thm raise,
                  ) raise) raise {
                    (fn(
                      x413 : @kernel.Thm,
                    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                      (
                        @list.List[@kernel.Term],
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                      ),
                      @list.List[
                        (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ],
                      (
                        (
                          @list.List[(Int64, @kernel.Term)],
                          @list.List[(@kernel.Term, @kernel.Term)],
                          @list.List[(@kernel.HolType, @kernel.HolType)],
                        ),
                        @list.List[@kernel.Thm],
                      ) -> @kernel.Thm raise,
                    ) raise) {
                      let s414 = @tactics.mp_tac(x413)
                      fn(
                        x415 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                      ) -> (
                        (
                          @list.List[@kernel.Term],
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                        ),
                        @list.List[
                          (@list.List[(String, @kernel.Thm)], @kernel.Term),
                        ],
                        (
                          (
                            @list.List[(Int64, @kernel.Term)],
                            @list.List[(@kernel.Term, @kernel.Term)],
                            @list.List[(@kernel.HolType, @kernel.HolType)],
                          ),
                          @list.List[@kernel.Thm],
                        ) -> @kernel.Thm raise,
                      ) raise {
                        s414(x415)
                      }
                    })(t417(x418))
                  })(@kernel.rand(x419))
                })(
                  (fn(
                    x420 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                  ) -> @kernel.Term {
                    x420.1
                  })(x421),
                )
              })(x422)(x422)
            },
          ),
          t423,
        ),
        t424,
      ),
      t425,
    ),
    t426,
  )
  thm_store.set("num_INDUCTION_DOWN",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ m : Num, (∀ n : Num, m <= n → P(n)) && (∀ n : Num, n < m && P(n + 1) → P(n)) → (∀ n : Num, P(n))"),
      t427,
    ),
  )
}

///|
/// EVEN
fn step_123() -> Unit raise {
  let t428 = @term_syntax.parse_term("(EVEN : (Num) -> Bool)(0) == true && (∀ n : Num, EVEN(SUC(n)) == !EVEN(n))")
  thm_store.set("EVEN", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t428))
}

///|
/// ODD
fn step_124() -> Unit raise {
  let t429 = @term_syntax.parse_term("(ODD : (Num) -> Bool)(0) == false && (∀ n : Num, ODD(SUC(n)) == !ODD(n))")
  thm_store.set("ODD", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t429))
}

///|
/// NOT_EVEN
fn step_125() -> Unit raise {
  let t430 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("EVEN"), thm_store.get("ODD")])),
  )
  thm_store.set("NOT_EVEN",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, !EVEN(n) == ODD(n)"), t430),
  )
}

///|
/// NOT_ODD
fn step_126() -> Unit raise {
  let t431 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("EVEN"), thm_store.get("ODD")])),
  )
  thm_store.set("NOT_ODD",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, !ODD(n) == EVEN(n)"), t431),
  )
}

///|
/// EVEN_OR_ODD
fn step_127() -> Unit raise {
  let t433 = @simp.asm_rewrite_tac(@list.List([]))
  let t432 = @simp.once_rewrite_tac(@list.List([@theorems.thm("DISJ_SYM")]))
  let t434 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @nums.induct_tac,
        @simp.rewrite_tac(@list.List([thm_store.get("EVEN"), thm_store.get("ODD"), thm_store.get("NOT_EVEN"), thm_store.get("NOT_ODD")])),
      ),
      t432,
    ),
    t433,
  )
  thm_store.set("EVEN_OR_ODD",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) || ODD(n)"), t434),
  )
}

///|
/// EVEN_AND_ODD
fn step_128() -> Unit raise {
  let t435 = @itab.itaut(@term_syntax.parse_term("!((p : Bool) && !p)"))
  let t436 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_EVEN")), t435]))
  thm_store.set("EVEN_AND_ODD",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, !(EVEN(n) && ODD(n))"), t436),
  )
}

///|
/// EVEN_ADD
fn step_129() -> Unit raise {
  let t449 = @simp.asm_rewrite_tac(@list.List([]))
  let t448 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_EVEN"))]))
  let t446 = @bool.spec(@term_syntax.parse_term("(p : Num)"), thm_store.get("EVEN_OR_ODD"))
  let t447 = @tactics.disj_cases_then(fn(
    x443 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s444 = @tactics.mp_tac(x443)
    fn(
      x445 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s444(x445)
    }
  })(t446)
  let t441 = @bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("EVEN_OR_ODD"))
  let t442 = @tactics.disj_cases_then(fn(
    x438 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s439 = @tactics.mp_tac(x438)
    fn(
      x440 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s439(x440)
    }
  })(t441)
  let t437 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t450 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @nums.induct_tac,
                @simp.asm_rewrite_tac(@list.List([thm_store.get("EVEN"), thm_store.get("ADD_CLAUSES")])),
              ),
              t437,
            ),
            t442,
          ),
          t447,
        ),
        t448,
      ),
      @tactics.disch_tac,
    ),
    t449,
  )
  thm_store.set("EVEN_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(m + n) == (EVEN(m) == EVEN(n))"),
      t450,
    ),
  )
}

///|
/// EVEN_MULT
fn step_130() -> Unit raise {
  let t463 = @simp.asm_rewrite_tac(@list.List([]))
  let t462 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_EVEN"))]))
  let t460 = @bool.spec(@term_syntax.parse_term("(p : Num)"), thm_store.get("EVEN_OR_ODD"))
  let t461 = @tactics.disj_cases_then(fn(
    x457 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s458 = @tactics.mp_tac(x457)
    fn(
      x459 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s458(x459)
    }
  })(t460)
  let t455 = @bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("EVEN_OR_ODD"))
  let t456 = @tactics.disj_cases_then(fn(
    x452 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s453 = @tactics.mp_tac(x452)
    fn(
      x454 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s453(x454)
    }
  })(t455)
  let t451 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t464 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @nums.induct_tac,
                @simp.asm_rewrite_tac(
                  @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("EVEN_ADD"), thm_store.get("EVEN")]),
                ),
              ),
              t451,
            ),
            t456,
          ),
          t461,
        ),
        t462,
      ),
      @tactics.disch_tac,
    ),
    t463,
  )
  thm_store.set("EVEN_MULT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(m * n) == (EVEN(m) || EVEN(n))"),
      t464,
    ),
  )
}

///|
/// EVEN_EXP
fn step_131() -> Unit raise {
  let t466 = @tactics.conv_tac(@itab.itaut)
  let t465 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EVEN"), thm_store.get("EXP"), thm_store.get("ONE"), thm_store.get("EVEN_MULT"), @nums.thm("NOT_SUC")]),
  )
  let t467 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t465,
    ),
    t466,
  )
  thm_store.set("EVEN_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(EXP(m, n)) == (EVEN(m) && !(n == 0))"),
      t467,
    ),
  )
}

///|
/// ODD_ADD
fn step_132() -> Unit raise {
  let t469 = @tactics.conv_tac(@itab.itaut)
  let t468 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_EVEN")), thm_store.get("EVEN_ADD")]),
  )
  let t470 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t468),
    t469,
  )
  thm_store.set("ODD_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ODD(m + n) == !(ODD(m) == ODD(n))"),
      t470,
    ),
  )
}

///|
/// ODD_MULT
fn step_133() -> Unit raise {
  let t472 = @tactics.conv_tac(@itab.itaut)
  let t471 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_EVEN")), thm_store.get("EVEN_MULT")]),
  )
  let t473 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t471),
    t472,
  )
  thm_store.set("ODD_MULT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ODD(m * n) == (ODD(m) && ODD(n))"),
      t473,
    ),
  )
}

///|
/// ODD_EXP
fn step_134() -> Unit raise {
  let t475 = @tactics.conv_tac(@itab.itaut)
  let t474 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("ODD"), thm_store.get("EXP"), thm_store.get("ONE"), thm_store.get("ODD_MULT"), @nums.thm("NOT_SUC")]),
  )
  let t476 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t474,
    ),
    t475,
  )
  thm_store.set("ODD_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ODD(EXP(m, n)) == (ODD(m) || n == 0)"),
      t476,
    ),
  )
}

///|
/// EVEN_DOUBLE
fn step_135() -> Unit raise {
  let t478 = @simp.rewrite_tac(@list.List([thm_store.get("EVEN"), thm_store.get("EVEN_ADD")]))
  let t477 = @simp.pure_rewrite_tac(@list.List([thm_store.get("BIT0_THM"), thm_store.get("BIT1_THM")]))
  let t479 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(@list.List([thm_store.get("EVEN_MULT")])),
        ),
        @tactics.disj1_tac,
      ),
      t477,
    ),
    t478,
  )
  thm_store.set("EVEN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(2 * n)"), t479))
}

///|
/// ODD_DOUBLE
fn step_136() -> Unit raise {
  let t480 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_ODD"), thm_store.get("EVEN_DOUBLE")]))
  let t481 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ODD")])), t480)
  thm_store.set("ODD_DOUBLE",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(SUC(2 * n))"), t481),
  )
}

///|
/// EVEN_EXISTS_LEMMA
fn step_137() -> Unit raise {
  let t489 = @simp.asm_rewrite_tac(@list.List([]))
  let t490 = @tactics.then_tac(
    @tactics.exists_tac(@term_syntax.parse_term("(m : Num)")),
    t489,
  )
  let t488 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t487 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_2")]))
  let t486 = @simp.asm_rewrite_tac(@list.List([]))
  let t491 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.exists_tac(@term_syntax.parse_term("SUC((m : Num))")),
          t486,
        ),
        t487,
      ),
      t488,
    ),
    t490,
  ])
  let t483 = @term_syntax.parse_term("(m : Num)")
  let t485 = @tactics.disch_then(
    @tactics.ante_res_then((x484 : @kernel.Thm) => {
      @tactics.x_choose_tac(t483, x484)
    }),
  )
  let t492 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.pop_assum(@tactics.strip_assume_tac),
        @tactics.conj_tac,
      ),
      t485,
    ),
    t491,
  )
  let t482 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES")]))
  let t493 = @list.List([
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t482),
    t492,
  ])
  let t494 = @tactics.thenl(
    @tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("EVEN")]))),
    t493,
  )
  thm_store.set("EVEN_EXISTS_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, (EVEN(n) → (∃ m : Num, n == 2 * m)) && (!EVEN(n) → (∃ m : Num, n == SUC(2 * m)))"),
      t494,
    ),
  )
}

///|
/// EVEN_EXISTS
fn step_138() -> Unit raise {
  let t499 = @simp.rewrite_tac(@list.List([thm_store.get("EVEN_DOUBLE")]))
  let t500 = @tactics.then_tac(
    @tactics.pop_assum(
      @tactics.choose_then(fn(
        x496 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s497 = @tactics.subst1_tac(x496)
        fn(
          x498 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s497(x498)
        }
      }),
    ),
    t499,
  )
  let t495 = @simp.asm_rewrite_tac(@list.List([]))
  let t501 = @list.List([
    @tactics.then_tac(
      @tactics.match_mp_tac(
        @bool.conjunct1(@bool.spec_all(thm_store.get("EVEN_EXISTS_LEMMA"))),
      ),
      t495,
    ),
    t500,
  ])
  let t502 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
      @tactics.disch_tac,
    ),
    t501,
  )
  thm_store.set("EVEN_EXISTS",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) == (∃ m : Num, n == 2 * m)"), t502),
  )
}

///|
/// ODD_EXISTS
fn step_139() -> Unit raise {
  let t507 = @simp.rewrite_tac(@list.List([thm_store.get("ODD_DOUBLE")]))
  let t508 = @tactics.then_tac(
    @tactics.pop_assum(
      @tactics.choose_then(fn(
        x504 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s505 = @tactics.subst1_tac(x504)
        fn(
          x506 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s505(x506)
        }
      }),
    ),
    t507,
  )
  let t503 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NOT_EVEN")]))
  let t509 = @list.List([
    @tactics.then_tac(
      @tactics.match_mp_tac(
        @bool.conjunct2(@bool.spec_all(thm_store.get("EVEN_EXISTS_LEMMA"))),
      ),
      t503,
    ),
    t508,
  ])
  let t510 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
      @tactics.disch_tac,
    ),
    t509,
  )
  thm_store.set("ODD_EXISTS",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(n) == (∃ m : Num, n == SUC(2 * m))"), t510),
  )
}

///|
/// EVEN_ODD_DECOMPOSITION
fn step_140() -> Unit raise {
  let t550 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP"), thm_store.get("MULT_ASSOC")]))
  let t549 = @tactics.exists_tac(@term_syntax.parse_term("SUC((k : Num))"))
  let t548 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t547 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t546 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t545 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t544 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("TWO"))]))
  let t543 = @simp.rewrite_tac(@list.List([thm_store.get("TWO"), @nums.thm("NOT_SUC")]))
  let t541 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LT_MULT_RCANCEL"), thm_store.get("TWO"), thm_store.get("LT")]))
  let t542 = @list.List([
    @tactics.then_tac(
      @simp.gen_rewrite_tac(
        fn(
          x538 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s539 = @equal.land_conv(x538)
          fn(x540 : @kernel.Term) -> @kernel.Thm raise { s539(x540) }
        },
        @list.List([
          @equal.gsym(@lib.el(2, @bool.conjuncts_rule(thm_store.get("MULT_CLAUSES")))),
        ]),
      ),
      t541,
    ),
    @tactics.all_tac,
  ])
  let t536 = @meson.meson_tac(@list.List([thm_store.get("ODD")]))
  let t535 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXP_EQ_0"), thm_store.get("MULT_EQ_0"), thm_store.get("TWO"), @nums.thm("NOT_SUC")]),
  )
  let t534 = @tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv))
  let t537 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LT")])),
          t534,
        ),
        t535,
      ),
      t536,
    ),
    @tactics.all_tac,
  ])
  let t533 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_EQ_0")]))
  let t532 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t528 = @term_syntax.parse_term("(m : Num)")
  let t531 = @tactics.first_x_assum(fn(
    x530 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x525 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s526 = @tactics.mp_tac(x525)
      fn(
        x527 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s526(x527)
      }
    })(((x529 : @kernel.Thm) => @bool.spec(t528, x529))(x530))
  })
  let t524 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(
      x521 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s522 = @tactics.subst_all_tac(x521)
      fn(
        x523 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s522(x523)
      }
    }),
  )
  let t518 = @simp.gen_rewrite_rule(
    fn(
      x517 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x517
    },
    @list.List([thm_store.get("EVEN_EXISTS")]),
  )
  let t520 = @tactics.first_x_assum(fn(
    x519 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x514 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s515 = @tactics.mp_tac(x514)
      fn(
        x516 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s515(x516)
      }
    })(t518(x519))
  })
  let t513 = @list.List([
    @tactics.all_tac,
    @meson.asm_meson_tac(@list.List([thm_store.get("ODD"), thm_store.get("EXP"), thm_store.get("MULT_CLAUSES")])),
  ])
  let t512 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("EVEN_OR_ODD")),
  )
  let t511 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t551 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.thenl(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.thenl(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.match_mp_tac(thm_store.get("num_WF")),
                                          t511,
                                        ),
                                        @tactics.disch_tac,
                                      ),
                                      t512,
                                    ),
                                    t513,
                                  ),
                                  t520,
                                ),
                                t524,
                              ),
                              t531,
                            ),
                            t532,
                          ),
                          t533,
                        ),
                        t537,
                      ),
                      @tactics.ants_tac,
                    ),
                    t542,
                  ),
                  t543,
                ),
                t544,
              ),
              t545,
            ),
            t546,
          ),
          t547,
        ),
        t548,
      ),
      t549,
    ),
    t550,
  )
  thm_store.set("EVEN_ODD_DECOMPOSITION",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, (∃ k : Num, ∃ m : Num, ODD(m) && n == EXP(2, k) * m) == !(n == 0)"),
      t551,
    ),
  )
}

///|
/// SUB
fn step_141() -> Unit raise {
  let t552 = @term_syntax.parse_term("(∀ m : Num, (op_minus : (Num, Num) -> Num)(m, 0) == m) && (∀ m : Num, ∀ n : Num, op_minus(m, SUC(n)) == PRE(op_minus(m, n)))")
  thm_store.set("SUB", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t552))
}

///|
/// SUB_0
fn step_142() -> Unit raise {
  let t553 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUB"), thm_store.get("PRE")]))
  let t554 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SUB")])), @nums.induct_tac),
    t553,
  )
  thm_store.set("SUB_0",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, 0 - m == 0 && m - 0 == m"), t554),
  )
}

///|
/// SUB_PRESUC
fn step_143() -> Unit raise {
  let t555 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUB"), thm_store.get("PRE")]))
  let t556 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
    t555,
  )
  thm_store.set("SUB_PRESUC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, PRE(SUC(m) - n) == m - n"), t556),
  )
}

///|
/// SUB_SUC
fn step_144() -> Unit raise {
  let t557 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUB"), thm_store.get("PRE"), thm_store.get("SUB_PRESUC")]))
  let t558 = @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t557)
  thm_store.set("SUB_SUC",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, SUC(m) - SUC(n) == m - n"), t558),
  )
}

///|
/// SUB_REFL
fn step_145() -> Unit raise {
  let t559 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("SUB_SUC"), thm_store.get("SUB_0")])),
  )
  thm_store.set("SUB_REFL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, n - n == 0"), t559))
}

///|
/// ADD_SUB
fn step_146() -> Unit raise {
  let t560 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("SUB_SUC"), thm_store.get("SUB_0")]),
  )
  let t561 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
    t560,
  )
  thm_store.set("ADD_SUB",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m + n - n == m"), t561),
  )
}

///|
/// ADD_SUB2
fn step_147() -> Unit raise {
  let t562 = @tactics.match_accept_tac(thm_store.get("ADD_SUB"))
  let t563 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t562,
  )
  thm_store.set("ADD_SUB2",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m + n - m == n"), t563),
  )
}

///|
/// SUB_EQ_0
fn step_148() -> Unit raise {
  let t565 = @simp.rewrite_tac(@list.List([thm_store.get("LE"), thm_store.get("LE_0")]))
  let t564 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUB_SUC"), thm_store.get("LE_SUC"), thm_store.get("SUB_0")]))
  let t566 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t564),
    t565,
  )
  thm_store.set("SUB_EQ_0",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m - n == 0) == (m <= n)"), t566),
  )
}

///|
/// ADD_SUBR2
fn step_149() -> Unit raise {
  let t567 = @simp.rewrite_tac(@list.List([thm_store.get("SUB_EQ_0"), thm_store.get("LE_ADD")]))
  thm_store.set("ADD_SUBR2",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m - (m + n) == 0"), t567),
  )
}

///|
/// ADD_SUBR
fn step_150() -> Unit raise {
  let t568 = @tactics.match_accept_tac(thm_store.get("ADD_SUBR2"))
  let t569 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t568,
  )
  thm_store.set("ADD_SUBR",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, n - (m + n) == 0"), t569),
  )
}

///|
/// SUB_ADD
fn step_151() -> Unit raise {
  let t572 = @tactics.match_accept_tac(thm_store.get("ADD_SYM"))
  let t571 = @simp.asm_rewrite_tac(
    @list.List([@simp.once_rewrite_rule(@list.List([thm_store.get("ADD_SYM")]))(thm_store.get("ADD_SUB"))]),
  )
  let t570 = @tactics.repeat_tac(@tactics.strip_tac)
  let t573 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("LE_EXISTS")])), t570),
      t571,
    ),
    t572,
  )
  thm_store.set("SUB_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, n <= m → m - n + n == m"),
      t573,
    ),
  )
}

///|
/// SUB_ADD_LCANCEL
fn step_152() -> Unit raise {
  let t574 = @tactics.then_tac(
    @nums.induct_tac,
    @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("SUB_0"), thm_store.get("SUB_SUC")])),
  )
  thm_store.set("SUB_ADD_LCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m + n - (m + p) == n - p"),
      t574,
    ),
  )
}

///|
/// SUB_ADD_RCANCEL
fn step_153() -> Unit raise {
  let t575 = @tactics.match_accept_tac(thm_store.get("SUB_ADD_LCANCEL"))
  let t576 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")])),
    t575,
  )
  thm_store.set("SUB_ADD_RCANCEL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m + p - (n + p) == m - n"),
      t576,
    ),
  )
}

///|
/// LEFT_SUB_DISTRIB
fn step_154() -> Unit raise {
  let t590 = @simp.rewrite_tac(
    @list.List([@simp.once_rewrite_rule(@list.List([thm_store.get("ADD_SYM")]))(thm_store.get("ADD_SUB"))]),
  )
  let t589 = @simp.rewrite_tac(@list.List([thm_store.get("LEFT_ADD_DISTRIB")]))
  let t586 = @simp.rewrite_rule(@list.List([thm_store.get("LE_EXISTS")]))
  let t587 = @tactics.choose_then(fn(
    x583 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s584 = @tactics.subst1_tac(x583)
    fn(
      x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s584(x585)
    }
  })
  let t591 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.pop_assum(fn(
        x588 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) raise {
        t587(t586(x588))
      }),
      t589,
    ),
    t590,
  )
  let t582 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("SUB_EQ_0"), thm_store.get("LE_MULT_LCANCEL")]),
  )
  let t592 = @list.List([
    @tactics.then_tac(
      @tactics.first_assum(fn(
        x580 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) raise {
        let th = x580
        @simp.rewrite_tac(
          @list.List([
            @simp.rewrite_rule(@list.List([@equal.gsym(thm_store.get("SUB_EQ_0"))]))(th),
          ]),
        )
      }),
      t582,
    ),
    t591,
  ])
  let t578 = @term_syntax.parse_term("(p : Num)")
  let t579 = @tactics.disj_cases_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t578]), thm_store.get("LE_CASES")),
  )
  let t577 = @tactics.conv_tac(@equal.sym_conv)
  let t593 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t577),
      t579,
    ),
    t592,
  )
  thm_store.set("LEFT_SUB_DISTRIB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m * (n - p) == m * n - m * p"),
      t593,
    ),
  )
}

///|
/// RIGHT_SUB_DISTRIB
fn step_155() -> Unit raise {
  let t594 = @tactics.match_accept_tac(thm_store.get("LEFT_SUB_DISTRIB"))
  let t595 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM")])),
    t594,
  )
  thm_store.set("RIGHT_SUB_DISTRIB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m - n) * p == m * p - n * p"),
      t595,
    ),
  )
}

///|
/// SUC_SUB1
fn step_156() -> Unit raise {
  let t596 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("SUB_SUC"), thm_store.get("SUB_0")]))
  thm_store.set("SUC_SUB1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, SUC(n) - 1 == n"), t596))
}

///|
/// EVEN_SUB
fn step_157() -> Unit raise {
  let t611 = @meson.asm_meson_tac(@list.List([thm_store.get("EVEN_ADD")]))
  let t608 = @drule.match_mp(thm_store.get("SUB_ADD"))
  let t605 = @term_syntax.parse_term("EVEN")
  let t610 = @tactics.first_assum(fn(
    x609 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x607 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      (fn(
        x602 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s603 = @tactics.mp_tac(x602)
        fn(
          x604 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s603(x604)
        }
      })(((x606 : @kernel.Thm) => @equal.ap_term(t605, x606))(x607))
    })(t608(x609))
  })
  let t601 = @simp.asm_simp_tac(@list.List([]))
  let t599 = @term_syntax.parse_term("(n : Num)")
  let t600 = @tactics.disj_cases_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t599]), thm_store.get("LE_CASES")),
  )
  let t598 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("SUB_EQ_0"), thm_store.get("EVEN")])),
    @tactics.all_tac,
  ])
  let t597 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t612 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t597),
            t598,
          ),
          t600,
        ),
        t601,
      ),
      t610,
    ),
    t611,
  )
  thm_store.set("EVEN_SUB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(m - n) == (m <= n || EVEN(m) == EVEN(n))"),
      t612,
    ),
  )
}

///|
/// ODD_SUB
fn step_158() -> Unit raise {
  let t613 = @tactics.conv_tac(@class.taut)
  let t614 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @equal.gsym(thm_store.get("NOT_EVEN")),
        thm_store.get("EVEN_SUB"),
        @class.thm("DE_MORGAN_THM"),
        thm_store.get("NOT_LE"),
      ]),
    ),
    t613,
  )
  thm_store.set("ODD_SUB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ODD(m - n) == (n < m && !(ODD(m) == ODD(n)))"),
      t614,
    ),
  )
}

///|
/// FACT
fn step_159() -> Unit raise {
  let t615 = @term_syntax.parse_term("(FACT : (Num) -> Num)(0) == 1 && (∀ n : Num, FACT(SUC(n)) == SUC(n) * FACT(n))")
  thm_store.set("FACT", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t615))
}

///|
/// FACT_LT
fn step_160() -> Unit raise {
  let t616 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LT_0")]))
  let t617 = @tactics.then_tac(
    @tactics.then_tac(
      @nums.induct_tac,
      @simp.asm_rewrite_tac(@list.List([thm_store.get("FACT"), thm_store.get("LT_MULT")])),
    ),
    t616,
  )
  thm_store.set("FACT_LT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 0 < FACT(n)"), t617))
}

///|
/// FACT_LE
fn step_161() -> Unit raise {
  let t618 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LE_SUC_LT"), thm_store.get("FACT_LT")]))
  thm_store.set("FACT_LE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= FACT(n)"), t618))
}

///|
/// FACT_NZ
fn step_162() -> Unit raise {
  let t619 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("LT_NZ")), thm_store.get("FACT_LT")]))
  thm_store.set("FACT_NZ", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !(FACT(n) == 0)"), t619))
}

///|
/// FACT_MONO
fn step_163() -> Unit raise {
  let t639 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LE_SUC"), thm_store.get("LE_0")]))
  let t638 = @simp.rewrite_tac(@list.List([thm_store.get("LE_MULT_RCANCEL")]))
  let t637 = @simp.gen_rewrite_tac(
    fn(
      x634 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s635 = @equal.land_conv(x634)
      fn(x636 : @kernel.Term) -> @kernel.Thm raise { s635(x636) }
    },
    @list.List([@equal.gsym(@lib.el(2, @bool.conjuncts_rule(thm_store.get("MULT_CLAUSES"))))]),
  )
  let t633 = @simp.asm_rewrite_tac(@list.List([]))
  let t632 = @tactics.exists_tac(@term_syntax.parse_term("FACT((m : Num) + (d : Num))"))
  let t631 = @tactics.match_mp_tac(thm_store.get("LE_TRANS"))
  let t630 = @simp.rewrite_tac(@list.List([thm_store.get("FACT")]))
  let t629 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("LE_REFL")]))
  let t627 = @term_syntax.parse_term("(d : Num)")
  let t628 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t627)
  let t623 = @simp.rewrite_rule(@list.List([thm_store.get("LE_EXISTS")]))
  let t624 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
    x620 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s621 = @tactics.subst1_tac(x620)
    fn(
      x622 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s621(x622)
    }
  })
  let t626 = @tactics.disch_then(fn(
    x625 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t624(t623(x625))
  })
  let t640 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.repeat_tac(@tactics.gen_tac),
                        t626,
                      ),
                      t628,
                    ),
                    @nums.induct_tac,
                  ),
                  t629,
                ),
                t630,
              ),
              t631,
            ),
            t632,
          ),
          t633,
        ),
        t637,
      ),
      t638,
    ),
    t639,
  )
  thm_store.set("FACT_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → FACT(m) <= FACT(n)"),
      t640,
    ),
  )
}

///|
/// EXP_LT_0
fn step_164() -> Unit raise {
  let t641 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE"), thm_store.get("EXP_EQ_0"), @class.thm("DE_MORGAN_THM")]),
  )
  thm_store.set("EXP_LT_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ x : Num, (0 < EXP(x, n)) == (!(x == 0) || n == 0)"),
      t641,
    ),
  )
}

///|
/// LT_EXP
fn step_165() -> Unit raise {
  let t694 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LT")]))
  let t693 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_LE")]))
  let t692 = @tactics.conv_tac(@class.contrapos_conv)
  let t691 = @tactics.undisch_tac(@term_syntax.parse_term("!((x : Num) == 0)"))
  let t695 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([thm_store.get("LE_MULT_LCANCEL")])),
            @tactics.disj2_tac,
          ),
          t691,
        ),
        t692,
      ),
      t693,
    ),
    t694,
  )
  let t696 = @list.List([
    @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LE_REFL")])),
    t695,
  ])
  let t690 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) * 1"))
  let t689 = @tactics.match_mp_tac(thm_store.get("LE_TRANS"))
  let t688 = @simp.rewrite_tac(
    @list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("EXP"), thm_store.get("MULT_ASSOC"), thm_store.get("LE_MULT_RCANCEL")]),
  )
  let t687 = @simp.asm_rewrite_tac(@list.List([]))
  let t686 = @tactics.exists_tac(@term_syntax.parse_term("EXP((x : Num), (m : Num) + SUC((d : Num)))"))
  let t697 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LTE_TRANS")), t686),
                t687,
              ),
              t688,
            ),
            @tactics.disj1_tac,
          ),
          t689,
        ),
        t690,
      ),
      @tactics.conj_tac,
    ),
    t696,
  )
  let t684 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_MULT_RCANCEL")]))
  let t685 = @list.List([
    @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_2"), thm_store.get("LT_ADD"), thm_store.get("EXP_LT_0")])),
    t684,
  ])
  let t683 = @tactics.exists_tac(@term_syntax.parse_term("2 * EXP((x : Num), (m : Num))"))
  let t698 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LTE_TRANS")), t683),
        @tactics.conj_tac,
      ),
      t685,
    ),
    t697,
  ])
  let t682 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("EXP")]))
  let t680 = @term_syntax.parse_term("(d : Num)")
  let t681 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t680)
  let t677 = @simp.rewrite_rule(@list.List([thm_store.get("LT_EXISTS")]))
  let t678 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
    x674 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s675 = @tactics.subst1_tac(x674)
    fn(
      x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s675(x676)
    }
  })
  let t699 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.strip_tac,
            @tactics.first_assum(fn(
              x679 : @kernel.Thm,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) raise {
              t678(t677(x679))
            }),
          ),
          t681,
        ),
        @nums.induct_tac,
      ),
      t682,
    ),
    t698,
  )
  let t671 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LT")]))
  let t670 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_LE")]))
  let t669 = @tactics.conv_tac(@class.contrapos_conv)
  let t668 = @tactics.undisch_tac(@term_syntax.parse_term("!((x : Num) == 0)"))
  let t672 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([thm_store.get("LE_MULT_RCANCEL")])),
            @tactics.disj1_tac,
          ),
          t668,
        ),
        t669,
      ),
      t670,
    ),
    t671,
  )
  let t673 = @list.List([
    @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES")])),
    t672,
  ])
  let t667 = @tactics.exists_tac(@term_syntax.parse_term("1 * EXP((x : Num), (n : Num) + (d : Num))"))
  let t666 = @tactics.match_mp_tac(thm_store.get("LE_TRANS"))
  let t665 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("EXP"), thm_store.get("LE_REFL")]))
  let t663 = @term_syntax.parse_term("(d : Num)")
  let t664 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t663)
  let t659 = @simp.rewrite_rule(@list.List([thm_store.get("LE_EXISTS")]))
  let t660 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
    x656 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s657 = @tactics.subst1_tac(x656)
    fn(
      x658 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s657(x658)
    }
  })
  let t662 = @tactics.first_assum(fn(
    x661 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t660(t659(x661))
  })
  let t655 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP_ONE"), thm_store.get("LE_REFL")]))
  let t654 = @simp.asm_rewrite_tac(@list.List([@equal.sym(thm_store.get("ONE"))]))
  let t653 = @simp.rewrite_tac(@list.List([thm_store.get("TWO"), thm_store.get("ONE"), thm_store.get("LT")]))
  let t652 = @simp.rewrite_tac(
    @list.List([thm_store.get("NOT_LT"), @class.thm("DE_MORGAN_THM"), thm_store.get("NOT_LE")]),
  )
  let t700 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.conv_tac(@class.contrapos_conv),
                              t652,
                            ),
                            t653,
                          ),
                          t654,
                        ),
                        @tactics.strip_tac,
                      ),
                      t655,
                    ),
                    t662,
                  ),
                  t664,
                ),
                @nums.induct_tac,
              ),
              t665,
            ),
            t666,
          ),
          t667,
        ),
        @tactics.conj_tac,
      ),
      t673,
    ),
    t699,
  ])
  let t650 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LT_0")]))
  let t649 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXP"), thm_store.get("MULT_CLAUSES"), @nums.thm("NOT_SUC"), thm_store.get("LT_REFL"), thm_store.get("LT")]),
  )
  let t647 = @term_syntax.parse_term("(m : Num)")
  let t648 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t647)
  let t646 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXP"), @nums.thm("NOT_SUC"), thm_store.get("MULT_CLAUSES"), thm_store.get("LT")]),
  )
  let t644 = @term_syntax.parse_term("(n : Num)")
  let t645 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t644)
  let t651 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @simp.rewrite_tac(
                    @list.List([@equal.gsym(thm_store.get("NOT_LT")), thm_store.get("TWO"), thm_store.get("ONE"), thm_store.get("LT")]),
                  ),
                  t645,
                ),
                @nums.induct_tac,
              ),
              t646,
            ),
            t648,
          ),
          @nums.induct_tac,
        ),
        t649,
      ),
      t650,
    ),
    @tactics.all_tac,
  ])
  let t643 = @simp.asm_rewrite_tac(@list.List([]))
  let t642 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == 0"))
  let t701 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t642),
          t643,
        ),
        t651,
      ),
      @tactics.eq_tac,
    ),
    t700,
  )
  thm_store.set("LT_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ m : Num, ∀ n : Num, (EXP(x, m) < EXP(x, n)) == (2 <= x && m < n || x == 0 && !(m == 0) && n == 0)"),
      t701,
    ),
  )
}

///|
/// LE_EXP
fn step_166() -> Unit raise {
  let t705 = @tactics.conv_tac(fn(x704 : @kernel.Term) -> @kernel.Thm raise {
    @bool.eqt_intro(@class.taut(x704))
  })
  let t703 = @simp.asm_rewrite_tac(@list.List([thm_store.get("TWO"), thm_store.get("LT"), thm_store.get("ONE")]))
  let t702 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_LT")), thm_store.get("LT_EXP"), @class.thm("DE_MORGAN_THM")]),
  )
  let t706 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t702),
        @class.cond_cases_tac,
      ),
      t703,
    ),
    t705,
  )
  thm_store.set("LE_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ m : Num, ∀ n : Num, (EXP(x, m) <= EXP(x, n)) == (if x == 0 { m == 0 → n == 0 } else { x == 1 || m <= n })"),
      t706,
    ),
  )
}

///|
/// EQ_EXP
fn step_167() -> Unit raise {
  let t713 = @tactics.conv_tac(@class.taut)
  let t712 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("LE_ANTISYM"))]))
  let t711 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_EXP")]))
  let t710 = @simp.gen_rewrite_tac(
    fn(
      x707 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s708 = @equal.land_conv(x707)
      fn(x709 : @kernel.Term) -> @kernel.Thm raise { s708(x709) }
    },
    @list.List([@equal.gsym(thm_store.get("LE_ANTISYM")), thm_store.get("LE_EXP")]),
  )
  let t714 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t710),
          @class.cond_cases_tac,
        ),
        t711,
      ),
      t712,
    ),
    t713,
  )
  thm_store.set("EQ_EXP",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ m : Num, ∀ n : Num, (EXP(x, m) == EXP(x, n)) == (if x == 0 { (m == 0) == (n == 0) } else { x == 1 || m == n })"),
      t714,
    ),
  )
}

///|
/// EXP_MONO_LE_IMP
fn step_168() -> Unit raise {
  let t716 = @simp.asm_simp_tac(@list.List([thm_store.get("LE_MULT2"), thm_store.get("EXP"), thm_store.get("LE_REFL")]))
  let t715 = @tactics.repeat_tac(@tactics.gen_tac)
  let t717 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])),
          t715,
        ),
        @tactics.disch_tac,
      ),
      @nums.induct_tac,
    ),
    t716,
  )
  thm_store.set("EXP_MONO_LE_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, x <= y → EXP(x, n) <= EXP(y, n)"),
      t717,
    ),
  )
}

///|
/// EXP_MONO_LT_IMP
fn step_169() -> Unit raise {
  let t722 = @meson.asm_meson_tac(@list.List([@bool.conjunct1(thm_store.get("LT"))]))
  let t721 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("LT_IMP_LE"),
      thm_store.get("LE_MULT_LCANCEL"),
      thm_store.get("LT_MULT_RCANCEL"),
      thm_store.get("EXP_MONO_LE_IMP"),
      thm_store.get("EXP_EQ_0"),
    ]),
  )
  let t720 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) * EXP((y : Num), (n : Num))"))
  let t719 = @tactics.match_mp_tac(thm_store.get("LET_TRANS"))
  let t718 = @simp.rewrite_tac(@list.List([@nums.thm("NOT_SUC"), thm_store.get("EXP")]))
  let t723 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
                @nums.induct_tac,
              ),
              t718,
            ),
            @tactics.disch_tac,
          ),
          t719,
        ),
        t720,
      ),
      t721,
    ),
    t722,
  )
  thm_store.set("EXP_MONO_LT_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, x < y && !(n == 0) → EXP(x, n) < EXP(y, n)"),
      t723,
    ),
  )
}

///|
/// EXP_MONO_LE
fn step_170() -> Unit raise {
  let t725 = @meson.asm_meson_tac(@list.List([thm_store.get("NOT_LE"), thm_store.get("EXP_MONO_LT_IMP")]))
  let t724 = @simp.asm_simp_tac(
    @list.List([thm_store.get("EXP"), thm_store.get("LE_REFL"), thm_store.get("EXP_MONO_LE_IMP")]),
  )
  let t726 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.eq_tac,
        ),
        @tactics.strip_tac,
      ),
      t724,
    ),
    t725,
  )
  thm_store.set("EXP_MONO_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, (EXP(x, n) <= EXP(y, n)) == (x <= y || n == 0)"),
      t726,
    ),
  )
}

///|
/// EXP_MONO_LT
fn step_171() -> Unit raise {
  let t727 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("EXP_MONO_LE"), @class.thm("DE_MORGAN_THM")]),
  )
  thm_store.set("EXP_MONO_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, (EXP(x, n) < EXP(y, n)) == (x < y && !(n == 0))"),
      t727,
    ),
  )
}

///|
/// EXP_MONO_EQ
fn step_172() -> Unit raise {
  let t728 = @tactics.conv_tac(@class.taut)
  let t729 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("LE_ANTISYM")), thm_store.get("EXP_MONO_LE")])),
    t728,
  )
  thm_store.set("EXP_MONO_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, (EXP(x, n) == EXP(y, n)) == (x == y || n == 0)"),
      t729,
    ),
  )
}

///|
/// DIVMOD_EXIST
fn step_173() -> Unit raise {
  let t781 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE")]))
  let t780 = @simp.rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_ASSOC"), thm_store.get("LT_ADDR")]),
  )
  let t779 = @simp.rewrite_tac(@list.List([thm_store.get("RIGHT_ADD_DISTRIB")]))
  let t778 = @tactics.exists_tac(@term_syntax.parse_term("(q : Num) + 1"))
  let t777 = @simp.rewrite_tac(
    @list.List([@class.thm("NOT_IMP"), @theorems.thm("RIGHT_AND_EXISTS_THM")]),
  )
  let t776 = @tactics.exists_tac(@term_syntax.parse_term("(d : Num)"))
  let t775 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")]))
  let t771 = @simp.rewrite_rule(@list.List([thm_store.get("LE_EXISTS")]))
  let t772 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
    x768 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s769 = @tactics.subst_all_tac(x768)
    fn(
      x770 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s769(x770)
    }
  })
  let t774 = @tactics.disch_then(fn(
    x773 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t772(t771(x773))
  })
  let t767 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NOT_LT")]))
  let t766 = @tactics.conv_tac(@class.contrapos_conv)
  let t765 = @tactics.disch_then(fn(
    x758 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x758
    let t764 = @tactics.mp_tac(th)
    let t763 = @term_syntax.parse_term("(r : Num)")
    @tactics.then_tac(
      @tactics.map_every(
        fn(
          x760 : @kernel.Term,
        ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise) {
          let s761 = @tactics.exists_tac(x760)
          fn(
            x762 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
          ) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise {
            s761(x762)
          }
        },
        @list.List([@term_syntax.parse_term("(q : Num)"), t763]),
      ),
      t764,
    )
  })
  let t752 = @term_syntax.parse_term("(q : Num)")
  let t757 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x753 : @kernel.Thm) => @tactics.x_choose_tac(t752, x753),
      fn(
        x754 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s755 = @tactics.mp_tac(x754)
        fn(
          x756 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s755(x756)
        }
      },
    ),
  )
  let t751 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(fn(
      x748 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s749 = @tactics.mp_tac(x748)
      fn(
        x750 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s749(x750)
      }
    }),
  )
  let t747 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]))
  let t742 = @term_syntax.parse_term("0")
  let t743 = @list.List([@term_syntax.parse_term("(m : Num)"), t742])
  let t746 = @tactics.disch_then(fn(
    x745 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x739 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s740 = @tactics.mp_tac(x739)
      fn(
        x741 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s740(x741)
      }
    })(((x744 : @kernel.Thm) => @bool.specl(t743, x744))(x745))
  })
  let t738 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t737 = @tactics.disch_then(fn(
    x736 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x735 : (@kernel.Thm, @kernel.Thm),
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      (fn(
        x731 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s732 = @tactics.mp_tac(x731)
        fn(
          x733 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s732(x733)
        }
      })(
        (fn(x734 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm { x734.0 })(
          x735,
        ),
      )
    })(@bool.eq_imp_rule(x736))
  })
  let t730 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(r : Num) => ∃ q : Num, (m : Num) == q * (n : Num) + r"), thm_store.get("num_WOP")),
  )
  let t782 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.repeat_tac(@tactics.strip_tac),
                                        t730,
                                      ),
                                      @tactics.beta_tac,
                                    ),
                                    t737,
                                  ),
                                  t738,
                                ),
                                t746,
                              ),
                              t747,
                            ),
                            t751,
                          ),
                          t757,
                        ),
                        t765,
                      ),
                      t766,
                    ),
                    t767,
                  ),
                  t774,
                ),
                t775,
              ),
              t776,
            ),
            t777,
          ),
          t778,
        ),
        t779,
      ),
      t780,
    ),
    t781,
  )
  thm_store.set("DIVMOD_EXIST",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(n == 0) → (∃ q : Num, ∃ r : Num, m == q * n + r && r < n)"),
      t782,
    ),
  )
}

///|
/// DIVMOD_EXIST_0
fn step_174() -> Unit raise {
  let t784 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("DIVMOD_EXIST"),
      @theorems.thm("RIGHT_EXISTS_AND_THM"),
      @theorems.thm("EXISTS_REFL"),
    ]),
  )
  let t783 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t785 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t783),
    t784,
  )
  thm_store.set("DIVMOD_EXIST_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∃ q : Num, ∃ r : Num, (if n == 0 { q == 0 && r == m } else { m == q * n + r && r < n })"),
      t785,
    ),
  )
}

///|
/// DIVISION_0
fn step_175() -> Unit raise {
  let t786 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(
    thm_store.get("DIVMOD_EXIST_0"),
  )
  thm_store.set("DIVISION_0", @nums.new_specification(@list.List(["DIV", "MOD"]))(t786))
}

///|
/// DIVISION
fn step_176() -> Unit raise {
  let t787 = @meson.meson_tac(@list.List([thm_store.get("DIVISION_0")]))
  thm_store.set("DIVISION",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(n == 0) → m == DIV(m, n) * n + MOD(m, n) && MOD(m, n) < n"),
      t787,
    ),
  )
}

///|
/// DIV_ZERO
fn step_177() -> Unit raise {
  let t788 = @meson.meson_tac(@list.List([thm_store.get("DIVISION_0")]))
  thm_store.set("DIV_ZERO", @tactics.prove(@term_syntax.parse_term("∀ n : Num, DIV(n, 0) == 0"), t788))
}

///|
/// MOD_ZERO
fn step_178() -> Unit raise {
  let t789 = @meson.meson_tac(@list.List([thm_store.get("DIVISION_0")]))
  thm_store.set("MOD_ZERO", @tactics.prove(@term_syntax.parse_term("∀ n : Num, MOD(n, 0) == n"), t789))
}

///|
/// DIVISION_SIMP
fn step_179() -> Unit raise {
  let t792 = @meson.asm_meson_tac(@list.List([thm_store.get("DIVISION"), thm_store.get("MULT_SYM")]))
  let t791 = @simp.asm_simp_tac(
    @list.List([thm_store.get("DIV_ZERO"), thm_store.get("MOD_ZERO"), thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]),
  )
  let t790 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t793 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t790),
      t791,
    ),
    t792,
  )
  thm_store.set("DIVISION_SIMP",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, DIV(m, n) * n + MOD(m, n) == m) && (∀ m : Num, ∀ n : Num, n * DIV(m, n) + MOD(m, n) == m)"),
      t793,
    ),
  )
}

///|
/// EQ_DIVMOD
fn step_180() -> Unit raise {
  let t794 = @meson.meson_tac(@list.List([thm_store.get("DIVISION_SIMP")]))
  thm_store.set("EQ_DIVMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, (DIV(m, p) == DIV(n, p) && MOD(m, p) == MOD(n, p)) == (m == n)"),
      t794,
    ),
  )
}

///|
/// MOD_LT_EQ
fn step_181() -> Unit raise {
  let t795 = @meson.meson_tac(
    @list.List([thm_store.get("DIVISION"), thm_store.get("LE_1"), @bool.conjunct1(thm_store.get("LT"))]),
  )
  thm_store.set("MOD_LT_EQ",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (MOD(m, n) < n) == !(n == 0)"), t795),
  )
}

///|
/// MOD_LT_EQ_LT
fn step_182() -> Unit raise {
  let t796 = @meson.meson_tac(
    @list.List([thm_store.get("DIVISION"), thm_store.get("LE_1"), @bool.conjunct1(thm_store.get("LT"))]),
  )
  thm_store.set("MOD_LT_EQ_LT",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (MOD(m, n) < n) == (0 < n)"), t796),
  )
}

///|
/// DIVMOD_UNIQ_LEMMA
fn step_183() -> Unit raise {
  let t838 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE_0")]))
  let t837 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t836 = @tactics.repeat_tac(
    @tactics.undisch_tac(@term_syntax.parse_term("(r2 : Num) < (n : Num)")),
  )
  let t835 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EQ_ADD_RCANCEL"), thm_store.get("EQ_MULT_RCANCEL")]),
  )
  let t834 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) == (q1 : Num) * (n : Num) + (r2 : Num)"))
  let t833 = @tactics.conv_tac(@equal.sym_conv)
  let t832 = @simp.rewrite_tac(@list.List([]))
  let t839 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.disch_then(fn(
                  x829 : @kernel.Thm,
                ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise) {
                  let s830 = @tactics.subst_all_tac(x829)
                  fn(
                    x831 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                  ) -> (
                    (
                      @list.List[@kernel.Term],
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                    ),
                    @list.List[
                      (@list.List[(String, @kernel.Thm)], @kernel.Term),
                    ],
                    (
                      (
                        @list.List[(Int64, @kernel.Term)],
                        @list.List[(@kernel.Term, @kernel.Term)],
                        @list.List[(@kernel.HolType, @kernel.HolType)],
                      ),
                      @list.List[@kernel.Thm],
                    ) -> @kernel.Thm raise,
                  ) raise {
                    s830(x831)
                  }
                }),
                t832,
              ),
              t833,
            ),
            t834,
          ),
          t835,
        ),
        t836,
      ),
      t837,
    ),
    t838,
  )
  let t827 = @equal.gsym(thm_store.get("ADD_ASSOC"))
  let t828 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("ADD_CLAUSES"),
      thm_store.get("MULT_CLAUSES"),
      @equal.gsym(thm_store.get("NOT_LE")),
      thm_store.get("LE_ADD"),
      t827,
    ]),
  )
  let t825 = @term_syntax.parse_term("(d : Num)")
  let t826 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t825)
  let t824 = @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM")]))
  let t823 = @simp.asm_rewrite_tac(@list.List([]))
  let t820 = @tactics.undisch_tac(@term_syntax.parse_term("(r2 : Num) < (n : Num)"))
  let t821 = @tactics.then_tac(
    @tactics.disch_then(fn(
      x819 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      (fn(
        x816 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s817 = @tactics.assume_tac(x816)
        fn(
          x818 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s817(x818)
        }
      })(@equal.sym(x819))
    }),
    t820,
  )
  let t822 = @list.List([
    @tactics.then_tac(
      @tactics.disch_tac,
      @tactics.undisch_tac(@term_syntax.parse_term("(r1 : Num) < (n : Num)")),
    ),
    t821,
  ])
  let t815 = @simp.rewrite_tac(
    @list.List([thm_store.get("RIGHT_ADD_DISTRIB"), @equal.gsym(thm_store.get("ADD_ASSOC")), thm_store.get("EQ_ADD_LCANCEL")]),
  )
  let t811 = @simp.rewrite_rule(@list.List([thm_store.get("LE_EXISTS")]))
  let t812 = @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
    x808 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s809 = @tactics.subst1_tac(x808)
    fn(
      x810 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s809(x810)
    }
  })
  let t814 = @tactics.disch_then(fn(
    x813 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t812(t811(x813))
  })
  let t805 = @term_syntax.parse_term("(q2 : Num)")
  let t806 = @bool.specl(
    @list.List([@term_syntax.parse_term("(q1 : Num)"), t805]),
    thm_store.get("LE_CASES"),
  )
  let t807 = @tactics.disj_cases_then(fn(
    x802 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s803 = @tactics.mp_tac(x802)
    fn(
      x804 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s803(x804)
    }
  })(t806)
  let t801 = @simp.asm_rewrite_tac(@list.List([]))
  let t840 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.undisch_tac(
                          @term_syntax.parse_term("(m : Num) == (q2 : Num) * (n : Num) + (r2 : Num)"),
                        ),
                        t801,
                      ),
                      t807,
                    ),
                    t814,
                  ),
                  t815,
                ),
                t822,
              ),
              t823,
            ),
            t824,
          ),
          t826,
        ),
        @nums.induct_tac,
      ),
      t828,
    ),
    t839,
  ])
  let t800 = @tactics.subgoal_then(@term_syntax.parse_term("(r1 : Num) == (r2 : Num)"), fn(
    x797 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s798 = @tactics.mp_tac(x797)
    fn(
      x799 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s798(x799)
    }
  })
  let t841 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @tactics.strip_tac,
      ),
      t800,
    ),
    t840,
  )
  thm_store.set("DIVMOD_UNIQ_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ q1 : Num, ∀ r1 : Num, ∀ q2 : Num, ∀ r2 : Num, (m == q1 * n + r1 && r1 < n) && m == q2 * n + r2 && r2 < n → q1 == q2 && r1 == r2"),
      t841,
    ),
  )
}

///|
/// DIVMOD_UNIQ
fn step_184() -> Unit raise {
  let t857 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE_0")]))
  let t856 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) < (n : Num)"))
  let t855 = @tactics.match_mp_tac(thm_store.get("DIVISION"))
  let t854 = @simp.asm_rewrite_tac(@list.List([]))
  let t852 = @term_syntax.parse_term("(n : Num)")
  let t853 = @tactics.map_every(
    fn(
      x849 : @kernel.Term,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s850 = @tactics.exists_tac(x849)
      fn(
        x851 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s850(x851)
      }
    },
    @list.List([@term_syntax.parse_term("(m : Num)"), t852]),
  )
  let t848 = @tactics.match_mp_tac(thm_store.get("DIVMOD_UNIQ_LEMMA"))
  let t845 = @tactics.conjuncts_then(fn(
    x842 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s843 = @tactics.assume_tac(x842)
    fn(
      x844 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s843(x844)
    }
  })
  let t847 = @tactics.disch_then(fn(
    x846 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t845(@equal.gsym(x846))
  })
  let t858 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t847),
                t848,
              ),
              t853,
            ),
            t854,
          ),
          t855,
        ),
        @tactics.disch_tac,
      ),
      t856,
    ),
    t857,
  )
  thm_store.set("DIVMOD_UNIQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ q : Num, ∀ r : Num, m == q * n + r && r < n → DIV(m, n) == q && MOD(m, n) == r"),
      t858,
    ),
  )
}

///|
/// MOD_UNIQ
fn step_185() -> Unit raise {
  let t861 = @tactics.disch_then(fn(
    x859 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x859
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("DIVMOD_UNIQ"))(th)]))
  })
  let t862 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t861)
  thm_store.set("MOD_UNIQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ q : Num, ∀ r : Num, m == q * n + r && r < n → MOD(m, n) == r"),
      t862,
    ),
  )
}

///|
/// DIV_UNIQ
fn step_186() -> Unit raise {
  let t865 = @tactics.disch_then(fn(
    x863 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x863
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("DIVMOD_UNIQ"))(th)]))
  })
  let t866 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t865)
  thm_store.set("DIV_UNIQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ q : Num, ∀ r : Num, m == q * n + r && r < n → DIV(m, n) == q"),
      t866,
    ),
  )
}

///|
/// DIV_0, MOD_0
fn step_187() -> Unit raise {
  let t871 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES"), thm_store.get("LT_NZ")]),
  )
  let t870 = @tactics.match_mp_tac(thm_store.get("DIVMOD_UNIQ"))
  let t869 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_ZERO"), thm_store.get("MOD_ZERO")]))
  let t868 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t872 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
            @tactics.gen_tac,
          ),
          t868,
        ),
        t869,
      ),
      t870,
    ),
    t871,
  )
  let t873 = (
    @term_syntax.parse_term("(∀ n : Num, DIV(0, n) == 0) && (∀ n : Num, MOD(0, n) == 0)"),
    t872,
  )
  let (div_0, mod_0) = @bool.conj_pair(
    (fn(
      x867 : (
        @kernel.Term,
        ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise,
      ),
    ) -> @kernel.Thm raise {
      @tactics.prove(x867.0, x867.1)
    })(t873),
  )
  thm_store.set("DIV_0", div_0)
  thm_store.set("MOD_0", mod_0)
}

///|
/// DIV_MULT, MOD_MULT
fn step_188() -> Unit raise {
  let t879 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES"), thm_store.get("MULT_AC"), thm_store.get("LT_NZ")]),
  )
  let t878 = @tactics.match_mp_tac(thm_store.get("DIVMOD_UNIQ"))
  let t877 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("MOD_0")]))
  let t876 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t875 = @tactics.repeat_tac(@tactics.gen_tac)
  let t880 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
            t875,
          ),
          t876,
        ),
        t877,
      ),
      t878,
    ),
    t879,
  )
  let t881 = (
    @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, !(m == 0) → DIV(m * n, m) == n) && (∀ m : Num, ∀ n : Num, MOD(m * n, m) == 0)"),
    t880,
  )
  let (div_mult, mod_mult) = @bool.conj_pair(
    (fn(
      x874 : (
        @kernel.Term,
        ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise,
      ),
    ) -> @kernel.Thm raise {
      @tactics.prove(x874.0, x874.1)
    })(t881),
  )
  thm_store.set("DIV_MULT", div_mult)
  thm_store.set("MOD_MULT", mod_mult)
}

///|
/// MOD_LT
fn step_189() -> Unit raise {
  let t884 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]))
  let t883 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t882 = @tactics.match_mp_tac(thm_store.get("MOD_UNIQ"))
  let t885 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t882),
      t883,
    ),
    t884,
  )
  thm_store.set("MOD_LT",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → MOD(m, n) == m"), t885),
  )
}

///|
/// MOD_EQ_SELF
fn step_190() -> Unit raise {
  let t886 = @meson.meson_tac(
    @list.List([thm_store.get("MOD_ZERO"), thm_store.get("MOD_LT"), thm_store.get("DIVISION"), thm_store.get("LE_1")]),
  )
  thm_store.set("MOD_EQ_SELF",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (MOD(m, n) == m) == (n == 0 || m < n)"),
      t886,
    ),
  )
}

///|
/// MOD_CASES
fn step_191() -> Unit raise {
  let t892 = @meson.asm_meson_tac(
    @list.List([thm_store.get("LT_ADD_RCANCEL"), thm_store.get("SUB_ADD"), thm_store.get("MULT_2"), thm_store.get("LT_ADD2")]),
  )
  let t891 = @meson.asm_meson_tac(@list.List([thm_store.get("SUB_ADD"), thm_store.get("ADD_SYM")]))
  let t893 = @list.List([
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES")])), t891),
    t892,
  ])
  let t890 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("NOT_LT")])))
  let t889 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t888 = @tactics.match_mp_tac(thm_store.get("MOD_UNIQ"))
  let t887 = @simp.asm_simp_tac(@list.List([thm_store.get("MOD_LT")]))
  let t894 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.strip_tac),
                @class.cond_cases_tac,
              ),
              t887,
            ),
            t888,
          ),
          t889,
        ),
        t890,
      ),
      @tactics.conj_tac,
    ),
    t893,
  )
  thm_store.set("MOD_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ p : Num, n < 2 * p → MOD(n, p) == (if n < p { n } else { n - p })"),
      t894,
    ),
  )
}

///|
/// MOD_ADD_CASES
fn step_192() -> Unit raise {
  let t897 = @meson.asm_meson_tac(@list.List([thm_store.get("LT_ADD2")]))
  let t896 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_2")]))
  let t895 = @tactics.match_mp_tac(thm_store.get("MOD_CASES"))
  let t898 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t895),
      t896,
    ),
    t897,
  )
  thm_store.set("MOD_ADD_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m < p && n < p → MOD(m + n, p) == (if m + n < p { m + n } else { m + n - p })"),
      t898,
    ),
  )
}

///|
/// MOD_EQ
fn step_193() -> Unit raise {
  let t921 = @tactics.match_accept_tac(thm_store.get("ADD_SYM"))
  let t920 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("RIGHT_ADD_DISTRIB"), @equal.gsym(thm_store.get("ADD_ASSOC"))]),
  )
  let t916 = @term_syntax.parse_term("(n : Num)")
  let t919 = @tactics.disch_then(fn(
    x918 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x915 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      @tactics.strip_assume_tac(@equal.gsym(x915))
    })(((x917 : @kernel.Thm) => @bool.spec(t916, x917))(x918))
  })
  let t912 = @drule.match_mp(thm_store.get("DIVISION"))
  let t914 = @tactics.pop_assum(fn(
    x913 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x909 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s910 = @tactics.mp_tac(x909)
      fn(
        x911 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s910(x911)
      }
    })(t912(x913))
  })
  let t908 = @tactics.exists_tac(@term_syntax.parse_term("(q : Num) + DIV((n : Num), (p : Num))"))
  let t907 = @tactics.match_mp_tac(thm_store.get("MOD_UNIQ"))
  let t922 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.disch_then(fn(
                x904 : @kernel.Thm,
              ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise) {
                let s905 = @tactics.subst1_tac(x904)
                fn(
                  x906 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                ) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise {
                  s905(x906)
                }
              }),
              t907,
            ),
            t908,
          ),
          t914,
        ),
        t919,
      ),
      t920,
    ),
    t921,
  )
  let t903 = @tactics.disch_then(fn(
    x900 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s901 = @tactics.subst1_tac(x900)
    fn(
      x902 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s901(x902)
    }
  })
  let t923 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")])),
        t903,
      ),
      @tactics.refl_tac,
    ),
    t922,
  ])
  let t899 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t924 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t899),
    t923,
  )
  thm_store.set("MOD_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, m == n + q * p → MOD(m, p) == MOD(n, p)"),
      t924,
    ),
  )
}

///|
/// DIV_LE
fn step_194() -> Unit raise {
  let t936 = @simp.rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), @equal.gsym(thm_store.get("ADD_ASSOC")), thm_store.get("LE_ADD")]),
  )
  let t934 = @term_syntax.parse_term("(n : Num)")
  let t935 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t934)
  let t933 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t932 = @tactics.first_assum(fn(
    x927 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x927
    @simp.gen_rewrite_tac(
      fn(
        x929 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s930 = @equal.rand_conv(x929)
        fn(x931 : @kernel.Term) -> @kernel.Thm raise { s930(x931) }
      },
      @list.List([@drule.match_mp(thm_store.get("DIVISION"))(th)]),
    )
  })
  let t926 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_ZERO"), thm_store.get("LE_0")]))
  let t925 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t937 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t925),
              t926,
            ),
            t932,
          ),
          t933,
        ),
        t935,
      ),
      @nums.induct_tac,
    ),
    t936,
  )
  thm_store.set("DIV_LE", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, DIV(m, n) <= m"), t937))
}

///|
/// DIV_MUL_LE
fn step_195() -> Unit raise {
  let t955 = @simp.rewrite_tac(@list.List([thm_store.get("LE_ADD"), thm_store.get("MULT_AC")]))
  let t954 = @tactics.disch_then(fn(
    x949 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x949
    @simp.gen_rewrite_tac(
      fn(
        x951 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s952 = @equal.rand_conv(x951)
        fn(x953 : @kernel.Term) -> @kernel.Thm raise { s952(x953) }
      },
      @list.List([@bool.conjunct1(th)]),
    )
  })
  let t946 = @drule.match_mp(thm_store.get("DIVISION"))
  let t943 = @term_syntax.parse_term("(m : Num)")
  let t948 = @tactics.pop_assum(fn(
    x947 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x945 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      (fn(
        x940 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s941 = @tactics.mp_tac(x940)
        fn(
          x942 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s941(x942)
        }
      })(((x944 : @kernel.Thm) => @bool.spec(t943, x944))(x945))
    })(t946(x947))
  })
  let t939 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LE_0")]))
  let t938 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t956 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t938),
          t939,
        ),
        t948,
      ),
      t954,
    ),
    t955,
  )
  thm_store.set("DIV_MUL_LE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, n * DIV(m, n) <= m"), t956),
  )
}

///|
/// MOD_LE_TWICE
fn step_196() -> Unit raise {
  let t974 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("MULT_2")), thm_store.get("SUB_ADD")]))
  let t973 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([thm_store.get("LT_ADD_RCANCEL")]),
        @term_syntax.parse_term("((n : Num) - (m : Num) < m) == (n - m + m < m + m)"),
      ),
    ]),
  )
  let t972 = @simp.asm_simp_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("SUB_ADD")]))
  let t971 = @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")]))
  let t970 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t969 = @tactics.match_mp_tac(thm_store.get("MOD_UNIQ"))
  let t968 = @tactics.subgoal_then(@term_syntax.parse_term("MOD((n : Num), (m : Num)) == n - m"), fn(
    x966 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x966
    @simp.asm_simp_tac(@list.List([thm_store.get("LE_REFL"), thm_store.get("SUB_ADD"), th]))
  })
  let t965 = @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")]))
  let t964 = @simp.asm_simp_tac(
    @list.List([thm_store.get("MULT_2"), thm_store.get("LE_ADD_RCANCEL"), thm_store.get("DIVISION"), thm_store.get("LT_IMP_LE"), thm_store.get("LE_1")]),
  )
  let t962 = @term_syntax.parse_term("(m : Num) + MOD((n : Num), m)")
  let t963 = @tactics.trans_tac(thm_store.get("LE_TRANS"))(t962)
  let t960 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("NOT_LE")])))
  let t959 = @simp.asm_simp_tac(
    @list.List([thm_store.get("LE_MULT_LCANCEL"), thm_store.get("DIVISION"), thm_store.get("LT_IMP_LE"), thm_store.get("LE_1")]),
  )
  let t958 = @term_syntax.parse_term("2 * (m : Num)")
  let t961 = @list.List([
    @tactics.then_tac(@tactics.trans_tac(thm_store.get("LE_TRANS"))(t958), t959),
    t960,
  ])
  let t957 = @class.asm_cases_tac(@term_syntax.parse_term("2 * (m : Num) <= (n : Num)"))
  let t975 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.thenl(
                        @tactics.then_tac(
                          @tactics.repeat_tac(@tactics.strip_tac),
                          t957,
                        ),
                        t961,
                      ),
                      t963,
                    ),
                    t964,
                  ),
                  t965,
                ),
                t968,
              ),
              t969,
            ),
            t970,
          ),
          t971,
        ),
        t972,
      ),
      t973,
    ),
    t974,
  )
  thm_store.set("MOD_LE_TWICE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, 0 < m && m <= n → 2 * MOD(n, m) <= n"),
      t975,
    ),
  )
}

///|
/// DIV_1, MOD_1
fn step_197() -> Unit raise {
  let t979 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), thm_store.get("LT")]))
  let t978 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]))
  let t977 = @tactics.match_mp_tac(thm_store.get("DIVMOD_UNIQ"))
  let t980 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.simp_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
          @tactics.gen_tac,
        ),
        t977,
      ),
      t978,
    ),
    t979,
  )
  let t981 = (
    @term_syntax.parse_term("(∀ n : Num, DIV(n, 1) == n) && (∀ n : Num, MOD(n, 1) == 0)"),
    t980,
  )
  let (div_1, mod_1) = @bool.conj_pair(
    (fn(
      x976 : (
        @kernel.Term,
        ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise,
      ),
    ) -> @kernel.Thm raise {
      @tactics.prove(x976.0, x976.1)
    })(t981),
  )
  thm_store.set("DIV_1", div_1)
  thm_store.set("MOD_1", mod_1)
}

///|
/// DIV_LT
fn step_198() -> Unit raise {
  let t984 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]))
  let t983 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t982 = @tactics.match_mp_tac(thm_store.get("DIV_UNIQ"))
  let t985 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t982),
      t983,
    ),
    t984,
  )
  thm_store.set("DIV_LT",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → DIV(m, n) == 0"), t985),
  )
}

///|
/// MOD_MOD
fn step_199() -> Unit raise {
  let t998 = @tactics.disch_then(fn(
    x996 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x996
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t995 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MULT_EQ_0"), thm_store.get("MULT_AC"), thm_store.get("ADD_AC")]),
  )
  let t993 = @term_syntax.parse_term("(n : Num) * (p : Num)")
  let t994 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t993]), thm_store.get("DIVISION")),
  )
  let t992 = @tactics.exists_tac(@term_syntax.parse_term("DIV((m : Num), (n : Num) * (p : Num)) * p"))
  let t991 = @tactics.match_mp_tac(thm_store.get("MOD_EQ"))
  let t990 = @tactics.conv_tac(@equal.sym_conv)
  let t989 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO"), thm_store.get("MULT_CLAUSES")]))
  let t988 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t987 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO"), thm_store.get("MULT_CLAUSES")]))
  let t986 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t999 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t986,
                    ),
                    t987,
                  ),
                  t988,
                ),
                t989,
              ),
              t990,
            ),
            t991,
          ),
          t992,
        ),
        t994,
      ),
      t995,
    ),
    t998,
  )
  thm_store.set("MOD_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(MOD(m, n * p), n) == MOD(m, n)"),
      t999,
    ),
  )
}

///|
/// MOD_MOD_REFL
fn step_200() -> Unit raise {
  let t1006 = @simp.rewrite_tac(@list.List([thm_store.get("ONE"), @nums.thm("NOT_SUC")]))
  let t1005 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("MULT_EQ_0")]))
  let t1002 = @term_syntax.parse_term("1")
  let t1003 = @term_syntax.parse_term("(n : Num)")
  let t1004 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(m : Num)"), t1003, t1002]),
      thm_store.get("MOD_MOD"),
    ),
  )
  let t1001 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO")]))
  let t1000 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1007 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1000),
          t1001,
        ),
        t1004,
      ),
      t1005,
    ),
    t1006,
  )
  thm_store.set("MOD_MOD_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, MOD(MOD(m, n), n) == MOD(m, n)"), t1007),
  )
}

///|
/// MOD_MOD_LE
fn step_201() -> Unit raise {
  let t1009 = @meson.asm_meson_tac(@list.List([thm_store.get("DIVISION"), thm_store.get("LTE_TRANS")]))
  let t1008 = @tactics.match_mp_tac(thm_store.get("MOD_LT"))
  let t1010 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1008),
    t1009,
  )
  thm_store.set("MOD_MOD_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, !(n == 0) && n <= p → MOD(MOD(m, n), p) == MOD(m, n)"),
      t1010,
    ),
  )
}

///|
/// MOD_EVEN_2
fn step_202() -> Unit raise {
  let t1011 = @simp.simp_tac(
    @list.List([thm_store.get("EVEN_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("MOD_MOD")]),
  )
  thm_store.set("MOD_EVEN_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(n) → MOD(MOD(m, n), 2) == MOD(m, 2)"),
      t1011,
    ),
  )
}

///|
/// DIV_MULT2
fn step_203() -> Unit raise {
  let t1020 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("DIVISION"))]))
  let t1019 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("LEFT_ADD_DISTRIB")), thm_store.get("EQ_MULT_LCANCEL")]),
  )
  let t1017 = @term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)")
  let t1018 = @simp.once_rewrite_tac(
    @list.List([@theorems.ac(thm_store.get("MULT_AC"))(t1017)]),
  )
  let t1016 = @simp.asm_simp_tac(@list.List([thm_store.get("LT_MULT_LCANCEL"), thm_store.get("DIVISION")]))
  let t1015 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) * MOD((n : Num), (p : Num))"))
  let t1014 = @tactics.match_mp_tac(thm_store.get("DIV_UNIQ"))
  let t1013 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_ZERO"), thm_store.get("MULT_CLAUSES")]))
  let t1012 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1021 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.strip_tac),
                  t1012,
                ),
                t1013,
              ),
              t1014,
            ),
            t1015,
          ),
          t1016,
        ),
        t1018,
      ),
      t1019,
    ),
    t1020,
  )
  thm_store.set("DIV_MULT2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, !(m == 0) → DIV(m * n, m * p) == DIV(n, p)"),
      t1021,
    ),
  )
}

///|
/// MOD_MULT2
fn step_204() -> Unit raise {
  let t1032 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("DIVISION"))]))
  let t1031 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("LEFT_ADD_DISTRIB")), thm_store.get("EQ_MULT_LCANCEL")]),
  )
  let t1029 = @term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)")
  let t1030 = @simp.once_rewrite_tac(
    @list.List([@theorems.ac(thm_store.get("MULT_AC"))(t1029)]),
  )
  let t1028 = @simp.asm_simp_tac(@list.List([thm_store.get("LT_MULT_LCANCEL"), thm_store.get("DIVISION")]))
  let t1027 = @tactics.exists_tac(@term_syntax.parse_term("DIV((n : Num), (p : Num))"))
  let t1026 = @tactics.match_mp_tac(thm_store.get("MOD_UNIQ"))
  let t1025 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO"), thm_store.get("MULT_CLAUSES")]))
  let t1024 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t1023 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO"), thm_store.get("MULT_CLAUSES")]))
  let t1022 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1033 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.strip_tac),
                      t1022,
                    ),
                    t1023,
                  ),
                  t1024,
                ),
                t1025,
              ),
              t1026,
            ),
            t1027,
          ),
          t1028,
        ),
        t1030,
      ),
      t1031,
    ),
    t1032,
  )
  thm_store.set("MOD_MULT2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(m * n, m * p) == m * MOD(n, p)"),
      t1033,
    ),
  )
}

///|
/// MOD_EXISTS
fn step_205() -> Unit raise {
  let t1043 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("MULT_AC")]))
  let t1044 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("DIVISION")])), t1043])
  let t1042 = @tactics.subgoal_then(
    @term_syntax.parse_term("(m : Num) == DIV(m, (n : Num)) * n + MOD(m, n)"),
    fn(
      x1037 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      let th = x1037
      @simp.gen_rewrite_tac(
        fn(
          x1039 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1040 = @equal.land_conv(x1039)
          fn(x1041 : @kernel.Term) -> @kernel.Thm raise { s1040(x1041) }
        },
        @list.List([th]),
      )
    },
  )
  let t1036 = @tactics.exists_tac(@term_syntax.parse_term("DIV((m : Num), (n : Num))"))
  let t1035 = @simp.asm_simp_tac(@list.List([thm_store.get("MOD_MULT")]))
  let t1034 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES")]))
  let t1045 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.gen_tac),
                  @class.cond_cases_tac,
                ),
                t1034,
              ),
              @tactics.eq_tac,
            ),
            @tactics.strip_tac,
          ),
          t1035,
        ),
        t1036,
      ),
      t1042,
    ),
    t1044,
  )
  thm_store.set("MOD_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (∃ q : Num, m == n * q) == (if n == 0 { m == 0 } else { MOD(m, n) == 0 })"),
      t1045,
    ),
  )
}

///|
/// LE_RDIV_EQ
fn step_206() -> Unit raise {
  let t1055 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("LT_MULT_LCANCEL"), @equal.gsym(thm_store.get("ADD1")), thm_store.get("LT_SUC_LE")]),
  )
  let t1054 = @meson.asm_meson_tac(@list.List([thm_store.get("DIVISION")]))
  let t1053 = @simp.simp_tac(
    @list.List([
      thm_store.get("LEFT_ADD_DISTRIB"),
      thm_store.get("MULT_SYM"),
      thm_store.get("MULT_CLAUSES"),
      thm_store.get("LT_ADD_LCANCEL"),
    ]),
  )
  let t1052 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("DIVISION")])),
    @tactics.all_tac,
  ])
  let t1051 = @tactics.exists_tac(@term_syntax.parse_term("DIV((b : Num), (a : Num)) * a + MOD(b, a)"))
  let t1056 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LET_TRANS")), t1051),
            @tactics.conj_tac,
          ),
          t1052,
        ),
        t1053,
      ),
      t1054,
    ),
    t1055,
  ])
  let t1057 = @tactics.thenl(
    @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) * (n : Num) < a * (DIV((b : Num), a) + 1)"), fn(
      x1048 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s1049 = @tactics.mp_tac(x1048)
      fn(
        x1050 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s1049(x1050)
      }
    }),
    t1056,
  )
  let t1047 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("DIV_MUL_LE"), thm_store.get("LE_MULT_LCANCEL")]),
  )
  let t1046 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) * DIV((b : Num), a)"))
  let t1058 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LE_TRANS")), t1046),
      t1047,
    ),
    t1057,
  ])
  let t1059 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.strip_tac),
        @tactics.eq_tac,
      ),
      @tactics.disch_tac,
    ),
    t1058,
  )
  thm_store.set("LE_RDIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, !(a == 0) → (n <= DIV(b, a)) == (a * n <= b)"),
      t1059,
    ),
  )
}

///|
/// RDIV_LT_EQ
fn step_207() -> Unit raise {
  let t1060 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE_RDIV_EQ")]))
  thm_store.set("RDIV_LT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, !(a == 0) → (DIV(b, a) < n) == (b < a * n)"),
      t1060,
    ),
  )
}

///|
/// LE_LDIV_EQ
fn step_208() -> Unit raise {
  let t1071 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_LT"), thm_store.get("NOT_LE"), thm_store.get("ADD1")]))
  let t1070 = @simp.asm_simp_tac(@list.List([thm_store.get("LE_RDIV_EQ")]))
  let t1069 = @simp.gen_rewrite_tac(
    fn(
      x1068 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x1062 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1063 = @equal.land_conv(x1062)
        fn(x1064 : @kernel.Term) -> @kernel.Thm raise { s1063(x1064) }
      })(
        (fn(
          x1065 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1066 = @equal.rand_conv(x1065)
          fn(x1067 : @kernel.Term) -> @kernel.Thm raise { s1066(x1067) }
        })(x1068),
      )
    },
    @list.List([@equal.gsym(thm_store.get("LE_SUC_LT"))]),
  )
  let t1061 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_LT"))]))
  let t1072 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1061),
        t1069,
      ),
      t1070,
    ),
    t1071,
  )
  thm_store.set("LE_LDIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, !(a == 0) → (DIV(b, a) <= n) == (b < a * (n + 1))"),
      t1072,
    ),
  )
}

///|
/// LDIV_LT_EQ
fn step_209() -> Unit raise {
  let t1073 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE_LDIV_EQ")]))
  thm_store.set("LDIV_LT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, !(a == 0) → (n < DIV(b, a)) == (a * (n + 1) <= b)"),
      t1073,
    ),
  )
}

///|
/// LE_LDIV
fn step_210() -> Unit raise {
  let t1074 = @meson.meson_tac(@list.List([thm_store.get("LT_ADD"), thm_store.get("LT_NZ"), thm_store.get("LET_TRANS")]))
  let t1075 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([thm_store.get("LE_LDIV_EQ"), thm_store.get("LEFT_ADD_DISTRIB"), thm_store.get("MULT_CLAUSES")]),
    ),
    t1074,
  )
  thm_store.set("LE_LDIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, !(a == 0) && b <= a * n → DIV(b, a) <= n"),
      t1075,
    ),
  )
}

///|
/// DIV_MONO
fn step_211() -> Unit raise {
  let t1080 = @meson.asm_meson_tac(@list.List([thm_store.get("LE_TRANS")]))
  let t1079 = @simp.asm_simp_tac(@list.List([thm_store.get("LE_RDIV_EQ")]))
  let t1078 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("LE_REFL")]),
      @term_syntax.parse_term("(∀ k : Num, k <= (a : Num) → k <= (b : Num)) → a <= b"),
    ),
  )
  let t1077 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_ZERO"), thm_store.get("LE_REFL")]))
  let t1076 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1081 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1076),
          t1077,
        ),
        t1078,
      ),
      t1079,
    ),
    t1080,
  )
  thm_store.set("DIV_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m <= n → DIV(m, p) <= DIV(n, p)"),
      t1081,
    ),
  )
}

///|
/// DIV_MONO_LT
fn step_212() -> Unit raise {
  let t1084 = @meson.asm_meson_tac(
    @list.List([thm_store.get("LE_REFL"), thm_store.get("LE_TRANS"), thm_store.get("LE_ADD2"), thm_store.get("ADD_SYM")]),
  )
  let t1083 = @simp.asm_simp_tac(
    @list.List([thm_store.get("LE_RDIV_EQ"), thm_store.get("LEFT_ADD_DISTRIB"), thm_store.get("MULT_CLAUSES")]),
  )
  let t1082 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("ADD1"), thm_store.get("LE_SUC_LT"), thm_store.get("LE_REFL")]),
      @term_syntax.parse_term("(∀ k : Num, k <= (a : Num) → k + 1 <= (b : Num)) → a < b"),
    ),
  )
  let t1085 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1082),
      t1083,
    ),
    t1084,
  )
  thm_store.set("DIV_MONO_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, !(p == 0) && m + p <= n → DIV(m, p) < DIV(n, p)"),
      t1085,
    ),
  )
}

///|
/// DIV_EQ_0
fn step_213() -> Unit raise {
  let t1097 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]))
  let t1096 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t1098 = @tactics.then_tac(
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DIV_UNIQ")), t1096),
    t1097,
  )
  let t1095 = @simp.asm_simp_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES"), thm_store.get("DIVISION")]),
  )
  let t1093 = @drule.match_mp(thm_store.get("DIVISION"))
  let t1090 = @term_syntax.parse_term("(m : Num)")
  let t1099 = @list.List([
    @tactics.then_tac(
      @tactics.first_assum(fn(
        x1094 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) raise {
        (fn(
          x1092 : @kernel.Thm,
        ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise) raise {
          (fn(
            x1089 : @kernel.Thm,
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) raise {
            (fn(
              x1086 : @kernel.Thm,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) {
              let s1087 = @tactics.subst1_tac(x1086)
              fn(
                x1088 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise {
                s1087(x1088)
              }
            })(@bool.conjunct1(x1089))
          })(((x1091 : @kernel.Thm) => @bool.spec(t1090, x1091))(x1092))
        })(t1093(x1094))
      }),
      t1095,
    ),
    t1098,
  ])
  let t1100 = @tactics.thenl(
    @tactics.repeat_tac(
      @tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac),
    ),
    t1099,
  )
  thm_store.set("DIV_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(n == 0) → (DIV(m, n) == 0) == (m < n)"),
      t1100,
    ),
  )
}

///|
/// MOD_DIV_EQ_0
fn step_214() -> Unit raise {
  let t1103 = @tactics.disch_then(fn(
    x1101 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x1101
    @impconv.imp_rewrite_tac(@list.List([th, thm_store.get("DIV_EQ_0"), thm_store.get("MOD_LT_EQ")]))
  })
  let t1104 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1103)
  thm_store.set("MOD_DIV_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(n == 0) → DIV(MOD(m, n), n) == 0"),
      t1104,
    ),
  )
}

///|
/// MOD_EQ_0
fn step_215() -> Unit raise {
  let t1120 = @meson.asm_meson_tac(
    @list.List([thm_store.get("NOT_LE"), @bool.conjunct1(thm_store.get("LE"))]),
  )
  let t1119 = @simp.asm_simp_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("MULT_AC")]))
  let t1121 = @tactics.then_tac(
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MOD_UNIQ")), t1119),
    t1120,
  )
  let t1118 = @meson.meson_tac(@list.List([]))
  let t1117 = @simp.asm_simp_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES"), thm_store.get("DIVISION")]),
  )
  let t1115 = @drule.match_mp(thm_store.get("DIVISION"))
  let t1112 = @term_syntax.parse_term("(m : Num)")
  let t1122 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.first_assum(fn(
          x1116 : @kernel.Thm,
        ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise) raise {
          (fn(
            x1114 : @kernel.Thm,
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) raise {
            (fn(
              x1111 : @kernel.Thm,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) raise {
              (fn(
                x1108 : @kernel.Thm,
              ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
                (
                  @list.List[@kernel.Term],
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                ),
                @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                (
                  (
                    @list.List[(Int64, @kernel.Term)],
                    @list.List[(@kernel.Term, @kernel.Term)],
                    @list.List[(@kernel.HolType, @kernel.HolType)],
                  ),
                  @list.List[@kernel.Thm],
                ) -> @kernel.Thm raise,
              ) raise) {
                let s1109 = @tactics.subst1_tac(x1108)
                fn(
                  x1110 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                ) -> (
                  (
                    @list.List[@kernel.Term],
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                  ),
                  @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
                  (
                    (
                      @list.List[(Int64, @kernel.Term)],
                      @list.List[(@kernel.Term, @kernel.Term)],
                      @list.List[(@kernel.HolType, @kernel.HolType)],
                    ),
                    @list.List[@kernel.Thm],
                  ) -> @kernel.Thm raise,
                ) raise {
                  s1109(x1110)
                }
              })(@bool.conjunct1(x1111))
            })(((x1113 : @kernel.Thm) => @bool.spec(t1112, x1113))(x1114))
          })(t1115(x1116))
        }),
        t1117,
      ),
      t1118,
    ),
    t1121,
  ])
  let t1107 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac),
  )
  let t1106 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("MOD_ZERO")]))
  let t1105 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1123 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1105),
        t1106,
      ),
      t1107,
    ),
    t1122,
  )
  thm_store.set("MOD_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (MOD(m, n) == 0) == (∃ q : Num, m == q * n)"),
      t1123,
    ),
  )
}

///|
/// DIV_EQ_SELF
fn step_216() -> Unit raise {
  let t1138 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ONE"))]))
  let t1137 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_LE")), thm_store.get("ONE"), thm_store.get("LE")]),
  )
  let t1136 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LT_MULT_RCANCEL")]))
  let t1135 = @simp.gen_rewrite_tac(
    fn(
      x1132 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1133 = @equal.land_conv(x1132)
      fn(x1134 : @kernel.Term) -> @kernel.Thm raise { s1133(x1134) }
    },
    @list.List([@equal.gsym(@lib.el(2, @bool.conjuncts_rule(thm_store.get("MULT_CLAUSES"))))]),
  )
  let t1131 = @simp.asm_simp_tac(@list.List([thm_store.get("RDIV_LT_EQ")]))
  let t1130 = @tactics.match_mp_tac(thm_store.get("LT_IMP_NE"))
  let t1129 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_ZERO")]))
  let t1128 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1127 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_1")]))
  let t1126 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t1125 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIV_0")]))
  let t1124 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t1139 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.repeat_tac(@tactics.gen_tac),
                          t1124,
                        ),
                        t1125,
                      ),
                      t1126,
                    ),
                    t1127,
                  ),
                  t1128,
                ),
                t1129,
              ),
              t1130,
            ),
            t1131,
          ),
          t1135,
        ),
        t1136,
      ),
      t1137,
    ),
    t1138,
  )
  thm_store.set("DIV_EQ_SELF",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (DIV(m, n) == m) == (m == 0 || n == 1)"),
      t1139,
    ),
  )
}

///|
/// MOD_REFL
fn step_217() -> Unit raise {
  let t1140 = @meson.meson_tac(@list.List([thm_store.get("MULT_CLAUSES")]))
  let t1141 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("MOD_EQ_0")])), t1140)
  thm_store.set("MOD_REFL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, MOD(n, n) == 0"), t1141))
}

///|
/// EVEN_MOD
fn step_218() -> Unit raise {
  let t1142 = @meson.meson_tac(@list.List([thm_store.get("MULT_SYM")]))
  let t1143 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EVEN_EXISTS"), thm_store.get("MOD_EQ_0")])),
    t1142,
  )
  thm_store.set("EVEN_MOD",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) == (MOD(n, 2) == 0)"), t1143),
  )
}

///|
/// ODD_MOD
fn step_219() -> Unit raise {
  let t1152 = @meson.meson_tac(@list.List([@nums.thm("NOT_SUC")]))
  let t1151 = @simp.rewrite_tac(@list.List([thm_store.get("TWO"), thm_store.get("ONE"), thm_store.get("LT")]))
  let t1149 = @term_syntax.parse_term("(n : Num)")
  let t1150 = @tactics.spec_tac(@term_syntax.parse_term("MOD((n : Num), 2)"), t1149)
  let t1148 = @list.List([
    @simp.simp_tac(@list.List([thm_store.get("DIVISION"), thm_store.get("TWO"), @nums.thm("NOT_SUC")])),
    @tactics.all_tac,
  ])
  let t1147 = @tactics.subgoal_then(@term_syntax.parse_term("MOD((n : Num), 2) < 2"), fn(
    x1144 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1145 = @tactics.mp_tac(x1144)
    fn(
      x1146 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1145(x1146)
    }
  })
  let t1153 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.gen_tac,
              @simp.rewrite_tac(
                @list.List([@equal.gsym(thm_store.get("NOT_EVEN")), thm_store.get("EVEN_MOD")]),
              ),
            ),
            t1147,
          ),
          t1148,
        ),
        t1150,
      ),
      t1151,
    ),
    t1152,
  )
  thm_store.set("ODD_MOD",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(n) == (MOD(n, 2) == 1)"), t1153),
  )
}

///|
/// MOD_2_CASES
fn step_220() -> Unit raise {
  let t1154 = @meson.meson_tac(@list.List([thm_store.get("EVEN_MOD"), thm_store.get("ODD_MOD"), thm_store.get("NOT_ODD")]))
  thm_store.set("MOD_2_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, MOD(n, 2) == (if EVEN(n) { 0 } else { 1 })"),
      t1154,
    ),
  )
}

///|
/// EVEN_MOD_EVEN
fn step_221() -> Unit raise {
  let t1156 = @simp.asm_simp_tac(@list.List([thm_store.get("MOD_EVEN_2")]))
  let t1155 = @simp.rewrite_tac(@list.List([thm_store.get("EVEN_MOD")]))
  let t1157 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1155),
    t1156,
  )
  thm_store.set("EVEN_MOD_EVEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(n) → EVEN(MOD(m, n)) == EVEN(m)"),
      t1157,
    ),
  )
}

///|
/// ODD_MOD_EVEN
fn step_222() -> Unit raise {
  let t1158 = @simp.simp_tac(
    @list.List([@equal.gsym(thm_store.get("NOT_EVEN")), thm_store.get("EVEN_MOD_EVEN")]),
  )
  thm_store.set("ODD_MOD_EVEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, EVEN(n) → ODD(MOD(m, n)) == ODD(m)"),
      t1158,
    ),
  )
}

///|
/// HALF_DOUBLE
fn step_223() -> Unit raise {
  let t1166 = @simp.simp_tac(@list.List([thm_store.get("DIV_MULT"), thm_store.get("TWO"), @nums.thm("NOT_SUC")]))
  let t1167 = @tactics.then_tac(
    @simp.gen_rewrite_tac(
      fn(
        x1165 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(
          x1159 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1160 = @equal.rand_conv(x1159)
          fn(x1161 : @kernel.Term) -> @kernel.Thm raise { s1160(x1161) }
        })(
          (fn(
            x1162 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s1163 = @equal.once_depth_conv(x1162)
            fn(x1164 : @kernel.Term) -> @kernel.Thm raise { s1163(x1164) }
          })(x1165),
        )
      },
      @list.List([thm_store.get("MULT_SYM")]),
    ),
    t1166,
  )
  thm_store.set("HALF_DOUBLE",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, DIV(2 * n, 2) == n) && (∀ n : Num, DIV(n * 2, 2) == n)"),
      t1167,
    ),
  )
}

///|
/// DOUBLE_HALF
fn step_224() -> Unit raise {
  let t1168 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_SYM")]))
  let t1169 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([thm_store.get("EVEN_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("HALF_DOUBLE")]),
    ),
    t1168,
  )
  thm_store.set("DOUBLE_HALF",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, EVEN(n) → 2 * DIV(n, 2) == n) && (∀ n : Num, EVEN(n) → DIV(n, 2) * 2 == n)"),
      t1169,
    ),
  )
}

///|
/// MOD_MULT_RMOD
fn step_225() -> Unit raise {
  let t1179 = @simp.asm_simp_tac(@list.List([thm_store.get("DIVISION")]))
  let t1178 = @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")]))
  let t1177 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_MULT_LCANCEL")]))
  let t1175 = @equal.gsym(thm_store.get("LEFT_ADD_DISTRIB"))
  let t1176 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("MULT_ASSOC")), t1175]))
  let t1174 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) * DIV((p : Num), (n : Num))"))
  let t1173 = @tactics.match_mp_tac(thm_store.get("MOD_EQ"))
  let t1172 = @tactics.conv_tac(@equal.sym_conv)
  let t1171 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO")]))
  let t1170 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1180 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t1170,
                    ),
                    t1171,
                  ),
                  t1172,
                ),
                t1173,
              ),
              t1174,
            ),
            t1176,
          ),
          t1177,
        ),
        @tactics.disj2_tac,
      ),
      t1178,
    ),
    t1179,
  )
  thm_store.set("MOD_MULT_RMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(m * MOD(p, n), n) == MOD(m * p, n)"),
      t1180,
    ),
  )
}

///|
/// MOD_MULT_LMOD
fn step_226() -> Unit raise {
  let t1181 = @simp.simp_tac(@list.List([thm_store.get("MOD_MULT_RMOD")]))
  let t1182 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM")])),
    t1181,
  )
  thm_store.set("MOD_MULT_LMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(MOD(m, n) * p, n) == MOD(m * p, n)"),
      t1182,
    ),
  )
}

///|
/// MOD_MULT_MOD2
fn step_227() -> Unit raise {
  let t1183 = @simp.simp_tac(@list.List([thm_store.get("MOD_MULT_RMOD"), thm_store.get("MOD_MULT_LMOD")]))
  thm_store.set("MOD_MULT_MOD2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(MOD(m, n) * MOD(p, n), n) == MOD(m * p, n)"),
      t1183,
    ),
  )
}

///|
/// MOD_EXP_MOD
fn step_228() -> Unit raise {
  let t1193 = @simp.asm_simp_tac(@list.List([thm_store.get("MOD_MULT_RMOD")]))
  let t1192 = @list.List([
    @tactics.all_tac,
    @simp.asm_rewrite_tac(@list.List([])),
  ])
  let t1191 = @tactics.exists_tac(
    @term_syntax.parse_term("MOD((m : Num) * MOD(EXP(MOD(m, (n : Num)), (p : Num)), n), n)"),
  )
  let t1190 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t1189 = @simp.asm_simp_tac(@list.List([thm_store.get("MOD_MULT_LMOD")]))
  let t1188 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP")]))
  let t1186 = @term_syntax.parse_term("(p : Num)")
  let t1187 = @tactics.spec_tac(@term_syntax.parse_term("(p : Num)"), t1186)
  let t1185 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO")]))
  let t1184 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1194 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.repeat_tac(@tactics.gen_tac),
                        t1184,
                      ),
                      t1185,
                    ),
                    t1187,
                  ),
                  @nums.induct_tac,
                ),
                t1188,
              ),
              t1189,
            ),
            t1190,
          ),
          t1191,
        ),
        @tactics.conj_tac,
      ),
      t1192,
    ),
    t1193,
  )
  thm_store.set("MOD_EXP_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(EXP(MOD(m, n), p), n) == MOD(EXP(m, p), n)"),
      t1194,
    ),
  )
}

///|
/// MOD_MULT_ADD
fn step_229() -> Unit raise {
  let t1201 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("RIGHT_ADD_DISTRIB"),
      @equal.gsym(thm_store.get("ADD_ASSOC")),
      thm_store.get("EQ_ADD_LCANCEL"),
      thm_store.get("DIVISION"),
    ]),
  )
  let t1200 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) + DIV((p : Num), (n : Num))"))
  let t1199 = @tactics.match_mp_tac(thm_store.get("MOD_UNIQ"))
  let t1198 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("ADD_CLAUSES")]))
  let t1197 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1195 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1196 = @list.List([
    @simp.simp_tac(@list.List([thm_store.get("MULT_AC"), thm_store.get("ADD_AC")])),
    t1195,
  ])
  let t1202 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.match_mp_tac(
                  @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) && p → p && q")),
                ),
                @tactics.conj_tac,
              ),
              t1196,
            ),
            t1197,
          ),
          t1198,
        ),
        t1199,
      ),
      t1200,
    ),
    t1201,
  )
  thm_store.set("MOD_MULT_ADD",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(m * n + p, n) == MOD(p, n)) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(n * m + p, n) == MOD(p, n)) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(p + m * n, n) == MOD(p, n)) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(p + n * m, n) == MOD(p, n))"),
      t1202,
    ),
  )
}

///|
/// DIV_MULT_ADD
fn step_230() -> Unit raise {
  let t1208 = @meson.asm_meson_tac(@list.List([thm_store.get("DIVISION")]))
  let t1207 = @simp.rewrite_tac(
    @list.List([thm_store.get("RIGHT_ADD_DISTRIB"), @equal.gsym(thm_store.get("ADD_ASSOC"))]),
  )
  let t1206 = @tactics.exists_tac(@term_syntax.parse_term("MOD((b : Num), (n : Num))"))
  let t1205 = @tactics.match_mp_tac(thm_store.get("DIV_UNIQ"))
  let t1203 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1204 = @list.List([
    @simp.simp_tac(@list.List([thm_store.get("MULT_AC"), thm_store.get("ADD_AC")])),
    t1203,
  ])
  let t1209 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.match_mp_tac(
                @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) && p → p && q")),
              ),
              @tactics.conj_tac,
            ),
            t1204,
          ),
          t1205,
        ),
        t1206,
      ),
      t1207,
    ),
    t1208,
  )
  thm_store.set("DIV_MULT_ADD",
    @tactics.prove(
      @term_syntax.parse_term("(∀ a : Num, ∀ b : Num, ∀ n : Num, !(n == 0) → DIV(a * n + b, n) == a + DIV(b, n)) && (∀ a : Num, ∀ b : Num, ∀ n : Num, !(n == 0) → DIV(n * a + b, n) == a + DIV(b, n)) && (∀ a : Num, ∀ b : Num, ∀ n : Num, !(n == 0) → DIV(b + a * n, n) == DIV(b, n) + a) && (∀ a : Num, ∀ b : Num, ∀ n : Num, !(n == 0) → DIV(b + n * a, n) == DIV(b, n) + a)"),
      t1209,
    ),
  )
}

///|
/// MOD_ADD_MOD
fn step_231() -> Unit raise {
  let t1218 = @simp.asm_simp_tac(@list.List([thm_store.get("DIVISION")]))
  let t1216 = @term_syntax.parse_term("(a : Num) + (b : Num) + ((c : Num) + (d : Num)) == c + a + (d + b)")
  let t1217 = @simp.once_rewrite_tac(
    @list.List([@theorems.ac(thm_store.get("ADD_AC"))(t1216)]),
  )
  let t1215 = @simp.rewrite_tac(@list.List([thm_store.get("RIGHT_ADD_DISTRIB")]))
  let t1214 = @tactics.exists_tac(@term_syntax.parse_term("DIV((a : Num), (n : Num)) + DIV((b : Num), n)"))
  let t1213 = @tactics.match_mp_tac(thm_store.get("MOD_EQ"))
  let t1212 = @tactics.conv_tac(@equal.sym_conv)
  let t1211 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO")]))
  let t1210 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1219 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.repeat_tac(@tactics.gen_tac),
                    t1210,
                  ),
                  t1211,
                ),
                t1212,
              ),
              t1213,
            ),
            t1214,
          ),
          t1215,
        ),
        t1217,
      ),
      @tactics.binop_tac,
    ),
    t1218,
  )
  thm_store.set("MOD_ADD_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, MOD(MOD(a, n) + MOD(b, n), n) == MOD(a + b, n)"),
      t1219,
    ),
  )
}

///|
/// DIV_ADD_MOD
fn step_232() -> Unit raise {
  let t1259 = @simp.rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t1258 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EQ_ADD_RCANCEL"), thm_store.get("EQ_ADD_LCANCEL"), thm_store.get("EQ_MULT_RCANCEL")]),
  )
  let t1257 = @tactics.disch_then(fn(
    x1254 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let th_2 = x1254
    let t1256 = @tactics.mp_tac(th_2)
    @tactics.then_tac(
      @tactics.then_tac(@tactics.eq_tac, @tactics.disch_tac),
      t1256,
    )
  })
  let t1253 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("RIGHT_ADD_DISTRIB"))]))
  let t1251 = @term_syntax.parse_term("(a : Num) + (b : Num) + ((c : Num) + (d : Num)) == a + c + (b + d)")
  let t1252 = @simp.once_rewrite_tac(
    @list.List([@theorems.ac(thm_store.get("ADD_AC"))(t1251)]),
  )
  let t1250 = @tactics.disch_then(fn(
    x1244 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th_1 = x1244
    @simp.gen_rewrite_tac(
      (x1249 : (@kernel.Term) -> @kernel.Thm raise) => {
        @lib.funpow(
          2,
          fn(
            x1246 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s1247 = @equal.land_conv(x1246)
            fn(x1248 : @kernel.Term) -> @kernel.Thm raise { s1247(x1248) }
          },
          x1249,
        )
      },
      @list.List([th_1]),
    )
  })
  let t1243 = @tactics.disch_then(fn(
    x1239 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let th1 = x1239
    @tactics.disch_then(fn(
      x1241 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      let th2 = x1241
      @tactics.mp_tac(
        @kernel.mk_comb_rule(
          @equal.ap_term(@term_syntax.parse_term("op_plus"), th2),
          th1,
        ),
      )
    })
  })
  let t1238 = @tactics.disch_then(fn(
    x1226 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x1226
    let t1236 = @term_syntax.parse_term("(b : Num)")
    let t1237 = @term_syntax.parse_term("(a : Num)")
    @tactics.map_every(
      fn(
        x1235 : @kernel.Term,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) raise {
        (fn(
          x1231 : @kernel.Thm,
        ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise) raise {
          (fn(
            x1228 : @kernel.Thm,
          ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
            (
              @list.List[@kernel.Term],
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
            ),
            @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
            (
              (
                @list.List[(Int64, @kernel.Term)],
                @list.List[(@kernel.Term, @kernel.Term)],
                @list.List[(@kernel.HolType, @kernel.HolType)],
              ),
              @list.List[@kernel.Thm],
            ) -> @kernel.Thm raise,
          ) raise) {
            let s1229 = @tactics.mp_tac(x1228)
            fn(
              x1230 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
            ) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise {
              s1229(x1230)
            }
          })(@bool.conjunct1(x1231))
        })(
          (fn(x1234 : @kernel.Term) -> @kernel.Thm raise {
            (fn(
              x1232 : @kernel.Term,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) {
              fn(x1233 : @kernel.Thm) -> @kernel.Thm raise {
                @bool.spec(x1232, x1233)
              }
            })(x1234)(th)
          })(x1235),
        )
      },
      @list.List([@term_syntax.parse_term("(a : Num) + (b : Num)"), t1237, t1236]),
    )
  })
  let t1223 = @drule.match_mp(thm_store.get("DIVISION"))
  let t1225 = @tactics.first_assum(fn(
    x1224 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x1220 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s1221 = @tactics.mp_tac(x1220)
      fn(
        x1222 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s1221(x1222)
      }
    })(t1223(x1224))
  })
  let t1260 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.repeat_tac(@tactics.strip_tac),
                    t1225,
                  ),
                  t1238,
                ),
                t1243,
              ),
              t1250,
            ),
            t1252,
          ),
          t1253,
        ),
        t1257,
      ),
      t1258,
    ),
    t1259,
  )
  thm_store.set("DIV_ADD_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ n : Num, !(n == 0) → (MOD(a + b, n) == MOD(a, n) + MOD(b, n)) == (DIV(a + b, n) == DIV(a, n) + DIV(b, n))"),
      t1260,
    ),
  )
}

///|
/// MOD_ADD_EQ_EQ
fn step_233() -> Unit raise {
  let t1261 = @meson.meson_tac(
    @list.List([thm_store.get("MOD_ZERO"), thm_store.get("MOD_EQ_SELF"), thm_store.get("MOD_ADD_MOD")]),
  )
  thm_store.set("MOD_ADD_EQ_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ x : Num, ∀ y : Num, (MOD(x + y, n) == MOD(x, n) + MOD(y, n)) == (n == 0 || MOD(x, n) + MOD(y, n) < n)"),
      t1261,
    ),
  )
}

///|
/// DIV_ADD_EQ_EQ
fn step_234() -> Unit raise {
  let t1262 = @metis.metis_tac(
    @list.List([thm_store.get("DIV_ZERO"), thm_store.get("ADD_CLAUSES"), thm_store.get("DIV_ADD_MOD"), thm_store.get("MOD_ADD_EQ_EQ")]),
  )
  thm_store.set("DIV_ADD_EQ_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ x : Num, ∀ y : Num, (DIV(x + y, n) == DIV(x, n) + DIV(y, n)) == (n == 0 || MOD(x, n) + MOD(y, n) < n)"),
      t1262,
    ),
  )
}

///|
/// DIV_ADD_EQ
fn step_235() -> Unit raise {
  let t1263 = @simp.simp_tac(@list.List([thm_store.get("DIV_ADD_EQ_EQ")]))
  thm_store.set("DIV_ADD_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ x : Num, ∀ y : Num, MOD(x, n) + MOD(y, n) < n → DIV(x + y, n) == DIV(x, n) + DIV(y, n)"),
      t1263,
    ),
  )
}

///|
/// MOD_ADD_EQ
fn step_236() -> Unit raise {
  let t1264 = @simp.simp_tac(@list.List([thm_store.get("MOD_ADD_EQ_EQ")]))
  thm_store.set("MOD_ADD_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ x : Num, ∀ y : Num, MOD(x, n) + MOD(y, n) < n → MOD(x + y, n) == MOD(x, n) + MOD(y, n)"),
      t1264,
    ),
  )
}

///|
/// DIV_REFL
fn step_237() -> Unit raise {
  let t1274 = @simp.rewrite_tac(@list.List([thm_store.get("LT_0")]))
  let t1272 = @term_syntax.parse_term("(n : Num)")
  let t1273 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1272)
  let t1271 = @tactics.pop_assum(fn(
    x1268 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1269 = @tactics.mp_tac(x1268)
    fn(
      x1270 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1269(x1270)
    }
  })
  let t1267 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES"), thm_store.get("MULT_CLAUSES")]))
  let t1266 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1265 = @tactics.match_mp_tac(thm_store.get("DIV_UNIQ"))
  let t1275 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1265),
              t1266,
            ),
            t1267,
          ),
          t1271,
        ),
        t1273,
      ),
      @nums.induct_tac,
    ),
    t1274,
  )
  thm_store.set("DIV_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → DIV(n, n) == 1"), t1275),
  )
}

///|
/// MOD_LE
fn step_238() -> Unit raise {
  let t1285 = @simp.rewrite_tac(@list.List([thm_store.get("LE_ADD")]))
  let t1284 = @simp.once_rewrite_tac(@list.List([thm_store.get("ADD_SYM")]))
  let t1283 = @tactics.first_assum(fn(
    x1278 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x1278
    @simp.gen_rewrite_tac(
      fn(
        x1280 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1281 = @equal.rand_conv(x1280)
        fn(x1282 : @kernel.Term) -> @kernel.Thm raise { s1281(x1282) }
      },
      @list.List([@drule.match_mp(thm_store.get("DIVISION"))(th)]),
    )
  })
  let t1277 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO"), thm_store.get("LE_REFL")]))
  let t1276 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1286 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1276),
          t1277,
        ),
        t1283,
      ),
      t1284,
    ),
    t1285,
  )
  thm_store.set("MOD_LE", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, MOD(m, n) <= m"), t1286))
}

///|
/// DIV_MONO2
fn step_239() -> Unit raise {
  let t1294 = @meson.asm_meson_tac(@list.List([thm_store.get("LE_ADD"), thm_store.get("LE")]))
  let t1292 = @term_syntax.parse_term("(m : Num)")
  let t1293 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t1292]), thm_store.get("DIVISION")),
  )
  let t1291 = @simp.once_rewrite_tac(@list.List([thm_store.get("MULT_SYM")]))
  let t1290 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LE_MULT_RCANCEL")]))
  let t1289 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) * DIV((n : Num), m)"))
  let t1288 = @tactics.match_mp_tac(thm_store.get("LE_TRANS"))
  let t1287 = @simp.asm_simp_tac(@list.List([thm_store.get("LE_RDIV_EQ")]))
  let t1295 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1287),
              t1288,
            ),
            t1289,
          ),
          t1290,
        ),
        t1291,
      ),
      t1293,
    ),
    t1294,
  )
  thm_store.set("DIV_MONO2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, !(p == 0) && p <= m → DIV(n, m) <= DIV(n, p)"),
      t1295,
    ),
  )
}

///|
/// DIV_LE_EXCLUSION
fn step_240() -> Unit raise {
  let t1307 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ADD1")), thm_store.get("LT_SUC_LE")]))
  let t1306 = @simp.asm_simp_tac(
    @list.List([thm_store.get("LE_MULT_LCANCEL"), thm_store.get("LT_MULT_RCANCEL"), thm_store.get("LE_RDIV_EQ")]),
  )
  let t1305 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1304 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("LET_TRANS"), thm_store.get("MULT_AC")])),
    @tactics.all_tac,
  ])
  let t1303 = @tactics.subgoal_then(
    @term_syntax.parse_term("(b : Num) * ((d : Num) * (k : Num)) <= b * (c : Num) → b * k * d < ((a : Num) + 1) * d"),
    fn(
      x1300 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s1301 = @tactics.mp_tac(x1300)
      fn(
        x1302 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s1301(x1302)
      }
    },
  )
  let t1299 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1298 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("LE_REFL")]),
      @term_syntax.parse_term("(∀ k : Num, k <= (a : Num) → k <= (b : Num)) → a <= b"),
    ),
  )
  let t1297 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LT")]))
  let t1296 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t1308 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t1296,
                    ),
                    t1297,
                  ),
                  @tactics.strip_tac,
                ),
                t1298,
              ),
              t1299,
            ),
            t1303,
          ),
          t1304,
        ),
        t1305,
      ),
      t1306,
    ),
    t1307,
  )
  thm_store.set("DIV_LE_EXCLUSION",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ c : Num, ∀ d : Num, !(b == 0) && b * c < (a + 1) * d → DIV(c, d) <= DIV(a, b)"),
      t1308,
    ),
  )
}

///|
/// DIV_EQ_EXCLUSION
fn step_241() -> Unit raise {
  let t1313 = @meson.asm_meson_tac(
    @list.List([thm_store.get("MULT_SYM"), thm_store.get("LE_ANTISYM"), thm_store.get("DIV_LE_EXCLUSION")]),
  )
  let t1312 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LT")]))
  let t1311 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t1310 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("LT")]))
  let t1309 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == 0"))
  let t1314 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1309),
          t1310,
        ),
        t1311,
      ),
      t1312,
    ),
    t1313,
  )
  thm_store.set("DIV_EQ_EXCLUSION",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ c : Num, ∀ d : Num, b * c < (a + 1) * d && a * d < (c + 1) * b → DIV(a, b) == DIV(c, d)"),
      t1314,
    ),
  )
}

///|
/// MULT_DIV_LE
fn step_242() -> Unit raise {
  let t1338 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_AC"), thm_store.get("LE_ADD")]))
  let t1337 = @simp.rewrite_tac(@list.List([thm_store.get("LEFT_ADD_DISTRIB")]))
  let t1336 = @tactics.disch_then(fn(
    x1327 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    let th = x1327
    @simp.gen_rewrite_tac(
      fn(
        x1335 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(
          x1329 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1330 = @equal.rand_conv(x1329)
          fn(x1331 : @kernel.Term) -> @kernel.Thm raise { s1330(x1331) }
        })(
          (fn(
            x1332 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s1333 = @equal.rand_conv(x1332)
            fn(x1334 : @kernel.Term) -> @kernel.Thm raise { s1333(x1334) }
          })(x1335),
        )
      },
      @list.List([@bool.conjunct1(th)]),
    )
  })
  let t1324 = @drule.match_mp(thm_store.get("DIVISION"))
  let t1321 = @term_syntax.parse_term("(n : Num)")
  let t1326 = @tactics.first_assum(fn(
    x1325 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    (fn(
      x1323 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      (fn(
        x1318 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s1319 = @tactics.mp_tac(x1318)
        fn(
          x1320 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s1319(x1320)
        }
      })(((x1322 : @kernel.Thm) => @bool.spec(t1321, x1322))(x1323))
    })(t1324(x1325))
  })
  let t1317 = @simp.asm_simp_tac(@list.List([thm_store.get("LE_RDIV_EQ")]))
  let t1316 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("LE_REFL"), thm_store.get("DIV_ZERO"), thm_store.get("MULT_CLAUSES")]),
  )
  let t1315 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1339 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1315),
              t1316,
            ),
            t1317,
          ),
          t1326,
        ),
        t1336,
      ),
      t1337,
    ),
    t1338,
  )
  thm_store.set("MULT_DIV_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m * DIV(n, p) <= DIV(m * n, p)"),
      t1339,
    ),
  )
}

///|
/// DIV_DIV
fn step_243() -> Unit raise {
  let t1347 = @simp.asm_simp_tac(
    @list.List([thm_store.get("LE_RDIV_EQ"), thm_store.get("MULT_EQ_0"), thm_store.get("MULT_ASSOC")]),
  )
  let t1346 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("LE_ANTISYM")]),
      @term_syntax.parse_term("(∀ k : Num, (k <= (m : Num)) == (k <= (n : Num))) → m == n"),
    ),
  )
  let t1345 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1344 = @simp.rewrite_tac(
    @list.List([thm_store.get("MULT_EQ_0"), @class.thm("DE_MORGAN_THM")]),
  )
  let t1343 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("DIV_0"), thm_store.get("MULT_CLAUSES"), thm_store.get("DIV_ZERO")]),
  )
  let t1342 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1341 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("DIV_ZERO")]))
  let t1340 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1348 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1340),
                t1341,
              ),
              t1342,
            ),
            t1343,
          ),
          t1344,
        ),
        t1345,
      ),
      t1346,
    ),
    t1347,
  )
  thm_store.set("DIV_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, DIV(DIV(m, n), p) == DIV(m, n * p)"),
      t1348,
    ),
  )
}

///|
/// DIV_MOD
fn step_244() -> Unit raise {
  let t1364 = @meson.meson_tac(
    @list.List([thm_store.get("ADD_SYM"), thm_store.get("MULT_SYM"), thm_store.get("LE_ADD_RCANCEL")]),
  )
  let t1363 = @simp.rewrite_tac(@list.List([thm_store.get("MULT_AC")]))
  let t1360 = @simp.asm_simp_tac(
    @list.List([thm_store.get("LE_RDIV_EQ"), thm_store.get("MULT_EQ_0"), thm_store.get("DIV_DIV"), thm_store.get("LEFT_ADD_DISTRIB")]),
  )
  let t1359 = @term_syntax.parse_term("(n : Num) * (p : Num)")
  let t1361 = @tactics.then_tac(
    @tactics.mp_tac(
      @bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t1359]), thm_store.get("DIVISION")),
    ),
    t1360,
  )
  let t1358 = @simp.asm_rewrite_tac(@list.List([]))
  let t1357 = @term_syntax.parse_term("(p : Num)")
  let t1362 = @list.List([
    @tactics.then_tac(
      @tactics.mp_tac(
        @bool.specl(
          @list.List([@term_syntax.parse_term("DIV((m : Num), (n : Num))"), t1357]),
          thm_store.get("DIVISION"),
        ),
      ),
      t1358,
    ),
    t1361,
  ])
  let t1356 = @tactics.exists_tac(
    @term_syntax.parse_term("(k : Num) + (p : Num) * DIV(DIV((m : Num), (n : Num)), p) <= DIV(m, n)"),
  )
  let t1355 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t1354 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1353 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("LE_ANTISYM")]),
      @term_syntax.parse_term("(∀ k : Num, (k <= (m : Num)) == (k <= (n : Num))) → m == n"),
    ),
  )
  let t1352 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MOD_0"), thm_store.get("MULT_CLAUSES"), thm_store.get("DIV_ZERO")]),
  )
  let t1351 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1350 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MOD_ZERO"), thm_store.get("MULT_CLAUSES")]))
  let t1349 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1365 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.repeat_tac(@tactics.gen_tac),
                          t1349,
                        ),
                        t1350,
                      ),
                      t1351,
                    ),
                    t1352,
                  ),
                  t1353,
                ),
                t1354,
              ),
              t1355,
            ),
            t1356,
          ),
          @tactics.conj_tac,
        ),
        t1362,
      ),
      t1363,
    ),
    t1364,
  )
  thm_store.set("DIV_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(DIV(m, n), p) == DIV(MOD(m, n * p), n)"),
      t1365,
    ),
  )
}

///|
/// MOD_MULT_MOD
fn step_245() -> Unit raise {
  let t1378 = @simp.rewrite_tac(@list.List([thm_store.get("DIVISION_SIMP")]))
  let t1376 = @equal.gsym(thm_store.get("DIV_DIV"))
  let t1377 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("LEFT_ADD_DISTRIB")), thm_store.get("ADD_ASSOC"), t1376]),
  )
  let t1374 = @term_syntax.parse_term("(d : Num) * ((n : Num) * (p : Num)) == n * (d * p)")
  let t1375 = @simp.rewrite_tac(@list.List([@theorems.ac(thm_store.get("MULT_AC"))(t1374)]))
  let t1373 = @simp.rewrite_tac(@list.List([thm_store.get("DIVISION_SIMP"), thm_store.get("DIV_DIV")]))
  let t1372 = @tactics.exists_tac(@term_syntax.parse_term("DIV(DIV((m : Num), (n : Num)), (p : Num)) * (n * p)"))
  let t1371 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("EQ_ADD_LCANCEL")]),
      @term_syntax.parse_term("(∃ a : Num, a + (x : Num) == a + (y : Num)) → x == y"),
    ),
  )
  let t1369 = @metis.asm_metis_tac(@list.List([thm_store.get("DIVISION"), thm_store.get("MULT_SYM")]))
  let t1370 = @list.List([
    @tactics.then_tac(
      @simp.asm_rewrite_tac(@list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("MOD_ZERO")])),
      t1369,
    ),
    @tactics.all_tac,
  ])
  let t1368 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1367 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MULT_CLAUSES"), thm_store.get("MOD_ZERO"), thm_store.get("ADD_CLAUSES")]),
  )
  let t1366 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1379 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t1366,
                    ),
                    t1367,
                  ),
                  t1368,
                ),
                t1370,
              ),
              t1371,
            ),
            t1372,
          ),
          t1373,
        ),
        t1375,
      ),
      t1377,
    ),
    t1378,
  )
  thm_store.set("MOD_MULT_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MOD(m, n * p) == n * MOD(DIV(m, n), p) + MOD(m, n)"),
      t1379,
    ),
  )
}

///|
/// MOD_MOD_EXP_MIN
fn step_246() -> Unit raise {
  let t1406 = @simp.asm_simp_tac(
    @list.List([thm_store.get("EXP_ADD"), thm_store.get("MOD_MOD"), thm_store.get("MULT_EQ_0"), thm_store.get("EXP_EQ_0")]),
  )
  let t1407 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("LE_CASES"), thm_store.get("LE_EXISTS")])),
    t1406,
  ])
  let t1405 = @tactics.choose_then(fn(
    x1402 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1403 = @tactics.subst1_tac(x1402)
    fn(
      x1404 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1403(x1404)
    }
  })
  let t1408 = @tactics.thenl(
    @tactics.subgoal_then(@term_syntax.parse_term("∃ d : Num, (m : Num) == (n : Num) + d"), t1405),
    t1407,
  )
  let t1401 = @simp.asm_simp_tac(
    @list.List([thm_store.get("DIVISION"), thm_store.get("EXP_EQ_0"), thm_store.get("LE_EXP"), thm_store.get("LE_ADD")]),
  )
  let t1400 = @tactics.exists_tac(@term_syntax.parse_term("EXP((p : Num), (m : Num))"))
  let t1399 = @tactics.match_mp_tac(thm_store.get("LTE_TRANS"))
  let t1398 = @tactics.match_mp_tac(thm_store.get("MOD_LT"))
  let t1395 = @simp.gen_rewrite_rule(
    fn(
      x1394 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1394
    },
    @list.List([thm_store.get("LE_EXISTS")]),
  )
  let t1396 = @tactics.choose_then(fn(
    x1391 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1392 = @tactics.subst1_tac(x1391)
    fn(
      x1393 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1392(x1393)
    }
  })
  let t1409 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.first_x_assum(fn(
              x1397 : @kernel.Thm,
            ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
              (
                @list.List[@kernel.Term],
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
              ),
              @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
              (
                (
                  @list.List[(Int64, @kernel.Term)],
                  @list.List[(@kernel.Term, @kernel.Term)],
                  @list.List[(@kernel.HolType, @kernel.HolType)],
                ),
                @list.List[@kernel.Thm],
              ) -> @kernel.Thm raise,
            ) raise) raise {
              t1396(t1395(x1397))
            }),
            t1398,
          ),
          t1399,
        ),
        t1400,
      ),
      t1401,
    ),
    t1408,
  ])
  let t1390 = @simp.asm_rewrite_tac(@list.List([]))
  let t1389 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t1387 = @simp.rewrite_tac(@list.List([thm_store.get("MIN")]))
  let t1386 = @meson.asm_meson_tac(@list.List([thm_store.get("LE")]))
  let t1385 = @simp.asm_rewrite_tac(@list.List([]))
  let t1384 = @simp.asm_rewrite_tac(@list.List([]))
  let t1383 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t1382 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MOD_ZERO"), thm_store.get("MOD_1"), thm_store.get("MOD_0"), thm_store.get("LE_0")]),
  )
  let t1381 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t1388 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @simp.asm_rewrite_tac(@list.List([thm_store.get("EXP_ZERO"), thm_store.get("MIN")])),
                  t1381,
                ),
                t1382,
              ),
              t1383,
            ),
            t1384,
          ),
          @class.cond_cases_tac,
        ),
        t1385,
      ),
      t1386,
    ),
    t1387,
  ])
  let t1380 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1410 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1380),
          t1388,
        ),
        t1389,
      ),
      t1390,
    ),
    t1409,
  )
  thm_store.set("MOD_MOD_EXP_MIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ p : Num, ∀ m : Num, ∀ n : Num, MOD(MOD(x, EXP(p, m)), EXP(p, n)) == MOD(x, EXP(p, MIN(m, n)))"),
      t1410,
    ),
  )
}

///|
/// DIV_EXP, MOD_EXP
fn step_247() -> Unit raise {
  let t1421 = @equal.gsym(thm_store.get("NOT_LE"))
  let t1422 = @simp.asm_rewrite_tac(@list.List([@equal.sym(thm_store.get("ONE")), t1421]))
  let t1420 = @simp.rewrite_tac(
    @list.List([thm_store.get("LT"), @equal.gsym(thm_store.get("NOT_LT")), thm_store.get("ONE"), thm_store.get("TWO")]),
  )
  let t1419 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("EXP_ONE"), thm_store.get("ADD_CLAUSES"), thm_store.get("MULT_CLAUSES"), thm_store.get("LT_EXP")]),
  )
  let t1418 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 1"))
  let t1417 = @simp.asm_simp_tac(
    @list.List([@equal.gsym(thm_store.get("EXP_ADD")), thm_store.get("EXP_LT_0"), thm_store.get("SUB_ADD"), thm_store.get("ADD_CLAUSES")]),
  )
  let t1416 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) <= (n : Num)"))
  let t1415 = @tactics.match_mp_tac(thm_store.get("DIVMOD_UNIQ"))
  let t1414 = @simp.asm_rewrite_tac(@list.List([]))
  let t1413 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t1412 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1423 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @simp.rewrite_tac(
                        @list.List([@theorems.thm("AND_FORALL_THM")]),
                      ),
                      t1412,
                    ),
                    t1413,
                  ),
                  t1414,
                ),
                t1415,
              ),
              t1416,
            ),
            t1417,
          ),
          t1418,
        ),
        t1419,
      ),
      t1420,
    ),
    t1422,
  )
  let t1424 = (
    @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, ∀ p : Num, !(m == 0) → DIV(EXP(m, n), EXP(m, p)) == (if p <= n { EXP(m, n - p) } else { if m == 1 { 1 } else { 0 } })) && (∀ m : Num, ∀ n : Num, ∀ p : Num, !(m == 0) → MOD(EXP(m, n), EXP(m, p)) == (if p <= n || m == 1 { 0 } else { EXP(m, n) }))"),
    t1423,
  )
  let (div_exp, mod_exp) = @bool.conj_pair(
    (fn(
      x1411 : (
        @kernel.Term,
        ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise,
      ),
    ) -> @kernel.Thm raise {
      @tactics.prove(x1411.0, x1411.1)
    })(t1424),
  )
  thm_store.set("DIV_EXP", div_exp)
  thm_store.set("MOD_EXP", mod_exp)
}

///|
/// FORALL_LT_MOD_THM
fn step_248() -> Unit raise {
  let t1425 = @meson.meson_tac(@list.List([thm_store.get("LT"), thm_store.get("MOD_EQ_SELF"), thm_store.get("MOD_LT_EQ")]))
  thm_store.set("FORALL_LT_MOD_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, (∀ a : Num, a < n → P(a)) == (n == 0 || (∀ a : Num, P(MOD(a, n))))"),
      t1425,
    ),
  )
}

///|
/// FORALL_MOD_THM
fn step_249() -> Unit raise {
  let t1426 = @simp.simp_tac(@list.List([thm_store.get("FORALL_LT_MOD_THM")]))
  thm_store.set("FORALL_MOD_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, !(n == 0) → (∀ a : Num, P(MOD(a, n))) == (∀ a : Num, a < n → P(a))"),
      t1426,
    ),
  )
}

///|
/// EXISTS_LT_MOD_THM
fn step_250() -> Unit raise {
  let t1427 = @meson.meson_tac(@list.List([thm_store.get("LT"), thm_store.get("MOD_EQ_SELF"), thm_store.get("MOD_LT_EQ")]))
  thm_store.set("EXISTS_LT_MOD_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, (∃ a : Num, a < n && P(a)) == (!(n == 0) && (∃ a : Num, P(MOD(a, n))))"),
      t1427,
    ),
  )
}

///|
/// EXISTS_MOD_THM
fn step_251() -> Unit raise {
  let t1428 = @simp.simp_tac(@list.List([thm_store.get("EXISTS_LT_MOD_THM")]))
  thm_store.set("EXISTS_MOD_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, !(n == 0) → (∃ a : Num, P(MOD(a, n))) == (∃ a : Num, a < n && P(a))"),
      t1428,
    ),
  )
}

///|
/// PRE_ELIM_THM
fn step_252() -> Unit raise {
  let t1431 = @meson.meson_tac(@list.List([]))
  let t1430 = @simp.rewrite_tac(
    @list.List([@nums.thm("NOT_SUC"), @nums.thm("SUC_INJ"), thm_store.get("PRE")]),
  )
  let t1429 = @term_syntax.parse_term("(n : Num)")
  let t1432 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1429),
        @nums.induct_tac,
      ),
      t1430,
    ),
    t1431,
  )
  thm_store.set("PRE_ELIM_THM",
    @tactics.prove(
      @term_syntax.parse_term("(P : (Num) -> Bool)(PRE((n : Num))) == (∀ m : Num, n == SUC(m) || m == 0 && n == 0 → P(m))"),
      t1432,
    ),
  )
}

///|
/// PRE_ELIM_THM'
fn step_253() -> Unit raise {
  let t1434 = @meson.meson_tac(@list.List([]))
  let t1433 = @term_syntax.parse_term("(P : (Num) -> Bool)")
  let t1435 = @tactics.then_tac(
    @tactics.mp_tac(
      @kernel.inst_rule(
        @list.List([(@term_syntax.parse_term("(x : Num) => !(P : (Num) -> Bool)(x)"), t1433)]),
        thm_store.get("PRE_ELIM_THM"),
      ),
    ),
    t1434,
  )
  thm_store.set("PRE_ELIM_THM'",
    @tactics.prove(
      @term_syntax.parse_term("(P : (Num) -> Bool)(PRE((n : Num))) == (∃ m : Num, (n == SUC(m) || m == 0 && n == 0) && P(m))"),
      t1435,
    ),
  )
}

///|
/// SUB_ELIM_THM
fn step_254() -> Unit raise {
  let t1446 = @meson.meson_tac(@list.List([]))
  let t1445 = @simp.simp_tac(
    @list.List([thm_store.get("ADD_SUB2"), @equal.gsym(thm_store.get("NOT_LE")), thm_store.get("LE_ADD"), thm_store.get("EQ_ADD_LCANCEL")]),
  )
  let t1441 = @simp.rewrite_rule(@list.List([thm_store.get("LE_EXISTS")]))
  let t1442 = @tactics.x_choose_then(@term_syntax.parse_term("(e : Num)"))(fn(
    x1438 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1439 = @tactics.subst1_tac(x1438)
    fn(
      x1440 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1439(x1440)
    }
  })
  let t1444 = @tactics.first_assum(fn(
    x1443 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise {
    t1442(t1441(x1443))
  })
  let t1437 = @list.List([
    @meson.asm_meson_tac(
      @list.List([thm_store.get("NOT_LT"), thm_store.get("SUB_EQ_0"), thm_store.get("LT_IMP_LE"), thm_store.get("LE_ADD")]),
    ),
    @tactics.all_tac,
  ])
  let t1436 = @term_syntax.parse_term("(b : Num)")
  let t1447 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.disj_cases_tac(
            @bool.specl(
              @list.List([@term_syntax.parse_term("(a : Num)"), t1436]),
              thm_store.get("LTE_CASES"),
            ),
          ),
          t1437,
        ),
        t1444,
      ),
      t1445,
    ),
    t1446,
  )
  thm_store.set("SUB_ELIM_THM",
    @tactics.prove(
      @term_syntax.parse_term("(P : (Num) -> Bool)((a : Num) - (b : Num)) == (∀ d : Num, a == b + d || a < b && d == 0 → P(d))"),
      t1447,
    ),
  )
}

///|
/// SUB_ELIM_THM'
fn step_255() -> Unit raise {
  let t1449 = @meson.meson_tac(@list.List([]))
  let t1448 = @term_syntax.parse_term("(P : (Num) -> Bool)")
  let t1450 = @tactics.then_tac(
    @tactics.mp_tac(
      @kernel.inst_rule(
        @list.List([(@term_syntax.parse_term("(x : Num) => !(P : (Num) -> Bool)(x)"), t1448)]),
        thm_store.get("SUB_ELIM_THM"),
      ),
    ),
    t1449,
  )
  thm_store.set("SUB_ELIM_THM'",
    @tactics.prove(
      @term_syntax.parse_term("(P : (Num) -> Bool)((a : Num) - (b : Num)) == (∃ d : Num, (a == b + d || a < b && d == 0) && P(d))"),
      t1450,
    ),
  )
}

///|
/// DIVMOD_ELIM_THM
fn step_256() -> Unit raise {
  let t1457 = @meson.meson_tac(@list.List([thm_store.get("DIVMOD_UNIQ")]))
  let t1455 = @drule.match_mp(thm_store.get("DIVISION"))
  let t1458 = @tactics.then_tac(
    @tactics.first_assum(fn(
      x1456 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) raise {
      (fn(
        x1452 : @kernel.Thm,
      ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise) {
        let s1453 = @tactics.mp_tac(x1452)
        fn(
          x1454 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
        ) -> (
          (
            @list.List[@kernel.Term],
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
          ),
          @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
          (
            (
              @list.List[(Int64, @kernel.Term)],
              @list.List[(@kernel.Term, @kernel.Term)],
              @list.List[(@kernel.HolType, @kernel.HolType)],
            ),
            @list.List[@kernel.Thm],
          ) -> @kernel.Thm raise,
        ) raise {
          s1453(x1454)
        }
      })(t1455(x1456))
    }),
    t1457,
  )
  let t1459 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("DIVISION_0"), thm_store.get("LT")])),
    t1458,
  ])
  let t1451 = @simp.asm_rewrite_tac(@list.List([]))
  let t1460 = @tactics.thenl(
    @tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t1451),
    t1459,
  )
  thm_store.set("DIVMOD_ELIM_THM",
    @tactics.prove(
      @term_syntax.parse_term("(P : (Num, Num) -> Bool)(DIV((m : Num), (n : Num)), MOD(m, n)) == (∀ q : Num, ∀ r : Num, n == 0 && q == 0 && r == m || m == q * n + r && r < n → P(q, r))"),
      t1460,
    ),
  )
}

///|
/// DIVMOD_ELIM_THM'
fn step_257() -> Unit raise {
  let t1462 = @meson.meson_tac(@list.List([]))
  let t1461 = @term_syntax.parse_term("(P : (Num, Num) -> Bool)")
  let t1463 = @tactics.then_tac(
    @tactics.mp_tac(
      @kernel.inst_rule(
        @list.List([(@term_syntax.parse_term("(x : Num) => (y : Num) => !(P : (Num, Num) -> Bool)(x, y)"), t1461)]),
        thm_store.get("DIVMOD_ELIM_THM"),
      ),
    ),
    t1462,
  )
  thm_store.set("DIVMOD_ELIM_THM'",
    @tactics.prove(
      @term_syntax.parse_term("(P : (Num, Num) -> Bool)(DIV((m : Num), (n : Num)), MOD(m, n)) == (∃ q : Num, ∃ r : Num, (n == 0 && q == 0 && r == m || m == q * n + r && r < n) && P(q, r))"),
      t1463,
    ),
  )
}

///|
/// MOD_DOWN_CONV
fn step_258() -> Unit raise {
  let mod_suc_mod = @metis.metis(
    @list.List([thm_store.get("ADD1"), thm_store.get("MOD_ADD_MOD"), thm_store.get("MOD_MOD_REFL")]),
    @term_syntax.parse_term("MOD(SUC(MOD((m : Num), (n : Num))), n) == MOD(SUC(m), n)"),
  )
  let t1465 = @equal.gsym(thm_store.get("MOD_EXP_MOD"))
  let t1466 = @equal.gsym(thm_store.get("MOD_MULT_MOD2"))
  let t1467 = @equal.gsym(thm_store.get("MOD_ADD_MOD"))
  let addmul_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1464 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1464
    },
    @list.List([@equal.gsym(mod_suc_mod), t1467, t1466, t1465]),
  )
  let mod_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1468 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1468
    },
    @list.List([thm_store.get("MOD_MOD_REFL")]),
  )
  let upconv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1469 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1470 = @equal.depth_conv(x1469)
      fn(x1471 : @kernel.Term) -> @kernel.Thm raise { s1470(x1471) }
    },
    @list.List([
      mod_suc_mod,
      thm_store.get("MOD_ADD_MOD"),
      thm_store.get("MOD_MULT_MOD2"),
      thm_store.get("MOD_EXP_MOD"),
      thm_store.get("MOD_MOD_REFL"),
    ]),
  )
  fn downconv(x1472 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1472
    let t1474 = @equal.sub_conv(downconv)
    let t1473 = @equal.thenc(mod_conv, downconv)
    @equal.orelsec(
      @equal.orelsec(
        @equal.thenc(addmul_conv, @equal.land_conv(downconv)),
        t1473,
      ),
      t1474,
    )(tm)
  }
  mod_down_conv_c.set(@equal.thenc(downconv, upconv))
}

///|
let mod_down_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("MOD_DOWN_CONV")

///|
/// `MOD_DOWN_CONV`
pub fn mod_down_conv(x : @kernel.Term) -> @kernel.Thm raise {
  mod_down_conv_c.get()(x)
}

///|
/// NUM_CANCEL_CONV
fn step_259() -> Unit raise {
  let add_tm = @term_syntax.parse_term("op_plus")
  let eq_tm = @term_syntax.parse_term("(op_eq : (Num, Num) -> Bool)")
  let eq_add_lcancel_0_p = @simp.gen_rewrite_rule(
    fn(
      x1488 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      ((x1484 : (@kernel.Term) -> @kernel.Thm raise) => {
        @lib.funpow(
          2,
          fn(
            x1481 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s1482 = @equal.binder_conv(x1481)
            fn(x1483 : @kernel.Term) -> @kernel.Thm raise { s1482(x1483) }
          },
          x1484,
        )
      })(
        (fn(
          x1485 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1486 = @equal.land_conv(x1485)
          fn(x1487 : @kernel.Term) -> @kernel.Thm raise { s1486(x1487) }
        })(x1488),
      )
    },
    @list.List([@theorems.thm("EQ_SYM_EQ")]),
  )(thm_store.get("EQ_ADD_LCANCEL_0"))
  let ac_rule : (@kernel.Term) -> @kernel.Thm raise = @theorems.ac(thm_store.get("ADD_AC"))
  num_cancel_conv_c.set(fn(x1489 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1489
    let (l, r) = @kernel.dest_eq(tm)
    let lats = @lib.sort(
      fn(x1492 : @kernel.Term, x1493 : @kernel.Term) -> Bool raise {
        let s1494 = (fn(
          x1490 : @kernel.Term,
        ) -> ((@kernel.Term) -> Bool raise) {
          fn(x1491 : @kernel.Term) -> Bool {
            Compare::compare(x1490, x1491) <= 0
          }
        })(x1492)
        s1494(x1493)
      },
      @basics.binops(@term_syntax.parse_term("op_plus"), l),
    )
    let rats = @lib.sort(
      fn(x1497 : @kernel.Term, x1498 : @kernel.Term) -> Bool raise {
        let s1499 = (fn(
          x1495 : @kernel.Term,
        ) -> ((@kernel.Term) -> Bool raise) {
          fn(x1496 : @kernel.Term) -> Bool {
            Compare::compare(x1495, x1496) <= 0
          }
        })(x1497)
        s1499(x1498)
      },
      @basics.binops(@term_syntax.parse_term("op_plus"), r),
    )
    let (i_1, lats_p, rats_p) = minter_l(
      @list.List([]),
      @list.List([]),
      @list.List([]),
      lats,
      rats,
    )
    let l_p = @basics.list_mk_binop(add_tm, i_1.concat(lats_p))
    let r_p = @basics.list_mk_binop(add_tm, i_1.concat(rats_p))
    let lth = ac_rule(@basics.mk_eq(l, l_p))
    let rth = ac_rule(@basics.mk_eq(r, r_p))
    let eth = @kernel.mk_comb_rule(@equal.ap_term(eq_tm, lth), rth)
    @simp.gen_rewrite_rule(
      fn(
        x1506 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(
          x1500 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1501 = @equal.rand_conv(x1500)
          fn(x1502 : @kernel.Term) -> @kernel.Thm raise { s1501(x1502) }
        })(
          (fn(
            x1503 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s1504 = @equal.repeatc(x1503)
            fn(x1505 : @kernel.Term) -> @kernel.Thm raise { s1504(x1505) }
          })(x1506),
        )
      },
      @list.List([thm_store.get("EQ_ADD_LCANCEL"), thm_store.get("EQ_ADD_LCANCEL_0"), eq_add_lcancel_0_p]),
    )(eth)
  })
}

///|
let num_cancel_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "NUM_CANCEL_CONV",
)

///|
/// `NUM_CANCEL_CONV`
pub fn num_cancel_conv(x : @kernel.Term) -> @kernel.Thm raise {
  num_cancel_conv_c.get()(x)
}

///|
fn[TA : Compare] minter_l(
  x1475 : @list.List[TA],
  x1476 : @list.List[TA],
  x1477 : @list.List[TA],
  x1478 : @list.List[TA],
  x1479 : @list.List[TA],
) -> (@list.List[TA], @list.List[TA], @list.List[TA]) raise {
  let i = x1475
  let l1_p = x1476
  let l2_p = x1477
  let l1 = x1478
  let l2 = x1479
  if l1 == @list.List([]) {
    (i, l1_p, l2_p.concat(l2))
  } else if l2 == @list.List([]) {
    (i, l1.concat(l1_p), l2_p)
  } else {
    let h1 = @lib.hd(l1)
    let h2 = @lib.hd(l2)
    if h1 == h2 {
      let t1480 = @lib.tl(l2)
      minter_l(i.prepend(h1), l1_p, l2_p, @lib.tl(l1), t1480)
    } else if Compare::compare(h1, h2) < 0 {
      minter_l(i, l1_p.prepend(h1), l2_p, @lib.tl(l1), l2)
    } else {
      minter_l(i, l1_p, l2_p.prepend(h2), l1, @lib.tl(l2))
    }
  }
}

///|
/// LE_IMP
fn step_260() -> Unit raise {
  let pth = @simp.pure_once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(
    thm_store.get("LE_TRANS"),
  )
  le_imp_c.set(fn(x1507 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x1507
    let t1508 = @bool.spec_all(th)
    @bool.gen_all(@drule.match_mp(pth)(t1508))
  })
}

///|
let le_imp_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new(
  "LE_IMP",
)

///|
/// `LE_IMP`
pub fn le_imp(x : @kernel.Thm) -> @kernel.Thm raise {
  le_imp_c.get()(x)
}

///|
/// arith.ml:1770
fn step_261() -> Unit {
  @printer.parse_as_binder("minimal")
}

///|
/// minimal
fn step_262() -> Unit raise {
  thm_store.set("minimal",
    @pair.new_definition(
      @term_syntax.parse_term("(minimal : ((Num) -> Bool) -> Num)((P : (Num) -> Bool)) == select((n : Num) => P(n) && (∀ m : Num, m < n → !P(m)))"),
    ),
  )
}

///|
/// MINIMAL
fn step_263() -> Unit raise {
  let t1510 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("num_WOP"))]))
  let t1509 = @tactics.conv_tac(@equal.rand_conv(@class.select_conv))
  let t1511 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([thm_store.get("minimal")])),
      ),
      t1509,
    ),
    t1510,
  )
  thm_store.set("MINIMAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, (∃ n : Num, P(n)) == (P(minimal(P)) && (∀ m : Num, m < minimal(P) → !P(m)))"),
      t1511,
    ),
  )
}

///|
/// MINIMAL_UNIQUE
fn step_264() -> Unit raise {
  let t1514 = @meson.asm_meson_tac(@list.List([thm_store.get("LT_CASES")]))
  let t1513 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t1512 = @simp.rewrite_tac(@list.List([thm_store.get("minimal")]))
  let t1515 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1512),
      t1513,
    ),
    t1514,
  )
  thm_store.set("MINIMAL_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, P(n) && (∀ m : Num, m < n → !P(m)) → minimal(P) == n"),
      t1515,
    ),
  )
}

///|
/// LE_MINIMAL
fn step_265() -> Unit raise {
  let t1520 = @meson.meson_tac(@list.List([thm_store.get("NOT_LE"), thm_store.get("LE_TRANS")]))
  let t1519 = @simp.gen_rewrite_tac(
    fn(
      x1516 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1517 = @equal.land_conv(x1516)
      fn(x1518 : @kernel.Term) -> @kernel.Thm raise { s1517(x1518) }
    },
    @list.List([thm_store.get("MINIMAL")]),
  )
  let t1521 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1519),
    t1520,
  )
  thm_store.set("LE_MINIMAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, (∃ r : Num, P(r)) → (n <= minimal(P)) == (∀ i : Num, P(i) → n <= i)"),
      t1521,
    ),
  )
}

///|
/// MINIMAL_LE
fn step_266() -> Unit raise {
  let t1524 = @meson.meson_tac(@list.List([]))
  let t1523 = @simp.simp_tac(@list.List([thm_store.get("LE_MINIMAL")]))
  let t1522 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("LE_SUC_LT"))]))
  let t1525 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("NOT_LT"))])),
        t1522,
      ),
      t1523,
    ),
    t1524,
  )
  thm_store.set("MINIMAL_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, (∃ r : Num, P(r)) → (minimal(P) <= n) == (∃ i : Num, i <= n && P(i))"),
      t1525,
    ),
  )
}

///|
/// MINIMAL_UBOUND
fn step_267() -> Unit raise {
  let t1526 = @meson.meson_tac(@list.List([thm_store.get("MINIMAL"), thm_store.get("NOT_LT")]))
  thm_store.set("MINIMAL_UBOUND",
    @tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, P(n) → minimal(P) <= n"), t1526),
  )
}

///|
/// MINIMAL_LBOUND
fn step_268() -> Unit raise {
  let t1527 = @meson.meson_tac(@list.List([thm_store.get("NOT_LT")]))
  let t1528 = @tactics.then_tac(
    @simp.simp_tac(@list.List([thm_store.get("LE_MINIMAL")])),
    t1527,
  )
  thm_store.set("MINIMAL_LBOUND",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ n : Num, (∃ r : Num, P(r)) && (∀ m : Num, m < n → !P(m)) → n <= minimal(P)"),
      t1528,
    ),
  )
}

///|
/// MINIMAL_MONO
fn step_269() -> Unit raise {
  let t1539 = @simp.asm_simp_tac(@list.List([thm_store.get("LE_MINIMAL")]))
  let t1538 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([thm_store.get("LE_TRANS"), thm_store.get("LE_REFL")]),
      @term_syntax.parse_term("(∀ p : Num, p <= (m : Num) → p <= (n : Num)) → m <= n"),
    ),
  )
  let t1537 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1536 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, (Q : (Num) -> Bool)(n)"), fn(
    x1533 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1534 = @tactics.assume_tac(x1533)
    fn(
      x1535 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1534(x1535)
    }
  })
  let t1532 = @tactics.disch_then(
    @tactics.conjuncts_then(fn(
      x1529 : @kernel.Thm,
    ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise) {
      let s1530 = @tactics.assume_tac(x1529)
      fn(
        x1531 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
      ) -> (
        (
          @list.List[@kernel.Term],
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
        ),
        @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
        (
          (
            @list.List[(Int64, @kernel.Term)],
            @list.List[(@kernel.Term, @kernel.Term)],
            @list.List[(@kernel.HolType, @kernel.HolType)],
          ),
          @list.List[@kernel.Thm],
        ) -> @kernel.Thm raise,
      ) raise {
        s1530(x1531)
      }
    }),
  )
  let t1540 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1532),
          t1536,
        ),
        t1537,
      ),
      t1538,
    ),
    t1539,
  )
  thm_store.set("MINIMAL_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ Q : (Num) -> Bool, (∃ n : Num, P(n)) && (∀ n : Num, P(n) → Q(n)) → minimal(Q) <= minimal(P)"),
      t1540,
    ),
  )
}

///|
/// TRANSITIVE_STEPWISE_LT_EQ
fn step_270() -> Unit raise {
  let t1546 = @meson.asm_meson_tac(@list.List([]))
  let t1545 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t1544 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_FORALL_IMP_THM"),
      @theorems.thm("EXISTS_REFL"),
      thm_store.get("ADD_CLAUSES"),
    ]),
  )
  let t1543 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t1542 = @simp.simp_tac(
    @list.List([thm_store.get("LT_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1541 = @simp.asm_simp_tac(@list.List([thm_store.get("LT")]))
  let t1547 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.strip_tac),
                      @tactics.eq_tac,
                    ),
                    t1541,
                  ),
                  @tactics.disch_tac,
                ),
                t1542,
              ),
              @tactics.gen_tac,
            ),
            t1543,
          ),
          t1544,
        ),
        @nums.induct_tac,
      ),
      t1545,
    ),
    t1546,
  )
  thm_store.set("TRANSITIVE_STEPWISE_LT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Num, Num) -> Bool, (∀ x : Num, ∀ y : Num, ∀ z : Num, R(x, y) && R(y, z) → R(x, z)) → (∀ m : Num, ∀ n : Num, m < n → R(m, n)) == (∀ n : Num, R(n, SUC(n)))"),
      t1547,
    ),
  )
}

///|
/// TRANSITIVE_STEPWISE_LT
fn step_271() -> Unit raise {
  let t1549 = @tactics.match_accept_tac(thm_store.get("TRANSITIVE_STEPWISE_LT_EQ"))
  let t1548 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("((a : Bool) → (c : Bool) == (b : Bool)) → a && b → c")),
  )
  let t1550 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1548),
    t1549,
  )
  thm_store.set("TRANSITIVE_STEPWISE_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Num, Num) -> Bool, (∀ x : Num, ∀ y : Num, ∀ z : Num, R(x, y) && R(y, z) → R(x, z)) && (∀ n : Num, R(n, SUC(n))) → (∀ m : Num, ∀ n : Num, m < n → R(m, n))"),
      t1550,
    ),
  )
}

///|
/// TRANSITIVE_STEPWISE_LE_EQ
fn step_272() -> Unit raise {
  let t1556 = @meson.asm_meson_tac(@list.List([]))
  let t1555 = @simp.rewrite_tac(@list.List([thm_store.get("ADD_CLAUSES")]))
  let t1554 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_FORALL_IMP_THM"),
      @theorems.thm("EXISTS_REFL"),
      thm_store.get("ADD_CLAUSES"),
    ]),
  )
  let t1553 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t1552 = @simp.simp_tac(
    @list.List([thm_store.get("LE_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1551 = @simp.asm_simp_tac(@list.List([thm_store.get("LE"), thm_store.get("LE_REFL")]))
  let t1557 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.strip_tac),
                      @tactics.eq_tac,
                    ),
                    t1551,
                  ),
                  @tactics.disch_tac,
                ),
                t1552,
              ),
              @tactics.gen_tac,
            ),
            t1553,
          ),
          t1554,
        ),
        @nums.induct_tac,
      ),
      t1555,
    ),
    t1556,
  )
  thm_store.set("TRANSITIVE_STEPWISE_LE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Num, Num) -> Bool, (∀ x : Num, R(x, x)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, R(x, y) && R(y, z) → R(x, z)) → (∀ m : Num, ∀ n : Num, m <= n → R(m, n)) == (∀ n : Num, R(n, SUC(n)))"),
      t1557,
    ),
  )
}

///|
/// TRANSITIVE_STEPWISE_LE
fn step_273() -> Unit raise {
  let t1559 = @tactics.match_accept_tac(thm_store.get("TRANSITIVE_STEPWISE_LE_EQ"))
  let t1558 = @tactics.match_mp_tac(
    @class.taut(
      @term_syntax.parse_term("((a : Bool) && (a' : Bool) → (c : Bool) == (b : Bool)) → a && a' && b → c"),
    ),
  )
  let t1560 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1558),
    t1559,
  )
  thm_store.set("TRANSITIVE_STEPWISE_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Num, Num) -> Bool, (∀ x : Num, R(x, x)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, R(x, y) && R(y, z) → R(x, z)) && (∀ n : Num, R(n, SUC(n))) → (∀ m : Num, ∀ n : Num, m <= n → R(m, n))"),
      t1560,
    ),
  )
}

///|
/// DEPENDENT_CHOICE_FIXED
fn step_274() -> Unit raise {
  let t1574 = @meson.asm_meson_tac(@list.List([]))
  let t1573 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t1572 = @simp.gen_rewrite_tac(
    fn(
      x1569 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1570 = @equal.land_conv(x1569)
      fn(x1571 : @kernel.Term) -> @kernel.Thm raise { s1570(x1571) }
    },
    @list.List([
      @meson.meson(
        @list.List([@nums.thm("num_CASES")]),
        @term_syntax.parse_term("(∀ n : Num, (P : (Num) -> Bool)(n)) == (P(0) && (∀ n : Num, P(SUC(n))))"),
      ),
    ]),
  )
  let t1568 = @simp.asm_rewrite_tac(@list.List([]))
  let t1567 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1564 = @term_syntax.parse_term("(f : (Num) -> A)(0) == (a : A) && (∀ n : Num, f(SUC(n)) == select((y : A) => (P : (Num, A) -> Bool)(SUC(n), y) && (R : (Num, A, A) -> Bool)(n, f(n), y)))")
  let t1565 = @recursion.prove_recursive_functions_exist(@nums.thm("num_RECURSION"))
  let t1566 = (fn(
    x1561 : @kernel.Thm,
  ) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) {
    let s1562 = @tactics.mp_tac(x1561)
    fn(
      x1563 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
    ) -> (
      (
        @list.List[@kernel.Term],
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
      ),
      @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
      (
        (
          @list.List[(Int64, @kernel.Term)],
          @list.List[(@kernel.Term, @kernel.Term)],
          @list.List[(@kernel.HolType, @kernel.HolType)],
        ),
        @list.List[@kernel.Thm],
      ) -> @kernel.Thm raise,
    ) raise {
      s1562(x1563)
    }
  })(t1565(t1564))
  let t1575 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.repeat_tac(@tactics.strip_tac),
                    t1566,
                  ),
                  t1567,
                ),
                @tactics.gen_tac,
              ),
              @tactics.strip_tac,
            ),
            t1568,
          ),
          t1572,
        ),
        t1573,
      ),
      @nums.induct_tac,
    ),
    t1574,
  )
  thm_store.set("DEPENDENT_CHOICE_FIXED",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ R : (Num, A, A) -> Bool, ∀ a : A, P(0, a) && (∀ n : Num, ∀ x : A, P(n, x) → (∃ y : A, P(SUC(n), y) && R(n, x, y))) → (∃ f : (Num) -> A, f(0) == a && (∀ n : Num, P(n, f(n))) && (∀ n : Num, R(n, f(n), f(SUC(n)))))"),
      t1575,
    ),
  )
}

///|
/// DEPENDENT_CHOICE
fn step_275() -> Unit raise {
  let t1576 = @meson.meson_tac(@list.List([thm_store.get("DEPENDENT_CHOICE_FIXED")]))
  thm_store.set("DEPENDENT_CHOICE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ R : (Num, A, A) -> Bool, (∃ a : A, P(0, a)) && (∀ n : Num, ∀ x : A, P(n, x) → (∃ y : A, P(SUC(n), y) && R(n, x, y))) → (∃ f : (Num) -> A, (∀ n : Num, P(n, f(n))) && (∀ n : Num, R(n, f(n), f(SUC(n)))))"),
      t1576,
    ),
  )
}

///|
/// BITS_ELIM_CONV
fn step_276() -> Unit raise {
  let t1577 = @simp.rewrite_tac(@list.List([@nums.thm("NUMERAL")]))
  let numeral_pth = @tactics.prove(
    @term_syntax.parse_term("((m : Num) == (n : Num)) == (NUMERAL(m) == n)"),
    t1577,
  )
  let t1578 = @term_syntax.parse_term("0")
  let zero_pth = @equal.gsym(
    @simp.rewrite_conv(@list.List([@nums.thm("NUMERAL")]))(t1578),
  )
  let t1588 = @simp.rewrite_tac(@list.List([thm_store.get("TWO"), @nums.thm("NOT_SUC")]))
  let t1587 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_MULT_LCANCEL")]))
  let t1586 = @simp.rewrite_tac(
    @list.List([thm_store.get("ADD1"), thm_store.get("EQ_ADD_RCANCEL"), @equal.gsym(thm_store.get("MULT_2"))]),
  )
  let t1589 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.conj_tac,
          @simp.gen_rewrite_tac(
            fn(
              x1585 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              (fn(
                x1579 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s1580 = @equal.rand_conv(x1579)
                fn(x1581 : @kernel.Term) -> @kernel.Thm raise { s1580(x1581) }
              })(
                (fn(
                  x1582 : (@kernel.Term) -> @kernel.Thm raise,
                ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                  let s1583 = @equal.land_conv(x1582)
                  fn(x1584 : @kernel.Term) -> @kernel.Thm raise { s1583(x1584) }
                })(x1585),
              )
            },
            @list.List([thm_store.get("BIT0"), thm_store.get("BIT1")]),
          ),
        ),
        t1586,
      ),
      t1587,
    ),
    t1588,
  )
  let (bit0_pth, bit1_pth) = @bool.conj_pair(
    @tactics.prove(
      @term_syntax.parse_term("((m : Num) == (n : Num)) == (BIT0(m) == 2 * n) && (m == n) == (BIT1(m) == 2 * n + 1)"),
      t1589,
    ),
  )
  let t1590 = @term_syntax.parse_term("(n : Num)")
  let (mvar, nvar) = (@term_syntax.parse_term("(m : Num)"), t1590)
  fn bits_elim_conv_1(x1591 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1591
    match tm {
      @kernel.Term::Const("_0", _) => zero_pth
      @kernel.Term::Var(_, _) | @kernel.Term::Const(_, _) => @kernel.refl(tm)
      @kernel.Term::Comb(@kernel.Term::Const("NUMERAL", _), mtm) =>
        if @nums.is_numeral(tm) {
          @kernel.refl(tm)
        } else {
          let th = bits_elim_conv_1(mtm)
          @kernel.eq_mp(
            @kernel.inst_rule(
              @list.List([(mtm, mvar), (@kernel.rand(@kernel.concl(th)), nvar)]),
              numeral_pth,
            ),
            th,
          )
        }
      @kernel.Term::Comb(@kernel.Term::Const("BIT0", _), mtm_1) => {
        let th_1 = bits_elim_conv_1(mtm_1)
        @kernel.eq_mp(
          @kernel.inst_rule(
            @list.List([
              (mtm_1, mvar),
              (@kernel.rand(@kernel.concl(th_1)), nvar),
            ]),
            bit0_pth,
          ),
          th_1,
        )
      }
      @kernel.Term::Comb(@kernel.Term::Const("BIT1", _), mtm_2) => {
        let th_2 = bits_elim_conv_1(mtm_2)
        @kernel.eq_mp(
          @kernel.inst_rule(
            @list.List([
              (mtm_2, mvar),
              (@kernel.rand(@kernel.concl(th_2)), nvar),
            ]),
            bit1_pth,
          ),
          th_2,
        )
      }
      @kernel.Term::Comb(_, _) => @equal.comb_conv(bits_elim_conv_1)(tm)
      @kernel.Term::Abs(_, _) => @equal.abs_conv(bits_elim_conv_1)(tm)
    }
  }
  bits_elim_conv_c.set(bits_elim_conv_1)
}

///|
let bits_elim_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("BITS_ELIM_CONV")

///|
/// `BITS_ELIM_CONV`
pub fn bits_elim_conv(x : @kernel.Term) -> @kernel.Thm raise {
  bits_elim_conv_c.get()(x)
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
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
}
