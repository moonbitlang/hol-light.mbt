// Translated from upstream Library/rstc.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/rstc")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Library/rstc.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// RULE_INDUCT_TAC
fn step_2() -> Unit {
  rule_induct_tac_c.set(fn(
    x4 : @kernel.Thm,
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
      x3 : @kernel.Thm,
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
        x2 : @kernel.Thm,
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
          x1 : @kernel.Thm,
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
          @tactics.match_mp_tac(@bool.disch_all(x1))
        })(@bool.spec_all(x2))
      })(@bool.undisch(x3))
    })(@bool.spec_all(x4))
  })
}

///|
let rule_induct_tac_c : @lib.Cell[(@kernel.Thm) -> @tactics.Tactic raise] = @lib.Cell::new(
  "RULE_INDUCT_TAC",
)

///|
/// `RULE_INDUCT_TAC`
pub fn rule_induct_tac(x : @kernel.Thm) -> @tactics.Tactic raise {
  rule_induct_tac_c.get()(x)
}

///|
/// SYM_ALT
fn step_3() -> Unit raise {
  let t15 = @tactics.first_assum(fn(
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
    let s13 = @tactics.match_accept_tac(x12)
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
  })
  let t10 = @tactics.first_assum(fn(
    x7 : @kernel.Thm,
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
    let th = x7
    @simp.gen_rewrite_tac(
      fn(
        x9 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x9
      },
      @list.List([th]),
    )
  })
  let t6 = @tactics.first_assum(@tactics.match_mp_tac)
  let t11 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.eq_tac, @tactics.disch_tac),
      t6,
    ),
    t10,
  ])
  let t5 = @tactics.repeat_tac(@tactics.strip_tac)
  let t16 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
        t5,
      ),
      t11,
    ),
    t15,
  )
  thm_store.set("SYM_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → R(y, x)) == (∀ x : A, ∀ y : A, R(x, y) == R(y, x))"),
      t16,
    ),
  )
}

///|
/// TRANS_ALT
fn step_4() -> Unit raise {
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @simp.once_rewrite_tac(
    @list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t19 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t17),
        @tactics.eq_tac,
      ),
      @tactics.disch_tac,
    ),
    t18,
  )
  thm_store.set("TRANS_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, ∀ U : (A, A) -> Bool, (∀ x : A, ∀ z : A, (∃ y : A, R(x, y) && S(y, z)) → U(x, z)) == (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && S(y, z) → U(x, z))"),
      t19,
    ),
  )
}

///|
/// RC_RULES, RC_INDUCT, RC_CASES
fn step_5() -> Unit raise {
  let (rc_rules, rc_induct, rc_cases) = @ind_defs.new_inductive_definition(
    @term_syntax.parse_term("(∀ x : A, ∀ y : A, (R : (A, A) -> Bool)(x, y) → (RC : ((A, A) -> Bool, A, A) -> Bool)(R, x, y)) && (∀ x : A, RC(R, x, x))"),
  )
  thm_store.set("RC_RULES", rc_rules)
  thm_store.set("RC_INDUCT", rc_induct)
  thm_store.set("RC_CASES", rc_cases)
}

///|
/// RC_INC
fn step_6() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([thm_store.get("RC_RULES")]))
  thm_store.set("RC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → RC(R, x, y)"),
      t20,
    ),
  )
}

///|
/// RC_REFL
fn step_7() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("RC_RULES")]))
  thm_store.set("RC_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, RC(R, x, x)"), t21),
  )
}

///|
/// RC_EXPLICIT
fn step_8() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([thm_store.get("RC_CASES"), @theorems.thm("EQ_SYM_EQ")]))
  thm_store.set("RC_EXPLICIT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RC(R, x, y) == (R(x, y) || x == y)"),
      t22,
    ),
  )
}

///|
/// RC_MONO
fn step_9() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([thm_store.get("RC_CASES")]))
  thm_store.set("RC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, RC(R, x, y) → RC(S, x, y))"),
      t23,
    ),
  )
}

///|
/// RC_CLOSED
fn step_10() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([]))
  let t25 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RC_EXPLICIT")])),
    t24,
  )
  thm_store.set("RC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (RC(R) == R) == (∀ x : A, R(x, x))"),
      t25,
    ),
  )
}

///|
/// RC_IDEMP
fn step_11() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([thm_store.get("RC_CLOSED"), thm_store.get("RC_REFL")]))
  thm_store.set("RC_IDEMP",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, RC(RC(R)) == RC(R)"), t26),
  )
}

///|
/// RC_SYM
fn step_12() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([thm_store.get("RC_CASES")]))
  thm_store.set("RC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → R(y, x)) → (∀ x : A, ∀ y : A, RC(R, x, y) → RC(R, y, x))"),
      t27,
    ),
  )
}

///|
/// RC_TRANS
fn step_13() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([]))
  let t29 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RC_CASES")])), t28)
  thm_store.set("RC_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && R(y, z) → R(x, z)) → (∀ x : A, ∀ y : A, ∀ z : A, RC(R, x, y) && RC(R, y, z) → RC(R, x, z))"),
      t29,
    ),
  )
}

///|
/// SC_RULES, SC_INDUCT, SC_CASES
fn step_14() -> Unit raise {
  let (sc_rules, sc_induct, sc_cases) = @ind_defs.new_inductive_definition(
    @term_syntax.parse_term("(∀ x : A, ∀ y : A, (R : (A, A) -> Bool)(x, y) → (SC : ((A, A) -> Bool, A, A) -> Bool)(R, x, y)) && (∀ x : A, ∀ y : A, SC(R, x, y) → SC(R, y, x))"),
  )
  thm_store.set("SC_RULES", sc_rules)
  thm_store.set("SC_INDUCT", sc_induct)
  thm_store.set("SC_CASES", sc_cases)
}

///|
/// SC_INC
fn step_15() -> Unit raise {
  let t30 = @simp.rewrite_tac(@list.List([thm_store.get("SC_RULES")]))
  thm_store.set("SC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → SC(R, x, y)"),
      t30,
    ),
  )
}

///|
/// SC_SYM
fn step_16() -> Unit raise {
  let t31 = @simp.rewrite_tac(@list.List([thm_store.get("SC_RULES")]))
  thm_store.set("SC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, SC(R, x, y) → SC(R, y, x)"),
      t31,
    ),
  )
}

///|
/// SC_EXPLICIT
fn step_17() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([thm_store.get("SC_CASES")]))
  let t32 = @meson.meson_tac(@list.List([]))
  let t34 = @list.List([
    @tactics.then_tac(rule_induct_tac(thm_store.get("SC_INDUCT")), t32),
    t33,
  ])
  let t35 = @tactics.thenl(
    @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
    t34,
  )
  thm_store.set("SC_EXPLICIT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, SC(R, (x : A), (y : A)) == (R(x, y) || R(y, x))"),
      t35,
    ),
  )
}

///|
/// SC_MONO
fn step_18() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([thm_store.get("SC_EXPLICIT")]))
  thm_store.set("SC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, SC(R, x, y) → SC(S, x, y))"),
      t36,
    ),
  )
}

///|
/// SC_CLOSED
fn step_19() -> Unit raise {
  let t37 = @meson.meson_tac(@list.List([]))
  let t38 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("SC_EXPLICIT")])),
    t37,
  )
  thm_store.set("SC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (SC(R) == R) == (∀ x : A, ∀ y : A, R(x, y) → R(y, x))"),
      t38,
    ),
  )
}

///|
/// SC_IDEMP
fn step_20() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([thm_store.get("SC_CLOSED"), thm_store.get("SC_SYM")]))
  thm_store.set("SC_IDEMP",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SC(SC(R)) == SC(R)"), t39),
  )
}

///|
/// SC_REFL
fn step_21() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([thm_store.get("SC_EXPLICIT")]))
  thm_store.set("SC_REFL",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, R(x, x)) → (∀ x : A, SC(R, x, x))"),
      t40,
    ),
  )
}

