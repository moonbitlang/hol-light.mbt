// Translated from upstream Library/binary.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/binary")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// BOUNDED_FINITE
fn step_1() -> Unit raise {
  let t3 = @simp.asm_simp_tac(
    @list.List([
      @sets.thm("SUBSET"),
      @iterate.thm("IN_NUMSEG"),
      @iterate.thm("FINITE_NUMSEG"),
      @arith.thm("LE_0"),
    ]),
  )
  let t2 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (n : Num))"))
  let t1 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t4 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1),
      t2,
    ),
    t3,
  )
  thm_store.set("BOUNDED_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, (∀ x : Num, IN(x, s) → x <= (n : Num)) → FINITE(s)"),
      t4,
    ),
  )
}

///|
/// EVEN_NSUM
fn step_2() -> Unit raise {
  let t6 = @simp.asm_simp_tac(
    @list.List([
      @iterate.thm("NSUM_CLAUSES"),
      @calc_num.thm("ARITH"),
      @arith.thm("EVEN_ADD"),
      @sets.thm("IN_INSERT"),
    ]),
  )
  let t5 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t7 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])), t5),
    t6,
  )
  thm_store.set("EVEN_NSUM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (_) -> Bool, FINITE(s) && (∀ i : _, IN(i, s) → EVEN((f : (_) -> Num)(i))) → EVEN(nsum(s, f))"),
      t7,
    ),
  )
}

///|
/// bitset
fn step_3() -> Unit raise {
  thm_store.set("bitset",
    @pair.new_definition(
      @term_syntax.parse_term("(bitset : (Num, Num) -> Bool)((n : Num)) == {(i : Num) | ODD(DIV(n, EXP(2, i)))}"),
    ),
  )
}

///|
/// binarysum
fn step_4() -> Unit raise {
  thm_store.set("binarysum",
    @pair.new_definition(
      @term_syntax.parse_term("(binarysum : ((Num) -> Bool) -> Num)((s : (Num) -> Bool)) == nsum(s, (i : Num) => EXP(2, i))"),
    ),
  )
}

///|
/// BITSET_BOUND_LEMMA
fn step_5() -> Unit raise {
  let t8 = @meson.meson_tac(
    @list.List([@arith.thm("DIV_LT"), @arith.thm("ODD"), @arith.thm("NOT_LE")]),
  )
  let t9 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("bitset"), @sets.thm("IN_ELIM_THM")])),
    t8,
  )
  thm_store.set("BITSET_BOUND_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ i : Num, IN(i, bitset(n)) → EXP(2, i) <= n"),
      t9,
    ),
  )
}

///|
/// BITSET_BOUND_WEAK
fn step_6() -> Unit raise {
  let t10 = @meson.meson_tac(
    @list.List([thm_store.get("BITSET_BOUND_LEMMA"), @arith.thm("LT_POW2_REFL"), @arith.thm("LTE_TRANS")]),
  )
  thm_store.set("BITSET_BOUND_WEAK",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ i : Num, IN(i, bitset(n)) → i < n"), t10),
  )
}

///|
/// FINITE_BITSET
fn step_7() -> Unit raise {
  let t13 = @meson.meson_tac(
    @list.List([@arith.thm("LT_IMP_LE"), thm_store.get("BITSET_BOUND_WEAK")]),
  )
  let t12 = @simp.rewrite_tac(
    @list.List([
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
      @arith.thm("LE_0"),
      @sets.thm("SUBSET"),
    ]),
  )
  let t11 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (n : Num))"))
  let t14 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")),
        ),
        t11,
      ),
      t12,
    ),
    t13,
  )
  thm_store.set("FINITE_BITSET",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, FINITE(bitset(n))"), t14),
  )
}

///|
/// BITSET_0
fn step_8() -> Unit raise {
  let t15 = @simp.simp_tac(
    @list.List([@arith.thm("DIV_0"), @arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]),
  )
  let t16 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("bitset"),
        @sets.thm("EXTENSION"),
        @sets.thm("NOT_IN_EMPTY"),
        @sets.thm("IN_ELIM_THM"),
      ]),
    ),
    t15,
  )
  thm_store.set("BITSET_0", @tactics.prove(@term_syntax.parse_term("bitset(0) == {}"), t16))
}

