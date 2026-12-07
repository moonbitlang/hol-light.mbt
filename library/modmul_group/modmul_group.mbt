// Translated from upstream Library/modmul_group.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/modmul_group")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// MULT_EQ_2
fn step_1() -> Unit raise {
  let t10 = @tactics.match_mp_tac(@arith.thm("LE_MULT2"))
  let t9 = @tactics.match_mp_tac(
    @int.arith_rule(@term_syntax.parse_term("2 * 2 <= (p : Num) → !(p == 2)")),
  )
  let t8 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), @calc_num.thm("ARITH")]),
  )
  let t7 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t6 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), @calc_num.thm("ARITH")]),
  )
  let t5 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 1"))
  let t4 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), @calc_num.thm("ARITH")]),
  )
  let t3 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t2 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), @calc_num.thm("ARITH")]),
  )
  let t1 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t11 = @tactics.then_tac(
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
                        t1,
                      ),
                      t2,
                    ),
                    t3,
                  ),
                  t4,
                ),
                t5,
              ),
              t6,
            ),
            t7,
          ),
          t8,
        ),
        t9,
      ),
      t10,
    ),
    @int.asm_arith_tac,
  )
  thm_store.set("MULT_EQ_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m * n == 2) == (m == 1 && n == 2 || m == 2 && n == 1)"),
      t11,
    ),
  )
}

///|
/// modmul_group
fn step_2() -> Unit raise {
  thm_store.set("modmul_group",
    @pair.new_definition(
      @term_syntax.parse_term("(modmul_group : (Num) -> Group[Num])((n : Num)) == (if n <= 1 { singleton_group(1) } else { group(({(m : Num) | m < n && coprime((m, n))}, 1, inverse_mod(n), (a : Num) => (b : Num) => MOD(a * b, n))) })"),
    ),
  )
}