///|
/// TC_RULES, TC_INDUCT, TC_CASES
fn step_22() -> Unit raise {
  let (tc_rules, tc_induct, tc_cases) = @ind_defs.new_inductive_definition(
    @term_syntax.parse_term("(∀ x : A, ∀ y : A, (R : (A, A) -> Bool)(x, y) → (TC : ((A, A) -> Bool, A, A) -> Bool)(R, x, y)) && (∀ x : A, ∀ y : A, ∀ z : A, TC(R, x, y) && TC(R, y, z) → TC(R, x, z))"),
  )
  thm_store.set("TC_RULES", tc_rules)
  thm_store.set("TC_INDUCT", tc_induct)
  thm_store.set("TC_CASES", tc_cases)
}

///|
/// TC_INC
fn step_23() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([thm_store.get("TC_RULES")]))
  thm_store.set("TC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → TC(R, x, y)"),
      t41,
    ),
  )
}

///|
/// TC_TRANS
fn step_24() -> Unit raise {
  let t42 = @simp.rewrite_tac(@list.List([thm_store.get("TC_RULES")]))
  thm_store.set("TC_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, TC(R, x, y) && TC(R, y, z) → TC(R, x, z)"),
      t42,
    ),
  )
}

///|
/// TC_MONO
fn step_25() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t43 = @tactics.match_mp_tac(thm_store.get("TC_INDUCT"))
  let t45 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @tactics.strip_tac,
      ),
      t43,
    ),
    t44,
  )
  thm_store.set("TC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, TC(R, x, y) → TC(S, x, y))"),
      t45,
    ),
  )
}

///|
/// TC_CLOSED
fn step_26() -> Unit raise {
  let t49 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t48 = @meson.asm_meson_tac(@list.List([]))
  let t50 = @list.List([
    @tactics.then_tac(rule_induct_tac(thm_store.get("TC_INDUCT")), t48),
    t49,
  ])
  let t46 = @tactics.repeat_tac(@tactics.strip_tac)
  let t47 = @list.List([@meson.meson_tac(@list.List([thm_store.get("TC_RULES")])), t46])
  let t51 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.gen_tac,
            @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])),
          ),
          @tactics.eq_tac,
        ),
        t47,
      ),
      @tactics.eq_tac,
    ),
    t50,
  )
  thm_store.set("TC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (TC(R) == R) == (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && R(y, z) → R(x, z))"),
      t51,
    ),
  )
}

///|
/// TC_IDEMP
fn step_27() -> Unit raise {
  let t52 = @simp.rewrite_tac(@list.List([thm_store.get("TC_CLOSED"), thm_store.get("TC_TRANS")]))
  thm_store.set("TC_IDEMP",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, TC(TC(R)) == TC(R)"), t52),
  )
}

///|
/// TC_REFL
fn step_28() -> Unit raise {
  let t53 = @meson.meson_tac(@list.List([thm_store.get("TC_INC")]))
  thm_store.set("TC_REFL",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, R(x, x)) → (∀ x : A, TC(R, x, x))"),
      t53,
    ),
  )
}

///|
/// TC_SYM
fn step_29() -> Unit raise {
  let t55 = @meson.asm_meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t54 = @tactics.match_mp_tac(thm_store.get("TC_INDUCT"))
  let t56 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac),
      t54,
    ),
    t55,
  )
  thm_store.set("TC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → R(y, x)) → (∀ x : A, ∀ y : A, TC(R, x, y) → TC(R, y, x))"),
      t56,
    ),
  )
}

///|
/// RC_SC
fn step_30() -> Unit raise {
  let t57 = @meson.meson_tac(@list.List([]))
  let t58 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RC_EXPLICIT"), thm_store.get("SC_EXPLICIT")]),
    ),
    t57,
  )
  thm_store.set("RC_SC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, RC(SC(R)) == SC(RC(R))"),
      t58,
    ),
  )
}

///|
/// SC_RC
fn step_31() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([thm_store.get("RC_SC")]))
  thm_store.set("SC_RC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, SC(RC(R)) == RC(SC(R))"),
      t59,
    ),
  )
}

///|
/// RC_TC
fn step_32() -> Unit raise {
  let t62 = @meson.meson_tac(@list.List([thm_store.get("RC_TRANS"), thm_store.get("TC_RULES"), thm_store.get("RC_MONO")]))
  let t63 = @tactics.then_tac(rule_induct_tac(thm_store.get("TC_INDUCT")), t62)
  let t61 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES"), thm_store.get("RC_RULES"), thm_store.get("TC_MONO")]))
  let t64 = @list.List([
    @tactics.then_tac(rule_induct_tac(thm_store.get("RC_INDUCT")), t61),
    t63,
  ])
  let t60 = @tactics.repeat_tac(@tactics.gen_tac)
  let t65 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])),
        t60,
      ),
      @tactics.eq_tac,
    ),
    t64,
  )
  thm_store.set("RC_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, RC(TC(R)) == TC(RC(R))"),
      t65,
    ),
  )
}

///|
/// TC_RC
fn step_33() -> Unit raise {
  let t66 = @simp.rewrite_tac(@list.List([thm_store.get("RC_TC")]))
  thm_store.set("TC_RC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, TC(RC(R)) == RC(TC(R))"),
      t66,
    ),
  )
}

///|
/// TC_SC
fn step_34() -> Unit raise {
  let t67 = @meson.meson_tac(@list.List([thm_store.get("TC_MONO"), thm_store.get("TC_SYM"), thm_store.get("SC_RULES")]))
  let t68 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("SC_INDUCT"))),
    t67,
  )
  thm_store.set("TC_SC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, SC(TC(R), x, y) → TC(SC(R), x, y)"),
      t68,
    ),
  )
}

///|
/// SC_TC
fn step_35() -> Unit raise {
  let t69 = @simp.rewrite_tac(@list.List([thm_store.get("TC_SC")]))
  thm_store.set("SC_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, SC(TC(R), x, y) → TC(SC(R), x, y)"),
      t69,
    ),
  )
}

///|
/// TC_TRANS_L
fn step_36() -> Unit raise {
  let t70 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  thm_store.set("TC_TRANS_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, TC(R, x, y) && R(y, z) → TC(R, x, z)"),
      t70,
    ),
  )
}

///|
/// TC_TRANS_R
fn step_37() -> Unit raise {
  let t71 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  thm_store.set("TC_TRANS_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && TC(R, y, z) → TC(R, x, z)"),
      t71,
    ),
  )
}

///|
/// TC_CASES_L
fn step_38() -> Unit raise {
  let t73 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t72 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t74 = @list.List([
    @tactics.then_tac(rule_induct_tac(thm_store.get("TC_INDUCT")), t72),
    t73,
  ])
  let t75 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t74,
  )
  thm_store.set("TC_CASES_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, TC(R, x, z) == (R(x, z) || (∃ y : A, TC(R, x, y) && R(y, z)))"),
      t75,
    ),
  )
}

///|
/// TC_CASES_R
fn step_39() -> Unit raise {
  let t77 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t76 = @meson.meson_tac(@list.List([thm_store.get("TC_RULES")]))
  let t78 = @list.List([
    @tactics.then_tac(rule_induct_tac(thm_store.get("TC_INDUCT")), t76),
    t77,
  ])
  let t79 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t78,
  )
  thm_store.set("TC_CASES_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, TC(R, x, z) == (R(x, z) || (∃ y : A, R(x, y) && TC(R, y, z)))"),
      t79,
    ),
  )
}