///|
/// BITSET_STEP
fn step_9() -> Unit raise {
  let t27 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("DIV(2 * (n : Num) + 1, 2) == n && DIV(2 * n, 2) == n"),
      ),
    ]),
  )
  let t26 = @simp.simp_tac(
    @list.List([
      @equal.gsym(@arith.thm("DIV_DIV")),
      @arith.thm("MULT_EQ_0"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t25 = @simp.rewrite_tac(
    @list.List([@nums.thm("SUC_INJ"), @theorems.thm("UNWIND_THM1"), @arith.thm("EXP")]),
  )
  let t24 = @tactics.disch_then(fn(
    _ : @kernel.Thm,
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
    @tactics.all_tac
  })
  let t22 = @simp.rewrite_tac(
    @list.List([
      @calc_num.thm("ARITH"),
      @arith.thm("ODD_MULT"),
      @arith.thm("DIV_1"),
      @nums.thm("NOT_SUC"),
      @arith.thm("ODD_ADD"),
    ]),
  )
  let t21 = @tactics.match_mp_tac(@nums.thm("num_INDUCTION"))
  let t20 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("bitset"),
      @sets.thm("EXTENSION"),
      @sets.thm("IN_INSERT"),
      @sets.thm("IN_ELIM_THM"),
      @sets.thm("IN_IMAGE"),
    ]),
  )
  let t19 = @list.List([
    @tactics.all_tac,
    @tactics.disch_then(fn(
      x17 : @kernel.Thm,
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
      let th = x17
      @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
    }),
  ])
  let t28 = @tactics.then_tac(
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
                        @tactics.match_mp_tac(
                          @class.taut(
                            @term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b"),
                          ),
                        ),
                        @tactics.conj_tac,
                      ),
                      t19,
                    ),
                    t20,
                  ),
                  @tactics.gen_tac,
                ),
                t21,
              ),
              t22,
            ),
            @tactics.gen_tac,
          ),
          t24,
        ),
        t25,
      ),
      t26,
    ),
    t27,
  )
  thm_store.set("BITSET_STEP",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, bitset(2 * n) == IMAGE(SUC, bitset(n))) && (∀ n : Num, bitset(2 * n + 1) == INSERT(0, IMAGE(SUC, bitset(n))))"),
      t28,
    ),
  )
}

///|
/// BINARYSUM_BITSET
fn step_10() -> Unit raise {
  let t34 = @int.arith_rule(@term_syntax.parse_term("(m : Num) < SUC(2 * m)"))
  let t35 = @meson.asm_meson_tac(
    @list.List([
      @arith.thm("ADD_SYM"),
      @int.arith_rule(@term_syntax.parse_term("!(2 * (m : Num) == 0) → m < 2 * m")),
      t34,
    ]),
  )
  let t33 = @simp.rewrite_tac(
    @list.List([@trivia.thm("o_DEF"), @arith.thm("EXP"), @iterate.thm("NSUM_LMUL")]),
  )
  let t32 = @simp.simp_tac(
    @list.List([
      thm_store.get("BITSET_STEP"),
      @iterate.thm("NSUM_IMAGE"),
      @nums.thm("SUC_INJ"),
      @arith.thm("ADD1"),
      thm_store.get("FINITE_BITSET"),
      @calc_num.thm("ARITH"),
      @iterate.thm("NSUM_CLAUSES"),
      @sets.thm("FINITE_IMAGE"),
      @sets.thm("IN_IMAGE"),
      @int.arith_rule(@term_syntax.parse_term("!(0 == (x : Num) + 1)")),
    ]),
  )
  let t31 = @simp.rewrite_tac(@list.List([thm_store.get("BITSET_0"), @iterate.thm("NSUM_CLAUSES")]))
  let t30 = @tactics.match_mp_tac(@int.thm("BINARY_INDUCT"))
  let t29 = @simp.rewrite_tac(@list.List([thm_store.get("binarysum")]))
  let t36 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv)),
              t29,
            ),
            t30,
          ),
          t31,
        ),
        t32,
      ),
      t33,
    ),
    t35,
  )
  thm_store.set("BINARYSUM_BITSET",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, binarysum(bitset(n)) == n"), t36),
  )
}

///|
/// BITSET_EQ
fn step_11() -> Unit raise {
  let t37 = @meson.meson_tac(@list.List([thm_store.get("BINARYSUM_BITSET")]))
  thm_store.set("BITSET_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (bitset(m) == bitset(n)) == (m == n)"),
      t37,
    ),
  )
}

///|
/// BITSET_EQ_EMPTY
fn step_12() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([thm_store.get("BITSET_EQ"), thm_store.get("BITSET_0")]))
  thm_store.set("BITSET_EQ_EMPTY",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, (bitset(n) == {}) == (n == 0)"), t38),
  )
}