///|
/// MODMUL_GROUP
fn step_3() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([@prime.thm("COPRIME_SYM")]))
  let t35 = @simp.asm_simp_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → 1 < n"))]),
  )
  let t37 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @pocklington.thm("MOD_UNIQUE"),
          @pocklington.thm("INVERSE_MOD_RMUL_EQ"),
          @pocklington.thm("INVERSE_MOD_LMUL_EQ"),
        ]),
      ),
      t35,
    ),
    t36,
  )
  let t38 = @simp.simp_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("MOD_LT")]))
  let t34 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_ASSOC")]))
  let t33 = @simp.rewrite_tac(@list.List([@arith.thm("MOD_MULT_MOD2")]))
  let t32 = @simp.rewrite_tac(@list.List([@arith.thm("MOD_MOD_REFL")]))
  let t31 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(@arith.thm("MOD_MULT_MOD2"))]),
  )
  let t39 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t31),
        t32,
      ),
      t33,
    ),
    t34,
  )
  let t30 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MOD_LT_EQ"),
      @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 0)")),
    ]),
  )
  let t40 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@int.thm("COPRIME_LMOD"), @prime.thm("COPRIME_LMUL")])),
    t30,
  )
  let t29 = @meson.asm_meson_tac(@list.List([@prime.thm("COPRIME_SYM")]))
  let t28 = @simp.rewrite_tac(@list.List([@pocklington.thm("INVERSE_MOD_LMUL_EQ")]))
  let t27 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t26 = @tactics.match_mp_tac(
    @int.number_rule(
      @term_syntax.parse_term("∀ m : Num, op_eq_eq((a : Num) * m, 1, mod((n : Num))) → coprime((a, n))"),
    ),
  )
  let t25 = @simp.asm_rewrite_tac(
    @list.List([@pocklington.thm("INVERSE_MOD_BOUND")]),
  )
  let t41 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")),
                @tactics.strip_tac,
              ),
              t25,
            ),
            t26,
          ),
          t27,
        ),
        t28,
      ),
      t29,
    ),
    t40,
    t39,
    t38,
    t37,
  ])
  let t24 = @tactics.repeat_tac(@tactics.conj_tac)
  let t23 = @simp.rewrite_tac(
    @list.List([
      @int.number_rule(@term_syntax.parse_term("coprime((1, (n : Num)))")),
      @pair.thm("PAIR_EQ"),
    ]),
  )
  let t22 = @simp.asm_rewrite_tac(
    @list.List([
      @sets.thm("IN_ELIM_THM"),
      @int.arith_rule(@term_syntax.parse_term("(1 < (n : Num)) == (2 <= n)")),
    ]),
  )
  let t20 = @equal.gsym(@bool.conjunct2(@grouptheory.thm("group_tybij")))
  let t21 = @simp.rewrite_tac(@list.List([@equal.gsym(@pair.thm("PAIR_EQ")), t20]))
  let t19 = @simp.rewrite_tac(
    @list.List([
      @grouptheory.thm("group_carrier"),
      @grouptheory.thm("group_id"),
      @grouptheory.thm("group_inv"),
      @grouptheory.thm("group_mul"),
    ]),
  )
  let t17 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(
      @list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= 1) == (2 <= n)"))]),
    ),
  )
  let t16 = @simp.asm_rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), @pocklington.thm("inverse_mod")]),
  )
  let t18 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([@grouptheory.thm("SINGLETON_GROUP")])),
      t16,
    ),
    t17,
  ])
  let t15 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) <= 1"))
  let t13 = @simp.rewrite_tac(@list.List([thm_store.get("modmul_group")]))
  let t12 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t42 = @tactics.thenl(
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
                        @simp.rewrite_tac(
                          @list.List([@theorems.thm("AND_FORALL_THM")]),
                        ),
                        t12,
                      ),
                      t13,
                    ),
                    t14,
                  ),
                  t15,
                ),
                t18,
              ),
              t19,
            ),
            t21,
          ),
          t22,
        ),
        t23,
      ),
      t24,
    ),
    t41,
  )
  thm_store.set("MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Num, group_carrier(modmul_group(n)) == (if n <= 1 { {1} } else { {(m : Num) | m < n && coprime((m, n))} })) && (∀ n : Num, group_id(modmul_group(n)) == 1) && (∀ n : Num, group_inv(modmul_group(n)) == inverse_mod(n)) && (∀ n : Num, group_mul(modmul_group(n)) == (if n <= 1 { (a : Num) => (b : Num) => 1 } else { (a : Num) => (b : Num) => MOD(a * b, n) }))"),
      t42,
    ),
  )
}

///|
/// FINITE_MODMUL_GROUP
fn step_4() -> Unit raise {
  let t46 = @simp.rewrite_tac(
    @list.List([
      @iterate.thm("FINITE_NUMSEG"),
      @sets.thm("SUBSET"),
      @sets.thm("IN_ELIM_THM"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  let t45 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (n : Num))"))
  let t44 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t43 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_SING")]))
  let t47 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.gen_tac,
                @simp.rewrite_tac(@list.List([thm_store.get("MODMUL_GROUP")])),
              ),
              @class.cond_cases_tac,
            ),
            t43,
          ),
          t44,
        ),
        t45,
      ),
      t46,
    ),
    @int.arith_tac,
  )
  thm_store.set("FINITE_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, FINITE(group_carrier(modmul_group(n)))"),
      t47,
    ),
  )
}

///|
/// ORDER_MODMUL_GROUP
fn step_5() -> Unit raise {
  let t53 = @simp.rewrite_tac(@list.List([@pocklington.thm("PHI_ALT")]))
  let t52 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t51 = @simp.asm_rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((n : Num) <= 1) == (n == 0 || n == 1)")),
    ]),
  )
  let t50 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("LE_REFL"), @pocklington.thm("PHI_1"), @sets.thm("CARD_SING")]),
  )
  let t49 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t48 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("MODMUL_GROUP"), @arith.thm("LE_0"), @sets.thm("CARD_SING")]),
  )
  let t54 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac),
              t48,
            ),
            t49,
          ),
          t50,
        ),
        t51,
      ),
      t52,
    ),
    t53,
  )
  thm_store.set("ORDER_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, CARD(group_carrier(modmul_group(n))) == (if n == 0 { 1 } else { phi(n) })"),
      t54,
    ),
  )
}

