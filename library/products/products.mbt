// Translated from upstream Library/products.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/products")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Library/products.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// NPRODUCT_SUPPORT
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(
    @list.List([@iterate.thm("nproduct"), @iterate.thm("ITERATE_SUPPORT")]),
  )
  thm_store.set("NPRODUCT_SUPPORT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, nproduct(support(op_star, f, s), f) == nproduct(s, f)"),
      t1,
    ),
  )
}

///|
/// NPRODUCT_UNION
fn step_3() -> Unit raise {
  let t2 = @simp.simp_tac(
    @list.List([
      @iterate.thm("nproduct"),
      @iterate.thm("ITERATE_UNION"),
      @iterate.thm("MONOIDAL_MUL"),
    ]),
  )
  thm_store.set("NPRODUCT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) → nproduct(UNION(s, t), f) == nproduct(s, f) * nproduct(t, f)"),
      t2,
    ),
  )
}

///|
/// NPRODUCT_IMAGE
fn step_4() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_MUL")]))
  let t3 = @tactics.match_mp_tac(@iterate.thm("ITERATE_IMAGE"))
  let t5 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@iterate.thm("nproduct"), @equal.gsym(@iterate.thm("NEUTRAL_MUL"))]),
      ),
      t3,
    ),
    t4,
  )
  thm_store.set("NPRODUCT_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> _, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → nproduct(IMAGE(f, s), g) == nproduct(s, o(g, f))"),
      t5,
    ),
  )
}

///|
/// NPRODUCT_INJECTION
fn step_5() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_MUL")]))
  let t6 = @tactics.match_mp_tac(@iterate.thm("ITERATE_INJECTION"))
  let t8 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("nproduct")])), t6),
    t7,
  )
  thm_store.set("NPRODUCT_INJECTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ p : (_) -> _, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → IN(p(x), s)) && (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && p(x) == p(y) → x == y) → nproduct(s, o(f, p)) == nproduct(s, f)"),
      t8,
    ),
  )
}

///|
/// NPRODUCT_ADD_SPLIT
fn step_6() -> Unit raise {
  let t9 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NUMSEG_ADD_SPLIT"),
      thm_store.get("NPRODUCT_UNION"),
      @iterate.thm("DISJOINT_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
      @int.arith_rule(@term_syntax.parse_term("(x : Num) < x + 1")),
    ]),
  )
  thm_store.set("NPRODUCT_ADD_SPLIT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, ∀ p : Num, m <= n + 1 → nproduct(op_dot_dot(m, n + p), f) == nproduct(op_dot_dot(m, n), f) * nproduct(op_dot_dot(n + 1, n + p), f)"),
      t9,
    ),
  )
}

///|
/// NPRODUCT_POS_LT
fn step_7() -> Unit raise {
  let t11 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NPRODUCT_CLAUSES"),
      @calc_num.thm("ARITH"),
      @sets.thm("IN_INSERT"),
      @arith.thm("LT_MULT"),
    ]),
  )
  let t10 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t12 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
      ),
      t10,
    ),
    t11,
  )
  thm_store.set("NPRODUCT_POS_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → 0 < f(x)) → 0 < nproduct(s, f)"),
      t12,
    ),
  )
}

///|
/// NPRODUCT_POS_LT_NUMSEG
fn step_8() -> Unit raise {
  let t13 = @simp.simp_tac(
    @list.List([
      thm_store.get("NPRODUCT_POS_LT"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  thm_store.set("NPRODUCT_POS_LT_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, (∀ x : Num, m <= x && x <= n → 0 < f(x)) → 0 < nproduct(op_dot_dot(m, n), f)"),
      t13,
    ),
  )
}

///|
/// NPRODUCT_OFFSET
fn step_9() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t15 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @iterate.thm("NUMSEG_OFFSET_IMAGE"),
        thm_store.get("NPRODUCT_IMAGE"),
        @arith.thm("EQ_ADD_RCANCEL"),
        @iterate.thm("FINITE_NUMSEG"),
      ]),
    ),
    t14,
  )
  thm_store.set("NPRODUCT_OFFSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ p : Num, nproduct(op_dot_dot(m + p, (n : Num) + p), f) == nproduct(op_dot_dot(m, n), (i : Num) => f(i + p))"),
      t15,
    ),
  )
}

///|
/// NPRODUCT_SING
fn step_10() -> Unit raise {
  let t16 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NPRODUCT_CLAUSES"),
      @sets.thm("FINITE_RULES"),
      @sets.thm("NOT_IN_EMPTY"),
      @arith.thm("MULT_CLAUSES"),
    ]),
  )
  thm_store.set("NPRODUCT_SING",
    @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Num, ∀ x : _, nproduct({x}, f) == f(x)"), t16),
  )
}

///|
/// NPRODUCT_SING_NUMSEG
fn step_11() -> Unit raise {
  let t17 = @simp.rewrite_tac(
    @list.List([@iterate.thm("NUMSEG_SING"), thm_store.get("NPRODUCT_SING")]),
  )
  thm_store.set("NPRODUCT_SING_NUMSEG",
    @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Num, ∀ n : Num, nproduct(op_dot_dot(n, n), f) == f(n)"), t17),
  )
}

///|
/// NPRODUCT_CLAUSES_NUMSEG
fn step_12() -> Unit raise {
  let t20 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")),
      @arith.thm("MULT_AC"),
    ]),
  )
  let t19 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("NPRODUCT_SING"),
      @iterate.thm("NPRODUCT_CLAUSES"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  let t18 = @tactics.repeat_tac(@tactics.strip_tac)
  let t21 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@iterate.thm("NUMSEG_CLAUSES")])),
          t18,
        ),
        @class.cond_cases_tac,
      ),
      t19,
    ),
    t20,
  )
  thm_store.set("NPRODUCT_CLAUSES_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, nproduct(op_dot_dot(m, 0), (f : (Num) -> Num)) == (if m == 0 { f(0) } else { 1 })) && (∀ m : Num, ∀ n : Num, nproduct(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { nproduct(op_dot_dot(m, n), f) * f(SUC(n)) } else { nproduct(op_dot_dot(m, n), f) }))"),
      t21,
    ),
  )
}

///|
/// NPRODUCT_EQ
fn step_13() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_MUL")]))
  let t22 = @tactics.match_mp_tac(@iterate.thm("ITERATE_EQ"))
  let t24 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("nproduct")])), t22),
    t23,
  )
  thm_store.set("NPRODUCT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → nproduct(s, f) == nproduct(s, g)"),
      t24,
    ),
  )
}

///|
/// NPRODUCT_EQ_NUMSEG
fn step_14() -> Unit raise {
  let t25 = @meson.meson_tac(
    @list.List([thm_store.get("NPRODUCT_EQ"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  thm_store.set("NPRODUCT_EQ_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ g : (Num) -> Num, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) == g(i)) → nproduct(op_dot_dot(m, n), f) == nproduct(op_dot_dot(m, n), g)"),
      t25,
    ),
  )
}

///|
/// NPRODUCT_EQ_0
fn step_15() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([]))
  let t26 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NPRODUCT_CLAUSES"),
      @arith.thm("MULT_EQ_0"),
      @sets.thm("IN_INSERT"),
      @calc_num.thm("ARITH"),
      @sets.thm("NOT_IN_EMPTY"),
    ]),
  )
  let t28 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
      ),
      t26,
    ),
    t27,
  )
  thm_store.set("NPRODUCT_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) → (nproduct(s, f) == 0) == (∃ x : _, IN(x, s) && f(x) == 0)"),
      t28,
    ),
  )
}

///|
/// NPRODUCT_EQ_0_NUMSEG
fn step_16() -> Unit raise {
  let t29 = @simp.simp_tac(
    @list.List([
      thm_store.get("NPRODUCT_EQ_0"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  thm_store.set("NPRODUCT_EQ_0_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, (nproduct(op_dot_dot(m, n), f) == 0) == (∃ x : Num, m <= x && x <= n && f(x) == 0)"),
      t29,
    ),
  )
}

///|
/// NPRODUCT_RESTRICT
fn step_17() -> Unit raise {
  let t31 = @simp.asm_simp_tac(@list.List([]))
  let t30 = @tactics.match_mp_tac(thm_store.get("NPRODUCT_EQ"))
  let t32 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t30),
    t31,
  )
  thm_store.set("NPRODUCT_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) → nproduct(s, (i : _) => if IN(i, s) { f(i) } else { 1 }) == nproduct(s, f)"),
      t32,
    ),
  )
}

///|
/// NPRODUCT_RESTRICT_SET
fn step_18() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_MUL")]))
  let t33 = @tactics.match_mp_tac(@iterate.thm("ITERATE_RESTRICT_SET"))
  let t35 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@iterate.thm("nproduct"), @equal.gsym(@iterate.thm("NEUTRAL_MUL"))]),
      ),
      t33,
    ),
    t34,
  )
  thm_store.set("NPRODUCT_RESTRICT_SET",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ f : (A) -> Num, nproduct({(i : A) | IN(i, s) && P(i)}, f) == nproduct(s, (i : A) => if P(i) { f(i) } else { 1 })"),
      t35,
    ),
  )
}

///|
/// NPRODUCT_LE
fn step_19() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([@arith.thm("LE_MULT2"), @arith.thm("LE_0")]))
  let t37 = @simp.simp_tac(
    @list.List([
      @sets.thm("IN_INSERT"),
      @iterate.thm("NPRODUCT_CLAUSES"),
      @sets.thm("NOT_IN_EMPTY"),
      @arith.thm("LE_REFL"),
    ]),
  )
  let t36 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t39 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
        ),
        t36,
      ),
      t37,
    ),
    t38,
  )
  thm_store.set("NPRODUCT_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → f(x) <= (g : (_) -> Num)(x)) → nproduct(s, f) <= nproduct(s, g)"),
      t39,
    ),
  )
}

///|
/// NPRODUCT_LE_NUMSEG
fn step_20() -> Unit raise {
  let t40 = @simp.simp_tac(
    @list.List([thm_store.get("NPRODUCT_LE"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  thm_store.set("NPRODUCT_LE_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) <= (g : (Num) -> Num)(i)) → nproduct(op_dot_dot(m, n), f) <= nproduct(op_dot_dot(m, n), g)"),
      t40,
    ),
  )
}

///|
/// NPRODUCT_EQ_1
fn step_21() -> Unit raise {
  let t41 = @simp.simp_tac(
    @list.List([@iterate.thm("ITERATE_EQ_NEUTRAL"), @iterate.thm("MONOIDAL_MUL")]),
  )
  let t42 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@iterate.thm("nproduct"), @equal.gsym(@iterate.thm("NEUTRAL_MUL"))]),
    ),
    t41,
  )
  thm_store.set("NPRODUCT_EQ_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Num, ∀ s : (A) -> Bool, (∀ x : A, IN(x, s) → f(x) == 1) → nproduct(s, f) == 1"),
      t42,
    ),
  )
}

///|
/// NPRODUCT_EQ_1_NUMSEG
fn step_22() -> Unit raise {
  let t43 = @simp.simp_tac(@list.List([thm_store.get("NPRODUCT_EQ_1"), @iterate.thm("IN_NUMSEG")]))
  thm_store.set("NPRODUCT_EQ_1_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) == 1) → nproduct(op_dot_dot(m, n), f) == 1"),
      t43,
    ),
  )
}

///|
/// NPRODUCT_MUL_GEN
fn step_23() -> Unit raise {
  let t46 = @tactics.accept_tac(@iterate.thm("MONOIDAL_MUL"))
  let t45 = @tactics.match_mp_tac(@iterate.thm("ITERATE_OP_GEN"))
  let t44 = @equal.gsym(@iterate.thm("support"))
  let t47 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @equal.gsym(@iterate.thm("NEUTRAL_MUL")),
          t44,
          @iterate.thm("nproduct"),
        ]),
      ),
      t45,
    ),
    t46,
  )
  thm_store.set("NPRODUCT_MUL_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, FINITE({(x : _) | IN(x, s) && !(f(x) == 1)}) && FINITE({(x : _) | IN(x, s) && !(g(x) == 1)}) → nproduct(s, (x : _) => f(x) * g(x)) == nproduct(s, f) * nproduct(s, g)"),
      t47,
    ),
  )
}

///|
/// NPRODUCT_MUL
fn step_24() -> Unit raise {
  let t49 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NPRODUCT_CLAUSES"),
      @arith.thm("MULT_AC"),
      @arith.thm("MULT_CLAUSES"),
    ]),
  )
  let t48 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t50 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      t48,
    ),
    t49,
  )
  thm_store.set("NPRODUCT_MUL",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, FINITE(s) → nproduct(s, (x : _) => f(x) * g(x)) == nproduct(s, f) * nproduct(s, g)"),
      t50,
    ),
  )
}

///|
/// NPRODUCT_MUL_NUMSEG
fn step_25() -> Unit raise {
  let t51 = @simp.simp_tac(
    @list.List([thm_store.get("NPRODUCT_MUL"), @iterate.thm("FINITE_NUMSEG")]),
  )
  thm_store.set("NPRODUCT_MUL_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ g : (Num) -> Num, ∀ m : Num, ∀ n : Num, nproduct(op_dot_dot(m, n), (x : Num) => f(x) * g(x)) == nproduct(op_dot_dot(m, n), f) * nproduct(op_dot_dot(m, n), g)"),
      t51,
    ),
  )
}

///|
/// NPRODUCT_CONST
fn step_26() -> Unit raise {
  let t52 = @simp.simp_tac(
    @list.List([@iterate.thm("NPRODUCT_CLAUSES"), @sets.thm("CARD_CLAUSES"), @arith.thm("EXP")]),
  )
  let t53 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t52,
  )
  thm_store.set("NPRODUCT_CONST",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Num, ∀ s : (_) -> Bool, FINITE(s) → nproduct(s, (x : _) => c) == EXP(c, CARD(s))"),
      t53,
    ),
  )
}