///|
/// TC_INDUCT_L
fn step_40() -> Unit raise {
  let t85 = @meson.asm_meson_tac(@list.List([thm_store.get("TC_CASES_R")]))
  let t84 = @meson.asm_meson_tac(@list.List([]))
  let t86 = @list.List([
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("TC_INDUCT")), t84),
    t85,
  ])
  let t83 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ y : A, ∀ z : A, TC((R : (A, A) -> Bool), y, z) → (∀ x : A, (P : (A, A) -> Bool)(x, y) → P(x, z))"),
    fn(
      x80 : @kernel.Thm,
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
      let s81 = @tactics.mp_tac(x80)
      fn(
        x82 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s81(x82)
      }
    },
  )
  let t87 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @tactics.strip_tac,
      ),
      t83,
    ),
    t86,
  )
  thm_store.set("TC_INDUCT_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → P(x, y)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x, y) && R(y, z) → P(x, z)) → (∀ x : A, ∀ y : A, TC(R, x, y) → P(x, y))"),
      t87,
    ),
  )
}

///|
/// TC_INDUCT_R
fn step_41() -> Unit raise {
  let t93 = @meson.asm_meson_tac(@list.List([thm_store.get("TC_CASES_L")]))
  let t92 = @meson.asm_meson_tac(@list.List([]))
  let t94 = @list.List([
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("TC_INDUCT")), t92),
    t93,
  ])
  let t91 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ x : A, ∀ y : A, TC((R : (A, A) -> Bool), x, y) → (∀ z : A, (P : (A, A) -> Bool)(y, z) → P(x, z))"),
    fn(
      x88 : @kernel.Thm,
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
      let s89 = @tactics.mp_tac(x88)
      fn(
        x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s89(x90)
      }
    },
  )
  let t95 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @tactics.strip_tac,
      ),
      t91,
    ),
    t94,
  )
  thm_store.set("TC_INDUCT_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → P(x, y)) && (∀ x : A, ∀ z : A, (∃ y : A, R(x, y) && P(y, z)) → P(x, z)) → (∀ x : A, ∀ y : A, TC(R, x, y) → P(x, y))"),
      t95,
    ),
  )
}

///|
/// WF_TC
fn step_42() -> Unit raise {
  let t105 = @meson.meson_tac(@list.List([thm_store.get("TC_CASES_L")]))
  let t104 = @simp.rewrite_tac(@list.List([]))
  let t100 = @term_syntax.parse_term("(y : A) => ∃ z : A, (P : (A) -> Bool)(z) && TC((R : (A, A) -> Bool), z, y)")
  let t103 = @tactics.first_x_assum(fn(
    x102 : @kernel.Thm,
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
      let s98 = @tactics.mp_tac(x97)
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
    })(((x101 : @kernel.Thm) => @bool.spec(t100, x101))(x102))
  })
  let t96 = @tactics.x_gen_tac(@term_syntax.parse_term("(P : (A) -> Bool)"))
  let t106 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@wf.thm("WF")])),
            @tactics.disch_tac,
          ),
          t96,
        ),
        t103,
      ),
      t104,
    ),
    t105,
  )
  let t107 = @list.List([
    @meson.meson_tac(@list.List([@wf.thm("WF_SUBSET"), thm_store.get("TC_INC")])),
    t106,
  ])
  let t108 = @tactics.thenl(
    @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
    t107,
  )
  thm_store.set("WF_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, WF(TC(R)) == WF(R)"),
      t108,
    ),
  )
}

///|
/// RSC
fn step_43() -> Unit raise {
  thm_store.set("RSC",
    @pair.new_definition(@term_syntax.parse_term("(RSC : ((A, A) -> Bool, A, A) -> Bool)((R : (A, A) -> Bool)) == RC(SC(R))")),
  )
}

///|
/// RSC_INC
fn step_44() -> Unit raise {
  let t109 = @meson.meson_tac(@list.List([thm_store.get("RC_INC"), thm_store.get("SC_INC")]))
  let t110 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RSC")])), t109)
  thm_store.set("RSC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → RSC(R, x, y)"),
      t110,
    ),
  )
}

///|
/// RSC_REFL
fn step_45() -> Unit raise {
  let t111 = @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RC_REFL")]))
  thm_store.set("RSC_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, RSC(R, x, x)"), t111),
  )
}

///|
/// RSC_SYM
fn step_46() -> Unit raise {
  let t112 = @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RC_SC"), thm_store.get("SC_SYM")]))
  thm_store.set("RSC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RSC(R, x, y) → RSC(R, y, x)"),
      t112,
    ),
  )
}

///|
/// RSC_CASES
fn step_47() -> Unit raise {
  let t113 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSC"), thm_store.get("RC_EXPLICIT"), thm_store.get("SC_EXPLICIT"), @theorems.thm("DISJ_ACI")]),
  )
  thm_store.set("RSC_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RSC(R, x, y) == (x == y || R(x, y) || R(y, x))"),
      t113,
    ),
  )
}

///|
/// RSC_INDUCT
fn step_48() -> Unit raise {
  let t114 = @meson.meson_tac(@list.List([]))
  let t115 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RC_EXPLICIT"), thm_store.get("SC_EXPLICIT")])),
    t114,
  )
  thm_store.set("RSC_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → P(x, y)) && (∀ x : A, P(x, x)) && (∀ x : A, ∀ y : A, P(x, y) → P(y, x)) → (∀ x : A, ∀ y : A, RSC(R, x, y) → P(x, y))"),
      t115,
    ),
  )
}

///|
/// RSC_MONO
fn step_49() -> Unit raise {
  let t116 = @meson.meson_tac(@list.List([thm_store.get("SC_MONO"), thm_store.get("RC_MONO")]))
  let t117 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RSC")])), t116)
  thm_store.set("RSC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, RSC(R, x, y) → RSC(S, x, y))"),
      t117,
    ),
  )
}

///|
/// RSC_CLOSED
fn step_50() -> Unit raise {
  let t118 = @meson.meson_tac(@list.List([]))
  let t119 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RSC"), thm_store.get("RC_EXPLICIT"), thm_store.get("SC_EXPLICIT")]),
    ),
    t118,
  )
  thm_store.set("RSC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (RSC(R) == R) == ((∀ x : A, R(x, x)) && (∀ x : A, ∀ y : A, R(x, y) → R(y, x)))"),
      t119,
    ),
  )
}

///|
/// RSC_IDEMP
fn step_51() -> Unit raise {
  let t120 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSC_CLOSED"), thm_store.get("RSC_REFL"), thm_store.get("RSC_SYM")]),
  )
  thm_store.set("RSC_IDEMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, RSC(RSC(R)) == RSC(R)"),
      t120,
    ),
  )
}

///|
/// RTC
fn step_52() -> Unit raise {
  thm_store.set("RTC",
    @pair.new_definition(@term_syntax.parse_term("(RTC : ((A, A) -> Bool, A, A) -> Bool)((R : (A, A) -> Bool)) == RC(TC(R))")),
  )
}

///|
/// RTC_INC
fn step_53() -> Unit raise {
  let t121 = @meson.meson_tac(@list.List([thm_store.get("RC_INC"), thm_store.get("TC_INC")]))
  let t122 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RTC")])), t121)
  thm_store.set("RTC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → RTC(R, x, y)"),
      t122,
    ),
  )
}

///|
/// RTC_REFL
fn step_54() -> Unit raise {
  let t123 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_REFL")]))
  thm_store.set("RTC_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, RTC(R, x, x)"), t123),
  )
}

///|
/// RTC_TRANS
fn step_55() -> Unit raise {
  let t124 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC"), thm_store.get("TC_TRANS")]))
  thm_store.set("RTC_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, RTC(R, x, y) && RTC(R, y, z) → RTC(R, x, z)"),
      t124,
    ),
  )
}

///|
/// RTC_RULES
fn step_56() -> Unit raise {
  let t125 = @simp.rewrite_tac(@list.List([thm_store.get("RTC_INC"), thm_store.get("RTC_REFL"), thm_store.get("RTC_TRANS")]))
  thm_store.set("RTC_RULES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → RTC(R, x, y)) && (∀ x : A, RTC(R, x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, RTC(R, x, y) && RTC(R, y, z) → RTC(R, x, z))"),
      t125,
    ),
  )
}