///|
/// HAS_SIZE_MODMUL_GROUP
fn step_6() -> Unit raise {
  let t55 = @simp.simp_tac(@list.List([thm_store.get("ORDER_MODMUL_GROUP")]))
  let t56 = @tactics.then_tac(
    @simp.simp_tac(@list.List([@sets.thm("HAS_SIZE"), thm_store.get("FINITE_MODMUL_GROUP")])),
    t55,
  )
  thm_store.set("HAS_SIZE_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, !(n == 0) → HAS_SIZE(group_carrier(modmul_group(n)), phi(n))"),
      t56,
    ),
  )
}

///|
/// ABELIAN_MODMUL_GROUP
fn step_7() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @tactics.repeat_tac(@tactics.gen_tac)
  let t60 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.gen_tac,
            @simp.rewrite_tac(
              @list.List([@grouptheory.thm("abelian_group"), thm_store.get("MODMUL_GROUP")]),
            ),
          ),
          t57,
        ),
        @class.cond_cases_tac,
      ),
      t58,
    ),
    t59,
  )
  thm_store.set("ABELIAN_MODMUL_GROUP",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, abelian_group(modmul_group(n))"), t60),
  )
}

///|
/// TRIVIAL_MODMUL_GROUP
fn step_8() -> Unit raise {
  let t69 = @list.List([
    @tactics.all_tac,
    @tactics.match_mp_tac(@pocklington.thm("PHI_LOWERBOUND_2")),
  ])
  let t68 = @tactics.match_mp_tac(
    @int.arith_rule(
      @term_syntax.parse_term("!((n : Num) <= 2) && 2 <= (p : Num) → (p == 1) == (n <= 2)"),
    ),
  )
  let t67 = @simp.asm_rewrite_tac(
    @list.List([@pocklington.thm("PHI_2"), @calc_num.thm("ARITH")]),
  )
  let t66 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t65 = @simp.asm_rewrite_tac(
    @list.List([@pocklington.thm("PHI_1"), @calc_num.thm("ARITH")]),
  )
  let t64 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t63 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t62 = @simp.rewrite_tac(@list.List([thm_store.get("ORDER_MODMUL_GROUP")]))
  let t61 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_MODMUL_GROUP")]))
  let t70 = @tactics.then_tac(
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
                            @tactics.gen_tac,
                            @simp.rewrite_tac(
                              @list.List([
                                @grouptheory.thm("TRIVIAL_GROUP_HAS_SIZE_1"),
                                @sets.thm("HAS_SIZE"),
                              ]),
                            ),
                          ),
                          t61,
                        ),
                        t62,
                      ),
                      @class.cond_cases_tac,
                    ),
                    t63,
                  ),
                  t64,
                ),
                t65,
              ),
              t66,
            ),
            t67,
          ),
          t68,
        ),
        @tactics.conj_tac,
      ),
      t69,
    ),
    @int.asm_arith_tac,
  )
  thm_store.set("TRIVIAL_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, trivial_group(modmul_group(n)) == (n <= 2)"),
      t70,
    ),
  )
}