///|
/// BINARYSUM_BOUND_LEMMA
fn step_13() -> Unit raise {
  let t52 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t49 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t48 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("EXP"),
      @int.arith_rule(@term_syntax.parse_term("((a : Num) + (b : Num) < 2 * a) == (b < a)")),
    ]),
  )
  let t50 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.asm_simp_tac(
        @list.List([
          @iterate.thm("NSUM_CLAUSES"),
          @sets.thm("FINITE_DELETE"),
          @sets.thm("IN_DELETE"),
        ]),
      ),
      t48,
    ),
    t49,
  )
  let t47 = @simp.simp_tac(
    @list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_DELETE")]),
  )
  let t51 = @list.List([
    @tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("NSUM_SUBSET")), t47),
    t50,
  ])
  let t46 = @tactics.exists_tac(
    @term_syntax.parse_term("nsum(INSERT((k : Num), DELETE((s : (Num) -> Bool), k)), (i : Num) => EXP(2, i))"),
  )
  let t45 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t44 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("BOUNDED_FINITE"), @arith.thm("LE_LT")])),
    @tactics.all_tac,
  ])
  let t43 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((s : (Num) -> Bool))"), fn(
    x40 : @kernel.Thm,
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
    let s41 = @tactics.assume_tac(x40)
    fn(
      x42 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s41(x42)
    }
  })
  let t39 = @tactics.repeat_tac(@tactics.strip_tac)
  let t53 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @nums.induct_tac,
                    @simp.simp_tac(
                      @list.List([
                        @arith.thm("LT"),
                        @equal.gsym(@class.thm("NOT_EXISTS_THM")),
                        @sets.thm("MEMBER_NOT_EMPTY"),
                        @iterate.thm("NSUM_CLAUSES"),
                        @calc_num.thm("ARITH"),
                      ]),
                    ),
                  ),
                  t39,
                ),
                t43,
              ),
              t44,
            ),
            t45,
          ),
          t46,
        ),
        @tactics.conj_tac,
      ),
      t51,
    ),
    t52,
  )
  thm_store.set("BINARYSUM_BOUND_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : Num, ∀ s : (Num) -> Bool, (∀ i : Num, IN(i, s) → i < k) → nsum(s, (i : Num) => EXP(2, i)) < EXP(2, k)"),
      t53,
    ),
  )
}

///|
/// BINARYSUM_DIV_DIVISIBLE
fn step_14() -> Unit raise {
  let t57 = @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (k : Num) → i + (k - i) == k"))
  let t58 = @simp.simp_tac(@list.List([@equal.gsym(@arith.thm("EXP_ADD")), t57]))
  let t56 = @simp.simp_tac(
    @list.List([
      @sets.thm("IN_INSERT"),
      @arith.thm("ADD_ASSOC"),
      @arith.thm("EQ_ADD_RCANCEL"),
      @arith.thm("LEFT_ADD_DISTRIB"),
    ]),
  )
  let t55 = @simp.simp_tac(
    @list.List([
      @iterate.thm("NSUM_CLAUSES"),
      @arith.thm("DIV_0"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH_EQ"),
      @arith.thm("MULT_CLAUSES"),
    ]),
  )
  let t54 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t59 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(
            @list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]),
          ),
          t54,
        ),
        t55,
      ),
      t56,
    ),
    t58,
  )
  thm_store.set("BINARYSUM_DIV_DIVISIBLE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ k : Num, FINITE(s) && (∀ i : Num, IN(i, s) → k <= i) → nsum(s, (i : Num) => EXP(2, i)) == EXP(2, k) * nsum(s, (i : Num) => EXP(2, i - k))"),
      t59,
    ),
  )
}

