// Translated from upstream Library/bitsize.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/bitsize")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// bitsize
fn step_1() -> Unit raise {
  thm_store.set("bitsize",
    @pair.new_definition(
      @term_syntax.parse_term("(bitsize : (Num) -> Num)((n : Num)) == minimal((i : Num) => n < EXP(2, i))"),
    ),
  )
}

///|
/// BITSIZE_0
fn step_2() -> Unit raise {
  let t1 = @tactics.match_mp_tac(@arith.thm("MINIMAL_UNIQUE"))
  let t2 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("bitsize")])), t1),
    @int.arith_tac,
  )
  thm_store.set("BITSIZE_0", @tactics.prove(@term_syntax.parse_term("bitsize(0) == 0"), t2))
}

///|
/// BITSIZE_POW2
fn step_3() -> Unit raise {
  let t3 = @tactics.match_mp_tac(@arith.thm("MINIMAL_UNIQUE"))
  let t4 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([thm_store.get("bitsize"), @arith.thm("LT_EXP")])),
      ),
      t3,
    ),
    @int.arith_tac,
  )
  thm_store.set("BITSIZE_POW2",
    @tactics.prove(@term_syntax.parse_term("∀ k : Num, bitsize(EXP(2, k)) == k + 1"), t4),
  )
}

///|
/// BITSIZE_1
fn step_4() -> Unit raise {
  let t5 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6 = @tactics.then_tac(
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("0"), thm_store.get("BITSIZE_POW2"))),
    t5,
  )
  thm_store.set("BITSIZE_1", @tactics.prove(@term_syntax.parse_term("bitsize(1) == 1"), t6))
}

///|
/// BITSIZE_2
fn step_5() -> Unit raise {
  let t7 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8 = @tactics.then_tac(
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("1"), thm_store.get("BITSIZE_POW2"))),
    t7,
  )
  thm_store.set("BITSIZE_2", @tactics.prove(@term_syntax.parse_term("bitsize(2) == 2"), t8))
}

///|
/// BITSIZE_LE
fn step_6() -> Unit raise {
  let t21 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("LE_EXP"), @calc_num.thm("ARITH_EQ")]),
  )
  let t20 = @tactics.match_mp_tac(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(
      @arith.thm("LTE_TRANS"),
    ),
  )
  let t18 = @tactics.conjuncts_then2(
    fn(
      x12 : @kernel.Thm,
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
      let s13 = @tactics.assume_tac(x12)
      fn(
        x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s13(x14)
      }
    },
    fn(
      x15 : @kernel.Thm,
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
      let s16 = @tactics.mp_tac(x15)
      fn(
        x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s16(x17)
      }
    },
  )
  let t19 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(t18),
  )
  let t11 = @list.List([
    @tactics.all_tac,
    @meson.meson_tac(@list.List([@arith.thm("LE_REFL")])),
  ])
  let t10 = @simp.simp_tac(
    @list.List([
      @arith.thm("MINIMAL_LE"),
      @meson.meson(
        @list.List([@arith.thm("LT_POW2_REFL")]),
        @term_syntax.parse_term("∃ i : Num, (n : Num) < EXP(2, i)"),
      ),
    ]),
  )
  let t9 = @simp.rewrite_tac(@list.List([thm_store.get("bitsize")]))
  let t22 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9),
              t10,
            ),
            @tactics.eq_tac,
          ),
          t11,
        ),
        t19,
      ),
      t20,
    ),
    t21,
  )
  thm_store.set("BITSIZE_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (bitsize(n) <= k) == (n < EXP(2, k))"),
      t22,
    ),
  )
}

///|
/// BITSIZE
fn step_7() -> Unit raise {
  let t23 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("BITSIZE_LE")), @arith.thm("LE_REFL")]),
  )
  thm_store.set("BITSIZE",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, n < EXP(2, bitsize(n))"), t23),
  )
}

///|
/// BITSIZE_UNIQUE
fn step_8() -> Unit raise {
  let t25 = @meson.meson_tac(
    @list.List([@arith.thm("LT_ANTISYM"), @arith.thm("LT_CASES"), @arith.thm("LT_TRANS")]),
  )
  let t24 = @equal.gsym(thm_store.get("BITSIZE_LE"))
  let t26 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT")), t24])),
    t25,
  )
  thm_store.set("BITSIZE_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (bitsize(n) == k) == (n < EXP(2, k) && (∀ j : Num, j < k → EXP(2, j) <= n))"),
      t26,
    ),
  )
}