///|
/// GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP
fn step_9() -> Unit raise {
  let t77 = @simp.rewrite_tac(@list.List([@arith.thm("MOD_MULT_MOD2")]))
  let t76 = @simp.simp_tac(
    @list.List([
      @prime.thm("COPRIME_RMUL"),
      @arith.thm("MOD_MOD"),
      @simp.once_rewrite_rule(@list.List([@arith.thm("MULT_SYM")]))(@arith.thm("MOD_MOD")),
    ]),
  )
  let t75 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MULT_EQ_0"),
      @arith.thm("MULT_EQ_1"),
      @sets.thm("IN_ELIM_THM"),
      @arith.thm("MOD_LT_EQ"),
      @int.thm("COPRIME_LMOD"),
      @pair.thm("PAIR_EQ"),
      @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 0) && !(n == 1)")),
    ]),
  )
  let t74 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((n : Num) <= 1) == (n == 0 || n == 1)")),
    ]),
  )
  let t73 = @simp.rewrite_tac(@list.List([thm_store.get("MODMUL_GROUP")]))
  let t72 = @simp.rewrite_tac(
    @list.List([
      @sets.thm("FORALL_IN_IMAGE"),
      @pair.thm("FORALL_PAIR_THM"),
      @sets.thm("IN_CROSS"),
    ]),
  )
  let t71 = @simp.rewrite_tac(
    @list.List([
      @grouptheory.thm("GROUP_HOMOMORPHISM"),
      @grouptheory.thm("PROD_GROUP"),
      @sets.thm("SUBSET"),
    ]),
  )
  let t78 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t71),
              t72,
            ),
            t73,
          ),
          t74,
        ),
        t75,
      ),
      t76,
    ),
    t77,
  )
  thm_store.set("GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, 2 <= m && 2 <= n → group_homomorphism((modmul_group(m * n), prod_group(modmul_group(m), modmul_group(n))), (a : Num) => (MOD(a, m), MOD(a, n)))"),
      t78,
    ),
  )
}