///|
/// NPRODUCT_CONST_NUMSEG
fn step_27() -> Unit raise {
  let t54 = @simp.simp_tac(
    @list.List([
      thm_store.get("NPRODUCT_CONST"),
      @iterate.thm("CARD_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("NPRODUCT_CONST_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Num, ∀ m : Num, ∀ n : Num, nproduct(op_dot_dot(m, n), (x : Num) => c) == EXP(c, n + 1 - m)"),
      t54,
    ),
  )
}

///|
/// NPRODUCT_CONST_NUMSEG_1
fn step_28() -> Unit raise {
  let t55 = @simp.simp_tac(
    @list.List([
      thm_store.get("NPRODUCT_CONST"),
      @iterate.thm("CARD_NUMSEG_1"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("NPRODUCT_CONST_NUMSEG_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Num, ∀ n : Num, nproduct(op_dot_dot(1, n), (x : Num) => c) == EXP(c, n)"),
      t55,
    ),
  )
}

///|
/// NPRODUCT_ONE
fn step_29() -> Unit raise {
  let t56 = @simp.simp_tac(@list.List([thm_store.get("NPRODUCT_EQ_1")]))
  thm_store.set("NPRODUCT_ONE",
    @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, nproduct(s, (n : _) => 1) == 1"), t56),
  )
}

///|
/// NPRODUCT_CLOSED
fn step_30() -> Unit raise {
  let t65 = @simp.asm_simp_tac(
    @list.List([@iterate.thm("NEUTRAL_MUL"), @equal.gsym(@iterate.thm("nproduct"))]),
  )
  let t61 = @term_syntax.parse_term("(P : (Num) -> Bool)")
  let t64 = @tactics.disch_then(fn(
    x63 : @kernel.Thm,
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
      x58 : @kernel.Thm,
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
      let s59 = @tactics.mp_tac(x58)
      fn(
        x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s59(x60)
      }
    })(((x62 : @kernel.Thm) => @bool.spec(t61, x62))(x63))
  })
  let t57 = @tactics.mp_tac(
    @drule.match_mp(@iterate.thm("ITERATE_CLOSED"))(@iterate.thm("MONOIDAL_MUL")),
  )
  let t66 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t57),
      t64,
    ),
    t65,
  )
  thm_store.set("NPRODUCT_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ f : (A) -> Num, ∀ s : (A) -> Bool, P(1) && (∀ x : Num, ∀ y : Num, P(x) && P(y) → P(x * y)) && (∀ a : A, IN(a, s) → P(f(a))) → P(nproduct(s, f))"),
      t66,
    ),
  )
}

///|
/// NPRODUCT_RELATED
fn step_31() -> Unit raise {
  let t71 = @meson.asm_meson_tac(@list.List([]))
  let t70 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("nproduct")), @iterate.thm("NEUTRAL_MUL")]),
  )
  let t68 = @drule.match_mp(@iterate.thm("ITERATE_RELATED"))(@iterate.thm("MONOIDAL_MUL"))
  let t69 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(R : (Num, Num) -> Bool)"), t68),
  )
  let t67 = @tactics.repeat_tac(@tactics.disch_tac)
  let t72 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t67,
        ),
        t69,
      ),
      t70,
    ),
    t71,
  )
  thm_store.set("NPRODUCT_RELATED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Num, Num) -> Bool, ∀ f : (A) -> Num, ∀ g : (A) -> Num, ∀ s : (A) -> Bool, R(1, 1) && (∀ m : Num, ∀ n : Num, ∀ m' : Num, ∀ n' : Num, R(m, n) && R(m', n') → R(m * m', n * n')) && FINITE(s) && (∀ i : A, IN(i, s) → R(f(i), g(i))) → R(nproduct(s, f), nproduct(s, g))"),
      t72,
    ),
  )
}

///|
/// NPRODUCT_CLOSED_NONEMPTY
fn step_32() -> Unit raise {
  let t81 = @simp.asm_simp_tac(
    @list.List([@iterate.thm("NEUTRAL_MUL"), @equal.gsym(@iterate.thm("nproduct"))]),
  )
  let t77 = @term_syntax.parse_term("(P : (Num) -> Bool)")
  let t80 = @tactics.disch_then(fn(
    x79 : @kernel.Thm,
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
      x74 : @kernel.Thm,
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
      let s75 = @tactics.mp_tac(x74)
      fn(
        x76 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s75(x76)
      }
    })(((x78 : @kernel.Thm) => @bool.spec(t77, x78))(x79))
  })
  let t73 = @tactics.mp_tac(
    @drule.match_mp(@iterate.thm("ITERATE_CLOSED_NONEMPTY"))(@iterate.thm("MONOIDAL_MUL")),
  )
  let t82 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t73),
      t80,
    ),
    t81,
  )
  thm_store.set("NPRODUCT_CLOSED_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ f : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) && !(s == {}) && (∀ x : Num, ∀ y : Num, P(x) && P(y) → P(x * y)) && (∀ a : A, IN(a, s) → P(f(a))) → P(nproduct(s, f))"),
      t82,
    ),
  )
}

///|
/// NPRODUCT_RELATED_NONEMPTY
fn step_33() -> Unit raise {
  let t87 = @meson.asm_meson_tac(@list.List([]))
  let t86 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("nproduct")), @iterate.thm("NEUTRAL_MUL")]),
  )
  let t84 = @drule.match_mp(@iterate.thm("ITERATE_RELATED_NONEMPTY"))(
    @iterate.thm("MONOIDAL_MUL"),
  )
  let t85 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(R : (Num, Num) -> Bool)"), t84),
  )
  let t83 = @tactics.repeat_tac(@tactics.disch_tac)
  let t88 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t83,
        ),
        t85,
      ),
      t86,
    ),
    t87,
  )
  thm_store.set("NPRODUCT_RELATED_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Num, Num) -> Bool, ∀ f : (A) -> Num, ∀ g : (A) -> Num, ∀ s : (A) -> Bool, (∀ m : Num, ∀ n : Num, ∀ m' : Num, ∀ n' : Num, R(m, n) && R(m', n') → R(m * m', n * n')) && FINITE(s) && !(s == {}) && (∀ i : A, IN(i, s) → R(f(i), g(i))) → R(nproduct(s, f), nproduct(s, g))"),
      t88,
    ),
  )
}

///|
/// CONG_NPRODUCT
fn step_34() -> Unit raise {
  let t95 = @tactics.conv_tac(@int.number_rule)
  let t94 = @tactics.disch_then(@tactics.match_mp_tac)
  let t93 = @simp.asm_rewrite_tac(@list.List([]))
  let t89 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t90 = @term_syntax.parse_term("(g : (A) -> Num)")
  let t91 = @term_syntax.parse_term("(f : (A) -> Num)")
  let t92 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([
        @term_syntax.parse_term("(x : Num) => (y : Num) => op_eq_eq(x, y, mod((n : Num)))"),
        t91,
        t90,
        t89,
      ]),
      thm_store.get("NPRODUCT_RELATED"),
    ),
  )
  let t96 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t92),
        t93,
      ),
      t94,
    ),
    t95,
  )
  thm_store.set("CONG_NPRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ f : (A) -> Num, ∀ g : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → op_eq_eq(f(x), g(x), mod(n))) → op_eq_eq(nproduct(s, f), nproduct(s, g), mod(n))"),
      t96,
    ),
  )
}

///|
/// NPRODUCT_CLAUSES_LEFT
fn step_35() -> Unit raise {
  let t97 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @equal.gsym(@iterate.thm("NUMSEG_LREC")),
        @iterate.thm("NPRODUCT_CLAUSES"),
        @iterate.thm("FINITE_NUMSEG"),
        @iterate.thm("IN_NUMSEG"),
      ]),
    ),
    @int.arith_tac,
  )
  thm_store.set("NPRODUCT_CLAUSES_LEFT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, m <= n → nproduct(op_dot_dot(m, n), f) == f(m) * nproduct(op_dot_dot(m + 1, n), f)"),
      t97,
    ),
  )
}

///|
/// NPRODUCT_CLAUSES_RIGHT
fn step_36() -> Unit raise {
  let t98 = @simp.simp_tac(
    @list.List([@arith.thm("LT_REFL"), thm_store.get("NPRODUCT_CLAUSES_NUMSEG"), @arith.thm("SUC_SUB1")]),
  )
  let t99 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      @nums.induct_tac,
    ),
    t98,
  )
  thm_store.set("NPRODUCT_CLAUSES_RIGHT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, 0 < n && m <= n → nproduct(op_dot_dot(m, n), f) == nproduct(op_dot_dot(m, n - 1), f) * f(n)"),
      t99,
    ),
  )
}

///|
/// NPRODUCT_SUPERSET
fn step_37() -> Unit raise {
  let t100 = @simp.simp_tac(
    @list.List([
      @iterate.thm("nproduct"),
      @equal.gsym(@iterate.thm("NEUTRAL_MUL")),
      @iterate.thm("ITERATE_SUPERSET"),
      @iterate.thm("MONOIDAL_MUL"),
    ]),
  )
  thm_store.set("NPRODUCT_SUPERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Num, ∀ u : (A) -> Bool, ∀ v : (A) -> Bool, SUBSET(u, v) && (∀ x : A, IN(x, v) && !IN(x, u) → f(x) == 1) → nproduct(v, f) == nproduct(u, f)"),
      t100,
    ),
  )
}

///|
/// NPRODUCT_UNIV
fn step_38() -> Unit raise {
  let t102 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_MUL")]))
  let t101 = @tactics.match_mp_tac(@iterate.thm("ITERATE_UNIV"))
  let t103 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([@iterate.thm("nproduct")])),
      t101,
    ),
    t102,
  )
  thm_store.set("NPRODUCT_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Num, ∀ s : (A) -> Bool, SUBSET(support(op_star, f, UNIV), s) → nproduct(s, f) == nproduct(UNIV, f)"),
      t103,
    ),
  )
}

///|
/// NPRODUCT_PAIR
fn step_39() -> Unit raise {
  let t104 = @simp.rewrite_tac(
    @list.List([@iterate.thm("nproduct"), @iterate.thm("NEUTRAL_MUL")]),
  )
  let t105 = @tactics.then_tac(
    @tactics.mp_tac(
      @drule.match_mp(@iterate.thm("ITERATE_PAIR"))(@iterate.thm("MONOIDAL_MUL")),
    ),
    t104,
  )
  thm_store.set("NPRODUCT_PAIR",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Num, ∀ m : Num, ∀ n : Num, nproduct(op_dot_dot(2 * m, 2 * n + 1), f) == nproduct(op_dot_dot(m, n), (i : Num) => f(2 * i) * f(2 * i + 1))"),
      t105,
    ),
  )
}

///|
/// NPRODUCT_REFLECT
fn step_40() -> Unit raise {
  let t111 = @simp.rewrite_tac(@list.List([@iterate.thm("NEUTRAL_MUL")]))
  let t110 = @simp.gen_rewrite_tac(
    fn(
      x107 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s108 = @equal.land_conv(x107)
      fn(x109 : @kernel.Term) -> @kernel.Thm raise { s108(x109) }
    },
    @list.List([
      @drule.match_mp(@iterate.thm("ITERATE_REFLECT"))(@iterate.thm("MONOIDAL_MUL")),
    ]),
  )
  let t106 = @simp.rewrite_tac(@list.List([@iterate.thm("nproduct")]))
  let t112 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t106),
      t110,
    ),
    t111,
  )
  thm_store.set("NPRODUCT_REFLECT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : (Num) -> Num, ∀ m : Num, ∀ n : Num, nproduct(op_dot_dot(m, n), x) == (if n < m { 1 } else { nproduct(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })"),
      t112,
    ),
  )
}

///|
/// NPRODUCT_DELETE
fn step_41() -> Unit raise {
  let t113 = @simp.simp_tac(
    @list.List([
      @iterate.thm("nproduct"),
      @iterate.thm("ITERATE_DELETE"),
      @iterate.thm("MONOIDAL_MUL"),
    ]),
  )
  thm_store.set("NPRODUCT_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Num, ∀ s : (_) -> Bool, ∀ a : _, FINITE(s) && IN(a, s) → f(a) * nproduct(DELETE(s, a), f) == nproduct(s, f)"),
      t113,
    ),
  )
}

///|
/// NPRODUCT_FACT
fn step_42() -> Unit raise {
  let t114 = @simp.asm_rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")),
      @arith.thm("MULT_SYM"),
    ]),
  )
  let t115 = @tactics.then_tac(
    @tactics.then_tac(
      @nums.induct_tac,
      @simp.rewrite_tac(
        @list.List([thm_store.get("NPRODUCT_CLAUSES_NUMSEG"), @arith.thm("FACT"), @calc_num.thm("ARITH")]),
      ),
    ),
    t114,
  )
  thm_store.set("NPRODUCT_FACT",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, nproduct(op_dot_dot(1, n), (m : Num) => m) == FACT(n)"),
      t115,
    ),
  )
}

///|
/// NPRODUCT_DELTA
fn step_43() -> Unit raise {
  let t116 = @simp.simp_tac(
    @list.List([@iterate.thm("ITERATE_DELTA"), @iterate.thm("MONOIDAL_MUL")]),
  )
  let t117 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@iterate.thm("nproduct"), @equal.gsym(@iterate.thm("NEUTRAL_MUL"))]),
    ),
    t116,
  )
  thm_store.set("NPRODUCT_DELTA",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (_) -> Bool, ∀ a : _, nproduct(s, (x : _) => if x == a { (b : Num) } else { 1 }) == (if IN(a, s) { b } else { 1 })"),
      t117,
    ),
  )
}