///|
/// BITSIZE_UNIQUE_ALT
fn step_9() -> Unit raise {
  let t27 = @meson.meson_tac(
    @list.List([
      @arith.thm("NOT_LE"),
      @arith.thm("LE_EXP"),
      @int.arith_rule(@term_syntax.parse_term("!(2 == 0)")),
      @arith.thm("LE_TRANS"),
      @arith.thm("LE_ANTISYM"),
    ]),
  )
  let t28 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_UNIQUE")])),
    t27,
  )
  thm_store.set("BITSIZE_UNIQUE_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (bitsize(n) == k) == (∀ j : Num, (n < EXP(2, j)) == (k <= j))"),
      t28,
    ),
  )
}

///|
/// BITSIZE_EQ_0
fn step_10() -> Unit raise {
  let t29 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_UNIQUE"), @arith.thm("LT")])),
    @int.arith_tac,
  )
  thm_store.set("BITSIZE_EQ_0",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, (bitsize(n) == 0) == (n == 0)"), t29),
  )
}

///|
/// BITSIZE_MONO
fn step_11() -> Unit raise {
  let t33 = @simp.asm_rewrite_tac(@list.List([thm_store.get("BITSIZE")]))
  let t31 = @term_syntax.parse_term("(n : Num)")
  let t32 = @tactics.trans_tac(@arith.thm("LET_TRANS"))(t31)
  let t30 = @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_LE")]))
  let t34 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t30),
      t32,
    ),
    t33,
  )
  thm_store.set("BITSIZE_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → bitsize(m) <= bitsize(n)"),
      t34,
    ),
  )
}

///|
/// BITSIZE_MAX
fn step_12() -> Unit raise {
  let t36 = @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (m : Num) → MAX(m, n) == m"))
  let t37 = @simp.asm_simp_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) → MAX(m, n) == n")),
      thm_store.get("BITSIZE_MONO"),
      t36,
    ]),
  )
  let t35 = @tactics.disj_cases_tac(
    @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) || n <= m")),
  )
  let t38 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t35),
    t37,
  )
  thm_store.set("BITSIZE_MAX",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, bitsize(MAX(m, n)) == MAX(bitsize(m), bitsize(n))"),
      t38,
    ),
  )
}

///|
/// BITSIZE_MIN
fn step_13() -> Unit raise {
  let t40 = @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (m : Num) → MIN(m, n) == n"))
  let t41 = @simp.asm_simp_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) → MIN(m, n) == m")),
      thm_store.get("BITSIZE_MONO"),
      t40,
    ]),
  )
  let t39 = @tactics.disj_cases_tac(
    @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) || n <= m")),
  )
  let t42 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t39),
    t41,
  )
  thm_store.set("BITSIZE_MIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, bitsize(MIN(m, n)) == MIN(bitsize(m), bitsize(n))"),
      t42,
    ),
  )
}

///|
/// BITSIZE_MULT_LE
fn step_14() -> Unit raise {
  let t45 = @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE")]))
  let t44 = @tactics.match_mp_tac(@arith.thm("LT_MULT2"))
  let t43 = @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_LE"), @arith.thm("EXP_ADD")]))
  let t46 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t43),
      t44,
    ),
    t45,
  )
  thm_store.set("BITSIZE_MULT_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, bitsize(m * n) <= bitsize(m) + bitsize(n)"),
      t46,
    ),
  )
}

///|
/// BITSIZE_REV_EQ
fn step_15() -> Unit raise {
  let t48 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((n : Num) - 1 < n) == !(n == 0)")),
      thm_store.get("BITSIZE_EQ_0"),
    ]),
  )
  let t47 = @equal.gsym(thm_store.get("BITSIZE_LE"))
  let t49 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT")), t47])),
    t48,
  )
  thm_store.set("BITSIZE_REV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, (EXP(2, bitsize(n) - 1) <= n) == !(n == 0)"),
      t49,
    ),
  )
}

///|
/// BITSIZE_REV
fn step_16() -> Unit raise {
  let t50 = @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_REV_EQ")]))
  thm_store.set("BITSIZE_REV",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, !(n == 0) → EXP(2, bitsize(n) - 1) <= n"),
      t50,
    ),
  )
}