///|
/// GROUP_ISOMORPHISM_PROD_MODMUL_GROUP
fn step_10() -> Unit raise {
  let t103 = @meson.asm_meson_tac(
    @list.List([
      @int.number_rule(
        @term_syntax.parse_term("coprime(((m : Num), (n : Num))) && op_eq_eq((x : Num), (y : Num), mod(m)) && op_eq_eq(x, y, mod(n)) → op_eq_eq(x, y, mod(m * n))"),
      ),
    ]),
  )
  let t102 = @simp.asm_rewrite_tac(@list.List([]))
  let t101 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) * (n : Num)"))
  let t100 = @tactics.match_mp_tac(@pocklington.thm("CONG_IMP_EQ"))
  let t99 = @tactics.repeat_tac(@tactics.strip_tac)
  let t98 = @simp.rewrite_tac(
    @list.List([
      @pair.thm("PAIR_EQ"),
      @sets.thm("IN_ELIM_THM"),
      @equal.gsym(@int.thm("CONG")),
    ]),
  )
  let t96 = @int.arith_rule(
    @term_syntax.parse_term("2 <= (n : Num) → !(n == 0) && !(n == 1)"),
  )
  let t97 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("MODMUL_GROUP"),
      @arith.thm("MULT_EQ_0"),
      @arith.thm("MULT_EQ_1"),
      @int.arith_rule(@term_syntax.parse_term("((n : Num) <= 1) == (n == 0 || n == 1)")),
      t96,
    ]),
  )
  let t95 = @simp.asm_simp_tac(
    @list.List([thm_store.get("GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP")]),
  )
  let t94 = @simp.rewrite_tac(@list.List([@grouptheory.thm("group_monomorphism")]))
  let t93 = @tactics.disch_then(fn(
    x90 : @kernel.Thm,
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
    let s91 = @tactics.subst1_tac(x90)
    fn(
      x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s91(x92)
    }
  })
  let t88 = @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 0)"))
  let t89 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("ORDER_MODMUL_GROUP"),
      @grouptheory.thm("FINITE_PROD_GROUP"),
      thm_store.get("FINITE_MODMUL_GROUP"),
      @arith.thm("MULT_EQ_0"),
      @bool.conjunct1(@grouptheory.thm("PROD_GROUP")),
      @sets.thm("CARD_CROSS"),
      @pocklington.thm("PHI_MULTIPLICATIVE"),
      t88,
    ]),
  )
  let t83 = @drule.part_match(
    fn(x82 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x82))
    },
    @grouptheory.thm("GROUP_ISOMORPHISM_EQ_MONOMORPHISM_FINITE"),
  )
  let t104 = @tactics.then_tac(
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
                          fn(
                            x87 : (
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
                            (fn(
                              x86 : (
                                @list.List[(String, @kernel.Thm)],
                                @kernel.Term,
                              ),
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
                            ) raise) raise {
                              (fn(
                                x84 : @kernel.Term,
                              ) -> ((
                                (
                                  @list.List[(String, @kernel.Thm)],
                                  @kernel.Term,
                                ),
                              ) -> (
                                (
                                  @list.List[@kernel.Term],
                                  (
                                    @list.List[(Int64, @kernel.Term)],
                                    @list.List[(@kernel.Term, @kernel.Term)],
                                    @list.List[
                                      (@kernel.HolType, @kernel.HolType),
                                    ],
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
                                    @list.List[
                                      (@kernel.HolType, @kernel.HolType),
                                    ],
                                  ),
                                  @list.List[@kernel.Thm],
                                ) -> @kernel.Thm raise,
                              ) raise) raise {
                                (fn(
                                  x79 : @kernel.Thm,
                                ) -> ((
                                  (
                                    @list.List[(String, @kernel.Thm)],
                                    @kernel.Term,
                                  ),
                                ) -> (
                                  (
                                    @list.List[@kernel.Term],
                                    (
                                      @list.List[(Int64, @kernel.Term)],
                                      @list.List[(@kernel.Term, @kernel.Term)],
                                      @list.List[
                                        (@kernel.HolType, @kernel.HolType),
                                      ],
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
                                      @list.List[
                                        (@kernel.HolType, @kernel.HolType),
                                      ],
                                    ),
                                    @list.List[@kernel.Thm],
                                  ) -> @kernel.Thm raise,
                                ) raise) {
                                  let s80 = @tactics.mp_tac(x79)
                                  fn(
                                    x81 : (
                                      @list.List[(String, @kernel.Thm)],
                                      @kernel.Term,
                                    ),
                                  ) -> (
                                    (
                                      @list.List[@kernel.Term],
                                      (
                                        @list.List[(Int64, @kernel.Term)],
                                        @list.List[(@kernel.Term, @kernel.Term)],
                                        @list.List[
                                          (@kernel.HolType, @kernel.HolType),
                                        ],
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
                                        @list.List[
                                          (@kernel.HolType, @kernel.HolType),
                                        ],
                                      ),
                                      @list.List[@kernel.Thm],
                                    ) -> @kernel.Thm raise,
                                  ) raise {
                                    s80(x81)
                                  }
                                })(t83(x84))
                              })(
                                (fn(
                                  x85 : (
                                    @list.List[(String, @kernel.Thm)],
                                    @kernel.Term,
                                  ),
                                ) -> @kernel.Term {
                                  x85.1
                                })(x86),
                              )
                            })(x87)(x87)
                          },
                        ),
                        t89,
                      ),
                      t93,
                    ),
                    t94,
                  ),
                  t95,
                ),
                t97,
              ),
              t98,
            ),
            t99,
          ),
          t100,
        ),
        t101,
      ),
      t102,
    ),
    t103,
  )
  thm_store.set("GROUP_ISOMORPHISM_PROD_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, 2 <= m && 2 <= n && coprime((m, n)) → group_isomorphism((modmul_group(m * n), prod_group(modmul_group(m), modmul_group(n))), (a : Num) => (MOD(a, m), MOD(a, n)))"),
      t104,
    ),
  )
}