///|
/// EXP_NSUM
fn step_44() -> Unit raise {
  let t119 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NSUM_CLAUSES"),
      @iterate.thm("NPRODUCT_CLAUSES"),
      @arith.thm("EXP"),
      @arith.thm("EXP_ADD"),
    ]),
  )
  let t118 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t120 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      t118,
    ),
    t119,
  )
  thm_store.set("EXP_NSUM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) → EXP(m, nsum(s, n)) == nproduct(s, (i : A) => EXP(m, n(i)))"),
      t120,
    ),
  )
}

///|
/// HAS_SIZE_CART
fn step_45() -> Unit raise {
  let t185 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t184 = @tactics.match_mp_tac(@sets.thm("HAS_SIZE_PRODUCT"))
  let t183 = @simp.gen_rewrite_tac(
    fn(
      x180 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s181 = @equal.rand_conv(x180)
      fn(x182 : @kernel.Term) -> @kernel.Thm raise { s181(x182) }
    },
    @list.List([@arith.thm("MULT_SYM")]),
  )
  let t186 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]),
            ),
            t183,
          ),
          t184,
        ),
        @tactics.conj_tac,
      ),
      t185,
    ),
    @int.asm_arith_tac,
  )
  let t177 = @meson.asm_meson_tac(@list.List([]))
  let t176 = @tactics.try_tac(@int.asm_arith_tac)
  let t175 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT"))]))
  let t174 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < (i : Num)"))
  let t173 = @simp.asm_rewrite_tac(@list.List([]))
  let t169 = @term_syntax.parse_term("(i : Num)")
  let t172 = @tactics.repeat_tac(
    @tactics.first_x_assum(fn(
      x171 : @kernel.Thm,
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
        x166 : @kernel.Thm,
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
        let s167 = @tactics.mp_tac(x166)
        fn(
          x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s167(x168)
        }
      })(((x170 : @kernel.Thm) => @bool.spec(t169, x170))(x171))
    }),
  )
  let t178 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")),
                @tactics.strip_tac,
              ),
              t172,
            ),
            t173,
          ),
          t174,
        ),
        t175,
      ),
      t176,
    ),
    t177,
  )
  let t165 = @simp.asm_rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]),
  )
  let t162 = @term_syntax.parse_term("SUC((n : Num))")
  let t179 = @list.List([
    @tactics.then_tac(
      @tactics.repeat_tac(
        @tactics.first_x_assum(fn(
          x164 : @kernel.Thm,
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
            x159 : @kernel.Thm,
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
            let s160 = @tactics.mp_tac(x159)
            fn(
              x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s160(x161)
            }
          })(((x163 : @kernel.Thm) => @bool.spec(t162, x163))(x164))
        }),
      ),
      t165,
    ),
    t178,
  ])
  let t158 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[A, N])"))
  let t157 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : A)"))
  let t156 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Cart[A, N])"))
  let t155 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : A)"))
  let t154 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t153 = @simp.rewrite_tac(
    @list.List([@theorems.thm("IMP_IMP"), @pair.thm("PAIR_EQ"), @cart.thm("CART_EQ")]),
  )
  let t187 = @list.List([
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
                            @simp.rewrite_tac(
                              @list.List([
                                @theorems.thm("IMP_CONJ"),
                                @theorems.thm("RIGHT_FORALL_IMP_THM"),
                                @sets.thm("FORALL_IN_GSPEC"),
                              ]),
                            ),
                            t153,
                          ),
                          t154,
                        ),
                        t155,
                      ),
                      @tactics.disch_tac,
                    ),
                    t156,
                  ),
                  @tactics.strip_tac,
                ),
                t157,
              ),
              @tactics.disch_tac,
            ),
            t158,
          ),
          @tactics.strip_tac,
        ),
        @tactics.conj_tac,
      ),
      t179,
    ),
    t186,
  ])
  let t188 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.match_mp_tac(@sets.thm("HAS_SIZE_IMAGE_INJ")),
      @tactics.conj_tac,
    ),
    t187,
  )
  let t149 = @int.arith_rule(
    @term_syntax.parse_term("(n : Num) < (i : Num) && !(i == SUC(n)) → SUC(n) < i"),
  )
  let t150 = @meson.asm_meson_tac(
    @list.List([
      @arith.thm("LE"),
      @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")),
      t149,
    ]),
  )
  let t148 = @simp.simp_tac(
    @list.List([
      @cart.thm("CART_EQ"),
      @cart.thm("LAMBDA_BETA"),
      @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → !(i == SUC(n))")),
    ]),
  )
  let t147 = @tactics.exists_tac(
    @term_syntax.parse_term("(lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => if i == SUC((n : Num)) { (select : ((A) -> Bool) -> A)((x : A) => false) } else { (op_dollar : (Cart[A, N], Num) -> A)((v : Cart[A, N]), i) })"),
  )
  let t146 = @tactics.exists_tac(@term_syntax.parse_term("op_dollar((v : Cart[A, N]), SUC((n : Num)))"))
  let t145 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t144 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Cart[A, N])"))
  let t151 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @simp.rewrite_tac(
                  @list.List([
                    @sets.thm("SUBSET"),
                    @sets.thm("IN_IMAGE"),
                    @sets.thm("IN_ELIM_PAIR_THM"),
                    @pair.thm("EXISTS_PAIR_THM"),
                  ]),
                ),
                t144,
              ),
              t145,
            ),
            @tactics.strip_tac,
          ),
          t146,
        ),
        t147,
      ),
      t148,
    ),
    t150,
  )
  let t143 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t142 = @tactics.try_tac(@int.asm_arith_tac)
  let t141 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL")]))
  let t140 = @tactics.repeat_tac(@tactics.strip_tac)
  let t139 = @tactics.repeat_tac(@tactics.gen_tac)
  let t138 = @simp.simp_tac(
    @list.List([@sets.thm("IN_ELIM_THM"), @cart.thm("LAMBDA_BETA")]),
  )
  let t152 = @list.List([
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
                        @simp.rewrite_tac(
                          @list.List([
                            @sets.thm("SUBSET"),
                            @sets.thm("FORALL_IN_IMAGE"),
                            @sets.thm("FORALL_IN_GSPEC"),
                          ]),
                        ),
                        t138,
                      ),
                      t139,
                    ),
                    @tactics.strip_tac,
                  ),
                  @tactics.conj_tac,
                ),
                t140,
              ),
              @class.cond_cases_tac,
            ),
            t141,
          ),
          t142,
        ),
        t143,
      ),
      @int.asm_arith_tac,
    ),
    t151,
  ])
  let t189 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("SUBSET_ANTISYM_EQ"))])),
        @tactics.conj_tac,
      ),
      t152,
    ),
    t188,
  ])
  let t137 = @tactics.exists_tac(
    @term_syntax.parse_term("(IMAGE : (((A, Cart[A, N])) -> Cart[A, N], ((A, Cart[A, N])) -> Bool, Cart[A, N]) -> Bool)(fn { ((x : A), (v : Cart[A, N])) => (lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => if i == SUC((n : Num)) { x } else { (op_dollar : (Cart[A, N], Num) -> A)(v, i) }) }, {((x : A), (v : Cart[A, N])) | (IN : (A, (A) -> Bool) -> Bool)(x, {(x : A) | (P : (Num, A) -> Bool)(SUC(n), x)}) && (IN : (Cart[A, N], (Cart[A, N]) -> Bool) -> Bool)(v, {(v : Cart[A, N]) | (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i <= n → P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && n < i → (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false))})})"),
  )
  let t136 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([]),
      @term_syntax.parse_term("∀ t : (_) -> Bool, t == (s : (_) -> Bool) && HAS_SIZE(t, (n : Num)) → HAS_SIZE(s, n)"),
    ),
  )
  let t134 = @simp.simp_tac(
    @list.List([
      @sets.thm("EXTENSION"),
      @sets.thm("IN_SING"),
      @sets.thm("IN_ELIM_THM"),
      @cart.thm("CART_EQ"),
      @cart.thm("LAMBDA_BETA"),
    ]),
  )
  let t133 = @tactics.subgoal_then(
    @term_syntax.parse_term("{(v : Cart[A, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false)} == {(lambda : ((Num) -> A) -> Cart[A, N])((i : Num) => (select : ((A) -> Bool) -> A)((x : A) => false))}"),
    fn(
      x131 : @kernel.Thm,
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
      let th = x131
      @simp.simp_tac(
        @list.List([
          th,
          @sets.thm("HAS_SIZE"),
          @sets.thm("FINITE_SING"),
          @sets.thm("CARD_SING"),
        ]),
      )
    },
  )
  let t130 = @simp.simp_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("(1 <= (i : Num) && i <= (n : Num) && 0 < i) == (1 <= i && i <= n)"),
      ),
    ]),
  )
  let t135 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(
            @list.List([
              @int.arith_rule(
                @term_syntax.parse_term("(1 <= (i : Num) && i <= (n : Num) && i <= 0) == false"),
              ),
            ]),
          ),
          t130,
        ),
        t133,
      ),
      t134,
    ),
    @tactics.disch_tac,
  ])
  let t129 = @simp.rewrite_tac(
    @list.List([thm_store.get("NPRODUCT_CLAUSES_NUMSEG"), @calc_num.thm("ARITH_EQ")]),
  )
  let t128 = @simp.rewrite_tac(
    @list.List([@arith.thm("LE_REFL"), @arith.thm("LET_ANTISYM")]),
  )
  let t124 = @term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))")
  let t127 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ n : Num, n <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (HAS_SIZE : ((Cart[A, N]) -> Bool, Num) -> Bool)({(v : Cart[A, N]) | (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i <= n → (P : (Num, A) -> Bool)(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && n < i → (op_dollar : (Cart[A, N], Num) -> A)(v, i) == (select : ((A) -> Bool) -> A)((x : A) => false))}, (nproduct : ((Num) -> Bool, (Num) -> Num) -> Num)(op_dot_dot(1, n), (m : (Num) -> Num)))"),
    fn(
      x126 : @kernel.Thm,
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
        x121 : @kernel.Thm,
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
        let s122 = @tactics.mp_tac(x121)
        fn(
          x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s122(x123)
        }
      })(((x125 : @kernel.Thm) => @bool.spec(t124, x125))(x126))
    },
  )
  let t190 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      @tactics.disch_tac,
                    ),
                    t127,
                  ),
                  t128,
                ),
                @nums.induct_tac,
              ),
              t129,
            ),
            t135,
          ),
          t136,
        ),
        t137,
      ),
      @tactics.conj_tac,
    ),
    t189,
  )
  thm_store.set("HAS_SIZE_CART",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ m : (Num) -> Num, (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (HAS_SIZE : ((A) -> Bool, Num) -> Bool)({(x : A) | P(i, x)}, m(i))) → (HAS_SIZE : ((Cart[A, N]) -> Bool, Num) -> Bool)({(v : Cart[A, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))}, (nproduct : ((Num) -> Bool, (Num) -> Num) -> Num)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), m))"),
      t190,
    ),
  )
}

///|
/// CARD_CART
fn step_46() -> Unit raise {
  let t193 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@sets.thm("FINITE_HAS_SIZE"))]),
  )
  let t192 = @tactics.match_mp_tac(thm_store.get("HAS_SIZE_CART"))
  let t191 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([@sets.thm("HAS_SIZE")]),
      @term_syntax.parse_term("HAS_SIZE((s : (_) -> Bool), (n : Num)) → CARD(s) == n"),
    ),
  )
  let t194 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t191),
      t192,
    ),
    t193,
  )
  thm_store.set("CARD_CART",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num, A) -> Bool, (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (FINITE : ((A) -> Bool) -> Bool)({(x : A) | P(i, x)})) → (CARD : ((Cart[A, N]) -> Bool) -> Num)({(v : Cart[A, N]) | ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → P(i, (op_dollar : (Cart[A, N], Num) -> A)(v, i))}) == (nproduct : ((Num) -> Bool, (Num) -> Num) -> Num)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (CARD : ((A) -> Bool) -> Num)({(x : A) | P(i, x)}))"),
      t194,
    ),
  )
}

///|
/// Library/products.ml:342
fn step_47() -> Unit raise {
  let t196 = @simp.asm_simp_tac(
    @list.List([@sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]),
  )
  let t195 = @tactics.match_mp_tac(thm_store.get("NPRODUCT_EQ"))
  let t197 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t195),
    t196,
  )
  let th = @tactics.prove(
    @term_syntax.parse_term("(∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → nproduct(s, (i : _) => f(i)) == nproduct(s, g)) && (∀ f : (Num) -> Num, ∀ g : (Num) -> Num, ∀ a : Num, ∀ b : Num, (∀ i : Num, a <= i && i <= b → f(i) == g(i)) → nproduct(op_dot_dot(a, b), (i : Num) => f(i)) == nproduct(op_dot_dot(a, b), g)) && (∀ f : (_) -> Num, ∀ g : (_) -> Num, ∀ p : (_) -> Bool, (∀ x : _, p(x) → f(x) == g(x)) → nproduct({(y : _) | p(y)}, (i : _) => f(i)) == nproduct({(y : _) | p(y)}, g))"),
    t197,
  )
  @simp.extend_basic_congs(@lib.map(@bool.spec_all, @bool.conjuncts_rule(th)))
}