///|
/// RTC_TRANS_L
fn step_57() -> Unit raise {
  let t126 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS_L"), thm_store.get("RC_INC")]))
  let t127 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC")])),
    t126,
  )
  thm_store.set("RTC_TRANS_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, RTC(R, x, y) && R(y, z) → RTC(R, x, z)"),
      t127,
    ),
  )
}

///|
/// RTC_TRANS_R
fn step_58() -> Unit raise {
  let t128 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS_R"), thm_store.get("RC_INC")]))
  let t129 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC")])),
    t128,
  )
  thm_store.set("RTC_TRANS_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && RTC(R, y, z) → RTC(R, x, z)"),
      t129,
    ),
  )
}

///|
/// RTC_CASES
fn step_59() -> Unit raise {
  let t130 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS")]))
  let t131 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_EXPLICIT")])),
    t130,
  )
  thm_store.set("RTC_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, RTC(R, x, z) == (x == z || (∃ y : A, RTC(R, x, y) && RTC(R, y, z)))"),
      t131,
    ),
  )
}

///|
/// RTC_CASES_L
fn step_60() -> Unit raise {
  let t132 = @meson.meson_tac(@list.List([thm_store.get("TC_CASES_L"), thm_store.get("TC_TRANS_L")]))
  let t133 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_EXPLICIT")])),
    t132,
  )
  thm_store.set("RTC_CASES_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, RTC(R, x, z) == (x == z || (∃ y : A, RTC(R, x, y) && R(y, z)))"),
      t133,
    ),
  )
}

///|
/// RTC_CASES_R
fn step_61() -> Unit raise {
  let t134 = @meson.meson_tac(@list.List([thm_store.get("TC_CASES_R"), thm_store.get("TC_TRANS_R")]))
  let t135 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_EXPLICIT")])),
    t134,
  )
  thm_store.set("RTC_CASES_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, RTC(R, x, z) == (x == z || (∃ y : A, R(x, y) && RTC(R, y, z)))"),
      t135,
    ),
  )
}

///|
/// RTC_INDUCT
fn step_62() -> Unit raise {
  let t139 = @meson.asm_meson_tac(@list.List([]))
  let t138 = @simp.rewrite_tac(@list.List([thm_store.get("RC_EXPLICIT")]))
  let t137 = @tactics.match_mp_tac(thm_store.get("TC_INDUCT"))
  let t136 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC")]))
  let t140 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.strip_tac,
          ),
          t136,
        ),
        t137,
      ),
      t138,
    ),
    t139,
  )
  thm_store.set("RTC_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → P(x, y)) && (∀ x : A, P(x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x, y) && P(y, z) → P(x, z)) → (∀ x : A, ∀ y : A, RTC(R, x, y) → P(x, y))"),
      t140,
    ),
  )
}

///|
/// RTC_INDUCT_L
fn step_63() -> Unit raise {
  let t144 = @meson.asm_meson_tac(@list.List([]))
  let t143 = @simp.rewrite_tac(@list.List([thm_store.get("RC_EXPLICIT")]))
  let t142 = @tactics.match_mp_tac(thm_store.get("TC_INDUCT_L"))
  let t141 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC")]))
  let t145 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.strip_tac,
          ),
          t141,
        ),
        t142,
      ),
      t143,
    ),
    t144,
  )
  thm_store.set("RTC_INDUCT_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, P(x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x, y) && R(y, z) → P(x, z)) → (∀ x : A, ∀ y : A, RTC(R, x, y) → P(x, y))"),
      t145,
    ),
  )
}

///|
/// RTC_INDUCT_R
fn step_64() -> Unit raise {
  let t149 = @meson.asm_meson_tac(@list.List([]))
  let t148 = @simp.rewrite_tac(@list.List([thm_store.get("RC_EXPLICIT")]))
  let t147 = @tactics.match_mp_tac(thm_store.get("TC_INDUCT_R"))
  let t146 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC")]))
  let t150 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.strip_tac,
          ),
          t146,
        ),
        t147,
      ),
      t148,
    ),
    t149,
  )
  thm_store.set("RTC_INDUCT_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, P(x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && P(y, z) → P(x, z)) → (∀ x : A, ∀ y : A, RTC(R, x, y) → P(x, y))"),
      t150,
    ),
  )
}

///|
/// RTC_MONO
fn step_65() -> Unit raise {
  let t151 = @meson.meson_tac(@list.List([thm_store.get("RC_MONO"), thm_store.get("TC_MONO")]))
  let t152 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RTC")])), t151)
  thm_store.set("RTC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, RTC(R, x, y) → RTC(S, x, y))"),
      t152,
    ),
  )
}

///|
/// RTC_CLOSED
fn step_66() -> Unit raise {
  let t153 = @meson.meson_tac(@list.List([thm_store.get("TC_CLOSED"), thm_store.get("TC_RULES")]))
  let t154 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RTC"), thm_store.get("RC_EXPLICIT")])),
    t153,
  )
  thm_store.set("RTC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (RTC(R) == R) == ((∀ x : A, R(x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && R(y, z) → R(x, z)))"),
      t154,
    ),
  )
}

///|
/// RTC_IDEMP
fn step_67() -> Unit raise {
  let t155 = @simp.rewrite_tac(
    @list.List([thm_store.get("RTC_CLOSED"), thm_store.get("RTC_REFL"), thm_store.get("RTC_TRANS")]),
  )
  thm_store.set("RTC_IDEMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, RTC(RTC(R)) == RTC(R)"),
      t155,
    ),
  )
}

///|
/// RTC_SYM
fn step_68() -> Unit raise {
  let t156 = @meson.meson_tac(@list.List([thm_store.get("RC_SYM"), thm_store.get("TC_SYM")]))
  let t157 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RTC")])), t156)
  thm_store.set("RTC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → R(y, x)) → (∀ x : A, ∀ y : A, RTC(R, x, y) → RTC(R, y, x))"),
      t157,
    ),
  )
}

///|
/// RTC_STUTTER
fn step_69() -> Unit raise {
  let t160 = @meson.meson_tac(@list.List([]))
  let t159 = @simp.rewrite_tac(@list.List([thm_store.get("RC_CASES")]))
  let t158 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t161 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([thm_store.get("RC_TC"), thm_store.get("RTC")])),
          @tactics.ap_term_tac,
        ),
        t158,
      ),
      t159,
    ),
    t160,
  )
  thm_store.set("RTC_STUTTER",
    @tactics.prove(
      @term_syntax.parse_term("RTC((R : (_, _) -> Bool)) == RTC((x : _) => (y : _) => R(x, y) && !(x == y))"),
      t161,
    ),
  )
}

///|
/// TC_RTC_CASES_L
fn step_70() -> Unit raise {
  let t162 = @meson.meson_tac(@list.List([thm_store.get("TC_CASES_L"), thm_store.get("TC_INC")]))
  let t163 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_CASES")])),
    t162,
  )
  thm_store.set("TC_RTC_CASES_L",
    @tactics.prove(
      @term_syntax.parse_term("TC((R : (_, _) -> Bool), (x : _), (z : _)) == (∃ y : _, RTC(R, x, y) && R(y, z))"),
      t163,
    ),
  )
}

///|
/// TC_RTC_CASES_R
fn step_71() -> Unit raise {
  let t164 = @meson.meson_tac(@list.List([thm_store.get("TC_CASES_R"), thm_store.get("TC_INC")]))
  let t165 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_CASES")])),
    t164,
  )
  thm_store.set("TC_RTC_CASES_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ x : _, ∀ z : _, TC(R, x, z) == (∃ y : _, R(x, y) && RTC(R, y, z))"),
      t165,
    ),
  )
}