///|
/// ISOMORPHIC_GROUP_MODMUL_GROUP
fn step_11() -> Unit raise {
  let t128 = @simp.asm_rewrite_tac(@list.List([]))
  let t127 = @tactics.match_mp_tac(thm_store.get("GROUP_ISOMORPHISM_PROD_MODMUL_GROUP"))
  let t126 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) => (MOD(a, (m : Num)), MOD(a, (n : Num)))"))
  let t125 = @simp.rewrite_tac(@list.List([@grouptheory.thm("isomorphic_group")]))
  let t124 = @simp.once_rewrite_tac(
    @list.List([@grouptheory.thm("ISOMORPHIC_GROUP_SYM")]),
  )
  let t122 = @tactics.disch_then(fn(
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
  let t123 = @list.List([
    @meson.asm_meson_tac(@list.List([@prime.thm("COPRIME_REFL")])),
    t122,
  ])
  let t120 = @simp.asm_rewrite_tac(
    @list.List([@arith.thm("MULT_EQ_0"), @arith.thm("MULT_EQ_1"), thm_store.get("MULT_EQ_2")]),
  )
  let t119 = @simp.asm_rewrite_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("((n : Num) <= 2) == (n == 0 || n == 1 || n == 2)"),
      ),
    ]),
  )
  let t118 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MULT_CLAUSES"),
      @grouptheory.thm("ISOMORPHIC_PROD_TRIVIAL_GROUP"),
      thm_store.get("TRIVIAL_MODMUL_GROUP"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t117 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t116 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MULT_CLAUSES"),
      @grouptheory.thm("ISOMORPHIC_PROD_TRIVIAL_GROUP"),
      thm_store.get("TRIVIAL_MODMUL_GROUP"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t115 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 1"))
  let t114 = @simp.asm_simp_tac(
    @list.List([@prime.thm("COPRIME_0"), @calc_num.thm("ARITH")]),
  )
  let t113 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t112 = @simp.asm_simp_tac(
    @list.List([@prime.thm("COPRIME_0"), @calc_num.thm("ARITH")]),
  )
  let t111 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t110 = @tactics.pop_assum(fn(
    x107 : @kernel.Thm,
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
    let s108 = @tactics.mp_tac(x107)
    fn(
      x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s108(x109)
    }
  })
  let t106 = @simp.rewrite_tac(
    @list.List([@grouptheory.thm("TRIVIAL_PROD_GROUP"), thm_store.get("TRIVIAL_MODMUL_GROUP")]),
  )
  let t105 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([@grouptheory.thm("ISOMORPHIC_TRIVIAL_GROUPS")]),
      @term_syntax.parse_term("trivial_group((G : Group[_])) == trivial_group((H : Group[_])) && (!trivial_group(G) && !trivial_group(H) → isomorphic_group(G, H)) → isomorphic_group(G, H)"),
    ),
  )
  let t129 = @tactics.then_tac(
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
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.then_tac(
                                            @tactics.then_tac(
                                              @tactics.repeat_tac(
                                                @tactics.strip_tac,
                                              ),
                                              t105,
                                            ),
                                            t106,
                                          ),
                                          t110,
                                        ),
                                        t111,
                                      ),
                                      t112,
                                    ),
                                    t113,
                                  ),
                                  t114,
                                ),
                                @tactics.disch_tac,
                              ),
                              t115,
                            ),
                            t116,
                          ),
                          t117,
                        ),
                        t118,
                      ),
                      t119,
                    ),
                    t120,
                  ),
                  @tactics.conj_tac,
                ),
                t123,
              ),
              t124,
            ),
            t125,
          ),
          t126,
        ),
        t127,
      ),
      t128,
    ),
    @int.asm_arith_tac,
  )
  thm_store.set("ISOMORPHIC_GROUP_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, coprime((m, n)) → isomorphic_group(prod_group(modmul_group(m), modmul_group(n)), modmul_group(m * n))"),
      t129,
    ),
  )
}