///|
/// IPRODUCT_SUPPORT
fn step_48() -> Unit raise {
  let t198 = @simp.rewrite_tac(
    @list.List([@iterate.thm("iproduct"), @iterate.thm("ITERATE_SUPPORT")]),
  )
  thm_store.set("IPRODUCT_SUPPORT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, iproduct(support(op_star, f, s), f) == iproduct(s, f)"),
      t198,
    ),
  )
}

///|
/// IPRODUCT_UNION
fn step_49() -> Unit raise {
  let t199 = @simp.simp_tac(
    @list.List([
      @iterate.thm("iproduct"),
      @iterate.thm("ITERATE_UNION"),
      @iterate.thm("MONOIDAL_INT_MUL"),
    ]),
  )
  thm_store.set("IPRODUCT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) → iproduct(UNION(s, t), f) == iproduct(s, f) * iproduct(t, f)"),
      t199,
    ),
  )
}

///|
/// IPRODUCT_IMAGE
fn step_50() -> Unit raise {
  let t201 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_INT_MUL")]))
  let t200 = @tactics.match_mp_tac(@iterate.thm("ITERATE_IMAGE"))
  let t202 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @iterate.thm("iproduct"),
          @equal.gsym(@iterate.thm("NEUTRAL_INT_MUL")),
        ]),
      ),
      t200,
    ),
    t201,
  )
  thm_store.set("IPRODUCT_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> _, ∀ g : (_) -> Int, ∀ s : (_) -> Bool, (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → iproduct(IMAGE(f, s), g) == iproduct(s, o(g, f))"),
      t202,
    ),
  )
}

///|
/// IPRODUCT_INJECTION
fn step_51() -> Unit raise {
  let t204 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_INT_MUL")]))
  let t203 = @tactics.match_mp_tac(@iterate.thm("ITERATE_INJECTION"))
  let t205 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([@iterate.thm("iproduct")])),
      t203,
    ),
    t204,
  )
  thm_store.set("IPRODUCT_INJECTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ p : (_) -> _, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → IN(p(x), s)) && (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && p(x) == p(y) → x == y) → iproduct(s, o(f, p)) == iproduct(s, f)"),
      t205,
    ),
  )
}

///|
/// IPRODUCT_ADD_SPLIT
fn step_52() -> Unit raise {
  let t206 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NUMSEG_ADD_SPLIT"),
      thm_store.get("IPRODUCT_UNION"),
      @iterate.thm("DISJOINT_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
      @int.arith_rule(@term_syntax.parse_term("(x : Num) < x + 1")),
    ]),
  )
  thm_store.set("IPRODUCT_ADD_SPLIT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, ∀ p : Num, m <= n + 1 → iproduct(op_dot_dot(m, n + p), f) == iproduct(op_dot_dot(m, n), f) * iproduct(op_dot_dot(n + 1, n + p), f)"),
      t206,
    ),
  )
}

///|
/// IPRODUCT_POS_LE
fn step_53() -> Unit raise {
  let t208 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_POS"),
      @sets.thm("IN_INSERT"),
      @int.thm("INT_LE_MUL"),
    ]),
  )
  let t207 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t209 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
      ),
      t207,
    ),
    t208,
  )
  thm_store.set("IPRODUCT_POS_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → int_of_num(0) <= f(x)) → int_of_num(0) <= iproduct(s, f)"),
      t209,
    ),
  )
}

///|
/// IPRODUCT_POS_LE_NUMSEG
fn step_54() -> Unit raise {
  let t210 = @simp.simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_POS_LE"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  thm_store.set("IPRODUCT_POS_LE_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, (∀ x : Num, m <= x && x <= n → int_of_num(0) <= f(x)) → int_of_num(0) <= iproduct(op_dot_dot(m, n), f)"),
      t210,
    ),
  )
}

///|
/// IPRODUCT_POS_LT
fn step_55() -> Unit raise {
  let t212 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_LT_01"),
      @sets.thm("IN_INSERT"),
      @int.thm("INT_LT_MUL"),
    ]),
  )
  let t211 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t213 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
      ),
      t211,
    ),
    t212,
  )
  thm_store.set("IPRODUCT_POS_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → int_of_num(0) < f(x)) → int_of_num(0) < iproduct(s, f)"),
      t213,
    ),
  )
}

///|
/// IPRODUCT_POS_LT_NUMSEG
fn step_56() -> Unit raise {
  let t214 = @simp.simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_POS_LT"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  thm_store.set("IPRODUCT_POS_LT_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, (∀ x : Num, m <= x && x <= n → int_of_num(0) < f(x)) → int_of_num(0) < iproduct(op_dot_dot(m, n), f)"),
      t214,
    ),
  )
}

///|
/// IPRODUCT_OFFSET
fn step_57() -> Unit raise {
  let t215 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t216 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @iterate.thm("NUMSEG_OFFSET_IMAGE"),
        thm_store.get("IPRODUCT_IMAGE"),
        @arith.thm("EQ_ADD_RCANCEL"),
        @iterate.thm("FINITE_NUMSEG"),
      ]),
    ),
    t215,
  )
  thm_store.set("IPRODUCT_OFFSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ p : Num, iproduct(op_dot_dot(m + p, (n : Num) + p), f) == iproduct(op_dot_dot(m, n), (i : Num) => f(i + p))"),
      t216,
    ),
  )
}

///|
/// IPRODUCT_SING
fn step_58() -> Unit raise {
  let t217 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @sets.thm("FINITE_RULES"),
      @sets.thm("NOT_IN_EMPTY"),
      @int.thm("INT_MUL_RID"),
    ]),
  )
  thm_store.set("IPRODUCT_SING",
    @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Int, ∀ x : _, iproduct({x}, f) == f(x)"), t217),
  )
}

///|
/// IPRODUCT_SING_NUMSEG
fn step_59() -> Unit raise {
  let t218 = @simp.rewrite_tac(
    @list.List([@iterate.thm("NUMSEG_SING"), thm_store.get("IPRODUCT_SING")]),
  )
  thm_store.set("IPRODUCT_SING_NUMSEG",
    @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Int, ∀ n : Num, iproduct(op_dot_dot(n, n), f) == f(n)"), t218),
  )
}

///|
/// IPRODUCT_CLAUSES_NUMSEG
fn step_60() -> Unit raise {
  let t221 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")),
      @int.thm("INT_MUL_AC"),
    ]),
  )
  let t220 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_SING"),
      @iterate.thm("IPRODUCT_CLAUSES"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  let t219 = @tactics.repeat_tac(@tactics.strip_tac)
  let t222 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@iterate.thm("NUMSEG_CLAUSES")])),
          t219,
        ),
        @class.cond_cases_tac,
      ),
      t220,
    ),
    t221,
  )
  thm_store.set("IPRODUCT_CLAUSES_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, iproduct(op_dot_dot(m, 0), (f : (Num) -> Int)) == (if m == 0 { f(0) } else { int_of_num(1) })) && (∀ m : Num, ∀ n : Num, iproduct(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { iproduct(op_dot_dot(m, n), f) * f(SUC(n)) } else { iproduct(op_dot_dot(m, n), f) }))"),
      t222,
    ),
  )
}

///|
/// IPRODUCT_EQ
fn step_61() -> Unit raise {
  let t224 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_INT_MUL")]))
  let t223 = @tactics.match_mp_tac(@iterate.thm("ITERATE_EQ"))
  let t225 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([@iterate.thm("iproduct")])),
      t223,
    ),
    t224,
  )
  thm_store.set("IPRODUCT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ g : (_) -> Int, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → iproduct(s, f) == iproduct(s, g)"),
      t225,
    ),
  )
}

///|
/// IPRODUCT_EQ_NUMSEG
fn step_62() -> Unit raise {
  let t226 = @meson.meson_tac(
    @list.List([thm_store.get("IPRODUCT_EQ"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  thm_store.set("IPRODUCT_EQ_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ g : (Num) -> Int, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) == g(i)) → iproduct(op_dot_dot(m, n), f) == iproduct(op_dot_dot(m, n), g)"),
      t226,
    ),
  )
}

///|
/// IPRODUCT_EQ_0
fn step_63() -> Unit raise {
  let t228 = @meson.meson_tac(@list.List([]))
  let t227 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_ENTIRE"),
      @sets.thm("IN_INSERT"),
      @int.thm("INT_OF_NUM_EQ"),
      @calc_num.thm("ARITH"),
      @sets.thm("NOT_IN_EMPTY"),
    ]),
  )
  let t229 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
      ),
      t227,
    ),
    t228,
  )
  thm_store.set("IPRODUCT_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) → (iproduct(s, f) == int_of_num(0)) == (∃ x : _, IN(x, s) && f(x) == int_of_num(0))"),
      t229,
    ),
  )
}

///|
/// IPRODUCT_EQ_0_NUMSEG
fn step_64() -> Unit raise {
  let t230 = @simp.simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_EQ_0"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  thm_store.set("IPRODUCT_EQ_0_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, (iproduct(op_dot_dot(m, n), f) == int_of_num(0)) == (∃ x : Num, m <= x && x <= n && f(x) == int_of_num(0))"),
      t230,
    ),
  )
}

///|
/// IPRODUCT_RESTRICT
fn step_65() -> Unit raise {
  let t232 = @simp.asm_simp_tac(@list.List([]))
  let t231 = @tactics.match_mp_tac(thm_store.get("IPRODUCT_EQ"))
  let t233 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t231),
    t232,
  )
  thm_store.set("IPRODUCT_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) → iproduct(s, (i : _) => if IN(i, s) { f(i) } else { int_of_num(1) }) == iproduct(s, f)"),
      t233,
    ),
  )
}

///|
/// IPRODUCT_RESTRICT_SET
fn step_66() -> Unit raise {
  let t235 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_INT_MUL")]))
  let t234 = @tactics.match_mp_tac(@iterate.thm("ITERATE_RESTRICT_SET"))
  let t236 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @iterate.thm("iproduct"),
          @equal.gsym(@iterate.thm("NEUTRAL_INT_MUL")),
        ]),
      ),
      t234,
    ),
    t235,
  )
  thm_store.set("IPRODUCT_RESTRICT_SET",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ f : (A) -> Int, iproduct({(i : A) | IN(i, s) && P(i)}, f) == iproduct(s, (i : A) => if P(i) { f(i) } else { int_of_num(1) })"),
      t236,
    ),
  )
}

///|
/// IPRODUCT_LE
fn step_67() -> Unit raise {
  let t239 = @meson.meson_tac(
    @list.List([@int.thm("INT_LE_MUL2"), thm_store.get("IPRODUCT_POS_LE")]),
  )
  let t238 = @simp.simp_tac(
    @list.List([
      @sets.thm("IN_INSERT"),
      @iterate.thm("IPRODUCT_CLAUSES"),
      @sets.thm("NOT_IN_EMPTY"),
      @int.thm("INT_LE_REFL"),
    ]),
  )
  let t237 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t240 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
        ),
        t237,
      ),
      t238,
    ),
    t239,
  )
  thm_store.set("IPRODUCT_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → int_of_num(0) <= f(x) && f(x) <= (g : (_) -> Int)(x)) → iproduct(s, f) <= iproduct(s, g)"),
      t240,
    ),
  )
}

///|
/// IPRODUCT_LE_NUMSEG
fn step_68() -> Unit raise {
  let t241 = @simp.simp_tac(
    @list.List([thm_store.get("IPRODUCT_LE"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  thm_store.set("IPRODUCT_LE_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → int_of_num(0) <= f(i) && f(i) <= (g : (Num) -> Int)(i)) → iproduct(op_dot_dot(m, n), f) <= iproduct(op_dot_dot(m, n), g)"),
      t241,
    ),
  )
}

///|
/// IPRODUCT_EQ_1
fn step_69() -> Unit raise {
  let t242 = @simp.simp_tac(
    @list.List([@iterate.thm("ITERATE_EQ_NEUTRAL"), @iterate.thm("MONOIDAL_INT_MUL")]),
  )
  let t243 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@iterate.thm("iproduct"), @equal.gsym(@iterate.thm("NEUTRAL_INT_MUL"))]),
    ),
    t242,
  )
  thm_store.set("IPRODUCT_EQ_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Int, ∀ s : (A) -> Bool, (∀ x : A, IN(x, s) → f(x) == int_of_num(1)) → iproduct(s, f) == int_of_num(1)"),
      t243,
    ),
  )
}

///|
/// IPRODUCT_EQ_1_NUMSEG
fn step_70() -> Unit raise {
  let t244 = @simp.simp_tac(@list.List([thm_store.get("IPRODUCT_EQ_1"), @iterate.thm("IN_NUMSEG")]))
  thm_store.set("IPRODUCT_EQ_1_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) == int_of_num(1)) → iproduct(op_dot_dot(m, n), f) == int_of_num(1)"),
      t244,
    ),
  )
}

///|
/// IPRODUCT_MUL_GEN
fn step_71() -> Unit raise {
  let t247 = @tactics.accept_tac(@iterate.thm("MONOIDAL_INT_MUL"))
  let t246 = @tactics.match_mp_tac(@iterate.thm("ITERATE_OP_GEN"))
  let t245 = @equal.gsym(@iterate.thm("support"))
  let t248 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @equal.gsym(@iterate.thm("NEUTRAL_INT_MUL")),
          t245,
          @iterate.thm("iproduct"),
        ]),
      ),
      t246,
    ),
    t247,
  )
  thm_store.set("IPRODUCT_MUL_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ g : (_) -> Int, ∀ s : (_) -> Bool, FINITE({(x : _) | IN(x, s) && !(f(x) == int_of_num(1))}) && FINITE({(x : _) | IN(x, s) && !(g(x) == int_of_num(1))}) → iproduct(s, (x : _) => f(x) * g(x)) == iproduct(s, f) * iproduct(s, g)"),
      t248,
    ),
  )
}