///|
/// TC_TC_RTC_CASES
fn step_72() -> Unit raise {
  let t166 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS")]))
  let t167 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_CASES")])),
    t166,
  )
  thm_store.set("TC_TC_RTC_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ x : _, ∀ z : _, TC(R, x, z) == (∃ y : _, TC(R, x, y) && RTC(R, y, z))"),
      t167,
    ),
  )
}

///|
/// TC_RTC_TC_CASES
fn step_73() -> Unit raise {
  let t168 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS")]))
  let t169 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_CASES")])),
    t168,
  )
  thm_store.set("TC_RTC_TC_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ x : _, ∀ z : _, TC(R, x, z) == (∃ y : _, RTC(R, x, y) && TC(R, y, z))"),
      t169,
    ),
  )
}

///|
/// RTC_NE_IMP_TC
fn step_74() -> Unit raise {
  let t172 = @meson.meson_tac(@list.List([thm_store.get("TC_INC"), thm_store.get("TC_CASES")]))
  let t171 = @simp.rewrite_tac(@list.List([]))
  let t170 = @tactics.match_mp_tac(thm_store.get("RTC_INDUCT"))
  let t173 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.once_rewrite_tac(@list.List([@equal.gsym(@theorems.thm("IMP_IMP"))])),
        ),
        t170,
      ),
      t171,
    ),
    t172,
  )
  thm_store.set("RTC_NE_IMP_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ x : _, ∀ y : _, RTC(R, x, y) && !(x == y) → TC(R, x, y)"),
      t173,
    ),
  )
}

///|
/// STC
fn step_75() -> Unit raise {
  thm_store.set("STC",
    @pair.new_definition(@term_syntax.parse_term("(STC : ((A, A) -> Bool, A, A) -> Bool)((R : (A, A) -> Bool)) == TC(SC(R))")),
  )
}

///|
/// STC_INC
fn step_76() -> Unit raise {
  let t174 = @meson.meson_tac(@list.List([thm_store.get("SC_INC"), thm_store.get("TC_INC")]))
  let t175 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t174)
  thm_store.set("STC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → STC(R, x, y)"),
      t175,
    ),
  )
}

///|
/// STC_SYM
fn step_77() -> Unit raise {
  let t176 = @meson.meson_tac(@list.List([thm_store.get("TC_SYM"), thm_store.get("SC_SYM")]))
  let t177 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t176)
  thm_store.set("STC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, STC(R, x, y) → STC(R, y, x)"),
      t177,
    ),
  )
}

///|
/// STC_TRANS
fn step_78() -> Unit raise {
  let t178 = @simp.rewrite_tac(@list.List([thm_store.get("STC"), thm_store.get("TC_TRANS")]))
  thm_store.set("STC_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, STC(R, x, y) && STC(R, y, z) → STC(R, x, z)"),
      t178,
    ),
  )
}

///|
/// STC_TRANS_L
fn step_79() -> Unit raise {
  let t179 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS_L"), thm_store.get("SC_INC")]))
  let t180 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t179)
  thm_store.set("STC_TRANS_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, STC(R, x, y) && R(y, z) → STC(R, x, z)"),
      t180,
    ),
  )
}

///|
/// STC_TRANS_R
fn step_80() -> Unit raise {
  let t181 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS_R"), thm_store.get("SC_INC")]))
  let t182 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t181)
  thm_store.set("STC_TRANS_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && STC(R, y, z) → STC(R, x, z)"),
      t182,
    ),
  )
}

///|
/// STC_CASES
fn step_81() -> Unit raise {
  let t183 = @meson.meson_tac(
    @list.List([thm_store.get("SC_SYM"), thm_store.get("TC_SYM"), thm_store.get("TC_INC"), thm_store.get("TC_TRANS"), thm_store.get("SC_INC")]),
  )
  let t184 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t183)
  thm_store.set("STC_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, STC(R, x, z) == (R(x, z) || STC(R, z, x) || (∃ y : A, STC(R, x, y) && STC(R, y, z)))"),
      t184,
    ),
  )
}

///|
/// STC_CASES_L
fn step_82() -> Unit raise {
  let t185 = @meson.meson_tac(
    @list.List([thm_store.get("SC_SYM"), thm_store.get("TC_SYM"), thm_store.get("TC_INC"), thm_store.get("TC_TRANS"), thm_store.get("SC_INC")]),
  )
  let t186 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t185)
  thm_store.set("STC_CASES_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, STC(R, x, z) == (R(x, z) || STC(R, z, x) || (∃ y : A, STC(R, x, y) && R(y, z)))"),
      t186,
    ),
  )
}

///|
/// STC_CASES_R
fn step_83() -> Unit raise {
  let t187 = @meson.meson_tac(
    @list.List([thm_store.get("SC_SYM"), thm_store.get("TC_SYM"), thm_store.get("TC_INC"), thm_store.get("TC_TRANS"), thm_store.get("SC_INC")]),
  )
  let t188 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t187)
  thm_store.set("STC_CASES_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, STC(R, x, z) == (R(x, z) || STC(R, z, x) || (∃ y : A, R(x, y) && STC(R, y, z)))"),
      t188,
    ),
  )
}

///|
/// STC_INDUCT
fn step_84() -> Unit raise {
  let t191 = @meson.asm_meson_tac(@list.List([thm_store.get("SC_EXPLICIT")]))
  let t190 = @tactics.match_mp_tac(thm_store.get("TC_INDUCT"))
  let t189 = @simp.rewrite_tac(@list.List([thm_store.get("STC")]))
  let t192 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.strip_tac,
        ),
        t189,
      ),
      t190,
    ),
    t191,
  )
  thm_store.set("STC_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → P(x, y)) && (∀ x : A, ∀ y : A, P(x, y) → P(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x, y) && P(y, z) → P(x, z)) → (∀ x : A, ∀ y : A, STC(R, x, y) → P(x, y))"),
      t192,
    ),
  )
}

///|
/// STC_MONO
fn step_85() -> Unit raise {
  let t193 = @meson.meson_tac(@list.List([thm_store.get("SC_MONO"), thm_store.get("TC_MONO")]))
  let t194 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t193)
  thm_store.set("STC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, STC(R, x, y) → STC(S, x, y))"),
      t194,
    ),
  )
}

///|
/// STC_CLOSED
fn step_86() -> Unit raise {
  let t201 = @meson.meson_tac(@list.List([]))
  let t200 = @equal.gsym(thm_store.get("TC_CLOSED"))
  let t202 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("SC_CLOSED")), t200])),
    t201,
  )
  let t199 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS"), thm_store.get("TC_SYM"), thm_store.get("SC_SYM")]))
  let t203 = @list.List([
    @tactics.then_tac(
      @tactics.disch_then(fn(
        x198 : @kernel.Thm,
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
          x195 : @kernel.Thm,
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
          let s196 = @tactics.subst1_tac(x195)
          fn(
            x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s196(x197)
          }
        })(@equal.sym(x198))
      }),
      t199,
    ),
    t202,
  ])
  let t204 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([thm_store.get("STC"), thm_store.get("SC_EXPLICIT")])),
      ),
      @tactics.eq_tac,
    ),
    t203,
  )
  thm_store.set("STC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (STC(R) == R) == ((∀ x : A, ∀ y : A, R(x, y) → R(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && R(y, z) → R(x, z)))"),
      t204,
    ),
  )
}

///|
/// STC_IDEMP
fn step_87() -> Unit raise {
  let t205 = @simp.rewrite_tac(
    @list.List([thm_store.get("STC_CLOSED"), thm_store.get("STC_SYM"), thm_store.get("STC_TRANS")]),
  )
  thm_store.set("STC_IDEMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, STC(STC(R)) == STC(R)"),
      t205,
    ),
  )
}