///|
/// GROUP_POW_MODMUL_GROUP
fn step_12() -> Unit raise {
  let t133 = @meson.meson_tac(
    @list.List([
      @arith.thm("MOD_MULT_MOD2"),
      @arith.thm("MOD_MOD_REFL"),
      @arith.thm("MOD_EXP_MOD"),
    ]),
  )
  let t132 = @tactics.match_mp_tac(@arith.thm("MOD_LT"))
  let t134 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t132),
      @int.asm_arith_tac,
    ),
    t133,
  ])
  let t131 = @simp.asm_rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t130 = @simp.asm_rewrite_tac(
    @list.List([@grouptheory.thm("group_pow"), thm_store.get("MODMUL_GROUP")]),
  )
  let t135 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
            @nums.induct_tac,
          ),
          t130,
        ),
        @class.cond_cases_tac,
      ),
      t131,
    ),
    t134,
  )
  thm_store.set("GROUP_POW_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ a : Num, ∀ k : Num, group_pow(modmul_group(n), a, k) == (if n <= 1 { 1 } else { MOD(EXP(a, k), n) })"),
      t135,
    ),
  )
}

///|
/// GROUP_ELEMENT_ORDER_MODMUL_GROUP
fn step_13() -> Unit raise {
  let t149 = @simp.asm_simp_tac(@list.List([@arith.thm("MOD_LT")]))
  let t148 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(@list.List([@arith.thm("NOT_LE")])),
  )
  let t147 = @tactics.disch_then(fn(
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
  let t145 = @simp.asm_simp_tac(
    @list.List([@sets.thm("IN_SING"), @arith.thm("EXP_ONE"), @int.thm("CONG")]),
  )
  let t144 = @simp.rewrite_tac(@list.List([thm_store.get("MODMUL_GROUP")]))
  let t143 = @simp.rewrite_tac(@list.List([thm_store.get("GROUP_POW_MODMUL_GROUP")]))
  let t142 = @tactics.pop_assum(fn(
    x139 : @kernel.Thm,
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
    let s140 = @tactics.mp_tac(x139)
    fn(
      x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s140(x141)
    }
  })
  let t138 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t137 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@pocklington.thm("ORDER_DIVIDES"))]),
  )
  let t136 = @simp.asm_simp_tac(
    @list.List([@grouptheory.thm("GROUP_ELEMENT_ORDER_UNIQUE")]),
  )
  let t150 = @tactics.then_tac(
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
                        t136,
                      ),
                      t137,
                    ),
                    t138,
                  ),
                  t142,
                ),
                t143,
              ),
              t144,
            ),
            @class.cond_cases_tac,
          ),
          t145,
        ),
        t147,
      ),
      t148,
    ),
    t149,
  )
  thm_store.set("GROUP_ELEMENT_ORDER_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ a : Num, IN(a, group_carrier(modmul_group(n))) → group_element_order(modmul_group(n), a) == order(n, a)"),
      t150,
    ),
  )
}