///|
/// IPRODUCT_MUL
fn step_72() -> Unit raise {
  let t250 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_MUL_AC"),
      @int.thm("INT_MUL_LID"),
    ]),
  )
  let t249 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t251 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      t249,
    ),
    t250,
  )
  thm_store.set("IPRODUCT_MUL",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ g : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) → iproduct(s, (x : _) => f(x) * g(x)) == iproduct(s, f) * iproduct(s, g)"),
      t251,
    ),
  )
}

///|
/// IPRODUCT_MUL_NUMSEG
fn step_73() -> Unit raise {
  let t252 = @simp.simp_tac(
    @list.List([thm_store.get("IPRODUCT_MUL"), @iterate.thm("FINITE_NUMSEG")]),
  )
  thm_store.set("IPRODUCT_MUL_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ g : (Num) -> Int, ∀ m : Num, ∀ n : Num, iproduct(op_dot_dot(m, n), (x : Num) => f(x) * g(x)) == iproduct(op_dot_dot(m, n), f) * iproduct(op_dot_dot(m, n), g)"),
      t252,
    ),
  )
}

///|
/// IPRODUCT_CONST
fn step_74() -> Unit raise {
  let t253 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @sets.thm("CARD_CLAUSES"),
      @int.thm("INT_POW"),
    ]),
  )
  let t254 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t253,
  )
  thm_store.set("IPRODUCT_CONST",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Int, ∀ s : (_) -> Bool, FINITE(s) → iproduct(s, (x : _) => c) == pow(c, CARD(s))"),
      t254,
    ),
  )
}

///|
/// IPRODUCT_CONST_NUMSEG
fn step_75() -> Unit raise {
  let t255 = @simp.simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_CONST"),
      @iterate.thm("CARD_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("IPRODUCT_CONST_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Int, ∀ m : Num, ∀ n : Num, iproduct(op_dot_dot(m, n), (x : Num) => c) == pow(c, n + 1 - m)"),
      t255,
    ),
  )
}

///|
/// IPRODUCT_CONST_NUMSEG_1
fn step_76() -> Unit raise {
  let t256 = @simp.simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_CONST"),
      @iterate.thm("CARD_NUMSEG_1"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("IPRODUCT_CONST_NUMSEG_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Int, ∀ n : Num, iproduct(op_dot_dot(1, n), (x : Num) => c) == pow(c, n)"),
      t256,
    ),
  )
}

///|
/// IPRODUCT_NEG
fn step_77() -> Unit raise {
  let t258 = @simp.rewrite_tac(
    @list.List([@int.thm("INT_MUL_LNEG"), @int.thm("INT_MUL_LID")]),
  )
  let t257 = @equal.gsym(thm_store.get("IPRODUCT_MUL"))
  let t259 = @tactics.then_tac(
    @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("IPRODUCT_CONST")), t257])),
    t258,
  )
  thm_store.set("IPRODUCT_NEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Int, ∀ s : (A) -> Bool, FINITE(s) → iproduct(s, (i : A) => -f(i)) == pow(-int_of_num(1), CARD(s)) * iproduct(s, f)"),
      t259,
    ),
  )
}

///|
/// IPRODUCT_NEG_NUMSEG
fn step_78() -> Unit raise {
  let t260 = @simp.simp_tac(
    @list.List([
      thm_store.get("IPRODUCT_NEG"),
      @iterate.thm("CARD_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("IPRODUCT_NEG_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, iproduct(op_dot_dot(m, n), (i : Num) => -f(i)) == pow(-int_of_num(1), n + 1 - m) * iproduct(op_dot_dot(m, n), f)"),
      t260,
    ),
  )
}

///|
/// IPRODUCT_NEG_NUMSEG_1
fn step_79() -> Unit raise {
  let t261 = @simp.rewrite_tac(
    @list.List([thm_store.get("IPRODUCT_NEG_NUMSEG"), @arith.thm("ADD_SUB")]),
  )
  thm_store.set("IPRODUCT_NEG_NUMSEG_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ n : Num, iproduct(op_dot_dot(1, n), (i : Num) => -f(i)) == pow(-int_of_num(1), n) * iproduct(op_dot_dot(1, n), f)"),
      t261,
    ),
  )
}

///|
/// IPRODUCT_ONE
fn step_80() -> Unit raise {
  let t262 = @simp.simp_tac(@list.List([thm_store.get("IPRODUCT_EQ_1")]))
  thm_store.set("IPRODUCT_ONE",
    @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, iproduct(s, (n : _) => int_of_num(1)) == int_of_num(1)"), t262),
  )
}

///|
/// IPRODUCT_LE_1
fn step_81() -> Unit raise {
  let t271 = @simp.asm_simp_tac(@list.List([thm_store.get("IPRODUCT_POS_LE")]))
  let t270 = @tactics.match_mp_tac(@int.thm("INT_LE_MUL2"))
  let t269 = @simp.gen_rewrite_tac(
    fn(
      x266 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s267 = @equal.rand_conv(x266)
      fn(x268 : @kernel.Term) -> @kernel.Thm raise { s267(x268) }
    },
    @list.List([@equal.gsym(@int.thm("INT_MUL_LID"))]),
  )
  let t265 = @tactics.repeat_tac(@tactics.strip_tac)
  let t264 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_LE_REFL"),
      @sets.thm("IN_INSERT"),
    ]),
  )
  let t263 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t272 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.gen_tac,
                @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
              ),
              t263,
            ),
            t264,
          ),
          t265,
        ),
        t269,
      ),
      t270,
    ),
    t271,
  )
  thm_store.set("IPRODUCT_LE_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → int_of_num(0) <= f(x) && f(x) <= int_of_num(1)) → iproduct(s, f) <= int_of_num(1)"),
      t272,
    ),
  )
}

///|
/// IPRODUCT_ABS
fn step_82() -> Unit raise {
  let t273 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_ABS_MUL"),
      @int.thm("INT_ABS_NUM"),
    ]),
  )
  let t274 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t273,
  )
  thm_store.set("IPRODUCT_ABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, FINITE(s) → iproduct(s, (x : _) => abs(f(x))) == abs(iproduct(s, f))"),
      t274,
    ),
  )
}

///|
/// IPRODUCT_CLOSED
fn step_83() -> Unit raise {
  let t283 = @simp.asm_simp_tac(
    @list.List([@iterate.thm("NEUTRAL_INT_MUL"), @equal.gsym(@iterate.thm("iproduct"))]),
  )
  let t279 = @term_syntax.parse_term("(P : (Int) -> Bool)")
  let t282 = @tactics.disch_then(fn(
    x281 : @kernel.Thm,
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
      x276 : @kernel.Thm,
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
      let s277 = @tactics.mp_tac(x276)
      fn(
        x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s277(x278)
      }
    })(((x280 : @kernel.Thm) => @bool.spec(t279, x280))(x281))
  })
  let t275 = @tactics.mp_tac(
    @drule.match_mp(@iterate.thm("ITERATE_CLOSED"))(@iterate.thm("MONOIDAL_INT_MUL")),
  )
  let t284 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t275),
      t282,
    ),
    t283,
  )
  thm_store.set("IPRODUCT_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, ∀ f : (A) -> Int, ∀ s : (A) -> Bool, P(int_of_num(1)) && (∀ x : Int, ∀ y : Int, P(x) && P(y) → P(x * y)) && (∀ a : A, IN(a, s) → P(f(a))) → P(iproduct(s, f))"),
      t284,
    ),
  )
}

///|
/// IPRODUCT_RELATED
fn step_84() -> Unit raise {
  let t289 = @meson.asm_meson_tac(@list.List([]))
  let t288 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("iproduct")), @iterate.thm("NEUTRAL_INT_MUL")]),
  )
  let t286 = @drule.match_mp(@iterate.thm("ITERATE_RELATED"))(
    @iterate.thm("MONOIDAL_INT_MUL"),
  )
  let t287 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(R : (Int, Int) -> Bool)"), t286),
  )
  let t285 = @tactics.repeat_tac(@tactics.disch_tac)
  let t290 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t285,
        ),
        t287,
      ),
      t288,
    ),
    t289,
  )
  thm_store.set("IPRODUCT_RELATED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Int, Int) -> Bool, ∀ f : (A) -> Int, ∀ g : (A) -> Int, ∀ s : (A) -> Bool, R(int_of_num(1), int_of_num(1)) && (∀ m : Int, ∀ n : Int, ∀ m' : Int, ∀ n' : Int, R(m, n) && R(m', n') → R(m * m', n * n')) && FINITE(s) && (∀ i : A, IN(i, s) → R(f(i), g(i))) → R(iproduct(s, f), iproduct(s, g))"),
      t290,
    ),
  )
}

///|
/// IPRODUCT_CLOSED_NONEMPTY
fn step_85() -> Unit raise {
  let t299 = @simp.asm_simp_tac(
    @list.List([@iterate.thm("NEUTRAL_INT_MUL"), @equal.gsym(@iterate.thm("iproduct"))]),
  )
  let t295 = @term_syntax.parse_term("(P : (Int) -> Bool)")
  let t298 = @tactics.disch_then(fn(
    x297 : @kernel.Thm,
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
      x292 : @kernel.Thm,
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
      let s293 = @tactics.mp_tac(x292)
      fn(
        x294 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s293(x294)
      }
    })(((x296 : @kernel.Thm) => @bool.spec(t295, x296))(x297))
  })
  let t291 = @tactics.mp_tac(
    @drule.match_mp(@iterate.thm("ITERATE_CLOSED_NONEMPTY"))(
      @iterate.thm("MONOIDAL_INT_MUL"),
    ),
  )
  let t300 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t291),
      t298,
    ),
    t299,
  )
  thm_store.set("IPRODUCT_CLOSED_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, ∀ f : (A) -> Int, ∀ s : (A) -> Bool, FINITE(s) && !(s == {}) && (∀ x : Int, ∀ y : Int, P(x) && P(y) → P(x * y)) && (∀ a : A, IN(a, s) → P(f(a))) → P(iproduct(s, f))"),
      t300,
    ),
  )
}

///|
/// IPRODUCT_RELATED_NONEMPTY
fn step_86() -> Unit raise {
  let t305 = @meson.asm_meson_tac(@list.List([]))
  let t304 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("iproduct")), @iterate.thm("NEUTRAL_INT_MUL")]),
  )
  let t302 = @drule.match_mp(@iterate.thm("ITERATE_RELATED_NONEMPTY"))(
    @iterate.thm("MONOIDAL_INT_MUL"),
  )
  let t303 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(R : (Int, Int) -> Bool)"), t302),
  )
  let t301 = @tactics.repeat_tac(@tactics.disch_tac)
  let t306 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t301,
        ),
        t303,
      ),
      t304,
    ),
    t305,
  )
  thm_store.set("IPRODUCT_RELATED_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Int, Int) -> Bool, ∀ f : (A) -> Int, ∀ g : (A) -> Int, ∀ s : (A) -> Bool, (∀ m : Int, ∀ n : Int, ∀ m' : Int, ∀ n' : Int, R(m, n) && R(m', n') → R(m * m', n * n')) && FINITE(s) && !(s == {}) && (∀ i : A, IN(i, s) → R(f(i), g(i))) → R(iproduct(s, f), iproduct(s, g))"),
      t306,
    ),
  )
}

///|
/// IPRODUCT_CLAUSES_LEFT
fn step_87() -> Unit raise {
  let t307 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @equal.gsym(@iterate.thm("NUMSEG_LREC")),
        @iterate.thm("IPRODUCT_CLAUSES"),
        @iterate.thm("FINITE_NUMSEG"),
        @iterate.thm("IN_NUMSEG"),
      ]),
    ),
    @int.arith_tac,
  )
  thm_store.set("IPRODUCT_CLAUSES_LEFT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, m <= n → iproduct(op_dot_dot(m, n), f) == f(m) * iproduct(op_dot_dot(m + 1, n), f)"),
      t307,
    ),
  )
}

///|
/// IPRODUCT_CLAUSES_RIGHT
fn step_88() -> Unit raise {
  let t308 = @simp.simp_tac(
    @list.List([@arith.thm("LT_REFL"), thm_store.get("IPRODUCT_CLAUSES_NUMSEG"), @arith.thm("SUC_SUB1")]),
  )
  let t309 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      @nums.induct_tac,
    ),
    t308,
  )
  thm_store.set("IPRODUCT_CLAUSES_RIGHT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, 0 < n && m <= n → iproduct(op_dot_dot(m, n), f) == iproduct(op_dot_dot(m, n - 1), f) * f(n)"),
      t309,
    ),
  )
}

///|
/// INT_OF_NUM_NPRODUCT
fn step_89() -> Unit raise {
  let t310 = @simp.simp_tac(
    @list.List([
      @iterate.thm("IPRODUCT_CLAUSES"),
      @iterate.thm("NPRODUCT_CLAUSES"),
      @equal.gsym(@int.thm("INT_OF_NUM_MUL")),
    ]),
  )
  let t311 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t310,
  )
  thm_store.set("INT_OF_NUM_NPRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) → int_of_num(nproduct(s, f)) == iproduct(s, (x : A) => int_of_num(f(x)))"),
      t311,
    ),
  )
}

///|
/// IPRODUCT_SUPERSET
fn step_90() -> Unit raise {
  let t312 = @simp.simp_tac(
    @list.List([
      @iterate.thm("iproduct"),
      @equal.gsym(@iterate.thm("NEUTRAL_INT_MUL")),
      @iterate.thm("ITERATE_SUPERSET"),
      @iterate.thm("MONOIDAL_INT_MUL"),
    ]),
  )
  thm_store.set("IPRODUCT_SUPERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Int, ∀ u : (A) -> Bool, ∀ v : (A) -> Bool, SUBSET(u, v) && (∀ x : A, IN(x, v) && !IN(x, u) → f(x) == int_of_num(1)) → iproduct(v, f) == iproduct(u, f)"),
      t312,
    ),
  )
}