///|
/// STC_REFL
fn step_88() -> Unit raise {
  let t206 = @meson.meson_tac(@list.List([thm_store.get("STC_INC")]))
  thm_store.set("STC_REFL",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, R(x, x)) → (∀ x : A, STC(R, x, x))"),
      t206,
    ),
  )
}

///|
/// RSTC
fn step_89() -> Unit raise {
  thm_store.set("RSTC",
    @pair.new_definition(
      @term_syntax.parse_term("(RSTC : ((A, A) -> Bool, A, A) -> Bool)((R : (A, A) -> Bool)) == RC(TC(SC(R)))"),
    ),
  )
}

///|
/// RSTC_INC
fn step_90() -> Unit raise {
  let t207 = @meson.meson_tac(@list.List([thm_store.get("RC_INC"), thm_store.get("TC_INC"), thm_store.get("SC_INC")]))
  let t208 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RSTC")])), t207)
  thm_store.set("RSTC_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, R(x, y) → RSTC(R, x, y)"),
      t208,
    ),
  )
}

///|
/// RSTC_REFL
fn step_91() -> Unit raise {
  let t209 = @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_REFL")]))
  thm_store.set("RSTC_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, RSTC(R, x, x)"), t209),
  )
}

///|
/// RSTC_SYM
fn step_92() -> Unit raise {
  let t210 = @meson.meson_tac(@list.List([thm_store.get("SC_SYM"), thm_store.get("TC_SYM"), thm_store.get("RC_SYM")]))
  let t211 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RSTC")])), t210)
  thm_store.set("RSTC_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RSTC(R, x, y) → RSTC(R, y, x)"),
      t211,
    ),
  )
}

///|
/// RSTC_TRANS
fn step_93() -> Unit raise {
  let t212 = @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("TC_TRANS")]))
  thm_store.set("RSTC_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, RSTC(R, x, y) && RSTC(R, y, z) → RSTC(R, x, z)"),
      t212,
    ),
  )
}

///|
/// RSTC_RULES
fn step_94() -> Unit raise {
  let t213 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSTC_INC"), thm_store.get("RSTC_REFL"), thm_store.get("RSTC_SYM"), thm_store.get("RSTC_TRANS")]),
  )
  thm_store.set("RSTC_RULES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → RSTC(R, x, y)) && (∀ x : A, RSTC(R, x, x)) && (∀ x : A, ∀ y : A, RSTC(R, x, y) → RSTC(R, y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, RSTC(R, x, y) && RSTC(R, y, z) → RSTC(R, x, z))"),
      t213,
    ),
  )
}

///|
/// RSTC_TRANS_L
fn step_95() -> Unit raise {
  let t214 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS_L"), thm_store.get("RC_INC"), thm_store.get("SC_INC")]))
  let t215 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC")])),
    t214,
  )
  thm_store.set("RSTC_TRANS_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, RSTC(R, x, y) && R(y, z) → RSTC(R, x, z)"),
      t215,
    ),
  )
}

///|
/// RSTC_TRANS_R
fn step_96() -> Unit raise {
  let t216 = @meson.meson_tac(@list.List([thm_store.get("TC_TRANS_R"), thm_store.get("RC_INC"), thm_store.get("SC_INC")]))
  let t217 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC")])),
    t216,
  )
  thm_store.set("RSTC_TRANS_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && RSTC(R, y, z) → RSTC(R, x, z)"),
      t217,
    ),
  )
}

///|
/// RSTC_CASES
fn step_97() -> Unit raise {
  let t219 = @meson.meson_tac(@list.List([thm_store.get("STC_CASES"), thm_store.get("RC_CASES")]))
  let t218 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("STC"))]))
  let t220 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("RC_SC")])),
      t218,
    ),
    t219,
  )
  thm_store.set("RSTC_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, RSTC(R, x, z) == (x == z || R(x, z) || RSTC(R, z, x) || (∃ y : A, RSTC(R, x, y) && RSTC(R, y, z)))"),
      t220,
    ),
  )
}

///|
/// RSTC_CASES_L
fn step_98() -> Unit raise {
  let t222 = @meson.meson_tac(@list.List([thm_store.get("STC_CASES_L"), thm_store.get("RC_CASES")]))
  let t221 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("STC"))]))
  let t223 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("RC_SC")])),
      t221,
    ),
    t222,
  )
  thm_store.set("RSTC_CASES_L",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, RSTC(R, x, z) == (x == z || R(x, z) || RSTC(R, z, x) || (∃ y : A, RSTC(R, x, y) && R(y, z)))"),
      t223,
    ),
  )
}

///|
/// RSTC_CASES_R
fn step_99() -> Unit raise {
  let t225 = @meson.meson_tac(@list.List([thm_store.get("STC_CASES_R"), thm_store.get("RC_CASES")]))
  let t224 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("STC"))]))
  let t226 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("RC_SC")])),
      t224,
    ),
    t225,
  )
  thm_store.set("RSTC_CASES_R",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ z : A, RSTC(R, x, z) == (x == z || R(x, z) || RSTC(R, z, x) || (∃ y : A, R(x, y) && RSTC(R, y, z)))"),
      t226,
    ),
  )
}

///|
/// RSTC_INDUCT
fn step_100() -> Unit raise {
  let t231 = @meson.asm_meson_tac(@list.List([]))
  let t230 = @simp.rewrite_tac(@list.List([thm_store.get("RC_EXPLICIT")]))
  let t229 = @tactics.match_mp_tac(thm_store.get("STC_INDUCT"))
  let t228 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("STC"))]))
  let t227 = @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("RC_SC")]))
  let t232 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @tactics.strip_tac,
            ),
            t227,
          ),
          t228,
        ),
        t229,
      ),
      t230,
    ),
    t231,
  )
  thm_store.set("RSTC_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ P : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → P(x, y)) && (∀ x : A, P(x, x)) && (∀ x : A, ∀ y : A, P(x, y) → P(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, P(x, y) && P(y, z) → P(x, z)) → (∀ x : A, ∀ y : A, RSTC(R, x, y) → P(x, y))"),
      t232,
    ),
  )
}

///|
/// RSTC_MONO
fn step_101() -> Unit raise {
  let t233 = @meson.meson_tac(@list.List([thm_store.get("RC_MONO"), thm_store.get("SC_MONO"), thm_store.get("TC_MONO")]))
  let t234 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RSTC")])), t233)
  thm_store.set("RSTC_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y : A, R(x, y) → S(x, y)) → (∀ x : A, ∀ y : A, RSTC(R, x, y) → RSTC(S, x, y))"),
      t234,
    ),
  )
}

///|
/// RSTC_CLOSED
fn step_102() -> Unit raise {
  let t238 = @meson.meson_tac(@list.List([thm_store.get("STC_INC")]))
  let t237 = @simp.rewrite_tac(@list.List([thm_store.get("RC_EXPLICIT"), @class.thm("FUN_EQ_THM")]))
  let t235 = @equal.gsym(thm_store.get("STC_CLOSED"))
  let t236 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("STC")), t235]))
  let t239 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RSTC")])), t236),
      t237,
    ),
    t238,
  )
  thm_store.set("RSTC_CLOSED",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, (RSTC(R) == R) == ((∀ x : A, R(x, x)) && (∀ x : A, ∀ y : A, R(x, y) → R(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && R(y, z) → R(x, z)))"),
      t239,
    ),
  )
}

///|
/// RSTC_IDEMP
fn step_103() -> Unit raise {
  let t240 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSTC_CLOSED"), thm_store.get("RSTC_REFL"), thm_store.get("RSTC_SYM"), thm_store.get("RSTC_TRANS")]),
  )
  thm_store.set("RSTC_IDEMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, RSTC(RSTC(R)) == RSTC(R)"),
      t240,
    ),
  )
}

///|
/// RSC_INC_RC
fn step_104() -> Unit raise {
  let t241 = @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RC_SC"), thm_store.get("SC_INC")]))
  thm_store.set("RSC_INC_RC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RC(R, x, y) → RSC(R, x, y)"),
      t241,
    ),
  )
}