///|
/// BITSIZE_REV_EQ_ALT
fn step_17() -> Unit raise {
  let t57 = @simp.asm_rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((n : Num) == SUC(n - 1)) == !(n == 0)")),
      thm_store.get("BITSIZE_EQ_0"),
    ]),
  )
  let t56 = @tactics.match_mp_tac(@arith.thm("EQ_IMP_LE"))
  let t55 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@bool.conjunct2(@arith.thm("EXP")))]),
  )
  let t54 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("LE_MULT_LCANCEL"), thm_store.get("BITSIZE_REV_EQ")]),
  )
  let t52 = @term_syntax.parse_term("2 * EXP(2, bitsize((n : Num)) - 1)")
  let t53 = @tactics.trans_tac(@arith.thm("LE_TRANS"))(t52)
  let t51 = @simp.asm_rewrite_tac(@list.List([thm_store.get("BITSIZE_0"), @calc_num.thm("ARITH")]))
  let t58 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.gen_tac,
                  @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")),
                ),
                t51,
              ),
              t53,
            ),
            t54,
          ),
          t55,
        ),
        t56,
      ),
      @tactics.ap_term_tac,
    ),
    t57,
  )
  thm_store.set("BITSIZE_REV_EQ_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, (EXP(2, bitsize(n)) <= 2 * n) == !(n == 0)"),
      t58,
    ),
  )
}

///|
/// BITSIZE_REV_ALT
fn step_18() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_REV_EQ_ALT")]))
  thm_store.set("BITSIZE_REV_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, !(n == 0) → EXP(2, bitsize(n)) <= 2 * n"),
      t59,
    ),
  )
}

///|
/// LE_BITSIZE
fn step_19() -> Unit raise {
  let t62 = @equal.gsym(thm_store.get("BITSIZE_LE"))
  let t63 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT")), t62]))
  let t61 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("LE_0"), @calc_num.thm("ARITH")]),
  )
  let t60 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t64 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t60),
        t61,
      ),
      t63,
    ),
    @int.asm_arith_tac,
  )
  thm_store.set("LE_BITSIZE",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (k <= bitsize(n)) == (!(k == 0) → EXP(2, k - 1) <= n)"),
      t64,
    ),
  )
}

///|
/// LE_BITSIZE_ALT
fn step_20() -> Unit raise {
  let t69 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@bool.conjunct2(@arith.thm("EXP")))]),
  )
  let t68 = @tactics.match_mp_tac(
    @int.arith_rule(@term_syntax.parse_term("2 * (a : Num) == (b : Num) → (a <= (n : Num)) == (b <= 2 * n)")),
  )
  let t67 = @simp.asm_rewrite_tac(@list.List([]))
  let t66 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t65 = @simp.rewrite_tac(@list.List([thm_store.get("LE_BITSIZE")]))
  let t70 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t65),
              t66,
            ),
            t67,
          ),
          t68,
        ),
        t69,
      ),
      @tactics.ap_term_tac,
    ),
    @int.asm_arith_tac,
  )
  thm_store.set("LE_BITSIZE_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (k <= bitsize(n)) == (!(k == 0) → EXP(2, k) <= 2 * n)"),
      t70,
    ),
  )
}

///|
/// BITSIZE_UNIQUE_EQ
fn step_21() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([thm_store.get("LE_BITSIZE_ALT"), @arith.thm("EXP_ADD")]))
  let t74 = @simp.gen_rewrite_tac(
    fn(
      x71 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s72 = @equal.land_conv(x71)
      fn(x73 : @kernel.Term) -> @kernel.Thm raise { s72(x73) }
    },
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((n : Num) == (k : Num)) == (k <= n && !(k + 1 <= n))")),
    ]),
  )
  let t76 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t74),
      t75,
    ),
    @int.arith_tac,
  )
  thm_store.set("BITSIZE_UNIQUE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (bitsize(n) == k) == (n < EXP(2, k) && (!(k == 0) → EXP(2, k) <= 2 * n))"),
      t76,
    ),
  )
}