///|
/// IPRODUCT_UNIV
fn step_91() -> Unit raise {
  let t314 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_INT_MUL")]))
  let t313 = @tactics.match_mp_tac(@iterate.thm("ITERATE_UNIV"))
  let t315 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([@iterate.thm("iproduct")])),
      t313,
    ),
    t314,
  )
  thm_store.set("IPRODUCT_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Int, ∀ s : (A) -> Bool, SUBSET(support(op_star, f, UNIV), s) → iproduct(s, f) == iproduct(UNIV, f)"),
      t315,
    ),
  )
}

///|
/// IPRODUCT_PAIR
fn step_92() -> Unit raise {
  let t316 = @simp.rewrite_tac(
    @list.List([@iterate.thm("iproduct"), @iterate.thm("NEUTRAL_INT_MUL")]),
  )
  let t317 = @tactics.then_tac(
    @tactics.mp_tac(
      @drule.match_mp(@iterate.thm("ITERATE_PAIR"))(@iterate.thm("MONOIDAL_INT_MUL")),
    ),
    t316,
  )
  thm_store.set("IPRODUCT_PAIR",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Int, ∀ m : Num, ∀ n : Num, iproduct(op_dot_dot(2 * m, 2 * n + 1), f) == iproduct(op_dot_dot(m, n), (i : Num) => f(2 * i) * f(2 * i + 1))"),
      t317,
    ),
  )
}

///|
/// IPRODUCT_REFLECT
fn step_93() -> Unit raise {
  let t323 = @simp.rewrite_tac(@list.List([@iterate.thm("NEUTRAL_INT_MUL")]))
  let t322 = @simp.gen_rewrite_tac(
    fn(
      x319 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s320 = @equal.land_conv(x319)
      fn(x321 : @kernel.Term) -> @kernel.Thm raise { s320(x321) }
    },
    @list.List([
      @drule.match_mp(@iterate.thm("ITERATE_REFLECT"))(@iterate.thm("MONOIDAL_INT_MUL")),
    ]),
  )
  let t318 = @simp.rewrite_tac(@list.List([@iterate.thm("iproduct")]))
  let t324 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t318),
      t322,
    ),
    t323,
  )
  thm_store.set("IPRODUCT_REFLECT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : (Num) -> Int, ∀ m : Num, ∀ n : Num, iproduct(op_dot_dot(m, n), x) == (if n < m { int_of_num(1) } else { iproduct(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })"),
      t324,
    ),
  )
}

///|
/// IPRODUCT_DELETE
fn step_94() -> Unit raise {
  let t325 = @simp.simp_tac(
    @list.List([
      @iterate.thm("iproduct"),
      @iterate.thm("ITERATE_DELETE"),
      @iterate.thm("MONOIDAL_INT_MUL"),
    ]),
  )
  thm_store.set("IPRODUCT_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Int, ∀ s : (_) -> Bool, ∀ a : _, FINITE(s) && IN(a, s) → f(a) * iproduct(DELETE(s, a), f) == iproduct(s, f)"),
      t325,
    ),
  )
}

///|
/// IPRODUCT_DELTA
fn step_95() -> Unit raise {
  let t326 = @simp.simp_tac(
    @list.List([@iterate.thm("ITERATE_DELTA"), @iterate.thm("MONOIDAL_INT_MUL")]),
  )
  let t327 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@iterate.thm("iproduct"), @equal.gsym(@iterate.thm("NEUTRAL_INT_MUL"))]),
    ),
    t326,
  )
  thm_store.set("IPRODUCT_DELTA",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (_) -> Bool, ∀ a : _, iproduct(s, (x : _) => if x == a { (b : Int) } else { int_of_num(1) }) == (if IN(a, s) { b } else { int_of_num(1) })"),
      t327,
    ),
  )
}

///|
/// INT_POW_NSUM
fn step_96() -> Unit raise {
  let t329 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NSUM_CLAUSES"),
      @iterate.thm("IPRODUCT_CLAUSES"),
      @int.thm("INT_POW"),
      @int.thm("INT_POW_ADD"),
    ]),
  )
  let t328 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t330 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      t328,
    ),
    t329,
  )
  thm_store.set("INT_POW_NSUM",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ n : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) → pow(x, nsum(s, n)) == iproduct(s, (i : A) => pow(x, n(i)))"),
      t330,
    ),
  )
}

///|
/// Library/products.ml:647
fn step_97() -> Unit raise {
  let t332 = @simp.asm_simp_tac(
    @list.List([@sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]),
  )
  let t331 = @tactics.match_mp_tac(thm_store.get("IPRODUCT_EQ"))
  let t333 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t331),
    t332,
  )
  let th = @tactics.prove(
    @term_syntax.parse_term("(∀ f : (_) -> Int, ∀ g : (_) -> Int, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → iproduct(s, (i : _) => f(i)) == iproduct(s, g)) && (∀ f : (Num) -> Int, ∀ g : (Num) -> Int, ∀ a : Num, ∀ b : Num, (∀ i : Num, a <= i && i <= b → f(i) == g(i)) → iproduct(op_dot_dot(a, b), (i : Num) => f(i)) == iproduct(op_dot_dot(a, b), g)) && (∀ f : (_) -> Int, ∀ g : (_) -> Int, ∀ p : (_) -> Bool, (∀ x : _, p(x) → f(x) == g(x)) → iproduct({(y : _) | p(y)}, (i : _) => f(i)) == iproduct({(y : _) | p(y)}, g))"),
    t333,
  )
  @simp.extend_basic_congs(@lib.map(@bool.spec_all, @bool.conjuncts_rule(th)))
}

///|
/// Library/products.ml:662
fn step_98() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// PRODUCT_SUPPORT
fn step_99() -> Unit raise {
  let t334 = @simp.rewrite_tac(
    @list.List([@iterate.thm("product"), @iterate.thm("ITERATE_SUPPORT")]),
  )
  thm_store.set("PRODUCT_SUPPORT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, product(support(op_star, f, s), f) == product(s, f)"),
      t334,
    ),
  )
}

///|
/// PRODUCT_UNION
fn step_100() -> Unit raise {
  let t335 = @simp.simp_tac(
    @list.List([
      @iterate.thm("product"),
      @iterate.thm("ITERATE_UNION"),
      @iterate.thm("MONOIDAL_REAL_MUL"),
    ]),
  )
  thm_store.set("PRODUCT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, FINITE(s) && FINITE(t) && DISJOINT(s, t) → product(UNION(s, t), f) == product(s, f) * product(t, f)"),
      t335,
    ),
  )
}

///|
/// PRODUCT_IMAGE
fn step_101() -> Unit raise {
  let t337 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_REAL_MUL")]))
  let t336 = @tactics.match_mp_tac(@iterate.thm("ITERATE_IMAGE"))
  let t338 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @iterate.thm("product"),
          @equal.gsym(@iterate.thm("NEUTRAL_REAL_MUL")),
        ]),
      ),
      t336,
    ),
    t337,
  )
  thm_store.set("PRODUCT_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> _, ∀ g : (_) -> Real, ∀ s : (_) -> Bool, (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → product(IMAGE(f, s), g) == product(s, o(g, f))"),
      t338,
    ),
  )
}

///|
/// PRODUCT_INJECTION
fn step_102() -> Unit raise {
  let t340 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_REAL_MUL")]))
  let t339 = @tactics.match_mp_tac(@iterate.thm("ITERATE_INJECTION"))
  let t341 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("product")])), t339),
    t340,
  )
  thm_store.set("PRODUCT_INJECTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ p : (_) -> _, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → IN(p(x), s)) && (∀ x : _, ∀ y : _, IN(x, s) && IN(y, s) && p(x) == p(y) → x == y) → product(s, o(f, p)) == product(s, f)"),
      t341,
    ),
  )
}

///|
/// PRODUCT_ADD_SPLIT
fn step_103() -> Unit raise {
  let t342 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NUMSEG_ADD_SPLIT"),
      thm_store.get("PRODUCT_UNION"),
      @iterate.thm("DISJOINT_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
      @int.arith_rule(@term_syntax.parse_term("(x : Num) < x + 1")),
    ]),
  )
  thm_store.set("PRODUCT_ADD_SPLIT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, ∀ p : Num, m <= n + 1 → product(op_dot_dot(m, n + p), f) == product(op_dot_dot(m, n), f) * product(op_dot_dot(n + 1, n + p), f)"),
      t342,
    ),
  )
}

///|
/// PRODUCT_POS_LE
fn step_104() -> Unit raise {
  let t344 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @realarith.thm("REAL_POS"),
      @sets.thm("IN_INSERT"),
      @realax.thm("REAL_LE_MUL"),
    ]),
  )
  let t343 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t345 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
      ),
      t343,
    ),
    t344,
  )
  thm_store.set("PRODUCT_POS_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → real_of_num(0) <= f(x)) → real_of_num(0) <= product(s, f)"),
      t345,
    ),
  )
}

///|
/// PRODUCT_POS_LE_NUMSEG
fn step_105() -> Unit raise {
  let t346 = @simp.simp_tac(
    @list.List([
      thm_store.get("PRODUCT_POS_LE"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  thm_store.set("PRODUCT_POS_LE_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∀ x : Num, m <= x && x <= n → real_of_num(0) <= f(x)) → real_of_num(0) <= product(op_dot_dot(m, n), f)"),
      t346,
    ),
  )
}

///|
/// PRODUCT_POS_LT
fn step_106() -> Unit raise {
  let t348 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @real.thm("REAL_LT_01"),
      @sets.thm("IN_INSERT"),
      @real.thm("REAL_LT_MUL"),
    ]),
  )
  let t347 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t349 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
      ),
      t347,
    ),
    t348,
  )
  thm_store.set("PRODUCT_POS_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → real_of_num(0) < f(x)) → real_of_num(0) < product(s, f)"),
      t349,
    ),
  )
}

///|
/// PRODUCT_POS_LT_NUMSEG
fn step_107() -> Unit raise {
  let t350 = @simp.simp_tac(
    @list.List([
      thm_store.get("PRODUCT_POS_LT"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  thm_store.set("PRODUCT_POS_LT_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∀ x : Num, m <= x && x <= n → real_of_num(0) < f(x)) → real_of_num(0) < product(op_dot_dot(m, n), f)"),
      t350,
    ),
  )
}

///|
/// PRODUCT_OFFSET
fn step_108() -> Unit raise {
  let t351 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t352 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @iterate.thm("NUMSEG_OFFSET_IMAGE"),
        thm_store.get("PRODUCT_IMAGE"),
        @arith.thm("EQ_ADD_RCANCEL"),
        @iterate.thm("FINITE_NUMSEG"),
      ]),
    ),
    t351,
  )
  thm_store.set("PRODUCT_OFFSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ p : Num, product(op_dot_dot(m + p, (n : Num) + p), f) == product(op_dot_dot(m, n), (i : Num) => f(i + p))"),
      t352,
    ),
  )
}

///|
/// PRODUCT_SING
fn step_109() -> Unit raise {
  let t353 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @sets.thm("FINITE_RULES"),
      @sets.thm("NOT_IN_EMPTY"),
      @realarith.thm("REAL_MUL_RID"),
    ]),
  )
  thm_store.set("PRODUCT_SING",
    @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Real, ∀ x : _, product({x}, f) == f(x)"), t353),
  )
}

///|
/// PRODUCT_SING_NUMSEG
fn step_110() -> Unit raise {
  let t354 = @simp.rewrite_tac(
    @list.List([@iterate.thm("NUMSEG_SING"), thm_store.get("PRODUCT_SING")]),
  )
  thm_store.set("PRODUCT_SING_NUMSEG",
    @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ n : Num, product(op_dot_dot(n, n), f) == f(n)"), t354),
  )
}

///|
/// PRODUCT_CLAUSES_NUMSEG
fn step_111() -> Unit raise {
  let t357 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")),
      @real.thm("REAL_MUL_AC"),
    ]),
  )
  let t356 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("PRODUCT_SING"),
      @iterate.thm("PRODUCT_CLAUSES"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  let t355 = @tactics.repeat_tac(@tactics.strip_tac)
  let t358 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@iterate.thm("NUMSEG_CLAUSES")])),
          t355,
        ),
        @class.cond_cases_tac,
      ),
      t356,
    ),
    t357,
  )
  thm_store.set("PRODUCT_CLAUSES_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, product(op_dot_dot(m, 0), (f : (Num) -> Real)) == (if m == 0 { f(0) } else { real_of_num(1) })) && (∀ m : Num, ∀ n : Num, product(op_dot_dot(m, SUC(n)), f) == (if m <= SUC(n) { product(op_dot_dot(m, n), f) * f(SUC(n)) } else { product(op_dot_dot(m, n), f) }))"),
      t358,
    ),
  )
}

///|
/// PRODUCT_EQ
fn step_112() -> Unit raise {
  let t360 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_REAL_MUL")]))
  let t359 = @tactics.match_mp_tac(@iterate.thm("ITERATE_EQ"))
  let t361 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("product")])), t359),
    t360,
  )
  thm_store.set("PRODUCT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ g : (_) -> Real, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → product(s, f) == product(s, g)"),
      t361,
    ),
  )
}