///|
/// BINARYSUM_DIV
fn step_15() -> Unit raise {
  let t90 = @simp.simp_tac(
    @list.List([
      @sets.thm("IN_ELIM_THM"),
      @int.arith_rule(@term_syntax.parse_term("(k : Num) <= (j : Num) → !(j < k)")),
    ]),
  )
  let t89 = @tactics.match_mp_tac(@iterate.thm("NSUM_EQ"))
  let t88 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH"),
      @arith.thm("NOT_LT"),
      @theorems.thm("CONJ_ACI"),
    ]),
  )
  let t87 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("((if (p : Bool) { 0 } else { (q : Num) }) == 0) == (!p → q == 0)"),
      ),
    ]),
  )
  let t86 = @simp.rewrite_tac(
    @list.List([
      @iterate.thm("support"),
      @iterate.thm("NEUTRAL_ADD"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH"),
      @sets.thm("IN_ELIM_THM"),
    ]),
  )
  let t85 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(@iterate.thm("NSUM_SUPPORT"))]),
  )
  let t84 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("EQ_MULT_LCANCEL"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH_EQ"),
    ]),
  )
  let t83 = @simp.gen_rewrite_tac(
    fn(
      x80 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s81 = @equal.rand_conv(x80)
      fn(x82 : @kernel.Term) -> @kernel.Thm raise { s81(x82) }
    },
    @list.List([@arith.thm("MULT_SYM")]),
  )
  let t78 = @simp.asm_simp_tac(
    @list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]),
  )
  let t77 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Num) -> Bool)"))
  let t76 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t75 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t79 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.match_mp_tac(thm_store.get("BINARYSUM_DIV_DIVISIBLE")),
            t75,
          ),
          t76,
        ),
        t77,
      ),
      t78,
    ),
    @tactics.all_tac,
  ])
  let t74 = @tactics.exists_tac(
    @term_syntax.parse_term("EXP(2, (k : Num)) * nsum({(i : Num) | k <= i && IN(i, (s : (Num) -> Bool))}, (i : Num) => EXP(2, i - k))"),
  )
  let t73 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t72 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((a : Num) + (x : Num) == (y : Num) + a) == (x == y)")),
    ]),
  )
  let t71 = @simp.simp_tac(
    @list.List([thm_store.get("BINARYSUM_BOUND_LEMMA"), @sets.thm("IN_ELIM_THM")]),
  )
  let t70 = @tactics.exists_tac(
    @term_syntax.parse_term("nsum({(i : Num) | i < (k : Num) && IN(i, (s : (Num) -> Bool))}, (j : Num) => EXP(2, j))"),
  )
  let t69 = @tactics.match_mp_tac(@arith.thm("DIV_UNIQ"))
  let t67 = @simp.asm_rewrite_tac(@list.List([]))
  let t66 = @class.asm_cases_tac(@term_syntax.parse_term("IN((i : Num), (s : (Num) -> Bool))"))
  let t65 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t64 = @simp.asm_simp_tac(
    @list.List([
      @sets.thm("EXTENSION"),
      @sets.thm("IN_INTER"),
      @sets.thm("IN_UNION"),
      @sets.thm("IN_ELIM_THM"),
      @sets.thm("NOT_IN_EMPTY"),
    ]),
  )
  let t63 = @tactics.match_mp_tac(@iterate.thm("NSUM_UNION_EQ"))
  let t62 = @tactics.conv_tac(@equal.sym_conv)
  let t68 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac),
                    t62,
                  ),
                  t63,
                ),
                t64,
              ),
              @tactics.conj_tac,
            ),
            t65,
          ),
          t66,
        ),
        t67,
      ),
      @int.arith_tac,
    ),
    @tactics.all_tac,
  ])
  let t61 = @tactics.exists_tac(
    @term_syntax.parse_term("DIV(nsum({(i : Num) | i < (k : Num) && IN(i, (s : (Num) -> Bool))}, (j : Num) => EXP(2, j)) + nsum({(i : Num) | k <= i && IN(i, s)}, (j : Num) => EXP(2, j)), EXP(2, k))"),
  )
  let t60 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t91 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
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
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.thenl(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.repeat_tac(
                                            @tactics.strip_tac,
                                          ),
                                          t60,
                                        ),
                                        t61,
                                      ),
                                      @tactics.conj_tac,
                                    ),
                                    t68,
                                  ),
                                  t69,
                                ),
                                t70,
                              ),
                              t71,
                            ),
                            t72,
                          ),
                          t73,
                        ),
                        t74,
                      ),
                      @tactics.conj_tac,
                    ),
                    t79,
                  ),
                  t83,
                ),
                t84,
              ),
              t85,
            ),
            t86,
          ),
          t87,
        ),
        t88,
      ),
      t89,
    ),
    t90,
  )
  thm_store.set("BINARYSUM_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : Num, ∀ s : (Num) -> Bool, FINITE(s) → DIV(nsum(s, (j : Num) => EXP(2, j)), EXP(2, k)) == nsum(s, (j : Num) => if j < k { 0 } else { EXP(2, j - k) })"),
      t91,
    ),
  )
}