///|
/// RSC_INC_SC
fn step_105() -> Unit raise {
  let t242 = @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RC_INC")]))
  thm_store.set("RSC_INC_SC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, SC(R, x, y) → RSC(R, x, y)"),
      t242,
    ),
  )
}

///|
/// RTC_INC_RC
fn step_106() -> Unit raise {
  let t243 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_TC"), thm_store.get("TC_INC")]))
  thm_store.set("RTC_INC_RC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RC(R, x, y) → RTC(R, x, y)"),
      t243,
    ),
  )
}

///|
/// RTC_INC_TC
fn step_107() -> Unit raise {
  let t244 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_INC")]))
  thm_store.set("RTC_INC_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, TC(R, x, y) → RTC(R, x, y)"),
      t244,
    ),
  )
}

///|
/// STC_INC_SC
fn step_108() -> Unit raise {
  let t245 = @simp.rewrite_tac(@list.List([thm_store.get("STC"), thm_store.get("TC_INC")]))
  thm_store.set("STC_INC_SC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, SC(R, x, y) → STC(R, x, y)"),
      t245,
    ),
  )
}

///|
/// STC_INC_TC
fn step_109() -> Unit raise {
  let t246 = @meson.meson_tac(@list.List([thm_store.get("TC_MONO"), thm_store.get("SC_INC")]))
  let t247 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("STC")])), t246)
  thm_store.set("STC_INC_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, TC(R, x, y) → STC(R, x, y)"),
      t247,
    ),
  )
}

///|
/// RSTC_INC_RC
fn step_110() -> Unit raise {
  let t248 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("RC_SC"), @equal.gsym(thm_store.get("STC")), thm_store.get("STC_INC")]),
  )
  thm_store.set("RSTC_INC_RC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RC(R, x, y) → RSTC(R, x, y)"),
      t248,
    ),
  )
}

///|
/// RSTC_INC_SC
fn step_111() -> Unit raise {
  let t249 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSTC"), @equal.gsym(thm_store.get("RTC")), thm_store.get("RTC_INC")]),
  )
  thm_store.set("RSTC_INC_SC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, SC(R, x, y) → RSTC(R, x, y)"),
      t249,
    ),
  )
}

///|
/// RSTC_INC_TC
fn step_112() -> Unit raise {
  let t250 = @meson.meson_tac(@list.List([thm_store.get("TC_MONO"), thm_store.get("RSC_INC")]))
  let t251 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("RSTC"), thm_store.get("RC_TC"), @equal.gsym(thm_store.get("RSC"))])),
    t250,
  )
  thm_store.set("RSTC_INC_TC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, TC(R, x, y) → RSTC(R, x, y)"),
      t251,
    ),
  )
}

///|
/// RSTC_INC_RSC
fn step_113() -> Unit raise {
  let t252 = @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RSTC"), thm_store.get("RC_TC"), thm_store.get("TC_INC")]))
  thm_store.set("RSTC_INC_RSC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RSC(R, x, y) → RSTC(R, x, y)"),
      t252,
    ),
  )
}

///|
/// RSTC_INC_RTC
fn step_114() -> Unit raise {
  let t253 = @meson.meson_tac(@list.List([thm_store.get("RTC_MONO"), thm_store.get("SC_INC")]))
  let t254 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("RTC")), thm_store.get("RSTC")])),
    t253,
  )
  thm_store.set("RSTC_INC_RTC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RTC(R, x, y) → RSTC(R, x, y)"),
      t254,
    ),
  )
}

///|
/// RSTC_INC_STC
fn step_115() -> Unit raise {
  let t255 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("STC")), thm_store.get("RSTC"), thm_store.get("RC_INC")]),
  )
  thm_store.set("RSTC_INC_STC",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, STC(R, x, y) → RSTC(R, x, y)"),
      t255,
    ),
  )
}

///|
/// INV
fn step_116() -> Unit raise {
  thm_store.set("INV",
    @pair.new_definition(@term_syntax.parse_term("(INV : ((B, A) -> Bool, A, B) -> Bool)((R : (B, A) -> Bool), (x : A), (y : B)) == R(y, x)")),
  )
}

///|
/// RC_INV
fn step_117() -> Unit raise {
  let t256 = @simp.rewrite_tac(
    @list.List([
      @class.thm("FUN_EQ_THM"),
      thm_store.get("RC_EXPLICIT"),
      thm_store.get("INV"),
      @theorems.thm("EQ_SYM_EQ"),
    ]),
  )
  thm_store.set("RC_INV",
    @tactics.prove(@term_syntax.parse_term("RC(INV((R : (_, _) -> Bool))) == INV(RC(R))"), t256),
  )
}

///|
/// SC_INV
fn step_118() -> Unit raise {
  let t257 = @simp.rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("SC_EXPLICIT"), thm_store.get("INV"), @theorems.thm("DISJ_SYM")]),
  )
  thm_store.set("SC_INV",
    @tactics.prove(@term_syntax.parse_term("SC(INV((R : (_, _) -> Bool))) == INV(SC(R))"), t257),
  )
}

///|
/// SC_INV_STRONG
fn step_119() -> Unit raise {
  let t258 = @simp.rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("SC_EXPLICIT"), thm_store.get("INV"), @theorems.thm("DISJ_SYM")]),
  )
  thm_store.set("SC_INV_STRONG",
    @tactics.prove(@term_syntax.parse_term("SC(INV((R : (_, _) -> Bool))) == SC(R)"), t258),
  )
}

///|
/// TC_INV
fn step_120() -> Unit raise {
  let t261 = @meson.meson_tac(@list.List([thm_store.get("INV"), thm_store.get("TC_RULES")]))
  let t260 = rule_induct_tac(thm_store.get("TC_INDUCT"))
  let t259 = @tactics.repeat_tac(@tactics.gen_tac)
  let t262 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("INV")])),
          t259,
        ),
        @tactics.eq_tac,
      ),
      t260,
    ),
    t261,
  )
  thm_store.set("TC_INV",
    @tactics.prove(@term_syntax.parse_term("TC(INV((R : (_, _) -> Bool))) == INV(TC(R))"), t262),
  )
}

///|
/// RSC_INV
fn step_121() -> Unit raise {
  let t263 = @simp.rewrite_tac(@list.List([thm_store.get("RSC"), thm_store.get("RC_INV"), thm_store.get("SC_INV")]))
  thm_store.set("RSC_INV",
    @tactics.prove(@term_syntax.parse_term("RSC(INV((R : (_, _) -> Bool))) == INV(RSC(R))"), t263),
  )
}

///|
/// RTC_INV
fn step_122() -> Unit raise {
  let t264 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_INV"), thm_store.get("TC_INV")]))
  thm_store.set("RTC_INV",
    @tactics.prove(@term_syntax.parse_term("RTC(INV((R : (_, _) -> Bool))) == INV(RTC(R))"), t264),
  )
}

///|
/// STC_INV
fn step_123() -> Unit raise {
  let t265 = @simp.rewrite_tac(@list.List([thm_store.get("STC"), thm_store.get("SC_INV"), thm_store.get("TC_INV")]))
  thm_store.set("STC_INV",
    @tactics.prove(@term_syntax.parse_term("STC(INV((R : (_, _) -> Bool))) == INV(STC(R))"), t265),
  )
}

///|
/// RSTC_INV
fn step_124() -> Unit raise {
  let t266 = @simp.rewrite_tac(
    @list.List([thm_store.get("RSTC"), thm_store.get("RC_INV"), thm_store.get("SC_INV"), thm_store.get("TC_INV")]),
  )
  thm_store.set("RSTC_INV",
    @tactics.prove(@term_syntax.parse_term("RSTC(INV((R : (_, _) -> Bool))) == INV(RSTC(R))"), t266),
  )
}