///|
/// PRODUCT_EQ_NUMSEG
fn step_113() -> Unit raise {
  let t362 = @meson.meson_tac(
    @list.List([thm_store.get("PRODUCT_EQ"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  thm_store.set("PRODUCT_EQ_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) == g(i)) → product(op_dot_dot(m, n), f) == product(op_dot_dot(m, n), g)"),
      t362,
    ),
  )
}

///|
/// PRODUCT_EQ_0
fn step_114() -> Unit raise {
  let t364 = @meson.meson_tac(@list.List([]))
  let t363 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @realarith.thm("REAL_ENTIRE"),
      @sets.thm("IN_INSERT"),
      @realax.thm("REAL_OF_NUM_EQ"),
      @calc_num.thm("ARITH"),
      @sets.thm("NOT_IN_EMPTY"),
    ]),
  )
  let t365 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
      ),
      t363,
    ),
    t364,
  )
  thm_store.set("PRODUCT_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → (product(s, f) == real_of_num(0)) == (∃ x : _, IN(x, s) && f(x) == real_of_num(0))"),
      t365,
    ),
  )
}

///|
/// PRODUCT_EQ_0_NUMSEG
fn step_115() -> Unit raise {
  let t366 = @simp.simp_tac(
    @list.List([
      thm_store.get("PRODUCT_EQ_0"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  thm_store.set("PRODUCT_EQ_0_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (product(op_dot_dot(m, n), f) == real_of_num(0)) == (∃ x : Num, m <= x && x <= n && f(x) == real_of_num(0))"),
      t366,
    ),
  )
}

///|
/// PRODUCT_RESTRICT
fn step_116() -> Unit raise {
  let t368 = @simp.asm_simp_tac(@list.List([]))
  let t367 = @tactics.match_mp_tac(thm_store.get("PRODUCT_EQ"))
  let t369 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t367),
    t368,
  )
  thm_store.set("PRODUCT_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → product(s, (i : _) => if IN(i, s) { f(i) } else { real_of_num(1) }) == product(s, f)"),
      t369,
    ),
  )
}

///|
/// PRODUCT_RESTRICT_SET
fn step_117() -> Unit raise {
  let t371 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_REAL_MUL")]))
  let t370 = @tactics.match_mp_tac(@iterate.thm("ITERATE_RESTRICT_SET"))
  let t372 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @iterate.thm("product"),
          @equal.gsym(@iterate.thm("NEUTRAL_REAL_MUL")),
        ]),
      ),
      t370,
    ),
    t371,
  )
  thm_store.set("PRODUCT_RESTRICT_SET",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ f : (A) -> Real, product({(i : A) | IN(i, s) && P(i)}, f) == product(s, (i : A) => if P(i) { f(i) } else { real_of_num(1) })"),
      t372,
    ),
  )
}

///|
/// PRODUCT_LE
fn step_118() -> Unit raise {
  let t375 = @meson.meson_tac(
    @list.List([@real.thm("REAL_LE_MUL2"), thm_store.get("PRODUCT_POS_LE")]),
  )
  let t374 = @simp.simp_tac(
    @list.List([
      @sets.thm("IN_INSERT"),
      @iterate.thm("PRODUCT_CLAUSES"),
      @sets.thm("NOT_IN_EMPTY"),
      @realax.thm("REAL_LE_REFL"),
    ]),
  )
  let t373 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t376 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
        ),
        t373,
      ),
      t374,
    ),
    t375,
  )
  thm_store.set("PRODUCT_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → real_of_num(0) <= f(x) && f(x) <= (g : (_) -> Real)(x)) → product(s, f) <= product(s, g)"),
      t376,
    ),
  )
}

///|
/// PRODUCT_LE_NUMSEG
fn step_119() -> Unit raise {
  let t377 = @simp.simp_tac(
    @list.List([thm_store.get("PRODUCT_LE"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  thm_store.set("PRODUCT_LE_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → real_of_num(0) <= f(i) && f(i) <= (g : (Num) -> Real)(i)) → product(op_dot_dot(m, n), f) <= product(op_dot_dot(m, n), g)"),
      t377,
    ),
  )
}

///|
/// PRODUCT_EQ_1
fn step_120() -> Unit raise {
  let t378 = @simp.simp_tac(
    @list.List([@iterate.thm("ITERATE_EQ_NEUTRAL"), @iterate.thm("MONOIDAL_REAL_MUL")]),
  )
  let t379 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@iterate.thm("product"), @equal.gsym(@iterate.thm("NEUTRAL_REAL_MUL"))]),
    ),
    t378,
  )
  thm_store.set("PRODUCT_EQ_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Real, ∀ s : (A) -> Bool, (∀ x : A, IN(x, s) → f(x) == real_of_num(1)) → product(s, f) == real_of_num(1)"),
      t379,
    ),
  )
}

///|
/// PRODUCT_EQ_1_NUMSEG
fn step_121() -> Unit raise {
  let t380 = @simp.simp_tac(@list.List([thm_store.get("PRODUCT_EQ_1"), @iterate.thm("IN_NUMSEG")]))
  thm_store.set("PRODUCT_EQ_1_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, (∀ i : Num, m <= i && i <= n → f(i) == real_of_num(1)) → product(op_dot_dot(m, n), f) == real_of_num(1)"),
      t380,
    ),
  )
}

///|
/// PRODUCT_MUL_GEN
fn step_122() -> Unit raise {
  let t383 = @tactics.accept_tac(@iterate.thm("MONOIDAL_REAL_MUL"))
  let t382 = @tactics.match_mp_tac(@iterate.thm("ITERATE_OP_GEN"))
  let t381 = @equal.gsym(@iterate.thm("support"))
  let t384 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @equal.gsym(@iterate.thm("NEUTRAL_REAL_MUL")),
          t381,
          @iterate.thm("product"),
        ]),
      ),
      t382,
    ),
    t383,
  )
  thm_store.set("PRODUCT_MUL_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ g : (_) -> Real, ∀ s : (_) -> Bool, FINITE({(x : _) | IN(x, s) && !(f(x) == real_of_num(1))}) && FINITE({(x : _) | IN(x, s) && !(g(x) == real_of_num(1))}) → product(s, (x : _) => f(x) * g(x)) == product(s, f) * product(s, g)"),
      t384,
    ),
  )
}

///|
/// PRODUCT_MUL
fn step_123() -> Unit raise {
  let t386 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @real.thm("REAL_MUL_AC"),
      @realax.thm("REAL_MUL_LID"),
    ]),
  )
  let t385 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t387 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      t385,
    ),
    t386,
  )
  thm_store.set("PRODUCT_MUL",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ g : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → product(s, (x : _) => f(x) * g(x)) == product(s, f) * product(s, g)"),
      t387,
    ),
  )
}

///|
/// PRODUCT_MUL_NUMSEG
fn step_124() -> Unit raise {
  let t388 = @simp.simp_tac(
    @list.List([thm_store.get("PRODUCT_MUL"), @iterate.thm("FINITE_NUMSEG")]),
  )
  thm_store.set("PRODUCT_MUL_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ m : Num, ∀ n : Num, product(op_dot_dot(m, n), (x : Num) => f(x) * g(x)) == product(op_dot_dot(m, n), f) * product(op_dot_dot(m, n), g)"),
      t388,
    ),
  )
}

///|
/// PRODUCT_CONST
fn step_125() -> Unit raise {
  let t389 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @sets.thm("CARD_CLAUSES"),
      @realax.thm("real_pow"),
    ]),
  )
  let t390 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t389,
  )
  thm_store.set("PRODUCT_CONST",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Real, ∀ s : (_) -> Bool, FINITE(s) → product(s, (x : _) => c) == pow(c, CARD(s))"),
      t390,
    ),
  )
}

///|
/// PRODUCT_CONST_NUMSEG
fn step_126() -> Unit raise {
  let t391 = @simp.simp_tac(
    @list.List([
      thm_store.get("PRODUCT_CONST"),
      @iterate.thm("CARD_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("PRODUCT_CONST_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Real, ∀ m : Num, ∀ n : Num, product(op_dot_dot(m, n), (x : Num) => c) == pow(c, n + 1 - m)"),
      t391,
    ),
  )
}

///|
/// PRODUCT_CONST_NUMSEG_1
fn step_127() -> Unit raise {
  let t392 = @simp.simp_tac(
    @list.List([
      thm_store.get("PRODUCT_CONST"),
      @iterate.thm("CARD_NUMSEG_1"),
      @iterate.thm("FINITE_NUMSEG"),
    ]),
  )
  thm_store.set("PRODUCT_CONST_NUMSEG_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Real, ∀ n : Num, product(op_dot_dot(1, n), (x : Num) => c) == pow(c, n)"),
      t392,
    ),
  )
}

///|
/// PRODUCT_NEG
fn step_128() -> Unit raise {
  let t394 = @simp.rewrite_tac(
    @list.List([@calc_int.thm("REAL_MUL_LNEG"), @realax.thm("REAL_MUL_LID")]),
  )
  let t393 = @equal.gsym(thm_store.get("PRODUCT_MUL"))
  let t395 = @tactics.then_tac(
    @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("PRODUCT_CONST")), t393])),
    t394,
  )
  thm_store.set("PRODUCT_NEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Real, ∀ s : (A) -> Bool, FINITE(s) → product(s, (i : A) => -f(i)) == pow(-real_of_num(1), CARD(s)) * product(s, f)"),
      t395,
    ),
  )
}

///|
/// PRODUCT_NEG_NUMSEG
fn step_129() -> Unit raise {
  let t396 = @simp.simp_tac(
    @list.List([thm_store.get("PRODUCT_NEG"), @iterate.thm("CARD_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]),
  )
  thm_store.set("PRODUCT_NEG_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, product(op_dot_dot(m, n), (i : Num) => -f(i)) == pow(-real_of_num(1), n + 1 - m) * product(op_dot_dot(m, n), f)"),
      t396,
    ),
  )
}

///|
/// PRODUCT_NEG_NUMSEG_1
fn step_130() -> Unit raise {
  let t397 = @simp.rewrite_tac(
    @list.List([thm_store.get("PRODUCT_NEG_NUMSEG"), @arith.thm("ADD_SUB")]),
  )
  thm_store.set("PRODUCT_NEG_NUMSEG_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ n : Num, product(op_dot_dot(1, n), (i : Num) => -f(i)) == pow(-real_of_num(1), n) * product(op_dot_dot(1, n), f)"),
      t397,
    ),
  )
}

///|
/// PRODUCT_INV
fn step_131() -> Unit raise {
  let t398 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @real.thm("REAL_INV_1"),
      @real.thm("REAL_INV_MUL"),
    ]),
  )
  let t399 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t398,
  )
  thm_store.set("PRODUCT_INV",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → product(s, (x : _) => inv(f(x))) == inv(product(s, f))"),
      t399,
    ),
  )
}

///|
/// PRODUCT_DIV
fn step_132() -> Unit raise {
  let t400 = @simp.simp_tac(
    @list.List([@realax.thm("real_div"), thm_store.get("PRODUCT_MUL"), thm_store.get("PRODUCT_INV")]),
  )
  thm_store.set("PRODUCT_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ g : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → product(s, (x : _) => f(x) / g(x)) == product(s, f) / product(s, g)"),
      t400,
    ),
  )
}

///|
/// PRODUCT_DIV_NUMSEG
fn step_133() -> Unit raise {
  let t401 = @simp.simp_tac(
    @list.List([thm_store.get("PRODUCT_DIV"), @iterate.thm("FINITE_NUMSEG")]),
  )
  thm_store.set("PRODUCT_DIV_NUMSEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ m : Num, ∀ n : Num, product(op_dot_dot(m, n), (x : Num) => f(x) / g(x)) == product(op_dot_dot(m, n), f) / product(op_dot_dot(m, n), g)"),
      t401,
    ),
  )
}

///|
/// PRODUCT_ONE
fn step_134() -> Unit raise {
  let t402 = @simp.simp_tac(@list.List([thm_store.get("PRODUCT_EQ_1")]))
  thm_store.set("PRODUCT_ONE",
    @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, product(s, (n : _) => real_of_num(1)) == real_of_num(1)"), t402),
  )
}

///|
/// PRODUCT_LE_1
fn step_135() -> Unit raise {
  let t411 = @simp.asm_simp_tac(@list.List([thm_store.get("PRODUCT_POS_LE")]))
  let t410 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t409 = @simp.gen_rewrite_tac(
    fn(
      x406 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s407 = @equal.rand_conv(x406)
      fn(x408 : @kernel.Term) -> @kernel.Thm raise { s407(x408) }
    },
    @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]),
  )
  let t405 = @tactics.repeat_tac(@tactics.strip_tac)
  let t404 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @realax.thm("REAL_LE_REFL"),
      @sets.thm("IN_INSERT"),
    ]),
  )
  let t403 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t412 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.gen_tac,
                @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
              ),
              t403,
            ),
            t404,
          ),
          t405,
        ),
        t409,
      ),
      t410,
    ),
    t411,
  )
  thm_store.set("PRODUCT_LE_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) && (∀ x : _, IN(x, s) → real_of_num(0) <= f(x) && f(x) <= real_of_num(1)) → product(s, f) <= real_of_num(1)"),
      t412,
    ),
  )
}

///|
/// PRODUCT_ABS
fn step_136() -> Unit raise {
  let t413 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @real.thm("REAL_ABS_MUL"),
      @calc_int.thm("REAL_ABS_NUM"),
    ]),
  )
  let t414 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t413,
  )
  thm_store.set("PRODUCT_ABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → product(s, (x : _) => abs(f(x))) == abs(product(s, f))"),
      t414,
    ),
  )
}