///|
/// CYCLIC_MODMUL_GROUP
fn step_14() -> Unit raise {
  let t186 = @simp.rewrite_tac(
    @list.List([@int.thm("CONG_LMOD"), @pocklington.thm("CONG_REFL")]),
  )
  let t185 = @tactics.match_mp_tac(@pocklington.thm("ORDER_CONG"))
  let t184 = @tactics.first_x_assum(fn(
    x183 : @kernel.Thm,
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
      x180 : @kernel.Thm,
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
      let s181 = @tactics.subst1_tac(x180)
      fn(
        x182 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s181(x182)
      }
    })(@equal.sym(x183))
  })
  let t179 = @simp.asm_simp_tac(
    @list.List([
      @pocklington.thm("PHI_EQ_0"),
      @int.arith_rule(@term_syntax.parse_term("2 < (n : Num) → !(n == 0)")),
    ]),
  )
  let t178 = @simp.gen_rewrite_tac(
    fn(
      x177 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x171 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s172 = @equal.land_conv(x171)
        fn(x173 : @kernel.Term) -> @kernel.Thm raise { s172(x173) }
      })(
        (fn(
          x174 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s175 = @equal.once_depth_conv(x174)
          fn(x176 : @kernel.Term) -> @kernel.Thm raise { s175(x176) }
        })(x177),
      )
    },
    @list.List([@theorems.thm("EQ_SYM_EQ")]),
  )
  let t170 = @simp.simp_tac(
    @list.List([@equal.gsym(@pocklington.thm("ORDER_EQ_0"))]),
  )
  let t169 = @simp.once_rewrite_tac(@list.List([@prime.thm("COPRIME_SYM")]))
  let t168 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("(!(p : Bool) → !(q : Bool)) && q → p && q")),
  )
  let t167 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MOD_LT_EQ"),
      @int.arith_rule(@term_syntax.parse_term("2 < (n : Num) → !(n == 0)")),
    ]),
  )
  let t166 = @tactics.exists_tac(@term_syntax.parse_term("MOD((k : Num), (n : Num))"))
  let t165 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t164 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t163 = @tactics.disch_then(fn(
    x162 : @kernel.Thm,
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
      let s160 = @tactics.subst1_tac(x159)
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
    })(@equal.sym(x162))
  })
  let t158 = @simp.rewrite_tac(
    @list.List([@sets.thm("IN_ELIM_THM"), @class.thm("NOT_IMP")]),
  )
  let t157 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("ORDER_MODMUL_GROUP"),
      thm_store.get("FINITE_MODMUL_GROUP"),
      thm_store.get("MODMUL_GROUP"),
      @int.arith_rule(
        @term_syntax.parse_term("2 < (n : Num) → !(n == 0) && !(n == 1) && !(n <= 1)"),
      ),
    ]),
  )
  let t156 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(n : Num)"), @primitive.thm("PRIMITIVE_ROOT_EXISTS")),
  )
  let t155 = @simp.simp_tac(@list.List([thm_store.get("GROUP_ELEMENT_ORDER_MODMUL_GROUP")]))
  let t154 = @simp.once_rewrite_tac(
    @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == !(p → !q)"))]),
  )
  let t153 = @simp.simp_tac(
    @list.List([
      @grouptheory.thm("CYCLIC_GROUP_ELEMENT_ORDER"),
      thm_store.get("FINITE_MODMUL_GROUP"),
    ]),
  )
  let t151 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(@list.List([@arith.thm("NOT_LE")])),
  )
  let t152 = @list.List([
    @tactics.then_tac(
      @simp.asm_simp_tac(
        @list.List([
          thm_store.get("TRIVIAL_MODMUL_GROUP"),
          @grouptheory.thm("TRIVIAL_IMP_CYCLIC_GROUP"),
        ]),
      ),
      @int.asm_arith_tac,
    ),
    t151,
  ])
  let t187 = @tactics.then_tac(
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
                        @tactics.thenl(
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
                                              @tactics.gen_tac,
                                              @class.asm_cases_tac(
                                                @term_syntax.parse_term("(n : Num) <= 2"),
                                              ),
                                            ),
                                            t152,
                                          ),
                                          t153,
                                        ),
                                        t154,
                                      ),
                                      t155,
                                    ),
                                    t156,
                                  ),
                                  t157,
                                ),
                                t158,
                              ),
                              t163,
                            ),
                            @tactics.eq_tac,
                          ),
                          t164,
                        ),
                        t165,
                      ),
                      t166,
                    ),
                    t167,
                  ),
                  t168,
                ),
                t169,
              ),
              t170,
            ),
            t178,
          ),
          t179,
        ),
        t184,
      ),
      t185,
    ),
    t186,
  )
  thm_store.set("CYCLIC_MODMUL_GROUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, cyclic_group(modmul_group(n)) == (n == 0 || n == 1 || n == 2 || n == 4 || (∃ p : Num, ∃ k : Num, prime(p) && 3 <= p && (n == EXP(p, k) || n == 2 * EXP(p, k))))"),
      t187,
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
}