///|
/// BITSIZE_MULT
fn step_22() -> Unit raise {
  let t83 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("BITSIZE"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH_EQ"),
      thm_store.get("BITSIZE_REV_EQ_ALT"),
    ]),
  )
  let t82 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("EXP_ADD"),
      @arith.thm("LT_MULT_LCANCEL"),
      @arith.thm("LE_MULT_LCANCEL"),
    ]),
  )
  let t81 = @simp.once_rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("2 * ((a : Num) * (b : Num)) == a * (2 * b)"))]),
  )
  let t80 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(@arith.thm("LE_ANTISYM")),
      thm_store.get("LE_BITSIZE_ALT"),
      thm_store.get("BITSIZE_LE"),
    ]),
  )
  let t79 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), thm_store.get("BITSIZE_0")]),
  )
  let t77 = @tactics.repeat_tac(@tactics.gen_tac)
  let t78 = @list.List([
    @simp.rewrite_tac(@list.List([@arith.thm("MULT_SYM"), @arith.thm("ADD_SYM")])),
    t77,
  ])
  let t84 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.match_mp_tac(
                    @class.taut(
                      @term_syntax.parse_term("((p : Bool) → (q : Bool)) && p → p && q"),
                    ),
                  ),
                  @tactics.conj_tac,
                ),
                t78,
              ),
              @class.cond_cases_tac,
            ),
            t79,
          ),
          t80,
        ),
        t81,
      ),
      t82,
    ),
    t83,
  )
  thm_store.set("BITSIZE_MULT",
    @tactics.prove(
      @term_syntax.parse_term("(∀ k : Num, ∀ n : Num, bitsize(EXP(2, k) * n) == (if n == 0 { 0 } else { k + bitsize(n) })) && (∀ k : Num, ∀ n : Num, bitsize(n * EXP(2, k)) == (if n == 0 { 0 } else { bitsize(n) + k }))"),
      t84,
    ),
  )
}

///|
/// BITSIZE_MULT_ADD
fn step_23() -> Unit raise {
  let t93 = @tactics.then_tac(
    @tactics.match_mp_tac(thm_store.get("BITSIZE_MONO")),
    @int.arith_tac,
  )
  let t94 = @list.List([
    @simp.asm_rewrite_tac(@list.List([thm_store.get("BITSIZE_MULT"), @arith.thm("LE_REFL")])),
    t93,
  ])
  let t92 = @term_syntax.parse_term("bitsize(EXP(2, (k : Num)) * (m : Num))")
  let t95 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.trans_tac(@arith.thm("LE_TRANS"))(t92),
      @tactics.conj_tac,
    ),
    t94,
  )
  let t91 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((m : Num) + 1 <= (r : Num)) == (m < r)")),
      thm_store.get("BITSIZE"),
    ]),
  )
  let t90 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("EXP_ADD"),
      @arith.thm("LE_MULT_LCANCEL"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH_EQ"),
    ]),
  )
  let t88 = @term_syntax.parse_term("EXP(2, (k : Num)) * ((m : Num) + 1)")
  let t89 = @tactics.trans_tac(@arith.thm("LTE_TRANS"))(t88)
  let t96 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_LE")])), t89),
          t90,
        ),
        t91,
      ),
      @int.asm_arith_tac,
    ),
    t95,
  ])
  let t87 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("LE_ANTISYM"))]))
  let t85 = @tactics.repeat_tac(@tactics.strip_tac)
  let t86 = @list.List([
    @simp.rewrite_tac(
      @list.List([@arith.thm("MULT_SYM"), @arith.thm("ADD_SYM"), @theorems.thm("DISJ_SYM")]),
    ),
    t85,
  ])
  let t97 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.match_mp_tac(
              @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) && p → p && q")),
            ),
            @tactics.conj_tac,
          ),
          t86,
        ),
        t87,
      ),
      @tactics.conj_tac,
    ),
    t96,
  )
  thm_store.set("BITSIZE_MULT_ADD",
    @tactics.prove(
      @term_syntax.parse_term("(∀ k : Num, ∀ m : Num, ∀ n : Num, !(m == 0) && n < EXP(2, k) → bitsize(EXP(2, k) * m + n) == k + bitsize(m)) && (∀ k : Num, ∀ m : Num, ∀ n : Num, !(m == 0) && n < EXP(2, k) → bitsize(m * EXP(2, k) + n) == k + bitsize(m)) && (∀ k : Num, ∀ m : Num, ∀ n : Num, !(m == 0) && n < EXP(2, k) → bitsize(n + EXP(2, k) * m) == k + bitsize(m)) && (∀ k : Num, ∀ m : Num, ∀ n : Num, !(m == 0) && n < EXP(2, k) → bitsize(n + m * EXP(2, k)) == k + bitsize(m))"),
      t97,
    ),
  )
}