///|
/// PRODUCT_CLOSED
fn step_137() -> Unit raise {
  let t423 = @simp.asm_simp_tac(
    @list.List([@iterate.thm("NEUTRAL_REAL_MUL"), @equal.gsym(@iterate.thm("product"))]),
  )
  let t419 = @term_syntax.parse_term("(P : (Real) -> Bool)")
  let t422 = @tactics.disch_then(fn(
    x421 : @kernel.Thm,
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
      x416 : @kernel.Thm,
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
      let s417 = @tactics.mp_tac(x416)
      fn(
        x418 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s417(x418)
      }
    })(((x420 : @kernel.Thm) => @bool.spec(t419, x420))(x421))
  })
  let t415 = @tactics.mp_tac(
    @drule.match_mp(@iterate.thm("ITERATE_CLOSED"))(@iterate.thm("MONOIDAL_REAL_MUL")),
  )
  let t424 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t415),
      t422,
    ),
    t423,
  )
  thm_store.set("PRODUCT_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ f : (A) -> Real, ∀ s : (A) -> Bool, P(real_of_num(1)) && (∀ x : Real, ∀ y : Real, P(x) && P(y) → P(x * y)) && (∀ a : A, IN(a, s) → P(f(a))) → P(product(s, f))"),
      t424,
    ),
  )
}

///|
/// PRODUCT_RELATED
fn step_138() -> Unit raise {
  let t429 = @meson.asm_meson_tac(@list.List([]))
  let t428 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("product")), @iterate.thm("NEUTRAL_REAL_MUL")]),
  )
  let t426 = @drule.match_mp(@iterate.thm("ITERATE_RELATED"))(
    @iterate.thm("MONOIDAL_REAL_MUL"),
  )
  let t427 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(R : (Real, Real) -> Bool)"), t426),
  )
  let t425 = @tactics.repeat_tac(@tactics.disch_tac)
  let t430 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t425,
        ),
        t427,
      ),
      t428,
    ),
    t429,
  )
  thm_store.set("PRODUCT_RELATED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Real, Real) -> Bool, ∀ f : (A) -> Real, ∀ g : (A) -> Real, ∀ s : (A) -> Bool, R(real_of_num(1), real_of_num(1)) && (∀ m : Real, ∀ n : Real, ∀ m' : Real, ∀ n' : Real, R(m, n) && R(m', n') → R(m * m', n * n')) && FINITE(s) && (∀ i : A, IN(i, s) → R(f(i), g(i))) → R(product(s, f), product(s, g))"),
      t430,
    ),
  )
}

///|
/// PRODUCT_CLOSED_NONEMPTY
fn step_139() -> Unit raise {
  let t439 = @simp.asm_simp_tac(
    @list.List([@iterate.thm("NEUTRAL_REAL_MUL"), @equal.gsym(@iterate.thm("product"))]),
  )
  let t435 = @term_syntax.parse_term("(P : (Real) -> Bool)")
  let t438 = @tactics.disch_then(fn(
    x437 : @kernel.Thm,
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
      x432 : @kernel.Thm,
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
      let s433 = @tactics.mp_tac(x432)
      fn(
        x434 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s433(x434)
      }
    })(((x436 : @kernel.Thm) => @bool.spec(t435, x436))(x437))
  })
  let t431 = @tactics.mp_tac(
    @drule.match_mp(@iterate.thm("ITERATE_CLOSED_NONEMPTY"))(
      @iterate.thm("MONOIDAL_REAL_MUL"),
    ),
  )
  let t440 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t431),
      t438,
    ),
    t439,
  )
  thm_store.set("PRODUCT_CLOSED_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ f : (A) -> Real, ∀ s : (A) -> Bool, FINITE(s) && !(s == {}) && (∀ x : Real, ∀ y : Real, P(x) && P(y) → P(x * y)) && (∀ a : A, IN(a, s) → P(f(a))) → P(product(s, f))"),
      t440,
    ),
  )
}

///|
/// PRODUCT_RELATED_NONEMPTY
fn step_140() -> Unit raise {
  let t445 = @meson.asm_meson_tac(@list.List([]))
  let t444 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("product")), @iterate.thm("NEUTRAL_REAL_MUL")]),
  )
  let t442 = @drule.match_mp(@iterate.thm("ITERATE_RELATED_NONEMPTY"))(
    @iterate.thm("MONOIDAL_REAL_MUL"),
  )
  let t443 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(R : (Real, Real) -> Bool)"), t442),
  )
  let t441 = @tactics.repeat_tac(@tactics.disch_tac)
  let t446 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t441,
        ),
        t443,
      ),
      t444,
    ),
    t445,
  )
  thm_store.set("PRODUCT_RELATED_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (Real, Real) -> Bool, ∀ f : (A) -> Real, ∀ g : (A) -> Real, ∀ s : (A) -> Bool, (∀ m : Real, ∀ n : Real, ∀ m' : Real, ∀ n' : Real, R(m, n) && R(m', n') → R(m * m', n * n')) && FINITE(s) && !(s == {}) && (∀ i : A, IN(i, s) → R(f(i), g(i))) → R(product(s, f), product(s, g))"),
      t446,
    ),
  )
}

///|
/// PRODUCT_CLAUSES_LEFT
fn step_141() -> Unit raise {
  let t447 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @equal.gsym(@iterate.thm("NUMSEG_LREC")),
        @iterate.thm("PRODUCT_CLAUSES"),
        @iterate.thm("FINITE_NUMSEG"),
        @iterate.thm("IN_NUMSEG"),
      ]),
    ),
    @int.arith_tac,
  )
  thm_store.set("PRODUCT_CLAUSES_LEFT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, m <= n → product(op_dot_dot(m, n), f) == f(m) * product(op_dot_dot(m + 1, n), f)"),
      t447,
    ),
  )
}

///|
/// PRODUCT_CLAUSES_RIGHT
fn step_142() -> Unit raise {
  let t448 = @simp.simp_tac(
    @list.List([@arith.thm("LT_REFL"), thm_store.get("PRODUCT_CLAUSES_NUMSEG"), @arith.thm("SUC_SUB1")]),
  )
  let t449 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      @nums.induct_tac,
    ),
    t448,
  )
  thm_store.set("PRODUCT_CLAUSES_RIGHT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, 0 < n && m <= n → product(op_dot_dot(m, n), f) == product(op_dot_dot(m, n - 1), f) * f(n)"),
      t449,
    ),
  )
}

///|
/// REAL_OF_NUM_NPRODUCT
fn step_143() -> Unit raise {
  let t450 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @iterate.thm("NPRODUCT_CLAUSES"),
      @equal.gsym(@realax.thm("REAL_OF_NUM_MUL")),
    ]),
  )
  let t451 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")),
    ),
    t450,
  )
  thm_store.set("REAL_OF_NUM_NPRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) → real_of_num(nproduct(s, f)) == product(s, (x : A) => real_of_num(f(x)))"),
      t451,
    ),
  )
}

///|
/// PRODUCT_SUPERSET
fn step_144() -> Unit raise {
  let t452 = @simp.simp_tac(
    @list.List([
      @iterate.thm("product"),
      @equal.gsym(@iterate.thm("NEUTRAL_REAL_MUL")),
      @iterate.thm("ITERATE_SUPERSET"),
      @iterate.thm("MONOIDAL_REAL_MUL"),
    ]),
  )
  thm_store.set("PRODUCT_SUPERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Real, ∀ u : (A) -> Bool, ∀ v : (A) -> Bool, SUBSET(u, v) && (∀ x : A, IN(x, v) && !IN(x, u) → f(x) == real_of_num(1)) → product(v, f) == product(u, f)"),
      t452,
    ),
  )
}

///|
/// PRODUCT_UNIV
fn step_145() -> Unit raise {
  let t454 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_REAL_MUL")]))
  let t453 = @tactics.match_mp_tac(@iterate.thm("ITERATE_UNIV"))
  let t455 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("product")])), t453),
    t454,
  )
  thm_store.set("PRODUCT_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> Real, ∀ s : (A) -> Bool, SUBSET(support(op_star, f, UNIV), s) → product(s, f) == product(UNIV, f)"),
      t455,
    ),
  )
}

///|
/// PRODUCT_PAIR
fn step_146() -> Unit raise {
  let t456 = @simp.rewrite_tac(
    @list.List([@iterate.thm("product"), @iterate.thm("NEUTRAL_REAL_MUL")]),
  )
  let t457 = @tactics.then_tac(
    @tactics.mp_tac(
      @drule.match_mp(@iterate.thm("ITERATE_PAIR"))(@iterate.thm("MONOIDAL_REAL_MUL")),
    ),
    t456,
  )
  thm_store.set("PRODUCT_PAIR",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, product(op_dot_dot(2 * m, 2 * n + 1), f) == product(op_dot_dot(m, n), (i : Num) => f(2 * i) * f(2 * i + 1))"),
      t457,
    ),
  )
}

///|
/// PRODUCT_REFLECT
fn step_147() -> Unit raise {
  let t463 = @simp.rewrite_tac(@list.List([@iterate.thm("NEUTRAL_REAL_MUL")]))
  let t462 = @simp.gen_rewrite_tac(
    fn(
      x459 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s460 = @equal.land_conv(x459)
      fn(x461 : @kernel.Term) -> @kernel.Thm raise { s460(x461) }
    },
    @list.List([
      @drule.match_mp(@iterate.thm("ITERATE_REFLECT"))(@iterate.thm("MONOIDAL_REAL_MUL")),
    ]),
  )
  let t458 = @simp.rewrite_tac(@list.List([@iterate.thm("product")]))
  let t464 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t458),
      t462,
    ),
    t463,
  )
  thm_store.set("PRODUCT_REFLECT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : (Num) -> Real, ∀ m : Num, ∀ n : Num, product(op_dot_dot(m, n), x) == (if n < m { real_of_num(1) } else { product(op_dot_dot(0, n - m), (i : Num) => x(n - i)) })"),
      t464,
    ),
  )
}

///|
/// PRODUCT_DELETE
fn step_148() -> Unit raise {
  let t465 = @simp.simp_tac(
    @list.List([
      @iterate.thm("product"),
      @iterate.thm("ITERATE_DELETE"),
      @iterate.thm("MONOIDAL_REAL_MUL"),
    ]),
  )
  thm_store.set("PRODUCT_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, ∀ a : _, FINITE(s) && IN(a, s) → f(a) * product(DELETE(s, a), f) == product(s, f)"),
      t465,
    ),
  )
}

///|
/// PRODUCT_DELTA
fn step_149() -> Unit raise {
  let t466 = @simp.simp_tac(
    @list.List([@iterate.thm("ITERATE_DELTA"), @iterate.thm("MONOIDAL_REAL_MUL")]),
  )
  let t467 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@iterate.thm("product"), @equal.gsym(@iterate.thm("NEUTRAL_REAL_MUL"))]),
    ),
    t466,
  )
  thm_store.set("PRODUCT_DELTA",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (_) -> Bool, ∀ a : _, product(s, (x : _) => if x == a { (b : Real) } else { real_of_num(1) }) == (if IN(a, s) { b } else { real_of_num(1) })"),
      t467,
    ),
  )
}

///|
/// REAL_POW_NSUM
fn step_150() -> Unit raise {
  let t469 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NSUM_CLAUSES"),
      @iterate.thm("PRODUCT_CLAUSES"),
      @realax.thm("real_pow"),
      @real.thm("REAL_POW_ADD"),
    ]),
  )
  let t468 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t470 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
      t468,
    ),
    t469,
  )
  thm_store.set("REAL_POW_NSUM",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : (A) -> Num, ∀ s : (A) -> Bool, FINITE(s) → pow(x, nsum(s, n)) == product(s, (i : A) => pow(x, n(i)))"),
      t470,
    ),
  )
}

///|
/// POLYNOMIAL_FUNCTION_PRODUCT
fn step_151() -> Unit raise {
  let t473 = @simp.simp_tac(
    @list.List([@sets.thm("FORALL_IN_INSERT"), @iterate.thm("POLYNOMIAL_FUNCTION_MUL")]),
  )
  let t472 = @simp.simp_tac(
    @list.List([
      @iterate.thm("PRODUCT_CLAUSES"),
      @iterate.thm("POLYNOMIAL_FUNCTION_CONST"),
    ]),
  )
  let t471 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t474 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(
          @list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]),
        ),
        t471,
      ),
      t472,
    ),
    t473,
  )
  thm_store.set("POLYNOMIAL_FUNCTION_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ p : (Real, A) -> Real, FINITE(s) && (∀ i : A, IN(i, s) → polynomial_function((x : Real) => p(x, i))) → polynomial_function((x : Real) => product(s, p(x)))"),
      t474,
    ),
  )
}

///|
/// Library/products.ml:974
fn step_152() -> Unit raise {
  let t476 = @simp.asm_simp_tac(
    @list.List([@sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]),
  )
  let t475 = @tactics.match_mp_tac(thm_store.get("PRODUCT_EQ"))
  let t477 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t475),
    t476,
  )
  let th = @tactics.prove(
    @term_syntax.parse_term("(∀ f : (_) -> Real, ∀ g : (_) -> Real, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → f(x) == g(x)) → product(s, (i : _) => f(i)) == product(s, g)) && (∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ a : Num, ∀ b : Num, (∀ i : Num, a <= i && i <= b → f(i) == g(i)) → product(op_dot_dot(a, b), (i : Num) => f(i)) == product(op_dot_dot(a, b), g)) && (∀ f : (_) -> Real, ∀ g : (_) -> Real, ∀ p : (_) -> Bool, (∀ x : _, p(x) → f(x) == g(x)) → product({(y : _) | p(y)}, (i : _) => f(i)) == product({(y : _) | p(y)}, g))"),
    t477,
  )
  @simp.extend_basic_congs(@lib.map(@bool.spec_all, @bool.conjuncts_rule(th)))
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
}