///|
/// BITSET_BINARYSUM
fn step_16() -> Unit raise {
  let t111 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_LT")]))
  let t110 = @tactics.repeat_tac(@tactics.strip_tac)
  let t109 = @simp.simp_tac(
    @list.List([@calc_num.thm("ARITH"), @arith.thm("EVEN_EXP"), @arith.thm("SUB_EQ_0")]),
  )
  let t108 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t107 = @simp.asm_rewrite_tac(
    @list.List([@sets.thm("FINITE_DELETE"), @sets.thm("IN_DELETE")]),
  )
  let t106 = @tactics.match_mp_tac(thm_store.get("EVEN_NSUM"))
  let t105 = @simp.rewrite_tac(@list.List([@arith.thm("NOT_ODD")]))
  let t103 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("LT_REFL"),
      @arith.thm("SUB_REFL"),
      @calc_num.thm("ARITH"),
      @arith.thm("ODD_ADD"),
    ]),
  )
  let t102 = @simp.asm_simp_tac(
    @list.List([
      @iterate.thm("NSUM_CLAUSES"),
      @sets.thm("FINITE_DELETE"),
      @sets.thm("IN_DELETE"),
    ]),
  )
  let t100 = @drule.match_mp(
    @sets.set_rule(@term_syntax.parse_term("IN((i : _), (s : (_) -> Bool)) → s == INSERT(i, DELETE(s, i))")),
  )
  let t104 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.first_assum(fn(
          x101 : @kernel.Thm,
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
            x97 : @kernel.Thm,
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
            let s98 = @tactics.subst1_tac(x97)
            fn(
              x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s98(x99)
            }
          })(t100(x101))
        }),
        t102,
      ),
      t103,
    ),
    @tactics.all_tac,
  ])
  let t96 = @simp.asm_rewrite_tac(@list.List([]))
  let t95 = @class.asm_cases_tac(@term_syntax.parse_term("IN((i : Num), (s : (Num) -> Bool))"))
  let t94 = @simp.asm_simp_tac(@list.List([thm_store.get("BINARYSUM_DIV")]))
  let t93 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t92 = @simp.rewrite_tac(
    @list.List([thm_store.get("bitset"), thm_store.get("binarysum"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]),
  )
  let t112 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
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
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.gen_tac, @tactics.disch_tac,
                              ),
                              t92,
                            ),
                            t93,
                          ),
                          t94,
                        ),
                        t95,
                      ),
                      t96,
                    ),
                    t104,
                  ),
                  t105,
                ),
                t106,
              ),
              t107,
            ),
            t108,
          ),
          t109,
        ),
        t110,
      ),
      @class.cond_cases_tac,
    ),
    t111,
  )
  thm_store.set("BITSET_BINARYSUM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, FINITE(s) → bitset(binarysum(s)) == s"),
      t112,
    ),
  )
}

///|
/// BINARYSUM_BOUND
fn step_17() -> Unit raise {
  let t113 = @simp.rewrite_tac(
    @list.List([thm_store.get("BINARYSUM_BOUND_LEMMA"), thm_store.get("binarysum")]),
  )
  thm_store.set("BINARYSUM_BOUND",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : Num, ∀ s : (Num) -> Bool, (∀ i : Num, IN(i, s) → i < k) → binarysum(s) < EXP(2, k)"),
      t113,
    ),
  )
}

///|
/// BITSET_BOUND
fn step_18() -> Unit raise {
  let t118 = @simp.rewrite_tac(@list.List([@arith.thm("LT_EXP"), @calc_num.thm("ARITH")]))
  let t119 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("BITSET_BOUND_LEMMA"), @arith.thm("LET_TRANS")])),
    t118,
  ])
  let t117 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, (i : Num)) < EXP(2, (k : Num))"), fn(
    x114 : @kernel.Thm,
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
    let s115 = @tactics.mp_tac(x114)
    fn(
      x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s115(x116)
    }
  })
  let t120 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t117),
    t119,
  )
  thm_store.set("BITSET_BOUND",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ i : Num, ∀ k : Num, n < EXP(2, k) && IN(i, bitset(n)) → i < k"),
      t120,
    ),
  )
}

///|
/// BITSET_BOUND_EQ
fn step_19() -> Unit raise {
  let t121 = @meson.meson_tac(
    @list.List([thm_store.get("BINARYSUM_BOUND"), thm_store.get("BITSET_BOUND"), thm_store.get("BINARYSUM_BITSET")]),
  )
  thm_store.set("BITSET_BOUND_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ k : Num, (n < EXP(2, k)) == (∀ i : Num, IN(i, bitset(n)) → i < k)"),
      t121,
    ),
  )
}

///|
/// BINARYSUM_BOUND_EQ
fn step_20() -> Unit raise {
  let t122 = @meson.meson_tac(
    @list.List([thm_store.get("BINARYSUM_BOUND"), thm_store.get("BITSET_BOUND"), thm_store.get("BITSET_BINARYSUM")]),
  )
  thm_store.set("BINARYSUM_BOUND_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ k : Num, FINITE(s) → (binarysum(s) < EXP(2, k)) == (∀ i : Num, IN(i, s) → i < k)"),
      t122,
    ),
  )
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
}