///|
/// RELPOW
fn step_125() -> Unit raise {
  let t267 = @term_syntax.parse_term("(RELPOW : (Num, (A, A) -> Bool, A, A) -> Bool)(0, (R : (A, A) -> Bool), (x : A), (y : A)) == (x == y) && RELPOW(SUC((n : Num)), R, x, y) == (∃ z : A, RELPOW(n, R, x, z) && R(z, y))")
  thm_store.set("RELPOW", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t267))
}

///|
/// RELPOW_R
fn step_126() -> Unit raise {
  let t273 = @meson.asm_meson_tac(@list.List([thm_store.get("RELPOW")]))
  let t270 = @term_syntax.parse_term("(n : Num)")
  let t271 = @term_syntax.parse_term("(y : A)")
  let t272 = @tactics.map_every(
    fn(
      x268 : @kernel.Term,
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
      let t = x268
      @tactics.spec_tac(t, t)
    },
    @list.List([@term_syntax.parse_term("(x : A)"), t271, t270]),
  )
  let t274 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.conj_tac,
          @list.List([
            @simp.rewrite_tac(@list.List([thm_store.get("RELPOW")])),
            @tactics.all_tac,
          ]),
        ),
        t272,
      ),
      @nums.induct_tac,
    ),
    t273,
  )
  thm_store.set("RELPOW_R",
    @tactics.prove(
      @term_syntax.parse_term("RELPOW(0, (R : (A, A) -> Bool), (x : A), (y : A)) == (x == y) && RELPOW(SUC((n : Num)), R, x, y) == (∃ z : A, R(x, z) && RELPOW(n, R, z, y))"),
      t274,
    ),
  )
}

///|
/// RELPOW_M
fn step_127() -> Unit raise {
  let t275 = @meson.meson_tac(@list.List([]))
  let t276 = @tactics.then_tac(
    @tactics.then_tac(
      @nums.induct_tac,
      @simp.asm_rewrite_tac(
        @list.List([@arith.thm("ADD_CLAUSES"), thm_store.get("RELPOW_R"), @theorems.thm("UNWIND_THM1")]),
      ),
    ),
    t275,
  )
  thm_store.set("RELPOW_M",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ x : A, ∀ y : A, RELPOW(m + n, (R : (A, A) -> Bool), x, y) == (∃ z : A, RELPOW(m, R, x, z) && RELPOW(n, R, z, y))"),
      t276,
    ),
  )
}

///|
/// RTC_RELPOW
fn step_128() -> Unit raise {
  let t282 = @meson.asm_meson_tac(@list.List([thm_store.get("RTC_REFL"), thm_store.get("RTC_TRANS_L")]))
  let t281 = @simp.rewrite_tac(@list.List([thm_store.get("RELPOW")]))
  let t280 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t278 = @term_syntax.parse_term("(y : A)")
  let t279 = @tactics.spec_tac(@term_syntax.parse_term("(y : A)"), t278)
  let t283 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])),
            t279,
          ),
          t280,
        ),
        @nums.induct_tac,
      ),
      t281,
    ),
    t282,
  )
  let t277 = @meson.meson_tac(@list.List([thm_store.get("RELPOW")]))
  let t284 = @list.List([
    @tactics.then_tac(rule_induct_tac(thm_store.get("RTC_INDUCT_L")), t277),
    t283,
  ])
  let t285 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t284,
  )
  thm_store.set("RTC_RELPOW",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, RTC(R, x, y) == (∃ n : Num, RELPOW(n, R, x, y))"),
      t285,
    ),
  )
}

///|
/// TC_RELPOW
fn step_129() -> Unit raise {
  let t290 = @meson.meson_tac(@list.List([]))
  let t289 = @simp.rewrite_tac(@list.List([thm_store.get("RTC"), thm_store.get("RC_EXPLICIT")]))
  let t288 = @simp.once_rewrite_tac(@list.List([thm_store.get("TC_CASES_L")]))
  let t287 = @simp.rewrite_tac(
    @list.List([@theorems.thm("LEFT_EXISTS_AND_THM"), @equal.gsym(thm_store.get("RTC_RELPOW"))]),
  )
  let t286 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t291 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RELPOW")])), t286),
          t287,
        ),
        t288,
      ),
      t289,
    ),
    t290,
  )
  thm_store.set("TC_RELPOW",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, ∀ y : A, TC(R, x, y) == (∃ n : Num, RELPOW(SUC(n), R, x, y))"),
      t291,
    ),
  )
}

///|
/// RELPOW_SEQUENCE
fn step_130() -> Unit raise {
  let t318 = @meson.asm_meson_tac(@list.List([]))
  let t317 = @simp.asm_rewrite_tac(@list.List([]))
  let t316 = @tactics.first_assum(@tactics.match_mp_tac)
  let t315 = @tactics.repeat_tac(@tactics.strip_tac)
  let t314 = @simp.asm_rewrite_tac(@list.List([]))
  let t319 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.exists_tac(@term_syntax.parse_term("(f : (Num) -> A)")),
            t314,
          ),
          t315,
        ),
        t316,
      ),
      t317,
    ),
    t318,
  ])
  let t320 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.exists_tac(@term_syntax.parse_term("(f : (Num) -> A)((n : Num))")),
      @tactics.conj_tac,
    ),
    t319,
  )
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @tactics.first_assum(@tactics.match_mp_tac)
  let t309 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_LT")]))
  let t308 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_SUC_LT")]))
  let t307 = @simp.asm_rewrite_tac(
    @list.List([
      @arith.thm("LE_REFL"),
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")),
    ]),
  )
  let t306 = @tactics.repeat_tac(@tactics.strip_tac)
  let t305 = @simp.asm_rewrite_tac(
    @list.List([
      @arith.thm("LE_0"),
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")),
    ]),
  )
  let t312 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.exists_tac(
                  @term_syntax.parse_term("(i : Num) => if i <= (n : Num) { (f : (Num) -> A)(i) } else { (y : A) }"),
                ),
                t305,
              ),
              t306,
            ),
            t307,
          ),
          t308,
        ),
        t309,
      ),
      t310,
    ),
    t311,
  )
  let t304 = @meson.asm_meson_tac(@list.List([]))
  let t303 = @simp.asm_rewrite_tac(@list.List([@nums.thm("NOT_SUC")]))
  let t302 = @tactics.repeat_tac(@tactics.strip_tac)
  let t301 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH"), @arith.thm("LT")]))
  let t313 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.exists_tac(
              @term_syntax.parse_term("(i : Num) => if i == 0 { (x : A) } else { (y : A) }"),
            ),
            t301,
          ),
          t302,
        ),
        t303,
      ),
      t304,
    ),
    t312,
  ])
  let t321 = @list.List([
    @tactics.thenl(
      @tactics.disj_cases_tac(
        @int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 || 0 < n")),
      ),
      t313,
    ),
    t320,
  ])
  let t300 = @tactics.repeat_tac(@tactics.strip_tac)
  let t322 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
      t300,
    ),
    t321,
  )
  let t298 = @meson.meson_tac(@list.List([]))
  let t297 = @simp.rewrite_tac(@list.List([]))
  let t296 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (y : A)"))
  let t299 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.disch_then(fn(
          x293 : @kernel.Thm,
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
          let s294 = @tactics.subst1_tac(x293)
          fn(
            x295 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s294(x295)
          }
        }),
        t296,
      ),
      t297,
    ),
    t298,
  ])
  let t323 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
      t299,
    ),
    t322,
  ])
  let t292 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT"), thm_store.get("RELPOW")]))
  let t324 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t292,
    ),
    t323,
  )
  thm_store.set("RELPOW_SEQUENCE",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ n : Num, ∀ x : A, ∀ y : A, RELPOW(n, R, x, y) == (∃ f : (Num) -> A, f(0) == x && f(n) == y && (∀ i : Num, i < n → R(f(i), f(SUC(i)))))"),
      t324,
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
}