///|
/// BITSIZE_DIV
fn step_24() -> Unit raise {
  let t108 = @simp.rewrite_tac(
    @list.List([@arith.thm("ADD_SUB"), @arith.thm("ADD_EQ_0"), @calc_num.thm("ARITH_EQ")]),
  )
  let t107 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((a : Num) < (b : Num)) == (a + 1 <= b)")),
      thm_store.get("LE_BITSIZE"),
    ]),
  )
  let t106 = @simp.asm_simp_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("!((n : Num) <= (k : Num)) → ((j : Num) < n - k) == (k + j < n)"),
      ),
    ]),
  )
  let t105 = @int.arith_rule(
    @term_syntax.parse_term("!((n : Num) <= (k : Num)) → k + (n - k) == n"),
  )
  let t109 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.asm_simp_tac(
          @list.List([@equal.gsym(@arith.thm("EXP_ADD")), thm_store.get("BITSIZE"), t105]),
        ),
        t106,
      ),
      t107,
    ),
    t108,
  )
  let t104 = @simp.asm_rewrite_tac(@list.List([thm_store.get("BITSIZE"), @arith.thm("LE_EXP")]))
  let t102 = @term_syntax.parse_term("EXP(2, bitsize((n : Num)))")
  let t103 = @tactics.trans_tac(@arith.thm("LTE_TRANS"))(t102)
  let t101 = @simp.rewrite_tac(
    @list.List([
      @bool.conjunct1(@arith.thm("LT")),
      @arith.thm("MULT_CLAUSES"),
      @arith.thm("EXP"),
    ]),
  )
  let t110 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.asm_simp_tac(
              @list.List([
                @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (k : Num) → n - k == 0")),
              ]),
            ),
            t101,
          ),
          t103,
        ),
        t104,
      ),
      @int.asm_arith_tac,
    ),
    t109,
  ])
  let t100 = @class.asm_cases_tac(@term_syntax.parse_term("bitsize((n : Num)) <= (k : Num)"))
  let t99 = @simp.simp_tac(
    @list.List([
      @arith.thm("RDIV_LT_EQ"),
      @arith.thm("LE_RDIV_EQ"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH_EQ"),
    ]),
  )
  let t98 = @simp.rewrite_tac(@list.List([thm_store.get("BITSIZE_UNIQUE")]))
  let t111 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t98),
        t99,
      ),
      t100,
    ),
    t110,
  )
  thm_store.set("BITSIZE_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, bitsize(DIV(n, EXP(2, k))) == bitsize(n) - k"),
      t111,
    ),
  )
}

///|
/// BITSIZE_CONV
fn step_25() -> Unit {
  fn bitfun(x112 : Int64, x113 : @num.Num) -> Int64 raise {
    let k = x112
    let n = x113
    if @num.eq_num(n, @num.num_0) {
      k
    } else {
      let t114 = @num.quo_num(n, @num.num_2)
      bitfun((k + 1L), t114)
    }
  }
  bitsize_conv_c.set(fn(x115 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x115
    match tm {
      @kernel.Term::Comb(@kernel.Term::Const("bitsize", _), ntm) if @nums.is_numeral(
          ntm,
        ) => {
        let ktm = @nums.mk_small_numeral(bitfun(0L, @basics.dest_numeral(ntm)))
        let th = @bool.specl(@list.List([ntm, ktm]), thm_store.get("BITSIZE_UNIQUE_EQ"))
        @bool.eqt_elim(
          @equal.conv_rule(@equal.rand_conv(@calc_num.num_reduce_conv), th),
        )
      }
      _ => raise Failure("BITSIZE_CONV")
    }
  })
}

///|
let bitsize_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "BITSIZE_CONV",
)

///|
/// `BITSIZE_CONV`
pub fn bitsize_conv(x : @kernel.Term) -> @kernel.Thm raise {
  bitsize_conv_c.get()(x)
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
}
