// Translated from upstream ind_types.ml; edit this file directly.

///|
using @list {type List}

///|
let thm_store : @theory.Store = @theory.store("ind_types")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// INJ_INVERSE2
fn step_1() -> Unit raise {
  let t6 = @simp.asm_rewrite_tac(List([]))
  let t5 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t4 = @simp.asm_rewrite_tac(@list.singleton(@theorems.thm("BETA_THM")))
  let t3 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2 = @tactics.exists_tac(
    @term_syntax.parse_term(
      "(z : C) => select((y : B) => ∃ x : A, (P : (A, B) -> C)(x, y) == z)",
    ),
  )
  let t1 = @tactics.exists_tac(
    @term_syntax.parse_term(
      "(z : C) => select((x : A) => ∃ y : B, (P : (A, B) -> C)(x, y) == z)",
    ),
  )
  let t17 = @tactics.then_tac(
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
                              @tactics.gen_tac, @tactics.disch_tac,
                            ),
                            t1,
                          ),
                          t2,
                        ),
                        t3,
                      ),
                      t4,
                    ),
                    @tactics.conj_tac,
                  ),
                  t5,
                ),
                @tactics.gen_tac,
              ),
              @tactics.beta_tac,
            ),
            @tactics.eq_tac,
          ),
          @tactics.strip_tac,
        ),
        t6,
      ),
      fn(x16 : @tactics.Goal) -> @tactics.Goalstate raise {
        (fn(x15 : @tactics.Goal) -> @tactics.Tactic raise {
          (fn(x13 : @kernel.Term) -> @tactics.Tactic raise {
            (fn(x12 : (@kernel.Term, @kernel.Term)) -> @tactics.Tactic raise {
              (fn(x10 : @kernel.Term) -> @tactics.Tactic raise {
                @tactics.exists_tac(@kernel.rand(x10))
              })(x12.1)
            })(@basics.dest_exists(x13))
          })(x15.1)
        })(x16)(x16)
      },
    ),
    @tactics.refl_tac,
  )
  thm_store.set(
    "INJ_INVERSE2",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ P : (A, B) -> C, (∀ x1 : A, ∀ y1 : B, ∀ x2 : A, ∀ y2 : B, (P(x1, y1) == P(x2, y2)) == (x1 == x2 && y1 == y2)) → (∃ X : (C) -> A, ∃ Y : (C) -> B, ∀ x : A, ∀ y : B, X(P(x, y)) == x && Y(P(x, y)) == y)",
      ),
      t17,
    ),
  )
}

///|
/// NUMPAIR
fn step_2() -> Unit raise {
  thm_store.set(
    "NUMPAIR",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(NUMPAIR : (Num, Num) -> Num)((x : Num), (y : Num)) == EXP(2, x) * (2 * y + 1)",
      ),
    ),
  )
}

///|
/// NUMPAIR_INJ_LEMMA
fn step_3() -> Unit raise {
  let t28 = @simp.rewrite_tac(
    List([
      @arith.thm("EVEN_MULT"),
      @arith.thm("EVEN_ADD"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t24 = @term_syntax.parse_term("EVEN")
  let t27 = @tactics.disch_then(fn(x26 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x25 : @kernel.Thm) => @equal.ap_term(t24, x25))(x26))
  })
  let t19 = @equal.gsym(@nums.thm("NOT_SUC"))
  let t20 = @simp.asm_rewrite_tac(
    List([
      @arith.thm("EXP"),
      @equal.gsym(@arith.thm("MULT_ASSOC")),
      @calc_num.thm("ARITH"),
      @arith.thm("EQ_MULT_LCANCEL"),
      @nums.thm("NOT_SUC"),
      t19,
      @nums.thm("SUC_INJ"),
    ]),
  )
  let t18 = @tactics.repeat_tac(
    @tactics.then_tac(@nums.induct_tac, @tactics.gen_tac),
  )
  let t29 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.singleton(thm_store.get("NUMPAIR"))),
          t18,
        ),
        t20,
      ),
      t27,
    ),
    t28,
  )
  thm_store.set(
    "NUMPAIR_INJ_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ x1 : Num, ∀ y1 : Num, ∀ x2 : Num, ∀ y2 : Num, NUMPAIR(x1, y1) == NUMPAIR(x2, y2) → x1 == x2",
      ),
      t29,
    ),
  )
}

///|
/// NUMPAIR_INJ
fn step_4() -> Unit raise {
  let t42 = @simp.rewrite_tac(
    List([
      @arith.thm("EQ_MULT_LCANCEL"),
      @arith.thm("EQ_ADD_RCANCEL"),
      @arith.thm("EXP_EQ_0"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t41 = @simp.rewrite_tac(@list.singleton(thm_store.get("NUMPAIR")))
  let t40 = @tactics.pop_assum(th => @tactics.mp_tac(th))
  let t34 = @drule.match_mp(thm_store.get("NUMPAIR_INJ_LEMMA"))
  let t36 = @tactics.first_assum(fn(
    x35 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.subst_all_tac(t34(x35))
  })
  let t30 = @simp.asm_rewrite_tac(List([]))
  let t43 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              @tactics.disch_tac,
            ),
            t30,
          ),
          t36,
        ),
        t40,
      ),
      t41,
    ),
    t42,
  )
  thm_store.set(
    "NUMPAIR_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ x1 : Num, ∀ y1 : Num, ∀ x2 : Num, ∀ y2 : Num, (NUMPAIR(x1, y1) == NUMPAIR(x2, y2)) == (x1 == x2 && y1 == y2)",
      ),
      t43,
    ),
  )
}

///|
/// NUMPAIR_DEST
fn step_5() -> Unit raise {
  let t44 = @drule.match_mp(thm_store.get("INJ_INVERSE2"))(
    thm_store.get("NUMPAIR_INJ"),
  )
  thm_store.set(
    "NUMPAIR_DEST",
    @nums.new_specification(List(["NUMFST", "NUMSND"]))(t44),
  )
}

///|
/// NUMSUM
fn step_6() -> Unit raise {
  thm_store.set(
    "NUMSUM",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(NUMSUM : (Bool, Num) -> Num)((b : Bool), (x : Num)) == (if b { SUC(2 * x) } else { 2 * x })",
      ),
    ),
  )
}

///|
/// NUMSUM_INJ
fn step_7() -> Unit raise {
  let t58 = @simp.rewrite_tac(
    List([
      @nums.thm("SUC_INJ"),
      @arith.thm("EQ_MULT_LCANCEL"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t57 = @simp.rewrite_tac(
    List([@arith.thm("EVEN"), @arith.thm("EVEN_DOUBLE")]),
  )
  let t56 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t55 = @tactics.disch_then(fn(th : @kernel.Thm) -> @tactics.Tactic raise {
    let t54 = @tactics.mp_tac(
      @equal.ap_term(@term_syntax.parse_term("EVEN"), th),
    )
    @tactics.then_tac(@tactics.mp_tac(th), t54)
  })
  let t49 = @simp.rewrite_rule(@list.singleton(thm_store.get("NUMSUM")))
  let t51 = @tactics.pop_assum(fn(x50 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t49(x50))
  })
  let t45 = @simp.asm_rewrite_tac(List([]))
  let t59 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.gen_tac),
                  @tactics.eq_tac,
                ),
                @tactics.disch_tac,
              ),
              t45,
            ),
            t51,
          ),
          t55,
        ),
        t56,
      ),
      t57,
    ),
    t58,
  )
  thm_store.set(
    "NUMSUM_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ b1 : Bool, ∀ x1 : Num, ∀ b2 : Bool, ∀ x2 : Num, (NUMSUM(b1, x1) == NUMSUM(b2, x2)) == (b1 == b2 && x1 == x2)",
      ),
      t59,
    ),
  )
}

///|
/// NUMSUM_DEST
fn step_8() -> Unit raise {
  let t60 = @drule.match_mp(thm_store.get("INJ_INVERSE2"))(
    thm_store.get("NUMSUM_INJ"),
  )
  thm_store.set(
    "NUMSUM_DEST",
    @nums.new_specification(List(["NUMLEFT", "NUMRIGHT"]))(t60),
  )
}

///|
/// INJN
fn step_9() -> Unit raise {
  thm_store.set(
    "INJN",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(INJN : (Num, Num, A) -> Bool)((m : Num)) == ((n : Num) => (a : A) => n == m)",
      ),
    ),
  )
}

///|
/// INJN_INJ
fn step_10() -> Unit raise {
  let t82 = @simp.rewrite_tac(@list.singleton(@theorems.thm("BETA_THM")))
  let t78 = @term_syntax.parse_term("(a : A)")
  let t81 = @tactics.disch_then(fn(x80 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(
      (fn(x79 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x76 : @kernel.Thm) -> @equal.Conv {
          fn(x77 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x76, x77)
          }
        })(x79)(t78)
      })(x80),
    )
  })
  let t70 = @simp.rewrite_rule(@list.singleton(thm_store.get("INJN")))
  let t67 = @term_syntax.parse_term("(n1 : Num)")
  let t72 = @tactics.pop_assum(fn(x71 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x69 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(
        (fn(x68 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x65 : @kernel.Thm) -> @equal.Conv {
            fn(x66 : @kernel.Term) -> @kernel.Thm raise {
              @equal.ap_thm(x65, x66)
            }
          })(x68)(t67)
        })(x69),
      )
    })(t70(x71))
  })
  let t61 = @simp.asm_rewrite_tac(List([]))
  let t83 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @tactics.eq_tac,
            ),
            @tactics.disch_tac,
          ),
          t61,
        ),
        t72,
      ),
      t81,
    ),
    t82,
  )
  thm_store.set(
    "INJN_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ n1 : Num, ∀ n2 : Num, ((INJN : (Num, Num, A) -> Bool)(n1) == (INJN : (Num, Num, A) -> Bool)(n2)) == (n1 == n2)",
      ),
      t83,
    ),
  )
}

///|
/// INJA
fn step_11() -> Unit raise {
  thm_store.set(
    "INJA",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(INJA : (A, Num, A) -> Bool)((a : A)) == ((n : Num) => (b : A) => b == a)",
      ),
    ),
  )
}

///|
/// INJA_INJ
fn step_12() -> Unit raise {
  let t95 = @simp.rewrite_tac(List([]))
  let t96 = @tactics.then_tac(
    @tactics.disch_then(th => @tactics.subst1_tac(th)),
    t95,
  )
  let t91 = @simp.rewrite_tac(List([]))
  let t88 = @term_syntax.parse_term("(a1 : A)")
  let t97 = List([
    @tactics.then_tac(
      @tactics.disch_then(fn(x90 : @kernel.Thm) -> @tactics.Tactic raise {
        @tactics.mp_tac(((x89 : @kernel.Thm) => @bool.spec(t88, x89))(x90))
      }),
      t91,
    ),
    t96,
  ])
  let t84 = @simp.rewrite_tac(
    List([thm_store.get("INJA"), @class.thm("FUN_EQ_THM")]),
  )
  let t98 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t84),
      @tactics.eq_tac,
    ),
    t97,
  )
  thm_store.set(
    "INJA_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ a1 : A, ∀ a2 : A, (INJA(a1) == INJA(a2)) == (a1 == a2)",
      ),
      t98,
    ),
  )
}

///|
/// INJF
fn step_13() -> Unit raise {
  thm_store.set(
    "INJF",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(INJF : ((Num, Num, A) -> Bool, Num, A) -> Bool)((f : (Num, Num, A) -> Bool)) == ((n : Num) => f(NUMFST(n), NUMSND(n)))",
      ),
    ),
  )
}

///|
/// INJF_INJ
fn step_14() -> Unit raise {
  let t124 = @simp.rewrite_tac(@list.singleton(thm_store.get("NUMPAIR_DEST")))
  let t120 = @term_syntax.parse_term("NUMPAIR((n : Num), (m : Num))")
  let t115 = @term_syntax.parse_term("(a : A)")
  let t123 = @tactics.disch_then(fn(
    x122 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(x117 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(
        (fn(x116 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x113 : @kernel.Thm) -> @equal.Conv {
            fn(x114 : @kernel.Term) -> @kernel.Thm raise {
              @equal.ap_thm(x113, x114)
            }
          })(x116)(t115)
        })(x117),
      )
    })(
      (fn(x121 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x118 : @kernel.Thm) -> @equal.Conv {
          fn(x119 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x118, x119)
          }
        })(x121)(t120)
      })(x122),
    )
  })
  let t107 = @simp.rewrite_rule(@list.singleton(thm_store.get("INJF")))
  let t109 = @tactics.pop_assum(fn(
    x108 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(t107(x108))
  })
  let t101 = @term_syntax.parse_term("(a : A)")
  let t102 = @term_syntax.parse_term("(m : Num)")
  let t103 = @tactics.map_every(
    @tactics.x_gen_tac,
    List([@term_syntax.parse_term("(n : Num)"), t102, t101]),
  )
  let t100 = @simp.rewrite_tac(@list.singleton(@class.thm("FUN_EQ_THM")))
  let t99 = @simp.asm_rewrite_tac(List([]))
  let t125 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.gen_tac),
                  @tactics.eq_tac,
                ),
                @tactics.disch_tac,
              ),
              t99,
            ),
            t100,
          ),
          t103,
        ),
        t109,
      ),
      t123,
    ),
    t124,
  )
  thm_store.set(
    "INJF_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ f1 : (Num, Num, A) -> Bool, ∀ f2 : (Num, Num, A) -> Bool, (INJF(f1) == INJF(f2)) == (f1 == f2)",
      ),
      t125,
    ),
  )
}

///|
/// INJP
fn step_15() -> Unit raise {
  thm_store.set(
    "INJP",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(INJP : ((Num, A) -> Bool, (Num, A) -> Bool, Num, A) -> Bool)((f1 : (Num, A) -> Bool), (f2 : (Num, A) -> Bool)) == ((n : Num) => (a : A) => if NUMLEFT(n) { f1(NUMRIGHT(n), a) } else { f2(NUMRIGHT(n), a) })",
      ),
    ),
  )
}

///|
/// INJP_INJ
fn step_16() -> Unit raise {
  let t152 = @simp.asm_simp_tac(
    List([thm_store.get("NUMSUM_DEST"), @class.thm("ETA_AX")]),
  )
  let t151 = @tactics.disch_then(fn(th : @kernel.Thm) -> @tactics.Tactic raise {
    let t150 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("false"), th))
    @tactics.then_tac(
      @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("true"), th)),
      t150,
    )
  })
  let t144 = @term_syntax.parse_term("NUMSUM((b : Bool), (n : Num))")
  let t139 = @term_syntax.parse_term("(b : Bool)")
  let t147 = @tactics.disch_then(fn(
    x146 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(x141 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x140 : @kernel.Thm) => @bool.gen(t139, x140))(x141))
    })(
      (fn(x145 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x142 : @kernel.Thm) -> @equal.Conv {
          fn(x143 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x142, x143)
          }
        })(x145)(t144)
      })(x146),
    )
  })
  let t133 = @simp.rewrite_rule(@list.singleton(thm_store.get("INJP")))
  let t135 = @tactics.pop_assum(fn(
    x134 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(t133(x134))
  })
  let t129 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t128 = @simp.rewrite_tac(@list.singleton(@theorems.thm("AND_FORALL_THM")))
  let t127 = @simp.once_rewrite_tac(@list.singleton(@class.thm("FUN_EQ_THM")))
  let t126 = @simp.asm_rewrite_tac(List([]))
  let t153 = @tactics.then_tac(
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
                      @tactics.eq_tac,
                    ),
                    @tactics.disch_tac,
                  ),
                  t126,
                ),
                t127,
              ),
              t128,
            ),
            t129,
          ),
          t135,
        ),
        t147,
      ),
      t151,
    ),
    t152,
  )
  thm_store.set(
    "INJP_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ f1 : (Num, A) -> Bool, ∀ f1' : (Num, A) -> Bool, ∀ f2 : (Num, A) -> Bool, ∀ f2' : (Num, A) -> Bool, (INJP(f1, f2) == INJP(f1', f2')) == (f1 == f1' && f2 == f2')",
      ),
      t153,
    ),
  )
}

///|
/// ZCONSTR
fn step_17() -> Unit raise {
  thm_store.set(
    "ZCONSTR",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(ZCONSTR : (Num, A, (Num, Num, A) -> Bool, Num, A) -> Bool)((c : Num), (i : A), (r : (Num, Num, A) -> Bool)) == INJP(INJN(SUC(c)), INJP(INJA(i), INJF(r)))",
      ),
    ),
  )
}

///|
/// ZBOT
fn step_18() -> Unit raise {
  thm_store.set(
    "ZBOT",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(ZBOT : (Num, A) -> Bool) == INJP(INJN(0), select((z : (Num, A) -> Bool) => true))",
      ),
    ),
  )
}

///|
/// ZCONSTR_ZBOT
fn step_19() -> Unit raise {
  let t154 = @simp.rewrite_tac(
    List([
      thm_store.get("ZCONSTR"),
      thm_store.get("ZBOT"),
      thm_store.get("INJP_INJ"),
      thm_store.get("INJN_INJ"),
      @nums.thm("NOT_SUC"),
    ]),
  )
  thm_store.set(
    "ZCONSTR_ZBOT",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ c : Num, ∀ i : A, ∀ r : (Num, Num, A) -> Bool, !(ZCONSTR(c, i, r) == ZBOT)",
      ),
      t154,
    ),
  )
}

///|
/// ZRECSPACE_RULES, ZRECSPACE_INDUCT, ZRECSPACE_CASES
fn step_20() -> Unit raise {
  let (zrecspace_rules, zrecspace_induct, zrecspace_cases) = @ind_defs.new_inductive_definition(
    @term_syntax.parse_term(
      "(ZRECSPACE : ((Num, A) -> Bool) -> Bool)(ZBOT) && (∀ c : Num, ∀ i : A, ∀ r : (Num, Num, A) -> Bool, (∀ n : Num, ZRECSPACE(r(n))) → ZRECSPACE(ZCONSTR(c, i, r)))",
    ),
  )
  thm_store.set("ZRECSPACE_RULES", zrecspace_rules)
  thm_store.set("ZRECSPACE_INDUCT", zrecspace_induct)
  thm_store.set("ZRECSPACE_CASES", zrecspace_cases)
}

///|
/// recspace_tydef
fn step_21() -> Unit raise {
  recspace_tydef_c.set(
    @kernel.new_basic_type_definition(
      "recspace",
      "_mk_rec",
      "_dest_rec",
      @bool.conjunct1(thm_store.get("ZRECSPACE_RULES")),
    ),
  )
}

///|
let recspace_tydef_c : @lib.Cell[(@kernel.Thm, @kernel.Thm)] = @lib.Cell::new(
  "recspace_tydef",
)

///|
/// `recspace_tydef`
fn recspace_tydef() -> (@kernel.Thm, @kernel.Thm) {
  recspace_tydef_c.get()
}

///|
/// BOTTOM
fn step_22() -> Unit raise {
  thm_store.set(
    "BOTTOM",
    @pair.new_definition(
      @term_syntax.parse_term("(BOTTOM : Recspace[A]) == _mk_rec(ZBOT)"),
    ),
  )
}

///|
/// CONSTR
fn step_23() -> Unit raise {
  thm_store.set(
    "CONSTR",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(CONSTR : (Num, A, (Num) -> Recspace[A]) -> Recspace[A])((c : Num), (i : A), (r : (Num) -> Recspace[A])) == _mk_rec(ZCONSTR(c, i, (n : Num) => _dest_rec(r(n))))",
      ),
    ),
  )
}

///|
/// MK_REC_INJ
fn step_24() -> Unit raise {
  let t159 = @simp.asm_rewrite_tac(List([]))
  let t158 = @tactics.disch_then(fn(th : @kernel.Thm) -> @tactics.Tactic raise {
    @simp.once_rewrite_tac(@list.singleton(@equal.gsym(th)))
  })
  let t155 = @simp.rewrite_tac(@list.singleton(recspace_tydef().1))
  let t160 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.disch_tac,
        ),
        t155,
      ),
      t158,
    ),
    t159,
  )
  thm_store.set(
    "MK_REC_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ x : (Num, A) -> Bool, ∀ y : (Num, A) -> Bool, _mk_rec(x) == _mk_rec(y) → ZRECSPACE(x) && ZRECSPACE(y) → x == y",
      ),
      t160,
    ),
  )
}

///|
/// DEST_REC_INJ
fn step_25() -> Unit raise {
  let t169 = @simp.rewrite_tac(@list.singleton(recspace_tydef().0))
  let t165 = @term_syntax.parse_term(
    "(_mk_rec : ((Num, A) -> Bool) -> Recspace[A])",
  )
  let t168 = @tactics.pop_assum(fn(
    x167 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x166 : @kernel.Thm) => @equal.ap_term(t165, x166))(x167))
  })
  let t161 = @simp.asm_rewrite_tac(List([]))
  let t170 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.eq_tac,
          ),
          @tactics.disch_tac,
        ),
        t161,
      ),
      t168,
    ),
    t169,
  )
  thm_store.set(
    "DEST_REC_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ x : Recspace[A], ∀ y : Recspace[A], (_dest_rec(x) == _dest_rec(y)) == (x == y)",
      ),
      t170,
    ),
  )
}

///|
/// CONSTR_BOT
fn step_26() -> Unit raise {
  let t180 = @simp.rewrite_tac(List([recspace_tydef().0, recspace_tydef().1]))
  let t179 = @tactics.match_mp_tac(
    @bool.conjunct2(thm_store.get("ZRECSPACE_RULES")),
  )
  let t178 = @simp.rewrite_tac(
    List([thm_store.get("ZCONSTR_ZBOT"), thm_store.get("ZRECSPACE_RULES")]),
  )
  let t175 = @drule.match_mp(thm_store.get("MK_REC_INJ"))
  let t177 = @tactics.disch_then(fn(
    x176 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(t175(x176))
  })
  let t171 = @simp.rewrite_tac(
    List([thm_store.get("CONSTR"), thm_store.get("BOTTOM")]),
  )
  let t181 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t171),
          t177,
        ),
        t178,
      ),
      t179,
    ),
    t180,
  )
  thm_store.set(
    "CONSTR_BOT",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ c : Num, ∀ i : A, ∀ r : (Num) -> Recspace[A], !(CONSTR(c, i, r) == BOTTOM)",
      ),
      t181,
    ),
  )
}

///|
/// CONSTR_INJ
fn step_27() -> Unit raise {
  let t212 = @simp.rewrite_tac(
    List([@nums.thm("SUC_INJ"), thm_store.get("DEST_REC_INJ")]),
  )
  let t211 = @simp.once_rewrite_tac(@list.singleton(@class.thm("FUN_EQ_THM")))
  let t210 = @simp.rewrite_tac(
    List([
      thm_store.get("INJP_INJ"),
      thm_store.get("INJN_INJ"),
      thm_store.get("INJF_INJ"),
      thm_store.get("INJA_INJ"),
    ]),
  )
  let t209 = @simp.rewrite_tac(@list.singleton(thm_store.get("ZCONSTR")))
  let t213 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@simp.asm_rewrite_tac(List([])), t209),
          t210,
        ),
        t211,
      ),
      @tactics.beta_tac,
    ),
    t212,
  )
  let t208 = @simp.rewrite_tac(List([recspace_tydef().0, recspace_tydef().1]))
  let t214 = List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.conj_tac,
        @tactics.match_mp_tac(@bool.conjunct2(thm_store.get("ZRECSPACE_RULES"))),
      ),
      t208,
    ),
    t213,
  ])
  let t192 = @drule.match_mp(thm_store.get("MK_REC_INJ"))
  let t194 = @tactics.disch_then(fn(
    x193 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(t192(x193))
  })
  let t186 = @simp.rewrite_rule(@list.singleton(thm_store.get("CONSTR")))
  let t188 = @tactics.pop_assum(fn(
    x187 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(t186(x187))
  })
  let t182 = @simp.asm_rewrite_tac(List([]))
  let t215 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              @tactics.disch_tac,
            ),
            t182,
          ),
          t188,
        ),
        t194,
      ),
      fn(x207 : @tactics.Goal) -> @tactics.Goalstate raise {
        (fn(x206 : @tactics.Goal) -> @tactics.Tactic raise {
          @tactics.subgoal_then(@lib.funpow(2, @equal.lhand, x206.1), th => {
            @tactics.assume_tac(th)
          })
        })(x207)(x207)
      },
    ),
    t214,
  )
  thm_store.set(
    "CONSTR_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ c1 : Num, ∀ i1 : A, ∀ r1 : (Num) -> Recspace[A], ∀ c2 : Num, ∀ i2 : A, ∀ r2 : (Num) -> Recspace[A], (CONSTR(c1, i1, r1) == CONSTR(c2, i2, r2)) == (c1 == c2 && i1 == i2 && r1 == r2)",
      ),
      t215,
    ),
  )
}

///|
/// CONSTR_IND
fn step_28() -> Unit raise {
  let t252 = @simp.rewrite_tac(List([recspace_tydef().0, recspace_tydef().1]))
  let t251 = @tactics.disch_then(@tactics.match_mp_tac)
  let t250 = @simp.rewrite_tac(
    @list.singleton(
      @itab.itaut(
        @term_syntax.parse_term("((a : Bool) → a && (b : Bool)) == (a → b)"),
      ),
    ),
  )
  let t249 = @simp.rewrite_tac(@list.singleton(recspace_tydef().0))
  let t245 = @term_syntax.parse_term("_dest_rec((x : Recspace[A]))")
  let t248 = @tactics.disch_then(fn(
    x247 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x246 : @kernel.Thm) => @bool.spec(t245, x246))(x247))
  })
  let t253 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@simp.asm_rewrite_tac(List([])), t248),
          t249,
        ),
        t250,
      ),
      t251,
    ),
    t252,
  )
  let t239 = @simp.asm_simp_tac(@list.singleton(@class.thm("ETA_AX")))
  let t238 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(@list.singleton(recspace_tydef().1)),
  )
  let t237 = @simp.rewrite_tac(@list.singleton(thm_store.get("CONSTR")))
  let t240 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.first_assum(@tactics.ante_res_then(th => @tactics.mp_tac(th))),
        t237,
      ),
      t238,
    ),
    t239,
  )
  let t233 = @simp.asm_rewrite_tac(List([]))
  let t241 = List([
    @tactics.then_tac(
      @tactics.match_mp_tac(@bool.conjunct2(thm_store.get("ZRECSPACE_RULES"))),
      t233,
    ),
    t240,
  ])
  let t232 = @tactics.repeat_tac(@tactics.strip_tac)
  let t231 = @simp.rewrite_tac(@list.singleton(@theorems.thm("FORALL_AND_THM")))
  let t254 = List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t231),
        t232,
      ),
      t241,
    ),
    t253,
  ])
  let t217 = @simp.asm_rewrite_tac(
    List([
      thm_store.get("ZRECSPACE_RULES"),
      @equal.gsym(thm_store.get("BOTTOM")),
    ]),
  )
  let t216 = @tactics.mp_tac(
    @bool.spec(
      @term_syntax.parse_term(
        "(z : (Num, A) -> Bool) => ZRECSPACE(z) && (P : (Recspace[A]) -> Bool)(_mk_rec(z))",
      ),
      thm_store.get("ZRECSPACE_INDUCT"),
    ),
  )
  let t255 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t216),
          @tactics.beta_tac,
        ),
        t217,
      ),
      fn(x230 : @tactics.Goal) -> @tactics.Goalstate raise {
        (fn(x229 : @tactics.Goal) -> @tactics.Tactic raise {
          @tactics.subgoal_then(@lib.funpow(2, @equal.lhand, x229.1), th => {
            @tactics.assume_tac(th)
          })
        })(x230)(x230)
      },
    ),
    t254,
  )
  thm_store.set(
    "CONSTR_IND",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ P : (Recspace[A]) -> Bool, P(BOTTOM) && (∀ c : Num, ∀ i : A, ∀ r : (Num) -> Recspace[A], (∀ n : Num, P(r(n))) → P(CONSTR(c, i, r))) → (∀ x : Recspace[A], P(x))",
      ),
      t255,
    ),
  )
}

///|
/// CONSTR_REC
fn step_29() -> Unit raise {
  let t349 = @simp.rewrite_tac(@list.singleton(@theorems.thm("BETA_THM")))
  let t348 = @tactics.first_assum(fn(
    th_1 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @simp.gen_rewrite_tac(
      fn(x347 : @equal.Conv) -> @equal.Conv { x347 },
      @list.singleton(@equal.gsym(th_1)),
    )
  })
  let t344 = @tactics.first_assum(@tactics.match_mp_tac)
  let t343 = @tactics.repeat_tac(@tactics.gen_tac)
  let t342 = @simp.asm_rewrite_tac(List([]))
  let t341 = @tactics.exists_tac(
    @term_syntax.parse_term("(fn_ : (Recspace[A]) -> B)"),
  )
  let t340 = @tactics.disch_then(
    @tactics.x_choose_then(
      @term_syntax.parse_term("(fn_ : (Recspace[A]) -> B)"),
    )(fn(x339 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.assume_tac(@equal.gsym(x339))
    }),
  )
  let t350 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @simp.rewrite_tac(
                    @list.singleton(@class.thm("UNIQUE_SKOLEM_ALT")),
                  ),
                  t340,
                ),
                t341,
              ),
              t342,
            ),
            t343,
          ),
          t344,
        ),
        @tactics.gen_tac,
      ),
      t348,
    ),
    t349,
  )
  let t331 = @simp.asm_rewrite_tac(List([]))
  let t330 = @tactics.exists_tac(@term_syntax.parse_term("(w : Num)"))
  let t329 = @tactics.first_assum(@tactics.match_mp_tac)
  let t328 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Num)"))
  let t327 = @simp.once_rewrite_tac(@list.singleton(@class.thm("FUN_EQ_THM")))
  let t326 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t325 = @simp.asm_rewrite_tac(List([]))
  let t324 = @tactics.repeat_tac(@tactics.strip_tac)
  let t323 = @simp.rewrite_tac(
    List([@theorems.thm("UNWIND_THM1"), @theorems.thm("RIGHT_EXISTS_AND_THM")]),
  )
  let t332 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @simp.rewrite_tac(
                      List([
                        thm_store.get("CONSTR_BOT"),
                        thm_store.get("CONSTR_INJ"),
                        @equal.gsym(@theorems.thm("CONJ_ASSOC")),
                      ]),
                    ),
                    t323,
                  ),
                  t324,
                ),
                t325,
              ),
              t326,
            ),
            t327,
          ),
          t328,
        ),
        t329,
      ),
      t330,
    ),
    t331,
  )
  let t322 = @simp.asm_rewrite_tac(List([]))
  let t321 = @tactics.exists_tac(@term_syntax.parse_term("(y : (Num) -> B)"))
  let t320 = @simp.rewrite_tac(
    List([@theorems.thm("UNWIND_THM1"), @theorems.thm("RIGHT_EXISTS_AND_THM")]),
  )
  let t319 = @simp.rewrite_tac(
    List([
      thm_store.get("CONSTR_BOT"),
      thm_store.get("CONSTR_INJ"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  let t333 = List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.exists_tac(
              @term_syntax.parse_term(
                "(Fn : (Num, A, (Num) -> Recspace[A], (Num) -> B) -> B)((c : Num), (i : A), (r : (Num) -> Recspace[A]), (y : (Num) -> B))",
              ),
            ),
            t319,
          ),
          t320,
        ),
        t321,
      ),
      t322,
    ),
    t332,
  ])
  let t318 = @tactics.first_assum(fn(
    th : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.changed_tac(
      @simp.once_rewrite_tac(@list.singleton(@equal.gsym(th))),
    )
  })
  let t315 = @simp.rewrite_tac(
    @list.singleton(@theorems.thm("EXISTS_UNIQUE_THM")),
  )
  let t314 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(y : (Num) -> B)"))(th => {
      @tactics.assume_tac(th)
    }),
  )
  let t308 = @simp.rewrite_rule(@list.singleton(@class.thm("SKOLEM_THM")))
  let t310 = @tactics.disch_then(fn(
    x309 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.mp_tac(t308(x309))
  })
  let t304 = @tactics.disch_then(
    @tactics.conjuncts_then2(th => @tactics.mp_tac(th), th => {
      @tactics.assume_tac(th)
    }),
  )
  let t296 = @simp.rewrite_rule(
    List([@theorems.thm("EXISTS_UNIQUE_THM"), @theorems.thm("FORALL_AND_THM")]),
  )
  let t334 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.disch_then(fn(
                  x297 : @kernel.Thm,
                ) -> @tactics.Tactic raise {
                  @tactics.mp_tac(t296(x297))
                }),
                t304,
              ),
              t310,
            ),
            t314,
          ),
          t315,
        ),
        t318,
      ),
      @tactics.conj_tac,
    ),
    t333,
  )
  let t292 = @simp.rewrite_tac(
    List([
      @equal.gsym(thm_store.get("CONSTR_BOT")),
      @theorems.thm("EXISTS_UNIQUE_REFL"),
    ]),
  )
  let t335 = List([
    @tactics.then_tac(
      @tactics.first_assum(fn(t : @kernel.Thm) -> @tactics.Tactic raise {
        @simp.gen_rewrite_tac(
          @equal.binder_conv,
          @list.singleton(@equal.gsym(t)),
        )
      }),
      t292,
    ),
    t334,
  ])
  let t286 = @tactics.repeat_tac(@tactics.gen_tac)
  let t285 = @tactics.disch_then(@tactics.match_mp_tac)
  let t280 = @drule.part_match(@kernel.rand, thm_store.get("CONSTR_IND"))
  let t351 = List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            fn(x284 : @tactics.Goal) -> @tactics.Goalstate raise {
              (fn(x283 : @tactics.Goal) -> @tactics.Tactic raise {
                (fn(x281 : @kernel.Term) -> @tactics.Tactic raise {
                  @tactics.mp_tac(t280(x281))
                })(x283.1)
              })(x284)(x284)
            },
            t285,
          ),
          @tactics.conj_tac,
        ),
        t286,
      ),
      t335,
    ),
    t350,
  ])
  let t276 = @tactics.subgoal_then(
    @term_syntax.parse_term(
      "∀ x : Recspace[A], existsunique((y : B) => (Z : (Recspace[A], B) -> Bool)(x, y))",
    ),
    th => @tactics.mp_tac(th),
  )
  let t272 = @tactics.disch_then(
    @tactics.conjuncts_then2(th => @tactics.assume_tac(th), fn(
      x271 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      @tactics.assume_tac(@equal.gsym(x271))
    }),
  )
  let t264 = @tactics.disch_then(
    @tactics.choose_then(
      @tactics.conjuncts_then2(@tactics.strip_assume_tac, th => {
        @tactics.mp_tac(th)
      }),
    ),
  )
  let t259 = @term_syntax.parse_term(
    "(Z : (Recspace[A], B) -> Bool)(BOTTOM, (b : B)) && (∀ c : Num, ∀ i : A, ∀ r : (Num) -> Recspace[A], ∀ y : (Num) -> B, (∀ n : Num, Z(r(n), y(n))) → Z(CONSTR(c, i, r), (Fn : (Num, A, (Num) -> Recspace[A], (Num) -> B) -> B)(c, i, r, y)))",
  )
  let t260 = @tactics.mp_tac(@ind_defs.prove_inductive_relations_exist(t259))
  let t352 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t260),
          t264,
        ),
        t272,
      ),
      t276,
    ),
    t351,
  )
  thm_store.set(
    "CONSTR_REC",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ Fn : (Num, A, (Num) -> Recspace[A], (Num) -> B) -> B, ∃ f : (Recspace[A]) -> B, ∀ c : Num, ∀ i : A, ∀ r : (Num) -> Recspace[A], f(CONSTR(c, i, r)) == Fn(c, i, r, (n : Num) => f(r(n)))",
      ),
      t352,
    ),
  )
}

///|
/// FCONS
fn step_30() -> Unit raise {
  let t353 = @term_syntax.parse_term(
    "(∀ a : A, ∀ f : (Num) -> A, (FCONS : (A, (Num) -> A, Num) -> A)(a, f, 0) == a) && (∀ a : A, ∀ f : (Num) -> A, ∀ n : Num, FCONS(a, f, SUC(n)) == f(n))",
  )
  thm_store.set(
    "FCONS",
    @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t353),
  )
}

///|
/// FCONS_UNDO
fn step_31() -> Unit raise {
  let t354 = @simp.rewrite_tac(
    List([thm_store.get("FCONS"), @trivia.thm("o_THM")]),
  )
  let t355 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.singleton(@class.thm("FUN_EQ_THM"))),
      ),
      @nums.induct_tac,
    ),
    t354,
  )
  thm_store.set(
    "FCONS_UNDO",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (Num) -> A, f == FCONS(f(0), o(f, SUC))"),
      t355,
    ),
  )
}

///|
/// FNIL
fn step_32() -> Unit raise {
  thm_store.set(
    "FNIL",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(FNIL : (Num) -> A)((n : Num)) == select((x : A) => true)",
      ),
    ),
  )
}

///|
/// define_type_raw
fn step_33() -> Unit raise {
  let zero = @term_syntax.parse_term("0")
  let suc = @term_syntax.parse_term("SUC")
  let sucivate : (Int64) -> @kernel.Term raise = fn(
    n : Int64,
  ) -> @kernel.Term raise {
    @lib.funpow(
      @lib.int64_to_int(n),
      (x358 : @kernel.Term) => {
        @lib.curry(
          fn(x357 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            @kernel.mk_comb(x357.0, x357.1)
          },
          suc,
          x358,
        )
      },
      zero,
    )
  }
  let scrub_equation : (@kernel.Term) -> ((
    (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
  ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise) raise = fn(
    eq : @kernel.Term,
  ) -> ((@kernel.Thm, List[(@kernel.Term, @kernel.Term)])) -> (
    @kernel.Thm,
    List[(@kernel.Term, @kernel.Term)],
  ) raise {
    fn(
      x360 : (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
    ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise {
      let (th, insts) = x360
      let eq_p = @lib.itlist(
        @basics.subst,
        insts.map(fn(
          t : (@kernel.Term, @kernel.Term),
        ) -> List[(@kernel.Term, @kernel.Term)] {
          @list.singleton(t)
        }),
        eq,
      )
      let (l, r) = @kernel.dest_eq(eq_p)
      let t362 = @kernel.refl(r)
      (
        @bool.mp(
          @kernel.inst_rule(@list.singleton((r, l)), @bool.disch(eq_p, th)),
          t362,
        ),
        insts.prepend((r, l)),
      )
    }
  }
  let t_tm = @term_syntax.parse_term("true")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let beps_tm = @term_syntax.parse_term("select((x : Bool) => true)")
  let justify_inductive_type_model : (
    List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
  ) -> (List[@kernel.Thm], @kernel.Thm, @kernel.Thm) raise = fn(
    def : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
  ) -> (List[@kernel.Thm], @kernel.Thm, @kernel.Thm) raise {
    let (newtys, rights) = def.unzip()
    let tyargls = @lib.itlist(
      fn(
        x371 : List[(String, List[@kernel.HolType])],
        x372 : List[List[@kernel.HolType]],
      ) -> List[List[@kernel.HolType]] raise {
        (fn(
          x367 : List[List[@kernel.HolType]],
        ) -> (List[List[@kernel.HolType]]) -> List[List[@kernel.HolType]] raise {
          fn(
            x368 : List[List[@kernel.HolType]],
          ) -> List[List[@kernel.HolType]] {
            x367.concat(x368)
          }
        })(
          ((x370 : List[(String, List[@kernel.HolType])]) => {
            x370.map(fn(
              x369 : (String, List[@kernel.HolType]),
            ) -> List[@kernel.HolType] {
              x369.1
            })
          })(x371),
        )(x372)
      },
      rights,
      List([]),
    )
    let alltys = @lib.itlist(
      fn(
        x378 : List[@kernel.HolType],
        x379 : List[@kernel.HolType],
      ) -> List[@kernel.HolType] raise {
        (fn(
          x373 : List[@kernel.HolType],
        ) -> (List[@kernel.HolType]) -> List[@kernel.HolType] raise {
          fn(x374 : List[@kernel.HolType]) -> List[@kernel.HolType] raise {
            munion_l(x373, x374)
          }
        })(
          (fn(x377 : List[@kernel.HolType]) -> List[@kernel.HolType] raise {
            (fn(
              x375 : List[@kernel.HolType],
            ) -> (List[@kernel.HolType]) -> List[@kernel.HolType] raise {
              fn(x376 : List[@kernel.HolType]) -> List[@kernel.HolType] {
                @lib.subtract(x375, x376)
              }
            })(x377)(newtys)
          })(x378),
        )(x379)
      },
      tyargls,
      List([]),
    )
    let epstms = alltys.map(fn(ty : @kernel.HolType) -> @kernel.Term raise {
      @class.mk_select((@kernel.mk_var("v", ty), t_tm))
    })
    let pty = @lib.end_itlist(
      fn(
        ty1 : @kernel.HolType,
        ty2 : @kernel.HolType,
      ) -> @kernel.HolType raise {
        @kernel.mk_type("prod", List([ty1, ty2]))
      },
      alltys,
    ) catch {
      Failure(_) => @kernel.bool_ty
      e => raise e
    }
    let recty = @kernel.mk_type("recspace", @list.singleton(pty))
    let constr_1 = @kernel.mk_const(
      "CONSTR",
      @list.singleton((pty, @kernel.aty)),
    )
    let fcons_1 = @kernel.mk_const(
      "FCONS",
      @list.singleton((recty, @kernel.aty)),
    )
    let bot = @kernel.mk_const("BOTTOM", @list.singleton((pty, @kernel.aty)))
    let bottail = @kernel.mk_abs(n_tm, bot)
    let mk_constructor : (Int64) -> (((String, List[@kernel.HolType])) -> @kernel.Term raise) raise = fn(
      n_1 : Int64,
    ) -> ((String, List[@kernel.HolType])) -> @kernel.Term raise {
      fn(x384 : (String, List[@kernel.HolType])) -> @kernel.Term raise {
        let (cname, cargs) = x384
        let ttys = cargs.map(fn(ty_1 : @kernel.HolType) -> @kernel.HolType {
          if newtys.contains(ty_1) {
            recty
          } else {
            ty_1
          }
        })
        let args = @basics.make_args("a", List([]), ttys)
        let (rargs, iargs) = @lib.partition(
          fn(t_1 : @kernel.Term) -> Bool { @kernel.type_of(t_1) == recty },
          args,
        )
        fn mk_injector(
          epstms_1 : List[@kernel.Term],
          alltys_1 : List[@kernel.HolType],
          iargs_1 : List[@kernel.Term],
        ) -> List[@kernel.Term] raise {
          if alltys_1.is_empty() {
            List([])
          } else {
            let ty_2 = @lib.hd(alltys_1)
            try {
              let (a, iargs_p) = @lib.remove(
                fn(t_2 : @kernel.Term) -> Bool { @kernel.type_of(t_2) == ty_2 },
                iargs_1,
              )
              let t391 = @lib.tl(alltys_1)
              mk_injector(@lib.tl(epstms_1), t391, iargs_p).prepend(a)
            } catch {
              Failure(_) => {
                let t392 = @lib.tl(alltys_1)
                let t393 = mk_injector(@lib.tl(epstms_1), t392, iargs_1)
                t393.prepend(@lib.hd(epstms_1))
              }
              e => raise e
            }
          }
        }
        let iarg = @lib.end_itlist(
          (x394 : @kernel.Term, x395 : @kernel.Term) => {
            @lib.curry(@pair.mk_pair, x394, x395)
          },
          mk_injector(epstms, alltys, iargs),
        ) catch {
          Failure(_) => beps_tm
          e => raise e
        }
        let rarg = @lib.itlist(
          (x396 : @kernel.Term, x397 : @kernel.Term) => {
            @basics.mk_binop(fcons_1, x396, x397)
          },
          rargs,
          bottail,
        )
        let conty = @lib.itlist(
          @basics.mk_fun_ty,
          args.map(fn(x398 : @kernel.Term) -> @kernel.HolType {
            @kernel.type_of(x398)
          }),
          recty,
        )
        let condef = @basics.list_mk_comb(
          constr_1,
          List([sucivate(n_1), iarg, rarg]),
        )
        let t399 = @basics.list_mk_abs(args, condef)
        @basics.mk_eq(@kernel.mk_var(cname, conty), t399)
      }
    }
    fn mk_constructors(
      n_2 : Int64,
      rights_1 : List[(String, List[@kernel.HolType])],
    ) -> List[@kernel.Term] raise {
      if rights_1.is_empty() {
        List([])
      } else {
        let t403 = @lib.tl(rights_1)
        let t404 = mk_constructors(n_2 + 1L, t403)
        let t402 = @lib.hd(rights_1)
        t404.prepend(mk_constructor(n_2)(t402))
      }
    }
    let condefs = mk_constructors(
      0L,
      @lib.itlist((a : List[_], b) => a.concat(b), rights, List([])),
    )
    let conths = condefs.map(@kernel.assume_rule)
    let predty = @basics.mk_fun_ty(recty, @kernel.bool_ty)
    let edefs = @lib.itlist(
      fn(
        x410 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
        acc : List[(@kernel.HolType, (String, List[@kernel.HolType]))],
      ) -> List[(@kernel.HolType, (String, List[@kernel.HolType]))] {
        let (x, l_1) = x410
        l_1
        .map(fn(
          t_3 : (String, List[@kernel.HolType]),
        ) -> (@kernel.HolType, (String, List[@kernel.HolType])) {
          (x, t_3)
        })
        .concat(acc)
      },
      def,
      List([]),
    )
    let idefs = @lib.map2(
      fn(
        x413 : (@kernel.HolType, (String, List[@kernel.HolType])),
        def_1 : @kernel.Term,
      ) -> ((@kernel.HolType, List[@kernel.HolType]), @kernel.Term) {
        let (r_1, (_, atys)) = x413
        ((r_1, atys), def_1)
      },
      edefs,
      condefs,
    )
    let mk_rule : (((@kernel.HolType, List[@kernel.HolType]), @kernel.Term)) -> @kernel.Term raise = fn(
      x415 : ((@kernel.HolType, List[@kernel.HolType]), @kernel.Term),
    ) -> @kernel.Term raise {
      let ((r_2, a_1), condef_1) = x415
      let (left, right) = @kernel.dest_eq(condef_1)
      let (args_1, _) = @basics.strip_abs(right)
      let lapp = @basics.list_mk_comb(left, args_1)
      let conds = @lib.itlist2(
        fn(
          arg : @kernel.Term,
          argty : @kernel.HolType,
          sofar : List[@kernel.Term],
        ) -> List[@kernel.Term] raise {
          if newtys.contains(argty) {
            sofar.prepend(
              @kernel.mk_comb(
                @kernel.mk_var(@kernel.dest_vartype(argty), predty),
                arg,
              ),
            )
          } else {
            sofar
          }
        },
        args_1,
        a_1,
        List([]),
      )
      let conc = @kernel.mk_comb(
        @kernel.mk_var(@kernel.dest_vartype(r_2), predty),
        lapp,
      )
      let rule = if conds.is_empty() {
        conc
      } else {
        @bool.mk_imp(@bool.list_mk_conj(conds), conc)
      }
      @bool.list_mk_forall(args_1, rule)
    }
    let rules = @bool.list_mk_conj(idefs.map(mk_rule))
    let th0 = @ind_defs.derive_nonschematic_inductive_relations(rules)
    let th1 = @ind_defs.prove_monotonicity_hyps(th0)
    let (th2a, th2bc) = @bool.conj_pair(th1)
    let th2b = @bool.conjunct1(th2bc)
    (conths, th2a, th2b)
  }
  let prove_model_inhabitation : (@kernel.Thm) -> List[@kernel.Thm] raise = fn(
    rth : @kernel.Thm,
  ) -> List[@kernel.Thm] raise {
    let srules = @bool.conjuncts_rule(rth).map(@bool.spec_all)
    let (imps, bases) = @lib.partition(
      fn(x422 : @kernel.Thm) -> Bool { @basics.is_imp(@kernel.concl(x422)) },
      srules,
    )
    let t426 = imps.map(fn(x425 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.rand(@kernel.concl(x425))
    })
    let concs = bases
      .map(fn(x423 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x423) })
      .concat(t426)
    let preds = @lib.setify(
      concs.map((x427 : @kernel.Term) => @lib.repeat(@kernel.rator, x427)),
    )
    fn exhaust_inhabitations(
      ths : List[@kernel.Thm],
      sofar_1 : List[@kernel.Thm],
    ) -> List[@kernel.Thm] raise {
      let dunnit = @lib.setify(
        sofar_1.map(fn(x434 : @kernel.Thm) -> @kernel.Term {
          (fn(x432 : @kernel.Term) -> @kernel.Term {
            @basics.strip_comb(x432).0
          })(@kernel.concl(x434))
        }),
      )
      let useful = @lib.filter(
        fn(th_1 : @kernel.Thm) -> Bool raise {
          !dunnit.contains(
            @basics.strip_comb(@kernel.rand(@kernel.concl(th_1))).0,
          )
        },
        ths,
      )
      if useful.is_empty() {
        sofar_1
      } else {
        let follow_horn : (@kernel.Thm) -> @kernel.Thm raise = fn(
          thm : @kernel.Thm,
        ) -> @kernel.Thm raise {
          let preds_1 = @basics.conjuncts(@equal.lhand(@kernel.concl(thm))).map(fn(
              x439 : @kernel.Term,
            ) -> @kernel.Term {
              @basics.strip_comb(x439).0
            },
          )
          let asms = preds_1.map(fn(p : @kernel.Term) -> @kernel.Thm raise {
            @lib.find(
              fn(th_2 : @kernel.Thm) -> Bool {
                @basics.strip_comb(@kernel.concl(th_2)).0 == p
              },
              sofar_1,
            )
          })
          let t442 = @lib.end_itlist(@bool.conj, asms)
          @drule.match_mp(thm)(t442)
        }
        let newth = @lib.tryfind(follow_horn, useful)
        exhaust_inhabitations(ths, sofar_1.prepend(newth))
      }
    }
    let ithms = exhaust_inhabitations(imps, bases)
    let exths = preds.map(fn(p_1 : @kernel.Term) -> @kernel.Thm raise {
      @lib.find(
        fn(th_3 : @kernel.Thm) -> Bool {
          @basics.strip_comb(@kernel.concl(th_3)).0 == p_1
        },
        ithms,
      )
    })
    exths
  }
  let define_inductive_type : (List[@kernel.Thm]) -> ((@kernel.Thm) -> (
    @kernel.Thm,
    @kernel.Thm,
  ) raise) raise = fn(
    cdefs : List[@kernel.Thm],
  ) -> (@kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
    fn(exth : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
      let extm = @kernel.concl(exth)
      let epred = @basics.strip_comb(extm).0
      let ename = @kernel.dest_var(epred).0
      let th1_1 = @kernel.assume_rule(
        @lib.find(
          fn(eq_1 : @kernel.Term) -> Bool raise { @equal.lhand(eq_1) == epred },
          @kernel.hyp(exth),
        ),
      )
      let t448 = @kernel.rand(@kernel.concl(th1_1))
      let th2 = @kernel.trans(th1_1, @equal.subs_conv(cdefs)(t448))
      let th3 = @kernel.eq_mp(@equal.ap_thm(th2, @kernel.rand(extm)), exth)
      let (th4, _) = @lib.itlist(
        fn(
          x449 : @kernel.Term,
          x450 : (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
        ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise {
          scrub_equation(x449)(x450)
        },
        @kernel.hyp(th3),
        (th3, List([])),
      )
      let mkname = "_mk_" + ename
      let destname = "_dest_" + ename
      let (bij1, bij2) = @kernel.new_basic_type_definition(
        ename, mkname, destname, th4,
      )
      let bij2a = @equal.ap_thm(
        th2,
        @kernel.rand(@kernel.rand(@kernel.concl(bij2))),
      )
      let bij2b = @kernel.trans(bij2a, bij2)
      (bij1, bij2b)
    }
  }
  let define_inductive_type_constructor : (List[@kernel.Thm]) -> ((
    List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise = fn(
    defs : List[@kernel.Thm],
  ) -> (List[(@kernel.Term, (@kernel.Term, @kernel.Term))]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(
      consindex : List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
    ) -> (@kernel.Thm) -> @kernel.Thm raise {
      fn(th_4 : @kernel.Thm) -> @kernel.Thm raise {
        let (_, bod_1) = @basics.strip_forall(@kernel.concl(th_4))
        let (asms_1, conc_1) = if @basics.is_imp(bod_1) {
          let t455 = @kernel.rand(bod_1)
          (@basics.conjuncts(@equal.lhand(bod_1)), t455)
        } else {
          (List([]), bod_1)
        }
        let asmlist = asms_1.map(@kernel.dest_comb)
        let (cpred, cterm) = @kernel.dest_comb(conc_1)
        let (oldcon, oldargs) = @basics.strip_comb(cterm)
        let modify_arg : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = fn(
          v : @kernel.Term,
        ) -> (@kernel.Term, @kernel.Term) raise {
          try {
            let dest = @lib.assoc(@lib.rev_assoc(v, asmlist), consindex).1
            let ty_p = @lib.hd(@kernel.dest_type(@kernel.type_of(dest)).1)
            let v_p = @kernel.mk_var(@kernel.dest_var(v).0, ty_p)
            (@kernel.mk_comb(dest, v_p), v_p)
          } catch {
            Failure(_) => (v, v)
            e => raise e
          }
        }
        let (newrights, newargs) = oldargs.map(modify_arg).unzip()
        let retmk = @lib.assoc(cpred, consindex).0
        let defbod = @kernel.mk_comb(
          retmk,
          @basics.list_mk_comb(oldcon, newrights),
        )
        let defrt = @basics.list_mk_abs(newargs, defbod)
        let expth = @lib.find(
          fn(th_5 : @kernel.Thm) -> Bool raise {
            @equal.lhand(@kernel.concl(th_5)) == oldcon
          },
          defs,
        )
        let rexpth = @equal.subs_conv(@list.singleton(expth))(defrt)
        let t458 = @kernel.type_of(defrt)
        let deflf = @kernel.mk_var(@kernel.dest_var(oldcon).0, t458)
        let defth = @pair.new_definition(
          @basics.mk_eq(deflf, @kernel.rand(@kernel.concl(rexpth))),
        )
        @kernel.trans(defth, @equal.sym(rexpth))
      }
    }
  }
  let instantiate_induction_theorem : (
    List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
    consindex_1 : List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> (@kernel.Thm) -> @kernel.Thm raise {
    fn(ith : @kernel.Thm) -> @kernel.Thm raise {
      let (avs_1, bod_2) = @basics.strip_forall(@kernel.concl(ith))
      let corlist = @basics.conjuncts(@kernel.rand(bod_2)).map(fn(
        x467 : @kernel.Term,
      ) -> (@kernel.Term, @kernel.Term) raise {
        (fn(x466 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
          (fn(x465 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
            (fn(
              x463 : (@kernel.Term, @kernel.Term),
            ) -> (@kernel.Term, @kernel.Term) raise {
              let t464 = ((x462 : @kernel.Term) => {
                @lib.repeat(@kernel.rator, x462)
              })(x463.1)
              (
                ((x461 : @kernel.Term) => @lib.repeat(@kernel.rator, x461))(
                  x463.0,
                ),
                t464,
              )
            })(@basics.dest_imp(x465))
          })(@basics.body(x466))
        })(@kernel.rand(x467))
      })
      let consindex_p = avs_1.map(fn(
        v_1 : @kernel.Term,
      ) -> (@kernel.Term, (@kernel.Term, @kernel.Term)) raise {
        let w = @lib.rev_assoc(v_1, corlist)
        (w, @lib.assoc(w, consindex_1))
      })
      let recty_1 = (fn(
        x477 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
      ) -> @kernel.HolType raise {
        (fn(x475 : (@kernel.Term, @kernel.Term)) -> @kernel.HolType raise {
          (fn(x473 : @kernel.Term) -> @kernel.HolType raise {
            (fn(x471 : @kernel.HolType) -> @kernel.HolType raise {
              (fn(
                x470 : (String, List[@kernel.HolType]),
              ) -> @kernel.HolType raise {
                @lib.hd(x470.1)
              })(@kernel.dest_type(x471))
            })(@kernel.type_of(x473))
          })(x475.0)
        })(x477.1)
      })(@lib.hd(consindex_1))
      let newtys_1 = consindex_p.map(fn(
        x486 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
      ) -> @kernel.HolType raise {
        (fn(x484 : (@kernel.Term, @kernel.Term)) -> @kernel.HolType raise {
          (fn(x482 : @kernel.Term) -> @kernel.HolType raise {
            (fn(x480 : @kernel.HolType) -> @kernel.HolType raise {
              (fn(
                x479 : (String, List[@kernel.HolType]),
              ) -> @kernel.HolType raise {
                @lib.hd(x479.1)
              })(@kernel.dest_type(x480))
            })(@kernel.type_of(x482))
          })(x484.1)
        })(x486.1)
      })
      let ptypes = newtys_1.map(fn(
        x489 : @kernel.HolType,
      ) -> @kernel.HolType raise {
        (fn(
          x487 : @kernel.HolType,
        ) -> (@kernel.HolType) -> @kernel.HolType raise {
          fn(x488 : @kernel.HolType) -> @kernel.HolType raise {
            @basics.mk_fun_ty(x487, x488)
          }
        })(x489)(@kernel.bool_ty)
      })
      let preds_2 = @basics.make_args("P", List([]), ptypes)
      let args_2 = @basics.make_args(
        "x",
        List([]),
        preds_2.map(fn(_ : @kernel.Term) -> @kernel.HolType { recty_1 }),
      )
      let lambs = @lib.map2(
        fn(
          x491 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
          x492 : (@kernel.Term, @kernel.Term),
        ) -> @kernel.Term raise {
          let (r_3, (m, _)) = x491
          let (p_2, a_2) = x492
          let t493 = @kernel.mk_comb(p_2, @kernel.mk_comb(m, a_2))
          @kernel.mk_abs(a_2, @bool.mk_conj(@kernel.mk_comb(r_3, a_2), t493))
        },
        consindex_p,
        @lib.zip(preds_2, args_2),
      )
      @bool.specl(lambs, ith)
    }
  }
  let create_recursive_functions : (List[(@kernel.Thm, @kernel.Thm)]) -> ((
    List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> ((List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise = fn(
    tybijpairs_3 : List[(@kernel.Thm, @kernel.Thm)],
  ) -> (List[(@kernel.Term, (@kernel.Term, @kernel.Term))]) -> ((
    List[@kernel.Thm],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    fn(
      consindex_4 : List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
    ) -> (List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      fn(conthms_2 : List[@kernel.Thm]) -> (@kernel.Thm) -> @kernel.Thm raise {
        fn(rth_2 : @kernel.Thm) -> @kernel.Thm raise {
          let domtys = consindex_4.map(fn(
            x585 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
          ) -> @kernel.HolType raise {
            (fn(x583 : (@kernel.Term, @kernel.Term)) -> @kernel.HolType raise {
              (fn(x581 : @kernel.Term) -> @kernel.HolType raise {
                (fn(x579 : @kernel.HolType) -> @kernel.HolType raise {
                  (fn(
                    x578 : (String, List[@kernel.HolType]),
                  ) -> @kernel.HolType raise {
                    @lib.hd(x578.1)
                  })(@kernel.dest_type(x579))
                })(@kernel.type_of(x581))
              })(x583.1)
            })(x585.1)
          })
          let recty_2 = (fn(
            x594 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
          ) -> @kernel.HolType raise {
            (fn(x592 : (@kernel.Term, @kernel.Term)) -> @kernel.HolType raise {
              (fn(x590 : @kernel.Term) -> @kernel.HolType raise {
                (fn(x588 : @kernel.HolType) -> @kernel.HolType raise {
                  (fn(
                    x587 : (String, List[@kernel.HolType]),
                  ) -> @kernel.HolType raise {
                    @lib.hd(x587.1)
                  })(@kernel.dest_type(x588))
                })(@kernel.type_of(x590))
              })(x592.0)
            })(x594.1)
          })(@lib.hd(consindex_4))
          let ranty = @kernel.mk_vartype("Z")
          let fn_ = @kernel.mk_var("fn_", @basics.mk_fun_ty(recty_2, ranty))
          // one type: make_args makes the name itself, the variable fn_;
          // more: fn0, fn1, ...
          let fns = @basics.make_args(
            if domtys.length() == 1 {
              "fn_"
            } else {
              "fn"
            },
            List([]),
            domtys.map(fn(x597 : @kernel.HolType) -> @kernel.HolType raise {
              (fn(
                x595 : @kernel.HolType,
              ) -> (@kernel.HolType) -> @kernel.HolType raise {
                fn(x596 : @kernel.HolType) -> @kernel.HolType raise {
                  @basics.mk_fun_ty(x595, x596)
                }
              })(x597)(ranty)
            }),
          )
          let args_3 = @basics.make_args("a", List([]), domtys)
          let rights_2 = @lib.map2(
            fn(
              x598 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
              a_3 : @kernel.Term,
            ) -> @kernel.Term raise {
              let (_, (_, d_1)) = x598
              @kernel.mk_abs(
                a_3,
                @kernel.mk_comb(fn_, @kernel.mk_comb(d_1, a_3)),
              )
            },
            consindex_4,
            args_3,
          )
          let eqs = @lib.map2(
            (x601 : @kernel.Term, x602 : @kernel.Term) => {
              @lib.curry(
                fn(x600 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                  @basics.mk_eq(x600.0, x600.1)
                },
                x601,
                x602,
              )
            },
            fns,
            rights_2,
          )
          let fdefs = eqs.map(@kernel.assume_rule)
          let fxths1 = conthms_2.map(fn(
            th1_5 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            @lib.tryfind(
              fn(th2_5 : @kernel.Thm) -> @kernel.Thm raise {
                @kernel.mk_comb_rule(th2_5, th1_5)
              },
              fdefs,
            )
          })
          let fxths2 = fxths1.map(fn(th_7 : @kernel.Thm) -> @kernel.Thm raise {
            @kernel.trans(
              th_7,
              @equal.beta_conv(@kernel.rand(@kernel.concl(th_7))),
            )
          })
          let mk_tybijcons : ((@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise = fn(
            x606 : (@kernel.Thm, @kernel.Thm),
          ) -> @kernel.Thm raise {
            let (th1_6, th2_6) = x606
            let t607 = @kernel.rand(@equal.lhand(@kernel.concl(th2_6)))
            let th3_5 = @kernel.inst_rule(
              @list.singleton(
                (@kernel.rand(@equal.lhand(@kernel.concl(th1_6))), t607),
              ),
              th2_6,
            )
            let th4_2 = @equal.ap_term(
              @kernel.rator(@equal.lhand(@kernel.rand(@kernel.concl(th2_6)))),
              th1_6,
            )
            @kernel.eq_mp(@equal.sym(th3_5), th4_2)
          }
          let sconv : @equal.Conv = @simp.gen_rewrite_conv(
            fn(x608 : @equal.Conv) -> @equal.Conv { x608 },
            tybijpairs_3.map(mk_tybijcons),
          )
          let erule : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
            fn(x609 : @equal.Conv) -> @equal.Conv { x609 },
            tybijpairs_3.map(fn(
              x610 : (@kernel.Thm, @kernel.Thm),
            ) -> @kernel.Thm {
              x610.1
            }),
          )
          let simplify_fxthm : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
            rthm_1 : @kernel.Thm,
          ) -> (@kernel.Thm) -> @kernel.Thm raise {
            fn(fxth : @kernel.Thm) -> @kernel.Thm raise {
              let pat = @lib.funpow(4, @kernel.rand, @kernel.concl(fxth))
              if @basics.is_imp(
                  @lib.repeat(
                    fn(x614 : @kernel.Term) -> @kernel.Term raise {
                      @basics.dest_forall(x614).1
                    },
                    @kernel.concl(rthm_1),
                  ),
                ) {
                let th1_7 = @drule.part_match(
                  fn(x615 : @kernel.Term) -> @kernel.Term raise {
                    @kernel.rand(@kernel.rand(x615))
                  },
                  rthm_1,
                )(pat)
                let tms1 = @basics.conjuncts(@equal.lhand(@kernel.concl(th1_7)))
                let ths2 = tms1.map(fn(
                  t_4 : @kernel.Term,
                ) -> @kernel.Thm raise {
                  @kernel.eq_mp(@equal.sym(sconv(t_4)), @bool.thm("TRUTH"))
                })
                erule(@bool.mp(th1_7, @lib.end_itlist(@bool.conj, ths2)))
              } else {
                erule(@drule.part_match(@kernel.rand, rthm_1)(pat))
              }
            }
          }
          let fxths3 = @lib.map2(
            fn(x617 : @kernel.Thm, x618 : @kernel.Thm) -> @kernel.Thm raise {
              simplify_fxthm(x617)(x618)
            },
            @bool.conjuncts_rule(rth_2),
            fxths2,
          )
          let fxths4 = @lib.map2(
            fn(th1_8 : @kernel.Thm, x621 : @kernel.Thm) -> @kernel.Thm raise {
              (fn(x624 : @kernel.Thm) -> @kernel.Thm raise {
                ((x622 : @kernel.Thm) => @kernel.trans(th1_8, x622))(
                  ((x623 : @kernel.Thm) => @equal.ap_term(fn_, x623))(x624),
                )
              })(x621)
            },
            fxths2,
            fxths3,
          )
          let cleanup_fxthm : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
            cth : @kernel.Thm,
          ) -> (@kernel.Thm) -> @kernel.Thm raise {
            fn(fxth_1 : @kernel.Thm) -> @kernel.Thm raise {
              let tms = @basics.strip_comb(
                  @kernel.rand(@kernel.rand(@kernel.concl(fxth_1))),
                ).1
              let t627 = @kernel.assume_rule(@lib.hd(@kernel.hyp(cth)))
              let kth = @ind_defs.right_betas(tms)(t627)
              @kernel.trans(fxth_1, @equal.ap_term(fn_, kth))
            }
          }
          let fxth5 = @lib.end_itlist(
            @bool.conj,
            @lib.map2(
              fn(x628 : @kernel.Thm, x629 : @kernel.Thm) -> @kernel.Thm raise {
                cleanup_fxthm(x628)(x629)
              },
              conthms_2,
              fxths4,
            ),
          )
          let t637 = @kernel.hyp(fxth5)
          let t634 = consindex_4.map(fn(
            x633 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
          ) -> @kernel.Term {
            x633.0
          })
          let pasms_1 = @lib.filter(
            fn(x636 : @kernel.Term) -> Bool raise {
              (fn(x635 : @kernel.Term) -> Bool raise {
                (fn(x631 : @kernel.Term) -> (List[@kernel.Term]) -> Bool raise {
                  fn(x632 : List[@kernel.Term]) -> Bool { x632.contains(x631) }
                })(x635)(t634)
              })(@equal.lhand(x636))
            },
            t637,
          )
          let fxth6 = @lib.itlist(@bool.disch, pasms_1, fxth5)
          let (fxth7, _) = @lib.itlist(
            fn(
              x638 : @kernel.Term,
              x639 : (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
            ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise {
              scrub_equation(x638)(x639)
            },
            @lib.itlist(
              fn(
                x644 : @kernel.Thm,
                x645 : List[@kernel.Term],
              ) -> List[@kernel.Term] raise {
                (fn(
                  x641 : List[@kernel.Term],
                ) -> (List[@kernel.Term]) -> List[@kernel.Term] raise {
                  fn(x642 : List[@kernel.Term]) -> List[@kernel.Term] {
                    @lib.union(x641, x642)
                  }
                })(@kernel.hyp(x644))(x645)
              },
              conthms_2,
              List([]),
            ),
            (fxth6, List([])),
          )
          let fxth8 = @bool.undisch_all(fxth7)
          @lib.itlist(
            fn(
              x646 : @kernel.Term,
              x647 : (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
            ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise {
              scrub_equation(x646)(x647)
            },
            @lib.subtract(@kernel.hyp(fxth8), eqs),
            (fxth8, List([])),
          ).0
        }
      }
    }
  }
  let s = @term_syntax.parse_term("(s : (Num) -> Z)")
  let zty = @term_syntax.parse_type("Z")
  let numty = @term_syntax.parse_type("Num")
  fn extract_arg(tup : @kernel.Term, v_3 : @kernel.Term) -> @kernel.Thm raise {
    if v_3 == tup {
      @kernel.refl(tup)
    } else {
      let (t1, t2) = @pair.dest_pair(tup)
      let pair_th = @bool.ispecl(
        List([t1, t2]),
        if @basics.free_in(v_3, t1) {
          @pair.thm("FST")
        } else {
          @pair.thm("SND")
        },
      )
      let tup_p = @kernel.rand(@kernel.concl(pair_th))
      if tup_p == v_3 {
        pair_th
      } else {
        let th_8 = extract_arg(@kernel.rand(@kernel.concl(pair_th)), v_3)
        @equal.subs(@list.singleton(@equal.sym(pair_th)), th_8)
      }
    }
  }
  let create_recursion_iso_constructor : (
    List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> ((@kernel.Thm) -> @kernel.Term raise) raise = fn(
    consindex_5 : List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> ((@kernel.Thm) -> @kernel.Term raise) raise {
    let recty_3 = @lib.hd(
      @kernel.dest_type(@kernel.type_of(@lib.hd(consindex_5).0)).1,
    )
    let domty = @lib.hd(@kernel.dest_type(recty_3).1)
    let i = @kernel.mk_var("i", domty)
    let r_4 = @kernel.mk_var("r", @basics.mk_fun_ty(numty, recty_3))
    let mks = consindex_5.map(fn(
      x655 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
    ) -> @kernel.Term {
      x655.1.0
    })
    let mkindex = mks.map(fn(
      t_5 : @kernel.Term,
    ) -> (@kernel.HolType, @kernel.Term) raise {
      (@lib.hd(@lib.tl(@kernel.dest_type(@kernel.type_of(t_5)).1)), t_5)
    })
    fn(cth_1 : @kernel.Thm) -> @kernel.Term raise {
      let artms = @basics.strip_comb(
          @kernel.rand(@kernel.rand(@kernel.concl(cth_1))),
        ).1
      let artys = @lib.mapfilter(
        fn(x659 : @kernel.Term) -> @kernel.HolType raise {
          @kernel.type_of(@kernel.rand(x659))
        },
        artms,
      )
      let (args_4, bod_3) = @basics.strip_abs(
        @kernel.rand(@lib.hd(@kernel.hyp(cth_1))),
      )
      let (ccitm, rtm) = @kernel.dest_comb(bod_3)
      let (_, itm) = @kernel.dest_comb(ccitm)
      let (rargs_1, iargs_2) = @lib.partition(
        fn(x662 : @kernel.Term) -> Bool raise {
          (fn(x660 : @kernel.Term) -> (@kernel.Term) -> Bool raise {
            fn(x661 : @kernel.Term) -> Bool { @basics.free_in(x660, x661) }
          })(x662)(rtm)
        },
        args_4,
      )
      let xths = iargs_2.map((x663 : @kernel.Term) => extract_arg(itm, x663))
      let cargs_p = xths.map(fn(x667 : @kernel.Thm) -> @kernel.Term raise {
        (fn(x665 : @kernel.Term) -> @kernel.Term raise {
          ((x664 : @kernel.Term) => {
            @basics.subst(@list.singleton((i, itm)), x664)
          })(@equal.lhand(x665))
        })(@kernel.concl(x667))
      })
      let indices = @lib.range(0L, Int32::to_int64(rargs_1.length()) - 1L).map(
        sucivate,
      )
      let rindexed = indices.map((x669 : @kernel.Term) => {
        @lib.curry(
          fn(x668 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            @kernel.mk_comb(x668.0, x668.1)
          },
          r_4,
          x669,
        )
      })
      let rargs_p = @lib.map2(
        fn(a_4 : @kernel.HolType, rx : @kernel.Term) -> @kernel.Term raise {
          @kernel.mk_comb(@lib.assoc(a_4, mkindex), rx)
        },
        artys,
        rindexed,
      )
      let sargs_p = indices.map((x673 : @kernel.Term) => {
        @lib.curry(
          fn(x672 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            @kernel.mk_comb(x672.0, x672.1)
          },
          s,
          x673,
        )
      })
      let allargs = cargs_p.concat(rargs_p.concat(sargs_p))
      let funty = @lib.itlist(
        fn(
          x677 : @kernel.Term,
          x678 : @kernel.HolType,
        ) -> @kernel.HolType raise {
          (fn(
            x674 : @kernel.HolType,
          ) -> (@kernel.HolType) -> @kernel.HolType raise {
            fn(x675 : @kernel.HolType) -> @kernel.HolType raise {
              @basics.mk_fun_ty(x674, x675)
            }
          })(@kernel.type_of(x677))(x678)
        },
        allargs,
        zty,
      )
      let funname = @kernel.dest_const(
          @lib.repeat(@kernel.rator, @equal.lhand(@kernel.concl(cth_1))),
        ).0 +
        "'"
      let funarg = @kernel.mk_var(funname, funty)
      @basics.list_mk_abs(
        List([i, r_4, s]),
        @basics.list_mk_comb(funarg, allargs),
      )
    }
  }
  let cconv : @equal.Conv = @lib.funpow(
    3,
    @equal.rator_conv,
    @equal.repeatc(
      @simp.gen_rewrite_conv(
        fn(x682 : @equal.Conv) -> @equal.Conv { x682 },
        @list.singleton(thm_store.get("FCONS")),
      ),
    ),
  )
  let derive_recursion_theorem : (List[(@kernel.Thm, @kernel.Thm)]) -> ((
    List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
  ) -> ((List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise = fn(
    tybijpairs_4 : List[(@kernel.Thm, @kernel.Thm)],
  ) -> (List[(@kernel.Term, (@kernel.Term, @kernel.Term))]) -> ((
    List[@kernel.Thm],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    fn(
      consindex_6 : List[(@kernel.Term, (@kernel.Term, @kernel.Term))],
    ) -> (List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      fn(conthms_3 : List[@kernel.Thm]) -> (@kernel.Thm) -> @kernel.Thm raise {
        fn(rath : @kernel.Thm) -> @kernel.Thm raise {
          let isocons = conthms_3.map(
            create_recursion_iso_constructor(consindex_6),
          )
          let ty_4 = @kernel.type_of(@lib.hd(isocons))
          let fcons_2 = @kernel.mk_const(
            "FCONS",
            @list.singleton((ty_4, @kernel.aty)),
          )
          let fnil_1 = @kernel.mk_const(
            "FNIL",
            @list.singleton((ty_4, @kernel.aty)),
          )
          let bigfun = @lib.itlist(
            (x687 : @kernel.Term, x688 : @kernel.Term) => {
              @basics.mk_binop(fcons_2, x687, x688)
            },
            isocons,
            fnil_1,
          )
          let eth = @bool.ispec(bigfun, thm_store.get("CONSTR_REC"))
          let fn__1 = @kernel.rator(
            @kernel.rand(@lib.hd(@basics.conjuncts(@kernel.concl(rath)))),
          )
          let (v_4, bod_4) = @kernel.dest_abs(@kernel.rand(@kernel.concl(eth)))
          let betm = @kernel.vsubst(@list.singleton((fn__1, v_4)), bod_4)
          let lconv : @equal.Conv = @simp.rewr_conv(@kernel.assume_rule(betm))
          let fnths = @kernel.hyp(rath).map(fn(
            t_6 : @kernel.Term,
          ) -> @kernel.Thm raise {
            let t690 = @kernel.assume_rule(t_6)
            @ind_defs.right_betas(
              @list.singleton(@basics.bndvar(@kernel.rand(t_6))),
            )(t690)
          })
          let t692 = tybijpairs_4
            .map(fn(x691 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm { x691.0 })
            .concat(
              List([
                @pair.thm("FST"),
                @pair.thm("SND"),
                thm_store.get("FCONS"),
                @theorems.thm("BETA_THM"),
              ]),
            )
          let simper : (@kernel.Thm) -> @kernel.Thm raise = @simp.pure_rewrite_rule(
            fnths.map(@equal.sym).concat(t692),
          )
          let hackdown_rath : (@kernel.Thm) -> @kernel.Thm raise = fn(
            th_9 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            let (ltm, rtm_1) = @kernel.dest_eq(@kernel.concl(th_9))
            let wargs = @basics.strip_comb(@kernel.rand(ltm)).1
            let th1_9 = @kernel.trans(th_9, lconv(rtm_1))
            let th2_7 = @kernel.trans(
              th1_9,
              cconv(@kernel.rand(@kernel.concl(th1_9))),
            )
            let t697 = @kernel.rand(@kernel.concl(th2_7))
            let th3_6 = @kernel.trans(
              th2_7,
              @lib.funpow(2, @equal.rator_conv, @equal.beta_conv)(t697),
            )
            let t698 = @kernel.rand(@kernel.concl(th3_6))
            let th4_3 = @kernel.trans(
              th3_6,
              @equal.rator_conv(@equal.beta_conv)(t698),
            )
            let th5_1 = @kernel.trans(
              th4_3,
              @equal.beta_conv(@kernel.rand(@kernel.concl(th4_3))),
            )
            @bool.genl(wargs, simper(th5_1))
          }
          let rthm_2 = @lib.end_itlist(
            @bool.conj,
            @bool.conjuncts_rule(rath).map(hackdown_rath),
          )
          let unseqs = @lib.filter(
            fn(x699 : @kernel.Term) -> Bool { @basics.is_eq(x699) },
            @kernel.hyp(rthm_2),
          )
          let tys = consindex_6.map(fn(
            x708 : (@kernel.Term, (@kernel.Term, @kernel.Term)),
          ) -> @kernel.HolType raise {
            (fn(x706 : (@kernel.Term, @kernel.Term)) -> @kernel.HolType raise {
              (fn(x704 : @kernel.Term) -> @kernel.HolType raise {
                (fn(x702 : @kernel.HolType) -> @kernel.HolType raise {
                  (fn(
                    x701 : (String, List[@kernel.HolType]),
                  ) -> @kernel.HolType raise {
                    @lib.hd(x701.1)
                  })(@kernel.dest_type(x702))
                })(@kernel.type_of(x704))
              })(x706.1)
            })(x708.1)
          })
          let seqs = tys.map(fn(ty_5 : @kernel.HolType) -> @kernel.Term raise {
            @lib.find(
              fn(t_7 : @kernel.Term) -> Bool raise {
                @lib.hd(@kernel.dest_type(@kernel.type_of(@equal.lhand(t_7))).1) ==
                ty_5
              },
              unseqs,
            )
          })
          let rethm = @lib.itlist(
            fn(x711 : @kernel.Term, x712 : @kernel.Thm) -> @kernel.Thm raise {
              @ind_defs.exists_equation(x711)(x712)
            },
            seqs,
            rthm_2,
          )
          let fethm = @bool.choose_rule(fn__1, eth, rethm)
          let pcons = @basics.conjuncts(@kernel.concl(rthm_2)).map(fn(
            x719 : @kernel.Term,
          ) -> @kernel.Term raise {
            (fn(x715 : @kernel.Term) -> @kernel.Term raise {
              ((x714 : @kernel.Term) => @lib.repeat(@kernel.rator, x714))(
                @kernel.rand(x715),
              )
            })(
              ((x718 : @kernel.Term) => {
                @lib.repeat(
                  fn(x717 : @kernel.Term) -> @kernel.Term raise {
                    @basics.dest_forall(x717).1
                  },
                  x718,
                )
              })(x719),
            )
          })
          @bool.genl(pcons, fethm)
        }
      }
    }
  }
  define_type_raw_v1_c.set(fn(
    def_2 : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
  ) -> (@kernel.Thm, @kernel.Thm) raise {
    let (defs_1, rth_3, ith_1) = justify_inductive_type_model(def_2)
    let neths = prove_model_inhabitation(rth_3)
    let tybijpairs_5 = neths.map(define_inductive_type(defs_1))
    let preds_4 = neths.map(fn(x723 : @kernel.Thm) -> @kernel.Term raise {
      ((x721 : @kernel.Term) => @lib.repeat(@kernel.rator, x721))(
        @kernel.concl(x723),
      )
    })
    let mkdests = tybijpairs_5.map(fn(
      x724 : (@kernel.Thm, @kernel.Thm),
    ) -> (@kernel.Term, @kernel.Term) raise {
      let (th_10, _) = x724
      let tm_2 = @equal.lhand(@kernel.concl(th_10))
      let t725 = @kernel.rator(@kernel.rand(tm_2))
      (@kernel.rator(tm_2), t725)
    })
    let consindex_7 = @lib.zip(preds_4, mkdests)
    let t726 = @bool.conjuncts_rule(rth_3)
    let condefs_1 = t726.map(
      define_inductive_type_constructor(defs_1)(consindex_7),
    )
    let conthms_4 = condefs_1.map(fn(th_11 : @kernel.Thm) -> @kernel.Thm raise {
      let args_5 = @basics.strip_abs(@kernel.rand(@kernel.concl(th_11))).0
      @ind_defs.right_betas(args_5)(th_11)
    })
    let iith_1 = instantiate_induction_theorem(consindex_7)(ith_1)
    let fth = ((x544, x545, x546, x547, x548) => {
      derive_induction_theorem_l(scrub_equation, x544, x545, x546, x547, x548)
    })(consindex_7, tybijpairs_5, conthms_4, iith_1, rth_3)
    let rath_1 = create_recursive_functions(tybijpairs_5)(consindex_7)(
      conthms_4,
    )(rth_3)
    let kth_1 = derive_recursion_theorem(tybijpairs_5)(consindex_7)(conthms_4)(
      rath_1,
    )
    (fth, kth_1)
  })
}

///|
let define_type_raw_v1_c : @lib.Cell[
  (List[(@kernel.HolType, List[(String, List[@kernel.HolType])])]) -> (
    @kernel.Thm,
    @kernel.Thm,
  ) raise,
] = @lib.Cell::new("define_type_raw")

///|
/// `define_type_raw`
fn define_type_raw_v1(
  x : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
) -> (@kernel.Thm, @kernel.Thm) raise {
  define_type_raw_v1_c.get()(x)
}

///|
fn[TA : Compare] munion_l(s1 : List[TA], s2 : List[TA]) -> List[TA] raise {
  if s1.is_empty() {
    s2
  } else {
    let h1 = @lib.hd(s1)
    let s1_p = @lib.tl(s1)
    try {
      let (_, s2_p) = @lib.remove(fn(h2 : TA) -> Bool { h2 == h1 }, s2)
      munion_l(s1_p, s2_p).prepend(h1)
    } catch {
      Failure(_) => munion_l(s1_p, s2).prepend(h1)
      e => raise e
    }
  }
}

///|
fn[TB] pullback_induction_clause_l(
  tybijpairs : List[(TB, @kernel.Thm)],
  conthms : List[@kernel.Thm],
) -> ((@kernel.Thm) -> @equal.Conv raise) raise {
  let prerule : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
    (x500 : @equal.Conv) => @lib.funpow(3, @equal.rand_conv, x500),
    conthms.map(@equal.sym),
  )
  let t503 = @simp.gen_rewrite_rule(
    fn(x501 : @equal.Conv) -> @equal.Conv { x501 },
    tybijpairs.map(fn(x502 : (TB, @kernel.Thm)) -> @kernel.Thm { x502.1 }),
  )
  let iprule : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x504 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    @equal.sym(t503(x504))
  }
  fn(rthm : @kernel.Thm) -> @equal.Conv {
    fn(tm : @kernel.Term) -> @kernel.Thm raise {
      let (avs_2, bimp) = @basics.strip_forall(tm)
      if @basics.is_imp(bimp) {
        let (ant, con) = @basics.dest_imp(bimp)
        let ths_1 = @bool.conjuncts_rule(@kernel.assume_rule(ant)).map((
          x507 : @kernel.Thm,
        ) => @equal.conv_rule(@equal.beta_conv, x507))
        let (tths, pths) = ths_1.map(@bool.conj_pair).unzip()
        let t508 = @lib.end_itlist(@bool.conj, tths)
        let tth = @drule.match_mp(@bool.spec_all(rthm))(t508)
        let mths = tths.prepend(tth).map(iprule)
        let conth1 = @equal.beta_conv(con)
        let contm1 = @kernel.rand(@kernel.concl(conth1))
        let t509 = @kernel.rand(contm1)
        let t510 = @equal.subs_conv(@lib.tl(mths))(t509)
        let conth2 = @kernel.trans(
          conth1,
          @equal.ap_term(@kernel.rator(contm1), t510),
        )
        let conth3 = prerule(conth2)
        let lctms = pths.map(fn(x511 : @kernel.Thm) -> @kernel.Term {
          @kernel.concl(x511)
        })
        let t512 = @kernel.rand(@kernel.rand(@kernel.concl(conth3)))
        let asmin = @bool.mk_imp(@bool.list_mk_conj(lctms), t512)
        let argsin = @basics.conjuncts(@equal.lhand(asmin)).map(@kernel.rand)
        let argsgen = argsin.map(fn(tm_1 : @kernel.Term) -> @kernel.Term raise {
          let t514 = @kernel.type_of(tm_1)
          @kernel.mk_var(@kernel.dest_var(@kernel.rand(tm_1)).0, t514)
        })
        let asmgen = @basics.subst(@lib.zip(argsgen, argsin), asmin)
        let asmquant = @bool.list_mk_forall(
          @basics.strip_comb(@kernel.rand(@kernel.rand(asmgen))).1,
          asmgen,
        )
        let t515 = @bool.spec_all(@kernel.assume_rule(asmquant))
        let th1_2 = @kernel.inst_rule(@lib.zip(argsin, argsgen), t515)
        let th2_1 = @bool.mp(th1_2, @lib.end_itlist(@bool.conj, pths))
        let t516 = @bool.conj(tth, th2_1)
        let th3_1 = @kernel.eq_mp(@equal.sym(conth3), t516)
        @bool.disch(asmquant, @bool.genl(avs_2, @bool.disch(ant, th3_1)))
      } else {
        let con_1 = bimp
        let conth2_1 = @equal.beta_conv(con_1)
        let t518 = @equal.lhand(@kernel.rand(@kernel.concl(conth2_1)))
        let tth_1 = @drule.part_match(
          fn(x517 : @kernel.Term) -> @kernel.Term { x517 },
          rthm,
        )(t518)
        let conth3_1 = prerule(conth2_1)
        let asmgen_1 = @kernel.rand(@kernel.rand(@kernel.concl(conth3_1)))
        let asmquant_1 = @bool.list_mk_forall(
          @basics.strip_comb(@kernel.rand(asmgen_1)).1,
          asmgen_1,
        )
        let th2_2 = @bool.spec_all(@kernel.assume_rule(asmquant_1))
        let t519 = @bool.conj(tth_1, th2_2)
        let th3_2 = @kernel.eq_mp(@equal.sym(conth3_1), t519)
        @bool.disch(asmquant_1, @bool.genl(avs_2, th3_2))
      }
    }
  }
}

///|
fn[TC] finish_induction_conclusion_l(
  consindex_2 : List[(@kernel.Term, (TC, @kernel.Term))],
  tybijpairs_1 : List[(@kernel.Thm, @kernel.Thm)],
) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  let (tybij1, tybij2) = tybijpairs_1.unzip()
  let t537 = @simp.gen_rewrite_rule(@equal.land_conv, tybij2)
  let t538 = @simp.gen_rewrite_rule(
    fn(x533 : @equal.Conv) -> @equal.Conv {
      (fn(x529 : @equal.Conv) -> @equal.Conv {
        @equal.land_conv(@equal.land_conv(x529))
      })(@equal.rand_conv(x533))
    },
    tybij1,
  )
  let prerule_1 : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x539 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    t538(t537(x539))
  }
  let finrule : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
    @equal.rand_conv, tybij1,
  )
  fn(th_6 : @kernel.Thm) -> @kernel.Thm raise {
    let (_, bimp_1) = @basics.dest_forall(@kernel.concl(th_6))
    let pv = @equal.lhand(@basics.body(@kernel.rator(@kernel.rand(bimp_1))))
    let (p_3, v_2) = @kernel.dest_comb(pv)
    let (_, dest_1) = @lib.assoc(p_3, consindex_2)
    let ty_3 = @lib.hd(@kernel.dest_type(@kernel.type_of(dest_1)).1)
    let v_p_1 = @kernel.mk_var(@kernel.dest_var(v_2).0, ty_3)
    let dv = @kernel.mk_comb(dest_1, v_p_1)
    let th1_3 = prerule_1(@bool.spec(dv, th_6))
    let th2_3 = @bool.mp(
      th1_3,
      @kernel.refl(@kernel.rand(@equal.lhand(@kernel.concl(th1_3)))),
    )
    let th3_3 = @equal.conv_rule(@equal.beta_conv, th2_3)
    @bool.gen(v_p_1, finrule(@bool.conjunct2(th3_3)))
  }
}

///|
fn[TD] derive_induction_theorem_l(
  scrub_equation : (@kernel.Term) -> ((
    (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
  ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise) raise,
  consindex_3 : List[(@kernel.Term, (TD, @kernel.Term))],
  tybijpairs_2 : List[(@kernel.Thm, @kernel.Thm)],
  conthms_1 : List[@kernel.Thm],
  iith : @kernel.Thm,
  rth_1 : @kernel.Thm,
) -> @kernel.Thm raise {
  let t553 = @basics.conjuncts(@equal.lhand(@kernel.concl(iith)))
  let t554 = @bool.conjuncts_rule(rth_1)
  let t549 = pullback_induction_clause_l(tybijpairs_2, conthms_1)
  let bths = @lib.map2(
    fn(x550 : @kernel.Thm, x551 : @kernel.Term) -> @kernel.Thm raise {
      t549(x550)(x551)
    },
    t554,
    t553,
  )
  let asm_ = @bool.list_mk_conj(
    bths.map(fn(x556 : @kernel.Thm) -> @kernel.Term raise {
      @equal.lhand(@kernel.concl(x556))
    }),
  )
  let ths_2 = @lib.map2(
    @bool.mp,
    bths,
    @bool.conjuncts_rule(@kernel.assume_rule(asm_)),
  )
  let th1_4 = @bool.mp(iith, @lib.end_itlist(@bool.conj, ths_2))
  let t557 = @bool.conjuncts_rule(th1_4)
  let th2_4 = @lib.end_itlist(
    @bool.conj,
    t557.map(finish_induction_conclusion_l(consindex_3, tybijpairs_2)),
  )
  let th3_4 = @bool.disch(asm_, th2_4)
  let preds_3 = @basics.conjuncts(@kernel.rand(@kernel.concl(th3_4))).map(fn(
    x559 : @kernel.Term,
  ) -> @kernel.Term raise {
    (fn(x558 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rator(@basics.body(x558))
    })(@kernel.rand(x559))
  })
  let th4_1 = @bool.genl(preds_3, th3_4)
  let t566 = @kernel.hyp(th4_1)
  let t563 = consindex_3.map(fn(
    x562 : (@kernel.Term, (TD, @kernel.Term)),
  ) -> @kernel.Term {
    x562.0
  })
  let pasms = @lib.filter(
    fn(x565 : @kernel.Term) -> Bool raise {
      (fn(x564 : @kernel.Term) -> Bool raise {
        (fn(x560 : @kernel.Term) -> (List[@kernel.Term]) -> Bool raise {
          fn(x561 : List[@kernel.Term]) -> Bool { x561.contains(x560) }
        })(x564)(t563)
      })(@equal.lhand(x565))
    },
    t566,
  )
  let th5 = @lib.itlist(@bool.disch, pasms, th4_1)
  let (th6, _) = @lib.itlist(
    fn(
      x567 : @kernel.Term,
      x568 : (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
    ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise {
      scrub_equation(x567)(x568)
    },
    @kernel.hyp(th5),
    (th5, List([])),
  )
  let th7 = @bool.undisch_all(th6)
  @lib.itlist(
    fn(
      x570 : @kernel.Term,
      x571 : (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]),
    ) -> (@kernel.Thm, List[(@kernel.Term, @kernel.Term)]) raise {
      scrub_equation(x570)(x571)
    },
    @kernel.hyp(th7),
    (th7, List([])),
  ).0
}

///|
/// sum_INDUCT, sum_RECURSION
fn step_35() -> Unit raise {
  let (sum_induct, sum_recursion) = define_type_raw_v1(
    @term_syntax.parse_type_definition("enum Sum { INL(A); INR(B) }"),
  )
  thm_store.set("sum_INDUCT", sum_induct)
  thm_store.set("sum_RECURSION", sum_recursion)
}

///|
/// OUTL
fn step_36() -> Unit raise {
  let t736 = @term_syntax.parse_term(
    "(OUTL : (Sum[A, B]) -> A)(INL((x : A))) == x",
  )
  thm_store.set(
    "OUTL",
    @recursion.new_recursive_definition(thm_store.get("sum_RECURSION"))(t736),
  )
}

///|
/// OUTR
fn step_37() -> Unit raise {
  let t737 = @term_syntax.parse_term(
    "(OUTR : (Sum[A, B]) -> B)(INR((y : B))) == y",
  )
  thm_store.set(
    "OUTR",
    @recursion.new_recursive_definition(thm_store.get("sum_RECURSION"))(t737),
  )
}

///|
/// define_type_raw
fn step_38() -> Unit raise {
  let elim_outcombs : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
    @equal.top_depth_conv,
    List([thm_store.get("OUTL"), thm_store.get("OUTR")]),
  )
  fn mk_sum(tys : List[@kernel.HolType]) -> @kernel.HolType raise {
    let k = Int32::to_int64(tys.length())
    if k == 1L {
      @lib.hd(tys)
    } else {
      let (tys1, tys2) = @lib.chop_list(
        @lib.int64_to_int(@lib.div_int64(k, 2L)),
        tys,
      )
      let t742 = mk_sum(tys2)
      @kernel.mk_type("sum", List([mk_sum(tys1), t742]))
    }
  }
  fn mk_inls(ty : @kernel.HolType) -> List[@kernel.Term] raise {
    if @kernel.is_vartype(ty) {
      @list.singleton(@kernel.mk_var("x", ty))
    } else {
      match @kernel.dest_type(ty) {
        (_, More(ty1, tail=More(ty2, tail=Empty))) => {
          let inls1 = mk_inls(ty1)
          let inls2 = mk_inls(ty2)
          let inl = @kernel.mk_const(
            "INL",
            List([(ty1, @kernel.aty), (ty2, @basics.bty)]),
          )
          let inr = @kernel.mk_const(
            "INR",
            List([(ty1, @kernel.aty), (ty2, @basics.bty)]),
          )
          let t748 = inls2.map((x747 : @kernel.Term) => {
            @lib.curry(
              fn(x746 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                @kernel.mk_comb(x746.0, x746.1)
              },
              inr,
              x747,
            )
          })
          inls1
          .map((x745 : @kernel.Term) => {
            @lib.curry(
              fn(x744 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                @kernel.mk_comb(x744.0, x744.1)
              },
              inl,
              x745,
            )
          })
          .concat(t748)
        }
        _ => raise @lib.MatchFailure("tscript.ml:796")
      }
    }
  }
  let mk_inls_1 : (@kernel.HolType) -> List[@kernel.Term] raise = fn(
    ty_1 : @kernel.HolType,
  ) -> List[@kernel.Term] raise {
    let bods = mk_inls(ty_1)
    bods.map(fn(t : @kernel.Term) -> @kernel.Term raise {
      @kernel.mk_abs(
        @basics.find_term(
          fn(x751 : @kernel.Term) -> Bool { @kernel.is_var(x751) },
          t,
        ),
        t,
      )
    })
  }
  fn mk_inls_2(
    sof : @kernel.Term,
    ty_2 : @kernel.HolType,
  ) -> List[@kernel.Term] raise {
    if @kernel.is_vartype(ty_2) {
      @list.singleton(sof)
    } else {
      match @kernel.dest_type(ty_2) {
        (_, More(ty1_1, tail=More(ty2_1, tail=Empty))) => {
          let outl_1 = @kernel.mk_const(
            "OUTL",
            List([(ty1_1, @kernel.aty), (ty2_1, @basics.bty)]),
          )
          let outr_1 = @kernel.mk_const(
            "OUTR",
            List([(ty1_1, @kernel.aty), (ty2_1, @basics.bty)]),
          )
          let t754 = mk_inls_2(@kernel.mk_comb(outr_1, sof), ty2_1)
          mk_inls_2(@kernel.mk_comb(outl_1, sof), ty1_1).concat(t754)
        }
        _ => raise @lib.MatchFailure("tscript.ml:807")
      }
    }
  }
  let mk_outls : (@kernel.HolType) -> List[@kernel.Term] raise = fn(
    ty_3 : @kernel.HolType,
  ) -> List[@kernel.Term] raise {
    let x = @kernel.mk_var("x", ty_3)
    mk_inls_2(x, ty_3).map((x757 : @kernel.Term) => {
      @lib.curry(
        fn(x756 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
          @kernel.mk_abs(x756.0, x756.1)
        },
        x,
        x757,
      )
    })
  }
  let mk_newfun : (@kernel.Term) -> @equal.Conv raise = fn(
    fn_ : @kernel.Term,
  ) -> @equal.Conv {
    fn(outl_2 : @kernel.Term) -> @kernel.Thm raise {
      let (s, ty_4) = @kernel.dest_var(fn_)
      let dty = @lib.hd(@kernel.dest_type(ty_4).1)
      let x_1 = @kernel.mk_var("x", dty)
      let (y, bod) = @kernel.dest_abs(outl_2)
      let r = @kernel.mk_abs(
        x_1,
        @kernel.vsubst(@list.singleton((@kernel.mk_comb(fn_, x_1), y)), bod),
      )
      let l = @kernel.mk_var(s, @kernel.type_of(r))
      let th1 = @kernel.assume_rule(@basics.mk_eq(l, r))
      @ind_defs.right_betas(@list.singleton(x_1))(th1)
    }
  }
  let generalize_recursion_theorem : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let (_, ebod) = @basics.strip_forall(@kernel.concl(th))
    let (evs, bod_1) = @basics.strip_exists(ebod)
    let n = Int32::to_int64(evs.length())
    if n == 1L {
      th
    } else {
      let tys_1 = @lib.range(0L, n - 1L).map(fn(i : Int64) -> @kernel.HolType {
        @kernel.mk_vartype("Z" + Int64::to_string(i))
      })
      let sty = mk_sum(tys_1)
      let inls = mk_inls_1(sty)
      let outls = mk_outls(sty)
      let zty = @kernel.type_of(
        @kernel.rand(@basics.strip_forall(@lib.hd(@basics.conjuncts(bod_1))).1),
      )
      let ith = @kernel.inst_type(@list.singleton((sty, zty)), th)
      let (_, ebod_1) = @basics.strip_forall(@kernel.concl(ith))
      let (evs_1, bod_2) = @basics.strip_exists(ebod_1)
      let fns_p = @lib.map2(
        fn(x762 : @kernel.Term, x763 : @kernel.Term) -> @kernel.Thm raise {
          mk_newfun(x762)(x763)
        },
        evs_1,
        outls,
      )
      let fnalist = @lib.zip(
        evs_1,
        fns_p.map(fn(x767 : @kernel.Thm) -> @kernel.Term raise {
          (fn(x765 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rator(@equal.lhs(x765))
          })(@kernel.concl(x767))
        }),
      )
      let inlalist = @lib.zip(evs_1, inls)
      let outlalist = @lib.zip(evs_1, outls)
      let hack_clause : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = fn(
        tm : @kernel.Term,
      ) -> (@kernel.Term, @kernel.Term) raise {
        let (_, bod_3) = @basics.strip_forall(tm)
        let (l_1, r_1) = @kernel.dest_eq(bod_3)
        let (fn__1, args) = @basics.strip_comb(r_1)
        let pargs = args.map(fn(
          a : @kernel.Term,
        ) -> (@kernel.Term, @kernel.Term) raise {
          let g = @basics.genvar(@kernel.type_of(a))
          if @kernel.is_var(a) {
            (g, g)
          } else {
            let outl_3 = @lib.assoc(@kernel.rator(a), outlalist)
            (@kernel.mk_comb(outl_3, g), g)
          }
        })
        let (args_p, args_p_p) = pargs.unzip()
        let inl_1 = @lib.assoc(@kernel.rator(l_1), inlalist)
        let rty = @lib.hd(@kernel.dest_type(@kernel.type_of(inl_1)).1)
        let nty = @lib.itlist(
          fn(
            x773 : @kernel.Term,
            x774 : @kernel.HolType,
          ) -> @kernel.HolType raise {
            (fn(
              x770 : @kernel.HolType,
            ) -> (@kernel.HolType) -> @kernel.HolType raise {
              fn(x771 : @kernel.HolType) -> @kernel.HolType raise {
                @basics.mk_fun_ty(x770, x771)
              }
            })(@kernel.type_of(x773))(x774)
          },
          args_p,
          rty,
        )
        let fn_p = @kernel.mk_var(@kernel.dest_var(fn__1).0, nty)
        let r_p = @basics.list_mk_abs(
          args_p_p,
          @kernel.mk_comb(inl_1, @basics.list_mk_comb(fn_p, args_p)),
        )
        (r_p, fn__1)
      }
      let defs = @basics.conjuncts(bod_2).map(hack_clause)
      let jth = @equal.beta_rule(
        @bool.specl(
          defs.map(fn(x775 : (@kernel.Term, @kernel.Term)) -> @kernel.Term {
            x775.0
          }),
          ith,
        ),
      )
      let bth = @kernel.assume_rule(@basics.strip_exists(@kernel.concl(jth)).1)
      let finish_clause : (@kernel.Thm) -> @kernel.Thm raise = fn(
        th_1 : @kernel.Thm,
      ) -> @kernel.Thm raise {
        let (avs_3, bod_4) = @basics.strip_forall(@kernel.concl(th_1))
        let outl_4 = @lib.assoc(@kernel.rator(@equal.lhand(bod_4)), outlalist)
        @bool.genl(
          avs_3,
          @equal.beta_rule(@equal.ap_term(outl_4, @bool.specl(avs_3, th_1))),
        )
      }
      let cth = @lib.end_itlist(
        @bool.conj,
        @bool.conjuncts_rule(bth).map(finish_clause),
      )
      let dth = elim_outcombs(cth)
      let eth = @simp.gen_rewrite_rule(
        @equal.once_depth_conv,
        fns_p.map(@equal.sym),
      )(dth)
      let fth = @lib.itlist(
        @bool.simple_exists,
        fnalist.map(fn(x780 : (@kernel.Term, @kernel.Term)) -> @kernel.Term {
          x780.1
        }),
        eth,
      )
      let dtms = fns_p.map(fn(x782 : @kernel.Thm) -> @kernel.Term raise {
        @lib.hd(@kernel.hyp(x782))
      })
      let gth = @lib.itlist(
        fn(e : @kernel.Term, th_2 : @kernel.Thm) -> @kernel.Thm raise {
          let (l_2, r_2) = @kernel.dest_eq(e)
          let t785 = @kernel.refl(r_2)
          @bool.mp(
            @kernel.inst_rule(@list.singleton((r_2, l_2)), @bool.disch(e, th_2)),
            t785,
          )
        },
        dtms,
        fth,
      )
      let hth = @bool.prove_hyp(
        jth,
        @lib.itlist(@bool.simple_choose, evs_1, gth),
      )
      let xvs = @basics.conjuncts(@kernel.concl(eth)).map(fn(
        x793 : @kernel.Term,
      ) -> @kernel.Term raise {
        (fn(x791 : (List[@kernel.Term], @kernel.Term)) -> @kernel.Term raise {
          (fn(x789 : @kernel.Term) -> @kernel.Term raise {
            (fn(x788 : @kernel.Term) -> @kernel.Term {
              @basics.strip_comb(x788).0
            })(@kernel.rand(x789))
          })(x791.1)
        })(@basics.strip_forall(x793))
      })
      @bool.genl(xvs, hth)
    }
  }
  define_type_raw_v2_c.set(fn(
    def : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
  ) -> (@kernel.Thm, @kernel.Thm) raise {
    let (ith_1, rth) = define_type_raw_v1(def)
    (ith_1, generalize_recursion_theorem(rth))
  })
}

///|
let define_type_raw_v2_c : @lib.Cell[
  (List[(@kernel.HolType, List[(String, List[@kernel.HolType])])]) -> (
    @kernel.Thm,
    @kernel.Thm,
  ) raise,
] = @lib.Cell::new("define_type_raw")

///|
/// `define_type_raw`
fn define_type_raw_v2(
  x : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
) -> (@kernel.Thm, @kernel.Thm) raise {
  define_type_raw_v2_c.get()(x)
}

///|
/// option_INDUCT, option_RECURSION
fn step_39() -> Unit raise {
  let (option_induct, option_recursion) = define_type_raw_v2(
    @term_syntax.parse_type_definition("enum Option { NONE; SOME(A) }"),
  )
  thm_store.set("option_INDUCT", option_induct)
  thm_store.set("option_RECURSION", option_recursion)
}

///|
/// list_INDUCT, list_RECURSION
fn step_40() -> Unit raise {
  let (list_induct, list_recursion) = define_type_raw_v2(
    @term_syntax.parse_type_definition("enum List { NIL; CONS(A, List) }"),
  )
  thm_store.set("list_INDUCT", list_induct)
  thm_store.set("list_RECURSION", list_recursion)
}

///|
/// FORALL_OPTION_THM
fn step_41() -> Unit raise {
  let t796 = @simp.simp_tac(List([]))
  let t795 = @simp.rewrite_tac(@list.singleton(thm_store.get("option_INDUCT")))
  let t797 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
      t795,
    ),
    t796,
  )
  thm_store.set(
    "FORALL_OPTION_THM",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ P : (Option[A]) -> Bool, (∀ x : Option[A], P(x)) == (P(NONE) && (∀ a : A, P(SOME(a))))",
      ),
      t797,
    ),
  )
}

///|
/// EXISTS_OPTION_THM
fn step_42() -> Unit raise {
  let t799 = @meson.meson_tac(List([]))
  let t798 = @simp.rewrite_tac(
    @list.singleton(thm_store.get("FORALL_OPTION_THM")),
  )
  let t800 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(
          @list.singleton(
            @meson.meson(
              List([]),
              @term_syntax.parse_term(
                "(∃ x : _, (P : (_) -> Bool)(x)) == !(∀ x : _, !P(x))",
              ),
            ),
          ),
        ),
      ),
      t798,
    ),
    t799,
  )
  thm_store.set(
    "EXISTS_OPTION_THM",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ P : (Option[A]) -> Bool, (∃ x : Option[A], P(x)) == (P(NONE) || (∃ a : A, P(SOME(a))))",
      ),
      t800,
    ),
  )
}

///|
/// prove_constructors_injective
fn step_43() -> Unit raise {
  let depair : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
    @equal.top_sweep_conv,
    @list.singleton(@pair.thm("PAIR_EQ")),
  )
  let prove_distinctness : (@kernel.Thm) -> @equal.Conv raise = fn(
    ax : @kernel.Thm,
  ) -> @equal.Conv {
    fn(pat : @kernel.Term) -> @kernel.Thm raise {
      let (f, args) = @basics.strip_comb(pat)
      let rt = @lib.end_itlist(
        (x806 : @kernel.Term, x807 : @kernel.Term) => {
          @lib.curry(@pair.mk_pair, x806, x807)
        },
        args,
      )
      let t808 = @kernel.type_of(rt)
      let ty = @basics.mk_fun_ty(@kernel.type_of(pat), t808)
      let fn_ = @basics.genvar(ty)
      let dtm = @basics.mk_eq(@kernel.mk_comb(fn_, pat), rt)
      let t809 = @bool.list_mk_forall(args, dtm)
      let eth = @recursion.prove_recursive_functions_exist(ax)(t809)
      let args_p = @basics.variants(args, args)
      let atm = @basics.mk_eq(pat, @basics.list_mk_comb(f, args_p))
      let ath = @kernel.assume_rule(atm)
      let bth = @equal.ap_term(fn_, ath)
      let cth1 = @bool.specl(
        args,
        @kernel.assume_rule(@basics.dest_exists(@kernel.concl(eth)).1),
      )
      let cth2 = @kernel.inst_rule(@lib.zip(args_p, args), cth1)
      let pth = @kernel.trans(@kernel.trans(@equal.sym(cth1), bth), cth2)
      let qth = depair(pth)
      let qtm = @kernel.concl(qth)
      let t817 = @kernel.refl(f)
      let rth = @bool.conjuncts_rule(@kernel.assume_rule(qtm)).fold(init=t817, fn(
        x816 : @kernel.Thm,
        x815 : @kernel.Thm,
      ) -> @kernel.Thm raise {
        (fn(x813 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
          fn(x814 : @kernel.Thm) -> @kernel.Thm raise {
            ((x811 : @kernel.Thm, x812 : @kernel.Thm) => {
              @lib.curry(
                fn(x810 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
                  @kernel.mk_comb_rule(x810.0, x810.1)
                },
                x811,
                x812,
              )
            })(x813, x814)
          }
        })(x816)(x815)
      })
      let t818 = @bool.disch(qtm, rth)
      let tth = @bool.imp_antisym_rule(@bool.disch(atm, qth), t818)
      let uth = @bool.genl(args, @bool.genl(args_p, tth))
      @bool.prove_hyp(eth, @bool.simple_choose(fn_, uth))
    }
  }
  prove_constructors_injective_c.set(fn(
    ax_1 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let cls = @basics.conjuncts(
      @basics.strip_exists(@basics.strip_forall(@kernel.concl(ax_1)).1).1,
    )
    let pats = cls.map(fn(x824 : @kernel.Term) -> @kernel.Term raise {
      (fn(x822 : (List[@kernel.Term], @kernel.Term)) -> @kernel.Term raise {
        (fn(x820 : @kernel.Term) -> @kernel.Term raise {
          @kernel.rand(@equal.lhand(x820))
        })(x822.1)
      })(@basics.strip_forall(x824))
    })
    @lib.end_itlist(@bool.conj, @lib.mapfilter(prove_distinctness(ax_1), pats))
  })
}

///|
let prove_constructors_injective_c : @lib.Cell[
  (@kernel.Thm) -> @kernel.Thm raise,
] = @lib.Cell::new("prove_constructors_injective")

///|
/// `prove_constructors_injective`
pub fn prove_constructors_injective(x : @kernel.Thm) -> @kernel.Thm raise {
  prove_constructors_injective_c.get()(x)
}

///|
/// prove_constructors_distinct
fn step_44() -> Unit raise {
  let num_ty = @term_syntax.parse_type("Num")
  let t831 = @simp.rewr_conv(
    @class.taut(@term_syntax.parse_term("((a : Bool) → false) == !a")),
  )
  let negate : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x833 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    @bool.gen_all(((x832 : @kernel.Thm) => @equal.conv_rule(t831, x832))(x833))
  }
  let prove_distinct : (@kernel.Thm) -> ((List[@kernel.Term]) -> List[
    @kernel.Thm,
  ] raise) raise = fn(
    ax : @kernel.Thm,
  ) -> (List[@kernel.Term]) -> List[@kernel.Thm] raise {
    fn(pat : List[@kernel.Term]) -> List[@kernel.Thm] raise {
      let nums = @lib.range(0L, Int32::to_int64(pat.length()) - 1L).map(
        @nums.mk_small_numeral,
      )
      let fn_ = @basics.genvar(
        @kernel.mk_type("fun", List([@kernel.type_of(@lib.hd(pat)), num_ty])),
      )
      let ls = pat.map((x837 : @kernel.Term) => {
        @lib.curry(
          fn(x836 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            @kernel.mk_comb(x836.0, x836.1)
          },
          fn_,
          x837,
        )
      })
      let defs = @lib.map2(
        fn(l_1 : @kernel.Term, r : @kernel.Term) -> @kernel.Term raise {
          let t840 = @basics.mk_eq(l_1, r)
          @bool.list_mk_forall(@kernel.frees(@kernel.rand(l_1)), t840)
        },
        ls,
        nums,
      )
      let t841 = @bool.list_mk_conj(defs)
      let eth = @recursion.prove_recursive_functions_exist(ax)(t841)
      let (ev, bod) = @basics.dest_exists(@kernel.concl(eth))
      let rewrite : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
        @equal.once_depth_conv,
        @bool.conjuncts_rule(@kernel.assume_rule(bod)),
      )
      let pat_p = pat.map(fn(t : @kernel.Term) -> @kernel.Term raise {
        let (f_1, args) = if @nums.is_numeral(t) {
          (t, List([]))
        } else {
          @basics.strip_comb(t)
        }
        @basics.list_mk_comb(f_1, @basics.variants(args, args))
      })
      let pairs = allopairs_l(
        fn(x849 : @kernel.Term) -> (@kernel.Term) -> @kernel.Term raise {
          fn(x850 : @kernel.Term) -> @kernel.Term raise {
            ((x847 : @kernel.Term, x848 : @kernel.Term) => {
              @lib.curry(
                fn(x846 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                  @basics.mk_eq(x846.0, x846.1)
                },
                x847,
                x848,
              )
            })(x849, x850)
          }
        },
        pat,
        pat_p,
      )
      let nths = pairs.map(fn(x853 : @kernel.Term) -> @kernel.Thm raise {
        (fn(x852 : @kernel.Thm) -> @kernel.Thm raise {
          rewrite(((x851 : @kernel.Thm) => @equal.ap_term(fn_, x851))(x852))
        })(@kernel.assume_rule(x853))
      })
      let fths = @lib.map2(
        fn(t_1 : @kernel.Term, th : @kernel.Thm) -> @kernel.Thm raise {
          negate(@bool.disch(t_1, @equal.conv_rule(@calc_num.num_eq_conv, th)))
        },
        pairs,
        nths,
      )
      @bool.conjuncts_rule(
        @bool.prove_hyp(
          eth,
          @bool.simple_choose(ev, @lib.end_itlist(@bool.conj, fths)),
        ),
      )
    }
  }
  prove_constructors_distinct_c.set(fn(
    ax_1 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let cls = @basics.conjuncts(
      @basics.strip_exists(@basics.strip_forall(@kernel.concl(ax_1)).1).1,
    )
    let lefts = cls.map(fn(
      x861 : @kernel.Term,
    ) -> (@kernel.Term, @kernel.Term) raise {
      (fn(
        x859 : (List[@kernel.Term], @kernel.Term),
      ) -> (@kernel.Term, @kernel.Term) raise {
        (fn(x857 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
          @kernel.dest_comb(@equal.lhand(x857))
        })(x859.1)
      })(@basics.strip_forall(x861))
    })
    let fns = @lib.itlist(
      fn(
        x865 : (@kernel.Term, @kernel.Term),
        x866 : List[@kernel.Term],
      ) -> List[@kernel.Term] raise {
        (fn(
          x862 : @kernel.Term,
        ) -> (List[@kernel.Term]) -> List[@kernel.Term] raise {
          fn(x863 : List[@kernel.Term]) -> List[@kernel.Term] {
            @lib.insert(x862, x863)
          }
        })(x865.0)(x866)
      },
      lefts,
      List([]),
    )
    let pats = fns.map(fn(f_2 : @kernel.Term) -> List[@kernel.Term] {
      @lib.filter(
        fn(x871 : (@kernel.Term, @kernel.Term)) -> Bool {
          (fn(x869 : @kernel.Term) -> Bool { f_2 == x869 })(x871.0)
        },
        lefts,
      ).map(fn(x868 : (@kernel.Term, @kernel.Term)) -> @kernel.Term { x868.1 })
    })
    @lib.end_itlist(
      @bool.conj,
      @lib.end_itlist(
        (a : List[_], b) => a.concat(b),
        @lib.mapfilter(prove_distinct(ax_1), pats),
      ),
    )
  })
}

///|
let prove_constructors_distinct_c : @lib.Cell[
  (@kernel.Thm) -> @kernel.Thm raise,
] = @lib.Cell::new("prove_constructors_distinct")

///|
/// `prove_constructors_distinct`
pub fn prove_constructors_distinct(x : @kernel.Thm) -> @kernel.Thm raise {
  prove_constructors_distinct_c.get()(x)
}

///|
fn[TA, TB, TC] allopairs_l(
  f : (TC) -> ((TB) -> TA raise) raise,
  l : List[TC],
  m : List[TB],
) -> List[TA] raise {
  if l.is_empty() {
    List([])
  } else {
    let t829 = @lib.tl(m)
    let t830 = allopairs_l(f, @lib.tl(l), t829)
    let t828 = @lib.tl(m)
    t828.map(f(@lib.hd(l))).concat(t830)
  }
}

///|
/// `prove_cases_thm`
pub fn prove_cases_thm(th : @kernel.Thm) -> @kernel.Thm raise {
  fn mk_exclauses(
    x : @kernel.Term,
    rpats : List[@kernel.Term],
  ) -> @kernel.Term raise {
    let xts = rpats.map(fn(t : @kernel.Term) -> @kernel.Term raise {
      let t880 = @basics.mk_eq(x, t)
      @bool.list_mk_exists(@kernel.frees(t), t880)
    })
    @kernel.mk_abs(x, @bool.list_mk_disj(xts))
  }
  fn prove_triv(tm : @kernel.Term) -> @kernel.Thm raise {
    let (_, bod) = @basics.strip_exists(tm)
    let (l, r) = @kernel.dest_eq(bod)
    if l == r {
      @kernel.refl(l)
    } else {
      let (lf, largs) = @basics.strip_comb(l)
      let (rf, rargs) = @basics.strip_comb(r)
      if lf == rf {
        let ths = @lib.zip(rargs, largs).map(fn(
          p : (@kernel.Term, @kernel.Term),
        ) -> @kernel.Thm raise {
          @kernel.assume_rule(@basics.mk_eq(p.0, p.1))
        })
        let th1 = ths.fold(init=@kernel.refl(lf), fn(
          fth : @kernel.Thm,
          ath : @kernel.Thm,
        ) -> @kernel.Thm raise {
          @kernel.mk_comb_rule(fth, ath)
        })
        let t895 = @equal.sym(th1)
        @lib.itlist(
          fn(eq : @kernel.Term, h : @kernel.Thm) -> @kernel.Thm raise {
            @ind_defs.exists_equation(eq)(h)
          },
          ths.map(@kernel.concl),
          t895,
        )
      } else {
        raise Failure("prove_triv")
      }
    }
  }
  fn prove_disj(tm_1 : @kernel.Term) -> @kernel.Thm raise {
    if @basics.is_disj(tm_1) {
      let (l_1, r_1) = @basics.dest_disj(tm_1)
      @bool.disj1(prove_triv(l_1), r_1) catch {
        Failure(_) => @bool.disj2(l_1, prove_disj(r_1))
        e => raise e
      }
    } else {
      prove_triv(tm_1)
    }
  }
  fn prove_eclause(tm_2 : @kernel.Term) -> @kernel.Thm raise {
    let (avs, bod_1) = @basics.strip_forall(tm_2)
    let ctm = if @basics.is_imp(bod_1) { @kernel.rand(bod_1) } else { bod_1 }
    let cth = prove_disj(ctm)
    let dth = if @basics.is_imp(bod_1) {
      @bool.disch(@equal.lhand(bod_1), cth)
    } else {
      cth
    }
    @bool.genl(avs, dth)
  }
  let (_, bod_2) = @basics.strip_forall(@kernel.concl(th))
  let cls = @basics.conjuncts(@equal.lhand(bod_2)).map(fn(
    t : @kernel.Term,
  ) -> @kernel.Term {
    @basics.strip_forall(t).1
  })
  let pats = cls.map(fn(t_1 : @kernel.Term) -> @kernel.Term raise {
    if @basics.is_imp(t_1) {
      @kernel.rand(t_1)
    } else {
      t_1
    }
  })
  let spats = pats.map(@kernel.dest_comb)
  let preds = @lib.itlist(
    fn(
      p : (@kernel.Term, @kernel.Term),
      acc : List[@kernel.Term],
    ) -> List[@kernel.Term] {
      @lib.insert(p.0, acc)
    },
    spats,
    List([]),
  )
  let rpatlist = preds.map(fn(pr : @kernel.Term) -> List[@kernel.Term] {
    @lib.filter(
      fn(entry : (@kernel.Term, @kernel.Term)) -> Bool {
        let (p, _) = entry
        p == pr
      },
      spats,
    ).map(fn(entry : (@kernel.Term, @kernel.Term)) -> @kernel.Term { entry.1 })
  })
  let t913 = rpatlist.map(fn(
    rpats : List[@kernel.Term],
  ) -> @kernel.HolType raise {
    @kernel.type_of(@lib.hd(rpats))
  })
  let xs = @basics.make_args("x", @kernel.freesl(pats), t913)
  let xpreds = @lib.map2(mk_exclauses, xs, rpatlist)
  let t917 = @bool.spec_all(th)
  let ith = @equal.beta_rule(@kernel.inst_rule(@lib.zip(xpreds, preds), t917))
  let eclauses = @basics.conjuncts(@basics.dest_imp(@kernel.concl(ith)).0)
  @bool.mp(ith, @lib.end_itlist(@bool.conj, eclauses.map(prove_eclause)))
}

///|
/// ind_types.ml:1010
fn step_46() -> Unit {
  @class.inductive_type_store().val = List([
    (
      "list",
      (2L, thm_store.get("list_INDUCT"), thm_store.get("list_RECURSION")),
    ),
    (
      "option",
      (2L, thm_store.get("option_INDUCT"), thm_store.get("option_RECURSION")),
    ),
    ("sum", (2L, thm_store.get("sum_INDUCT"), thm_store.get("sum_RECURSION"))),
  ]).concat(@class.inductive_type_store().val)
  ()
}

///|
let basic_rectype_net_ref : Ref[@nets.Net[@simp.Gconv]] = {
  val: @nets.empty_net(),
}

///|
/// `basic_rectype_net`
pub fn basic_rectype_net() -> Ref[@nets.Net[@simp.Gconv]] {
  basic_rectype_net_ref
}

///|
/// distinctness_store
fn step_48() -> Unit raise {
  @theory.distinctness_store.val = @list.singleton(
    ("bool", @class.taut(@term_syntax.parse_term("(true == false) == false"))),
  )
}

///|
/// `distinctness_store`
fn distinctness_store() -> Ref[List[(String, @kernel.Thm)]] {
  @theory.distinctness_store
}

///|
/// injectivity_store
fn step_49() -> Unit {
  @theory.injectivity_store.val = List([])
}

///|
/// `injectivity_store`
fn injectivity_store() -> Ref[List[(String, @kernel.Thm)]] {
  @theory.injectivity_store
}

///|
/// `extend_rectype_net`
fn[TA, TB] extend_rectype_net(
  x918 : String,
  x919 : (TA, TB, @kernel.Thm),
) -> Unit raise {
  let (tyname, (_, _, rth)) = (x918, x919)
  let ths1 = @list.singleton(prove_constructors_distinct(rth)) catch {
    Failure(_) => List([])
    e => raise e
  }
  let ths2 = @list.singleton(prove_constructors_injective(rth)) catch {
    Failure(_) => List([])
    e => raise e
  }
  let canon_thl = @lib.itlist(
    (x920 : @kernel.Thm, x921 : List[@kernel.Thm]) => {
      @simp.mk_rewrites(false, x920, x921)
    },
    ths1.concat(ths2),
    List([]),
  )
  let t923 = distinctness_store().val
  {
    distinctness_store().val = ths1
      .map(fn(th : @kernel.Thm) -> (String, @kernel.Thm) { (tyname, th) })
      .concat(t923)
    ()
  }
  let t925 = injectivity_store().val
  {
    injectivity_store().val = ths2
      .map(fn(th_1 : @kernel.Thm) -> (String, @kernel.Thm) { (tyname, th_1) })
      .concat(t925)
    ()
  }
  basic_rectype_net().val = @lib.itlist(
    (x926 : @kernel.Thm, x927 : @nets.Net[@simp.Gconv]) => {
      @simp.net_of_thm(true, x926, x927)
    },
    canon_thl,
    basic_rectype_net().val,
  )
  ()
}

///|
/// ind_types.ml:1035
fn step_50() -> Unit raise {
  @class.inductive_type_store().val.each(fn(
    x928 : (String, (Int64, @kernel.Thm, @kernel.Thm)),
  ) -> Unit raise {
    extend_rectype_net(x928.0, x928.1)
  })
}

///|
/// `distinctness`
pub fn distinctness(ty : String) -> @kernel.Thm raise {
  @lib.assoc(ty, distinctness_store().val)
}

///|
/// `injectivity`
pub fn injectivity(ty : String) -> @kernel.Thm raise {
  @lib.assoc(ty, injectivity_store().val)
}

///|
/// `cases`
pub fn cases(ty : String) -> @kernel.Thm raise {
  if ty == "num" {
    @nums.thm("num_CASES")
  } else {
    let (_, ith, _) = @lib.assoc(ty, @class.inductive_type_store().val)
    prove_cases_thm(ith)
  }
}

///|
/// option_DISTINCT
fn step_51() -> Unit raise {
  let t932 = @simp.rewrite_tac(@list.singleton(distinctness("option")))
  thm_store.set(
    "option_DISTINCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : A, !(SOME(a) == NONE)"),
      t932,
    ),
  )
}

///|
/// option_INJ
fn step_52() -> Unit raise {
  let t933 = @simp.rewrite_tac(@list.singleton(injectivity("option")))
  thm_store.set(
    "option_INJ",
    @tactics.prove(
      @term_syntax.parse_term(
        "∀ a : A, ∀ b : A, (SOME(a) == SOME(b)) == (a == b)",
      ),
      t933,
    ),
  )
}

///|
/// ISO
fn step_53() -> Unit raise {
  thm_store.set(
    "ISO",
    @pair.new_definition(
      @term_syntax.parse_term(
        "(ISO : ((A) -> B, (B) -> A) -> Bool)((f : (A) -> B), (g : (B) -> A)) == ((∀ x : B, f(g(x)) == x) && (∀ y : A, g(f(y)) == y))",
      ),
    ),
  )
}

///|
/// ISO_REFL
fn step_54() -> Unit raise {
  let t934 = @simp.rewrite_tac(@list.singleton(thm_store.get("ISO")))
  thm_store.set(
    "ISO_REFL",
    @tactics.prove(
      @term_syntax.parse_term("ISO((x : A) => x, (x : A) => x)"),
      t934,
    ),
  )
}

///|
/// ISO_FUN
fn step_55() -> Unit raise {
  let t935 = @meson.meson_tac(List([]))
  let t936 = @tactics.then_tac(
    @simp.rewrite_tac(List([thm_store.get("ISO"), @class.thm("FUN_EQ_THM")])),
    t935,
  )
  thm_store.set(
    "ISO_FUN",
    @tactics.prove(
      @term_syntax.parse_term(
        "ISO((f : (A) -> A'), (f' : (A') -> A)) && ISO((g : (B) -> B'), (g' : (B') -> B)) → ISO((h : (A) -> B) => (a' : A') => g(h(f'(a'))), (h : (A') -> B') => (a : A) => g'(h(f(a))))",
      ),
      t936,
    ),
  )
}

///|
/// ISO_USAGE
fn step_56() -> Unit raise {
  let t937 = @meson.meson_tac(List([]))
  let t938 = @tactics.then_tac(
    @simp.rewrite_tac(List([thm_store.get("ISO"), @class.thm("FUN_EQ_THM")])),
    t937,
  )
  thm_store.set(
    "ISO_USAGE",
    @tactics.prove(
      @term_syntax.parse_term(
        "ISO((f : (A) -> B), (g : (B) -> A)) → (∀ P : (A) -> Bool, (∀ x : A, P(x)) == (∀ x : B, P(g(x)))) && (∀ P : (A) -> Bool, (∃ x : A, P(x)) == (∃ x : B, P(g(x)))) && (∀ a : A, ∀ b : B, (a == g(b)) == (f(a) == b))",
      ),
      t938,
    ),
  )
}

///|
/// define_type_raw
fn step_57() -> Unit raise {
  let triv_imp_conv : @equal.Conv = fn(tm : @kernel.Term) -> @kernel.Thm raise {
    let (avs, bod) = @basics.strip_forall(tm)
    let bth = if @basics.is_eq(bod) {
      @kernel.refl(@kernel.rand(bod))
    } else {
      let (ant, con) = @basics.dest_imp(bod)
      let t940 = @equal.lhs(con)
      let ith = @equal.subs_conv(@bool.conjuncts_rule(@kernel.assume_rule(ant)))(
        t940,
      )
      @bool.disch(ant, ith)
    }
    @bool.genl(avs, bth)
  }
  let triv_ante_rule : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let tm_1 = @kernel.concl(th)
    if @basics.is_imp(tm_1) {
      let (ant_1, _) = @basics.dest_imp(@kernel.concl(th))
      let cjs = @basics.conjuncts(ant_1)
      let cths = cjs.map(triv_imp_conv)
      @bool.mp(th, @lib.end_itlist(@bool.conj, cths))
    } else {
      th
    }
  }
  let iso_expand_conv : @equal.Conv = @simp.pure_once_rewrite_conv(
    @list.singleton(thm_store.get("ISO")),
  )
  fn lift_type_bijections(
    iths : List[@kernel.Thm],
    cty : @kernel.HolType,
  ) -> @kernel.Thm raise {
    let itys = iths.map(fn(x951 : @kernel.Thm) -> @kernel.HolType raise {
      (fn(x949 : @kernel.Term) -> @kernel.HolType raise {
        (fn(x948 : @kernel.Term) -> @kernel.HolType raise {
          (fn(x946 : @kernel.HolType) -> @kernel.HolType raise {
            (fn(
              x945 : (String, List[@kernel.HolType]),
            ) -> @kernel.HolType raise {
              @lib.hd(x945.1)
            })(@kernel.dest_type(x946))
          })(@kernel.type_of(x948))
        })(@equal.lhand(x949))
      })(@kernel.concl(x951))
    })
    @lib.assoc(cty, @lib.zip(itys, iths)) catch {
      Failure(_) =>
        if !itys.any(fn(x954 : @kernel.HolType) -> Bool raise {
            (fn(x952 : @kernel.HolType) -> (@kernel.HolType) -> Bool raise {
              fn(x953 : @kernel.HolType) -> Bool {
                @basics.occurs_in(x952, x953)
              }
            })(x954)(cty)
          }) {
          @kernel.inst_type(
            @list.singleton((cty, @kernel.aty)),
            thm_store.get("ISO_REFL"),
          )
        } else {
          let (tycon, isotys) = @kernel.dest_type(cty)
          if tycon == "fun" {
            let t956 = @lib.end_itlist(
              @bool.conj,
              isotys.map((x955 : @kernel.HolType) => {
                lift_type_bijections(iths, x955)
              }),
            )
            @drule.match_mp(thm_store.get("ISO_FUN"))(t956)
          } else {
            raise Failure(
              "lift_type_bijections: Unexpected type operator \"" +
              (tycon + "\""),
            )
          }
        }
      e => raise e
    }
  }
  let t972 = @tactics.pop_assum(th => @tactics.accept_tac(th))
  let t968 = @tactics.match_mp_tac(@class.thm("SELECT_AX"))
  let t967 = @tactics.disch_then(th => @tactics.subst1_tac(th))
  let t973 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.gen_rewrite_tac(
            fn(x963 : @equal.Conv) -> @equal.Conv {
              @equal.land_conv(@equal.rand_conv(x963))
            },
            @list.singleton(@equal.gsym(@class.thm("ETA_AX"))),
          ),
          @tactics.disch_tac,
        ),
        t967,
      ),
      t968,
    ),
    t972,
  )
  let pth = @tactics.prove(
    @term_syntax.parse_term(
      "op_q((P : (_) -> Bool)) → (c : _) == select(P) → P(c)",
    ),
    t973,
  )
  let use_pth : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(pth)
  fn de_existentialize_rule(
    th_1 : @kernel.Thm,
  ) -> (List[@kernel.Term], @kernel.Thm) raise {
    if !@basics.is_exists(@kernel.concl(th_1)) {
      (List([]), th_1)
    } else {
      let th1 = use_pth(th_1)
      let v1 = @kernel.rand(@kernel.rand(@kernel.concl(th1)))
      let gv = @basics.genvar(@kernel.type_of(v1))
      let th2 = @equal.conv_rule(
        @equal.beta_conv,
        @bool.undisch(@kernel.inst_rule(@list.singleton((gv, v1)), th1)),
      )
      let (vs, th3) = de_existentialize_rule(th2)
      (vs.prepend(gv), th3)
    }
  }
  let de_existentialize_rule_1 : (@kernel.Thm) -> (
    List[@kernel.Term],
    @kernel.Thm,
  ) raise = de_existentialize_rule
  let grab_type : (@kernel.Term) -> @kernel.HolType raise = fn(
    x981 : @kernel.Term,
  ) -> @kernel.HolType raise {
    (fn(x979 : (List[@kernel.Term], @kernel.Term)) -> @kernel.HolType raise {
      (fn(x977 : @kernel.Term) -> @kernel.HolType raise {
        (fn(x976 : @kernel.Term) -> @kernel.HolType raise {
          @kernel.type_of(@kernel.rand(x976))
        })(@equal.lhand(x977))
      })(x979.1)
    })(@basics.strip_forall(x981))
  }
  let clause_corresponds : (@kernel.Term) -> ((@kernel.Term) -> Bool raise) raise = fn(
    cl0 : @kernel.Term,
  ) -> ((@kernel.Term) -> Bool raise) raise {
    let (f0, ctm0) = @kernel.dest_comb(@equal.lhs(cl0))
    let c0 = @kernel.dest_const(@basics.strip_comb(ctm0).0).0
    let (dty0, rty0) = @basics.dest_fun_ty(@kernel.type_of(f0))
    fn(cl1 : @kernel.Term) -> Bool raise {
      let (f1, ctm1) = @kernel.dest_comb(@equal.lhs(cl1))
      let c1 = @kernel.dest_const(@basics.strip_comb(ctm1).0).0
      let (dty1, rty1) = @basics.dest_fun_ty(@kernel.type_of(f1))
      c0 == c1 && dty0 == rty1 && rty0 == dty1
    }
  }
  let prove_inductive_types_isomorphic : (Int64) -> ((Int64) -> ((
    (@kernel.Thm, @kernel.Thm),
  ) -> (((@kernel.Thm, @kernel.Thm)) -> (@kernel.Thm, @kernel.Thm) raise) raise) raise) raise = fn(
    n : Int64,
  ) -> (Int64) -> (((@kernel.Thm, @kernel.Thm)) -> (((@kernel.Thm, @kernel.Thm)) -> (
    @kernel.Thm,
    @kernel.Thm,
  ) raise) raise) raise {
    fn(
      k : Int64,
    ) -> ((@kernel.Thm, @kernel.Thm)) -> (((@kernel.Thm, @kernel.Thm)) -> (
      @kernel.Thm,
      @kernel.Thm,
    ) raise) raise {
      fn(
        x987 : (@kernel.Thm, @kernel.Thm),
      ) -> ((@kernel.Thm, @kernel.Thm)) -> (@kernel.Thm, @kernel.Thm) raise {
        let (ith0, rth0) = x987
        fn(
          x988 : (@kernel.Thm, @kernel.Thm),
        ) -> (@kernel.Thm, @kernel.Thm) raise {
          let (ith1, rth1) = x988
          let sth0 = @bool.spec_all(rth0)
          let sth1 = @bool.spec_all(rth1)
          let t_tm = @kernel.concl(@bool.thm("TRUTH"))
          let (pevs0, pbod0) = @basics.strip_exists(@kernel.concl(sth0))
          let (pevs1, pbod1) = @basics.strip_exists(@kernel.concl(sth1))
          let t989 = @basics.conjuncts(pbod0)
          let (pcjs0, _) = @lib.chop_list(@lib.int64_to_int(k), t989)
          let t990 = @basics.conjuncts(pbod1)
          let t991 = @lib.chop_list(@lib.int64_to_int(n), t990).1
          let (pcjs1, _) = @lib.chop_list(@lib.int64_to_int(k), t991)
          let t992 = pcjs0.map(grab_type)
          let tyal0 = @lib.setify(@lib.zip(pcjs1.map(grab_type), t992))
          let tyal1 = tyal0.map(fn(
            x993 : (@kernel.HolType, @kernel.HolType),
          ) -> (@kernel.HolType, @kernel.HolType) {
            let (a, b) = x993
            (b, a)
          })
          let tyins0 = pevs0.map(fn(
            f : @kernel.Term,
          ) -> (@kernel.HolType, @kernel.HolType) raise {
            let (domty, ranty) = @basics.dest_fun_ty(@kernel.type_of(f))
            (@basics.tysubst(tyal0, domty), ranty)
          })
          let tyins1 = pevs1.map(fn(
            f_1 : @kernel.Term,
          ) -> (@kernel.HolType, @kernel.HolType) raise {
            let (domty_1, ranty_1) = @basics.dest_fun_ty(@kernel.type_of(f_1))
            (@basics.tysubst(tyal1, domty_1), ranty_1)
          })
          let tth0 = @kernel.inst_type(tyins0, sth0)
          let tth1 = @kernel.inst_type(tyins1, sth1)
          let (_, bod0) = @basics.strip_exists(@kernel.concl(tth0))
          let (_, bod1) = @basics.strip_exists(@kernel.concl(tth1))
          let t999 = @basics.conjuncts(bod0).map(fn(
            x998 : @kernel.Term,
          ) -> @kernel.Term {
            @basics.strip_forall(x998).1
          })
          let (lcjs0, rcjs0) = @lib.chop_list(@lib.int64_to_int(k), t999)
          let t1003 = @basics.conjuncts(bod1)
          let t1004 = @lib.chop_list(@lib.int64_to_int(n), t1003).1.map(fn(
            x1002 : @kernel.Term,
          ) -> @kernel.Term {
            @basics.strip_forall(x1002).1
          })
          let (lcjs1, rcjsx) = @lib.chop_list(@lib.int64_to_int(k), t1004)
          let rcjs1 = rcjs0.map(fn(t : @kernel.Term) -> @kernel.Term raise {
            @lib.find(clause_corresponds(t), rcjsx)
          })
          let proc_clause : (@kernel.Term) -> ((@kernel.Term) -> (
            (@kernel.Term, @kernel.Term),
            (@kernel.Term, @kernel.Term),
          ) raise) raise = fn(
            tm0 : @kernel.Term,
          ) -> (@kernel.Term) -> (
            (@kernel.Term, @kernel.Term),
            (@kernel.Term, @kernel.Term),
          ) raise {
            fn(
              tm1 : @kernel.Term,
            ) -> ((@kernel.Term, @kernel.Term), (@kernel.Term, @kernel.Term)) raise {
              let (l0, r0) = @kernel.dest_eq(tm0)
              let (l1, r1) = @kernel.dest_eq(tm1)
              let (vc0, wargs0) = @basics.strip_comb(r0)
              let (_, vargs0) = @basics.strip_comb(@kernel.rand(l0))
              let gargs0 = wargs0.map(fn(x1010 : @kernel.Term) -> @kernel.Term {
                @basics.genvar(@kernel.type_of(x1010))
              })
              let nestf0 = vargs0.map(fn(a_1 : @kernel.Term) -> Bool raise {
                @lib.can(
                  (x1013 : List[@kernel.Term]) => {
                    @lib.find(
                      fn(t_1 : @kernel.Term) -> Bool raise {
                        @kernel.is_comb(t_1) && @kernel.rand(t_1) == a_1
                      },
                      x1013,
                    )
                  },
                  wargs0,
                )
              })
              let targs0 = @lib.map2(
                fn(a_2 : @kernel.Term, f_2 : Bool) -> @kernel.Term raise {
                  if f_2 {
                    @lib.find(
                      fn(t_2 : @kernel.Term) -> Bool raise {
                        @kernel.is_comb(t_2) && @kernel.rand(t_2) == a_2
                      },
                      wargs0,
                    )
                  } else {
                    a_2
                  }
                },
                vargs0,
                nestf0,
              )
              let gvlist0 = @lib.zip(wargs0, gargs0)
              let xargs = targs0.map(fn(
                v : @kernel.Term,
              ) -> @kernel.Term raise {
                @lib.assoc(v, gvlist0)
              })
              let inst0 = (
                @basics.list_mk_abs(
                  gargs0,
                  @basics.list_mk_comb(
                    @basics.strip_comb(@kernel.rand(l1)).0,
                    xargs,
                  ),
                ),
                vc0,
              )
              let (vc1, wargs1) = @basics.strip_comb(r1)
              let (_, vargs1) = @basics.strip_comb(@kernel.rand(l1))
              let gargs1 = wargs1.map(fn(x1020 : @kernel.Term) -> @kernel.Term {
                @basics.genvar(@kernel.type_of(x1020))
              })
              let targs1 = @lib.map2(
                fn(a_3 : @kernel.Term, f_3 : Bool) -> @kernel.Term raise {
                  if f_3 {
                    @lib.find(
                      fn(t_3 : @kernel.Term) -> Bool raise {
                        @kernel.is_comb(t_3) && @kernel.rand(t_3) == a_3
                      },
                      wargs1,
                    )
                  } else {
                    a_3
                  }
                },
                vargs1,
                nestf0,
              )
              let gvlist1 = @lib.zip(wargs1, gargs1)
              let xargs_1 = targs1.map(fn(
                v_1 : @kernel.Term,
              ) -> @kernel.Term raise {
                @lib.assoc(v_1, gvlist1)
              })
              let inst1 = (
                @basics.list_mk_abs(
                  gargs1,
                  @basics.list_mk_comb(
                    @basics.strip_comb(@kernel.rand(l0)).0,
                    xargs_1,
                  ),
                ),
                vc1,
              )
              (inst0, inst1)
            }
          }
          let (insts0, insts1) = @lib.map2(
            fn(
              x1025 : @kernel.Term,
              x1026 : @kernel.Term,
            ) -> ((@kernel.Term, @kernel.Term), (@kernel.Term, @kernel.Term)) raise {
              proc_clause(x1025)(x1026)
            },
            lcjs0.concat(rcjs0),
            lcjs1.concat(rcjs1),
          ).unzip()
          let uth0 = @equal.beta_rule(@kernel.inst_rule(insts0, tth0))
          let uth1 = @equal.beta_rule(@kernel.inst_rule(insts1, tth1))
          let (efvs0, sth0_1) = de_existentialize_rule_1(uth0)
          let (efvs1, sth1_1) = de_existentialize_rule_1(uth1)
          let efvs2 = efvs0.map(fn(t1 : @kernel.Term) -> @kernel.Term raise {
            @lib.find(
              fn(t2 : @kernel.Term) -> Bool raise {
                let t1030 = @lib.hd(@kernel.dest_type(@kernel.type_of(t2)).1)
                @lib.hd(@lib.tl(@kernel.dest_type(@kernel.type_of(t1)).1)) ==
                t1030
              },
              efvs1,
            )
          })
          let isotms = @lib.map2(
            fn(ff : @kernel.Term, gg : @kernel.Term) -> @kernel.Term raise {
              @basics.list_mk_icomb("ISO", List([ff, gg]))
            },
            efvs0,
            efvs2,
          )
          let ctm = @bool.list_mk_conj(isotms)
          let cth1 = iso_expand_conv(ctm)
          let ctm1_1 = @kernel.rand(@kernel.concl(cth1))
          let cjs_1 = @basics.conjuncts(ctm1_1)
          let eee = @lib.range(0L, Int32::to_int64(cjs_1.length()) - 1L).map(fn(
            n_1 : Int64,
          ) -> Bool raise {
            @lib.mod_int64(n_1, 2L) == 0L
          })
          let (cjs1, cjs2) = @lib.partition(
            fn(x1034 : (Bool, @kernel.Term)) -> Bool { x1034.0 },
            @lib.zip(eee, cjs_1),
          )
          let t1037 = @bool.list_mk_conj(
            cjs2.map(fn(x1036 : (Bool, @kernel.Term)) -> @kernel.Term {
              x1036.1
            }),
          )
          let ctm2 = @bool.mk_conj(
            @bool.list_mk_conj(
              cjs1.map(fn(x1035 : (Bool, @kernel.Term)) -> @kernel.Term {
                x1035.1
              }),
            ),
            t1037,
          )
          let t1038 = @simp.rewrite_rule(List([sth0_1, sth1_1]))
          let detriv_rule : (@kernel.Thm) -> @kernel.Thm raise = fn(
            x1039 : @kernel.Thm,
          ) -> @kernel.Thm raise {
            triv_ante_rule(t1038(x1039))
          }
          let itha = @bool.spec_all(ith0)
          let icjs = @basics.conjuncts(@kernel.rand(@kernel.concl(itha)))
          let cinsts = @basics.conjuncts(@kernel.rand(ctm2)).map(fn(
            tm_2 : @kernel.Term,
          ) -> @drule.Instantiation raise {
            @lib.tryfind(
              fn(vtm : @kernel.Term) -> @drule.Instantiation raise {
                @drule.term_match(List([]), vtm, tm_2)
              },
              icjs,
            )
          })
          let t1048 = @lib.itlist(
            fn(
              x1042 : @drule.Instantiation,
              x1043 : List[@kernel.Term],
            ) -> List[@kernel.Term] {
              let (_, x, _) = x1042
              let t1045 = x.map(fn(
                x1044 : (@kernel.Term, @kernel.Term),
              ) -> @kernel.Term {
                x1044.1
              })
              (fn(x1047 : List[@kernel.Term]) -> List[@kernel.Term] {
                ((x1046 : List[@kernel.Term]) => @lib.union(t1045, x1046))(
                  x1047,
                )
              })(x1043)
            },
            cinsts,
            List([]),
          )
          let tvs = @lib.subtract(
            @basics.strip_forall(@kernel.concl(ith0)).0,
            t1048,
          )
          let ctvs = tvs.map(fn(
            p : @kernel.Term,
          ) -> (@kernel.Term, @kernel.Term) raise {
            let x_1 = @kernel.mk_var(
              "x",
              @lib.hd(@kernel.dest_type(@kernel.type_of(p)).1),
            )
            (@kernel.mk_abs(x_1, t_tm), p)
          })
          let jth0 = detriv_rule(
            @kernel.inst_rule(
              ctvs,
              @lib.itlist(@drule.instantiate_rule, cinsts, itha),
            ),
          )
          let itha_1 = @bool.spec_all(ith1)
          let icjs_1 = @basics.conjuncts(@kernel.rand(@kernel.concl(itha_1)))
          let cinsts_1 = @basics.conjuncts(@equal.lhand(ctm2)).map(fn(
            tm_3 : @kernel.Term,
          ) -> @drule.Instantiation raise {
            @lib.tryfind(
              fn(vtm_1 : @kernel.Term) -> @drule.Instantiation raise {
                @drule.term_match(List([]), vtm_1, tm_3)
              },
              icjs_1,
            )
          })
          let t1058 = @lib.itlist(
            fn(
              x1052 : @drule.Instantiation,
              x1053 : List[@kernel.Term],
            ) -> List[@kernel.Term] {
              let (_, x_2, _) = x1052
              let t1055 = x_2.map(fn(
                x1054 : (@kernel.Term, @kernel.Term),
              ) -> @kernel.Term {
                x1054.1
              })
              (fn(x1057 : List[@kernel.Term]) -> List[@kernel.Term] {
                ((x1056 : List[@kernel.Term]) => @lib.union(t1055, x1056))(
                  x1057,
                )
              })(x1053)
            },
            cinsts_1,
            List([]),
          )
          let tvs_1 = @lib.subtract(
            @basics.strip_forall(@kernel.concl(ith1)).0,
            t1058,
          )
          let ctvs_1 = tvs_1.map(fn(
            p_1 : @kernel.Term,
          ) -> (@kernel.Term, @kernel.Term) raise {
            let x_3 = @kernel.mk_var(
              "x",
              @lib.hd(@kernel.dest_type(@kernel.type_of(p_1)).1),
            )
            (@kernel.mk_abs(x_3, t_tm), p_1)
          })
          let jth1 = detriv_rule(
            @kernel.inst_rule(
              ctvs_1,
              @lib.itlist(@drule.instantiate_rule, cinsts_1, itha_1),
            ),
          )
          let t1060 = @bool.conjuncts_rule(jth1)
          let cths4 = @lib.map2(@bool.conj, @bool.conjuncts_rule(jth0), t1060)
          let cths5 = cths4.map(
            @simp.pure_once_rewrite_rule(
              @list.singleton(@equal.gsym(thm_store.get("ISO"))),
            ),
          )
          let cth6 = @lib.end_itlist(@bool.conj, cths5)
          (cth6, @bool.conj(sth0_1, sth1_1))
        }
      }
    }
  }
  let scrub_assumption : (@kernel.Thm) -> @kernel.Thm raise = fn(
    th_2 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let hyps = @kernel.hyp(th_2)
    let eqn = @lib.find(
      fn(t_4 : @kernel.Term) -> Bool raise {
        let x_4 = @equal.lhs(t_4)
        hyps.all(fn(u : @kernel.Term) -> Bool raise {
          !@basics.free_in(x_4, @kernel.rand(u))
        })
      },
      hyps,
    )
    let (l, r) = @kernel.dest_eq(eqn)
    let t1064 = @kernel.refl(r)
    @bool.mp(
      @kernel.inst_rule(@list.singleton((r, l)), @bool.disch(eqn, th_2)),
      t1064,
    )
  }
  let t1074 = @simp.pure_rewrite_rule(
    List([@theorems.thm("BETA_THM"), @class.thm("FUN_EQ_THM")]),
  )
  let simple_beta_rule : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x1075 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    @equal.gsym(t1074(x1075))
  }
  let iso_usage_rule : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(
    thm_store.get("ISO_USAGE"),
  )
  let t1076 = @simp.rewr_conv(thm_store.get("ISO"))
  let simple_iso_expand_rule : (@kernel.Thm) -> @kernel.Thm raise = (
    x1077 : @kernel.Thm,
  ) => @equal.conv_rule(t1076, x1077)
  let ths = @lib.itlist(
    (x1078 : @kernel.Thm, x1079 : List[@kernel.Thm]) => {
      @simp.mk_rewrites(false, x1078, x1079)
    },
    @list.singleton(@class.thm("FUN_EQ_THM")),
    List([]),
  )
  let net = @lib.itlist(
    (x1080 : @kernel.Thm, x1081 : @nets.Net[@simp.Gconv]) => {
      @simp.net_of_thm(false, x1080, x1081)
    },
    ths,
    @simp.basic_net(),
  )
  let rewrite_fun_eq_rule : (List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
    x1088 : List[@kernel.Thm],
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    (fn(x1082 : @equal.Conv) -> (@kernel.Thm) -> @kernel.Thm raise {
      fn(x1083 : @kernel.Thm) -> @kernel.Thm raise {
        @equal.conv_rule(x1082, x1083)
      }
    })(
      ((x1087 : List[@kernel.Thm]) => {
        @simp.general_rewrite_conv(true, @equal.top_depth_conv, net, x1087)
      })(x1088),
    )
  }
  let is_nested : (List[@kernel.HolType]) -> ((@kernel.HolType) -> Bool raise) raise = fn(
    vs_1 : List[@kernel.HolType],
  ) -> (@kernel.HolType) -> Bool raise {
    fn(ty : @kernel.HolType) -> Bool {
      !@kernel.is_vartype(ty) &&
      !@lib.intersect(@kernel.tyvars(ty), vs_1).is_empty()
    }
  }
  fn modify_type(
    alist : List[(@kernel.HolType, @kernel.HolType)],
    ty_1 : @kernel.HolType,
  ) -> @kernel.HolType raise {
    @lib.rev_assoc(ty_1, alist) catch {
      Failure(_) =>
        try {
          let (tycon_1, tyargs) = @kernel.dest_type(ty_1)
          @kernel.mk_type(
            tycon_1,
            tyargs.map((x1093 : @kernel.HolType) => modify_type(alist, x1093)),
          )
        } catch {
          Failure(_) => ty_1
          e => raise e
        }
      e => raise e
    }
  }
  let recover_clause : (String) -> ((@kernel.Term) -> (
    String,
    List[@kernel.HolType],
  ) raise) raise = fn(
    id : String,
  ) -> (@kernel.Term) -> (String, List[@kernel.HolType]) raise {
    fn(tm_4 : @kernel.Term) -> (String, List[@kernel.HolType]) raise {
      let (con_2, args) = @basics.strip_comb(tm_4)
      let t1103 = args.map(fn(x1102 : @kernel.Term) -> @kernel.HolType {
        @kernel.type_of(x1102)
      })
      (@kernel.dest_const(con_2).0 + id, t1103)
    }
  }
  fn create_auxiliary_clauses(
    nty : @kernel.HolType,
  ) -> (
    Int64,
    List[(@kernel.HolType, @kernel.HolType)],
    List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
    @kernel.Thm,
    @kernel.Thm,
  ) raise {
    let id_1 = match @theory.fresh_internal_name() {
      Some(s) => s
      None => @kernel.dest_var(@basics.genvar(@kernel.bool_ty)).0
    }
    let (tycon_2, _) = @kernel.dest_type(nty)
    let (k_1, ith_1, rth) = @lib.assoc(
      tycon_2,
      @class.inductive_type_store().val,
    ) catch {
      Failure(_) =>
        raise Failure("Can't find definition for nested type: " + tycon_2)
      e => raise e
    }
    let (evs, bod_1) = @basics.strip_exists(
      @basics.strip_forall(@kernel.concl(rth)).1,
    )
    let cjs_2 = @basics.conjuncts(bod_1).map(fn(
      x1108 : @kernel.Term,
    ) -> @kernel.Term raise {
      (fn(x1106 : (List[@kernel.Term], @kernel.Term)) -> @kernel.Term raise {
        @equal.lhand(x1106.1)
      })(@basics.strip_forall(x1108))
    })
    let rtys = evs.map(fn(x1113 : @kernel.Term) -> @kernel.HolType raise {
      (fn(x1111 : @kernel.HolType) -> @kernel.HolType raise {
        (fn(x1110 : (String, List[@kernel.HolType])) -> @kernel.HolType raise {
          @lib.hd(x1110.1)
        })(@kernel.dest_type(x1111))
      })(@kernel.type_of(x1113))
    })
    let tyins = @lib.tryfind(
      fn(
        vty : @kernel.HolType,
      ) -> List[(@kernel.HolType, @kernel.HolType)] raise {
        @basics.type_match(vty, nty, List([]))
      },
      rtys,
    )
    let cjs_p = @lib.chop_list(@lib.int64_to_int(k_1), cjs_2).0.map(fn(
      x1117 : @kernel.Term,
    ) -> @kernel.Term raise {
      (fn(x1116 : @kernel.Term) -> @kernel.Term {
        ((x1115 : @kernel.Term) => @kernel.inst(tyins, x1115))(x1116)
      })(@kernel.rand(x1117))
    })
    let mtys = @lib.itlist(
      fn(
        x1121 : @kernel.Term,
        x1122 : List[@kernel.HolType],
      ) -> List[@kernel.HolType] raise {
        (fn(
          x1118 : @kernel.HolType,
        ) -> (List[@kernel.HolType]) -> List[@kernel.HolType] raise {
          fn(x1119 : List[@kernel.HolType]) -> List[@kernel.HolType] {
            @lib.insert(x1118, x1119)
          }
        })(@kernel.type_of(x1121))(x1122)
      },
      cjs_p,
      List([]),
    )
    let pcons = mtys.map(fn(ty_2 : @kernel.HolType) -> List[@kernel.Term] {
      @lib.filter(
        fn(t_5 : @kernel.Term) -> Bool { @kernel.type_of(t_5) == ty_2 },
        cjs_p,
      )
    })
    let t1125 = recover_clause(id_1)
    let cls_p = @lib.zip(
      mtys,
      pcons.map((x1126 : List[@kernel.Term]) => x1126.map(t1125)),
    )
    let tyal = mtys.map(fn(
      ty_3 : @kernel.HolType,
    ) -> (@kernel.HolType, @kernel.HolType) raise {
      (@kernel.mk_vartype(@kernel.dest_type(ty_3).0 + id_1), ty_3)
    })
    let cls_p_p = cls_p.map(fn(
      x1131 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
    ) -> (@kernel.HolType, List[(String, List[@kernel.HolType])]) raise {
      let t1132 = ((x1130 : List[(String, List[@kernel.HolType])]) => {
        x1130.map((x1129 : (String, List[@kernel.HolType])) => {
          ((x1094, x1095) => modify_item_l(modify_type, x1094, x1095))(
            tyal, x1129,
          )
        })
      })(x1131.1)
      (((x1128 : @kernel.HolType) => modify_type(tyal, x1128))(x1131.0), t1132)
    })
    let t1133 = @kernel.inst_type(tyins, rth)
    (k_1, tyal, cls_p_p, @kernel.inst_type(tyins, ith_1), t1133)
  }
  fn define_type_nested(
    def_1 : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
  ) -> (Int64, @kernel.Thm, @kernel.Thm) raise {
    let n_2 = Int32::to_int64(
      @lib.itlist(
        (a : List[_], b) => a.concat(b),
        def_1.map(fn(
          x1143 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
        ) -> List[String] {
          ((x1141 : List[(String, List[@kernel.HolType])]) => {
            x1141.map(fn(x1140 : (String, List[@kernel.HolType])) -> String {
              x1140.0
            })
          })(x1143.1)
        }),
        List([]),
      ).length(),
    )
    let newtys = def_1.map(fn(
      x1144 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
    ) -> @kernel.HolType {
      x1144.0
    })
    let utys = @lib.unions(
      @lib.itlist(
        fn(
          x1151 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
          x1152 : List[List[@kernel.HolType]],
        ) -> List[List[@kernel.HolType]] raise {
          (fn(
            x1149 : List[(String, List[@kernel.HolType])],
          ) -> (List[List[@kernel.HolType]]) -> List[List[@kernel.HolType]] raise {
            (fn(
              x1145 : List[List[@kernel.HolType]],
            ) -> (List[List[@kernel.HolType]]) -> List[List[@kernel.HolType]] raise {
              fn(
                x1146 : List[List[@kernel.HolType]],
              ) -> List[List[@kernel.HolType]] {
                @lib.union(x1145, x1146)
              }
            })(
              ((x1148 : List[(String, List[@kernel.HolType])]) => {
                x1148.map(fn(
                  x1147 : (String, List[@kernel.HolType]),
                ) -> List[@kernel.HolType] {
                  x1147.1
                })
              })(x1149),
            )
          })(x1151.1)(x1152)
        },
        def_1,
        List([]),
      ),
    )
    let rectys = @lib.filter(is_nested(newtys), utys)
    if rectys.is_empty() {
      let (th1_1, th2_1) = define_type_basecase_l(def_1)
      (n_2, th1_1, th2_1)
    } else {
      let nty_1 = @lib.hd(
        @lib.sort(
          fn(t1_1 : @kernel.HolType, t2_1 : @kernel.HolType) -> Bool {
            @basics.occurs_in(t2_1, t1_1)
          },
          rectys,
        ),
      )
      let (k_2, tyal_1, ncls, ith_2, rth_1) = create_auxiliary_clauses(nty_1)
      let cls = def_1
        .map((x1155 : (@kernel.HolType, List[(String, List[@kernel.HolType])])) => {
          ((x1097, x1098) => modify_clause_l(modify_type, x1097, x1098))(
            tyal_1, x1155,
          )
        })
        .concat(ncls)
      let (_, ith1_1, rth1_1) = define_type_nested(cls)
      let xnewtys = @basics.strip_exists(
        @basics.strip_forall(@kernel.concl(rth1_1)).1,
      ).0.map(fn(x1160 : @kernel.Term) -> @kernel.HolType raise {
        (fn(x1158 : @kernel.HolType) -> @kernel.HolType raise {
          (fn(
            x1157 : (String, List[@kernel.HolType]),
          ) -> @kernel.HolType raise {
            @lib.hd(x1157.1)
          })(@kernel.dest_type(x1158))
        })(@kernel.type_of(x1160))
      })
      let xtyal = cls
        .map(fn(
          x1163 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
        ) -> @kernel.HolType {
          x1163.0
        })
        .map(fn(
          ty_4 : @kernel.HolType,
        ) -> (@kernel.HolType, @kernel.HolType) raise {
          let s_2 = @kernel.dest_vartype(ty_4)
          (
            @lib.find(
              fn(t_6 : @kernel.HolType) -> Bool raise {
                @kernel.dest_type(t_6).0 == s_2
              },
              xnewtys,
            ),
            ty_4,
          )
        })
      let ith0_1 = @kernel.inst_type(xtyal, ith_2)
      let rth0_1 = @kernel.inst_type(xtyal, rth_1)
      let (isoth, rclauses) = prove_inductive_types_isomorphic(n_2)(k_2)(
        (ith0_1, rth0_1),
      )((ith1_1, rth1_1))
      let irth3 = @bool.conj(ith1_1, rth1_1)
      let vtylist = @lib.itlist(
        fn(
          x1167 : @kernel.Term,
          x1168 : List[@kernel.HolType],
        ) -> List[@kernel.HolType] raise {
          (fn(
            x1164 : @kernel.HolType,
          ) -> (List[@kernel.HolType]) -> List[@kernel.HolType] raise {
            fn(x1165 : List[@kernel.HolType]) -> List[@kernel.HolType] {
              @lib.insert(x1164, x1165)
            }
          })(@kernel.type_of(x1167))(x1168)
        },
        @basics.variables(@kernel.concl(irth3)),
        List([]),
      )
      let isoths = @bool.conjuncts_rule(isoth)
      let isotys_1 = isoths.map(fn(
        x1176 : @kernel.Thm,
      ) -> @kernel.HolType raise {
        (fn(x1174 : @kernel.Term) -> @kernel.HolType raise {
          (fn(x1173 : @kernel.Term) -> @kernel.HolType raise {
            (fn(x1171 : @kernel.HolType) -> @kernel.HolType raise {
              (fn(
                x1170 : (String, List[@kernel.HolType]),
              ) -> @kernel.HolType raise {
                @lib.hd(x1170.1)
              })(@kernel.dest_type(x1171))
            })(@kernel.type_of(x1173))
          })(@equal.lhand(x1174))
        })(@kernel.concl(x1176))
      })
      let ctylist = @lib.filter(
        fn(ty_5 : @kernel.HolType) -> Bool {
          isotys_1.any(fn(t_7 : @kernel.HolType) -> Bool {
            @basics.occurs_in(t_7, ty_5)
          })
        },
        vtylist,
      )
      let atylist = @lib.itlist(
        fn(
          x1182 : @kernel.HolType,
          x1183 : List[@kernel.HolType],
        ) -> List[@kernel.HolType] raise {
          (fn(
            x1179 : List[@kernel.HolType],
          ) -> (List[@kernel.HolType]) -> List[@kernel.HolType] raise {
            fn(x1180 : List[@kernel.HolType]) -> List[@kernel.HolType] {
              @lib.union(x1179, x1180)
            }
          })(
            ((x1181 : @kernel.HolType) => {
              @lib.striplist(@basics.dest_fun_ty, x1181)
            })(x1182),
          )(x1183)
        },
        ctylist,
        List([]),
      )
      let isoths_p = @lib.filter(
        fn(ty_6 : @kernel.HolType) -> Bool {
          isotys_1.any(fn(t_8 : @kernel.HolType) -> Bool {
            @basics.occurs_in(t_8, ty_6)
          })
        },
        atylist,
      ).map((x1184 : @kernel.HolType) => lift_type_bijections(isoths, x1184))
      let cisoths = ctylist.map(fn(
        x1188 : @kernel.HolType,
      ) -> @kernel.Thm raise {
        @equal.beta_rule(
          ((x1187 : @kernel.HolType) => lift_type_bijections(isoths_p, x1187))(
            x1188,
          ),
        )
      })
      let uisoths = cisoths.map(iso_usage_rule)
      let visoths = uisoths.map(fn(x1190 : @kernel.Thm) -> @kernel.Thm raise {
        @kernel.assume_rule(@kernel.concl(x1190))
      })
      let irth4 = @lib.itlist(
        @bool.prove_hyp,
        uisoths,
        rewrite_fun_eq_rule(visoths)(irth3),
      )
      let irth5 = @simp.rewrite_rule(
        isoths_p.map(simple_iso_expand_rule).prepend(rclauses),
      )(irth4)
      let irth6 = @lib.repeat(scrub_assumption, irth5)
      let ncjs = @lib.filter(
        fn(t_9 : @kernel.Term) -> Bool raise {
          @basics.strip_comb(
            @kernel.rand(@equal.lhs(@basics.strip_forall(t_9).1)),
          ).1.any(fn(v_2 : @kernel.Term) -> Bool { !@kernel.is_var(v_2) })
        },
        @basics.conjuncts(
          @basics.strip_exists(
            @basics.strip_forall(@kernel.rand(@kernel.concl(irth6))).1,
          ).1,
        ),
      )
      let mk_newcon : @equal.Conv = fn(
        tm_5 : @kernel.Term,
      ) -> @kernel.Thm raise {
        let (vs_2, bod_2) = @basics.strip_forall(tm_5)
        let rdeb = @kernel.rand(@equal.lhs(bod_2))
        let rdef = @basics.list_mk_abs(vs_2, rdeb)
        let newname = match @theory.fresh_internal_name() {
          Some(s) => s
          None => @kernel.dest_var(@basics.genvar(@kernel.bool_ty)).0
        }
        let def_2 = @basics.mk_eq(
          @kernel.mk_var(newname, @kernel.type_of(rdef)),
          rdef,
        )
        let dth = @pair.new_definition(def_2)
        simple_beta_rule(dth)
      }
      let dths = ncjs.map(mk_newcon)
      let (ith6, rth6) = @bool.conj_pair(@simp.pure_rewrite_rule(dths)(irth6))
      (n_2, ith6, rth6)
    }
  }
  define_type_raw_c.set(fn(
    def_3 : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
  ) -> (@kernel.Thm, @kernel.Thm) raise {
    let newtys_1 = def_3.map(fn(
      x1195 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
    ) -> @kernel.HolType {
      x1195.0
    })
    let truecons = @lib.itlist(
      (a : List[_], b) => a.concat(b),
      def_3.map(fn(
        x1204 : (@kernel.HolType, List[(String, List[@kernel.HolType])]),
      ) -> List[String] {
        ((x1202 : List[(String, List[@kernel.HolType])]) => {
          x1202.map(fn(x1201 : (String, List[@kernel.HolType])) -> String {
            x1201.0
          })
        })(x1204.1)
      }),
      List([]),
    )
    let (p_2, ith0_2, rth0_2) = define_type_nested(def_3)
    let (avs_1, etm) = @basics.strip_forall(@kernel.concl(rth0_2))
    let allcls = @basics.conjuncts(@basics.strip_exists(etm).1)
    let relcls = @lib.chop_list(truecons.length(), allcls).0
    let gencons = relcls.map(fn(x1211 : @kernel.Term) -> @kernel.Term raise {
      (fn(x1209 : (List[@kernel.Term], @kernel.Term)) -> @kernel.Term raise {
        (fn(x1207 : @kernel.Term) -> @kernel.Term raise {
          (fn(x1206 : @kernel.Term) -> @kernel.Term raise {
            ((x1205 : @kernel.Term) => @lib.repeat(@kernel.rator, x1205))(
              @kernel.rand(x1206),
            )
          })(@equal.lhand(x1207))
        })(x1209.1)
      })(@basics.strip_forall(x1211))
    })
    let cdefs = @lib.map2(
      fn(s_3 : String, r_1 : @kernel.Term) -> @kernel.Thm raise {
        @equal.sym(
          @pair.new_definition(
            @basics.mk_eq(@kernel.mk_var(s_3, @kernel.type_of(r_1)), r_1),
          ),
        )
      },
      truecons,
      gencons,
    )
    let tavs = @basics.make_args(
      "f",
      List([]),
      avs_1.map(fn(x1214 : @kernel.Term) -> @kernel.HolType {
        @kernel.type_of(x1214)
      }),
    )
    let ith1_2 = @equal.subs(cdefs, ith0_2)
    let rth1_2 = @bool.genl(tavs, @equal.subs(cdefs, @bool.specl(tavs, rth0_2)))
    let retval = (p_2, ith1_2, rth1_2)
    let newentries = newtys_1.map(fn(
      s_4 : @kernel.HolType,
    ) -> (String, (Int64, @kernel.Thm, @kernel.Thm)) raise {
      (@kernel.dest_vartype(s_4), retval)
    })
    {
      @class.inductive_type_store().val = newentries.concat(
        @class.inductive_type_store().val,
      )
      ()
    }
    newentries.each(fn(
      x1216 : (String, (Int64, @kernel.Thm, @kernel.Thm)),
    ) -> Unit raise {
      extend_rectype_net(x1216.0, x1216.1)
    })
    (ith1_2, rth1_2)
  })
}

///|
let define_type_raw_c : @lib.Cell[
  (List[(@kernel.HolType, List[(String, List[@kernel.HolType])])]) -> (
    @kernel.Thm,
    @kernel.Thm,
  ) raise,
] = @lib.Cell::new("define_type_raw")

///|
/// `define_type_raw`
pub fn define_type_raw(
  x : List[(@kernel.HolType, List[(String, List[@kernel.HolType])])],
) -> (@kernel.Thm, @kernel.Thm) raise {
  define_type_raw_c.get()(x)
}

///|
fn[TB] add_id_l(_ : TB) -> String raise {
  match @theory.fresh_internal_name() {
    Some(s) => s
    None => @kernel.dest_var(@basics.genvar(@kernel.bool_ty)).0
  }
}

///|
fn[TA] define_type_basecase_l(
  def : List[(@kernel.HolType, List[(TA, List[@kernel.HolType])])],
) -> (@kernel.Thm, @kernel.Thm) raise {
  let def_p = def.map(fn(
    x1072 : (@kernel.HolType, List[(TA, List[@kernel.HolType])]),
  ) -> (@kernel.HolType, List[(String, List[@kernel.HolType])]) raise {
    let t1073 = ((x1071 : List[(TA, List[@kernel.HolType])]) => {
      x1071.map(fn(
        x1069 : (TA, List[@kernel.HolType]),
      ) -> (String, List[@kernel.HolType]) raise {
        let t1070 = (fn(
          x1068 : List[@kernel.HolType],
        ) -> List[@kernel.HolType] {
          x1068
        })(x1069.1)
        (add_id_l(x1069.0), t1070)
      })
    })(x1072.1)
    ((fn(x1067 : @kernel.HolType) -> @kernel.HolType { x1067 })(x1072.0), t1073)
  })
  define_type_raw_v2(def_p)
}

///|
fn[TC] modify_item_l(
  modify_type : (List[(@kernel.HolType, @kernel.HolType)], @kernel.HolType) -> @kernel.HolType raise,
  alist_1 : List[(@kernel.HolType, @kernel.HolType)],
  x1095 : (TC, List[@kernel.HolType]),
) -> (TC, List[@kernel.HolType]) raise {
  let (s_1, l_1) = x1095
  (s_1, l_1.map((x1096 : @kernel.HolType) => modify_type(alist_1, x1096)))
}

///|
fn[TD, TE] modify_clause_l(
  modify_type : (List[(@kernel.HolType, @kernel.HolType)], @kernel.HolType) -> @kernel.HolType raise,
  alist_2 : List[(@kernel.HolType, @kernel.HolType)],
  x1098 : (TD, List[(TE, List[@kernel.HolType])]),
) -> (TD, List[(TE, List[@kernel.HolType])]) raise {
  let (l_2, lis) = x1098
  (
    l_2,
    lis.map((x1099 : (TE, List[@kernel.HolType])) => {
      ((x1094, x1095) => modify_item_l(modify_type, x1094, x1095))(
        alist_2, x1099,
      )
    }),
  )
}

///|
/// the_inductive_types
fn step_58() -> Unit {
  @theory.the_inductive_types.val = List([
    (
      "list = NIL | CONS A list",
      (thm_store.get("list_INDUCT"), thm_store.get("list_RECURSION")),
    ),
    (
      "option = NONE | SOME A",
      (thm_store.get("option_INDUCT"), thm_store.get("option_RECURSION")),
    ),
    (
      "sum = INL A | INR B",
      (thm_store.get("sum_INDUCT"), thm_store.get("sum_RECURSION")),
    ),
  ])
}

///|
/// `the_inductive_types`
pub fn the_inductive_types() -> Ref[List[(String, (@kernel.Thm, @kernel.Thm))]] {
  @theory.the_inductive_types
}

///|
let unwind_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("UNWIND_CONV")

///|
/// `UNWIND_CONV`
pub fn unwind_conv(x : @kernel.Term) -> @kernel.Thm raise {
  unwind_conv_c.get()(x)
}

///|
let match_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("MATCH_CONV")

///|
/// `MATCH_CONV`
pub fn match_conv(x : @kernel.Term) -> @kernel.Thm raise {
  match_conv_c.get()(x)
}

///|
/// UNWIND_CONV, MATCH_CONV
fn step_59() -> Unit raise {
  let t1234 = @meson.meson_tac(List([]))
  let t1233 = @simp.asm_rewrite_tac(@list.singleton(@class.thm("COND_ID")))
  let t1235 = @tactics.then_tac(
    @tactics.then_tac(
      @class.bool_cases_tac(@term_syntax.parse_term("(p : Bool)")),
      t1233,
    ),
    t1234,
  )
  let pth_0 = @tactics.prove(
    @term_syntax.parse_term(
      "(if existsunique((x : _) => x == (a : _) && (p : Bool)) { select((x : _) => x == a && p) } else { select((x : _) => false) }) == (if p { a } else { select((x : _) => false) })",
    ),
    t1235,
  )
  let t1236 = @meson.meson_tac(List([]))
  let t1237 = @tactics.then_tac(
    @simp.rewrite_tac(
      List([
        @pair.thm("_MATCH"),
        @pair.thm("_SEQPATTERN"),
        @pair.thm("_FUNCTION"),
      ]),
    ),
    t1236,
  )
  let pth_1 = @tactics.prove(
    @term_syntax.parse_term(
      "_MATCH((x : _), _SEQPATTERN((r : (_, _) -> Bool), (s : (_, _) -> Bool))) == (if (∃ y : _, r(x, y)) { _MATCH(x, r) } else { _MATCH(x, s) }) && _FUNCTION(_SEQPATTERN(r, s), x) == (if (∃ y : _, r(x, y)) { _FUNCTION(r, x) } else { _FUNCTION(s, x) })",
    ),
    t1237,
  )
  let t1238 = @meson.meson_tac(List([]))
  let t1239 = @tactics.then_tac(
    @simp.rewrite_tac(
      List([
        @pair.thm("_UNGUARDED_PATTERN"),
        @pair.thm("_GUARDED_PATTERN"),
        @pair.thm("GEQ_DEF"),
      ]),
    ),
    t1238,
  )
  let pth_2 = @tactics.prove(
    @term_syntax.parse_term(
      "(∃ y : _, _UNGUARDED_PATTERN(GEQ((s : _), (t : _)), GEQ((u : _), y))) == (s == t) && (∃ y : _, _GUARDED_PATTERN(GEQ(s, t), (p : Bool), GEQ(u, y))) == (s == t && p)",
    ),
    t1239,
  )
  let t1240 = @simp.rewrite_tac(
    List([@pair.thm("_MATCH"), @pair.thm("_FUNCTION")]),
  )
  let pth_3 = @tactics.prove(
    @term_syntax.parse_term(
      "_MATCH((x : _), (y : _) => (z : _) => (P : (_, _) -> Bool)(y, z)) == (if existsunique((z : _) => P(x, z)) { select((z : _) => P(x, z)) } else { select((x : _) => false) }) && _FUNCTION((y : _) => (z : _) => P(y, z), x) == (if existsunique((z : _) => P(x, z)) { select((z : _) => P(x, z)) } else { select((x : _) => false) })",
    ),
    t1240,
  )
  let t1241 = @meson.meson_tac(List([]))
  let t1242 = @tactics.then_tac(
    @simp.rewrite_tac(
      List([
        @pair.thm("_UNGUARDED_PATTERN"),
        @pair.thm("_GUARDED_PATTERN"),
        @pair.thm("GEQ_DEF"),
      ]),
    ),
    t1241,
  )
  let pth_4 = @tactics.prove(
    @term_syntax.parse_term(
      "_UNGUARDED_PATTERN(GEQ((s : _), (t : _)), GEQ((u : _), (y : _))) == (y == u && s == t) && _GUARDED_PATTERN(GEQ(s, t), (p : Bool), GEQ(u, y)) == (y == u && s == t && p)",
    ),
    t1242,
  )
  let t1243 = @meson.meson_tac(List([]))
  let pth_5 = @tactics.prove(
    @term_syntax.parse_term(
      "(if existsunique((z : _) => z == (k : _)) { select((z : _) => z == k) } else { select((x : _) => false) }) == k",
    ),
    t1243,
  )
  fn inside_exists_conv(
    conv : @equal.Conv,
    tm : @kernel.Term,
  ) -> @kernel.Thm raise {
    if @basics.is_exists(tm) {
      @equal.binder_conv((x1246 : @kernel.Term) => {
        inside_exists_conv(conv, x1246)
      })(tm)
    } else {
      conv(tm)
    }
  }
  let econv : @equal.Conv = @simp.rewr_conv(@theorems.thm("SWAP_EXISTS_THM"))
  fn conv_1(bc : @equal.Conv, tm_1 : @kernel.Term) -> @kernel.Thm raise {
    @equal.thenc(
      econv,
      @equal.binder_conv((x1249 : @kernel.Term) => conv_1(bc, x1249)),
    )(tm_1) catch {
      Failure(_) => bc(tm_1)
      e => raise e
    }
  }
  let push_exists_conv : (@equal.Conv) -> @equal.Conv raise = fn(
    x1250 : @equal.Conv,
  ) -> @equal.Conv {
    fn(x1251 : @kernel.Term) -> @kernel.Thm raise { conv_1(x1250, x1251) }
  }
  let t1255 = @canon.assoc_conv(@theorems.thm("CONJ_ASSOC"))
  let conv2 : @equal.Conv = @equal.thenc(
    @simp.gen_rewrite_conv(
      @equal.depth_conv,
      List([@theorems.thm("AND_CLAUSES"), @theorems.thm("OR_CLAUSES")]),
    ),
    t1255,
  )
  let break_cons_conv : @equal.Conv = fn(
    tm_2 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let conv0 : @equal.Conv = @equal.top_sweep_conv(
      @simp.rewrites_conv(basic_rectype_net().val),
    )
    let conv1 : @equal.Conv = if @basics.is_conj(tm_2) {
      @equal.land_conv(conv0)
    } else {
      conv0
    }
    @equal.thenc(conv1, conv2)(tm_2)
  }
  let t1258 = @bool.eqt_intro(
    @equal.gsym(@bool.spec_all(@theorems.thm("EXISTS_REFL"))),
  )
  let baseconv : @equal.Conv = @simp.gen_rewrite_conv(
    fn(x1257 : @equal.Conv) -> @equal.Conv { x1257 },
    List([
      @theorems.thm("UNWIND_THM1"),
      @theorems.thm("UNWIND_THM2"),
      @bool.eqt_intro(@bool.spec_all(@theorems.thm("EXISTS_REFL"))),
      t1258,
    ]),
  )
  fn unwind_conv(tm_3 : @kernel.Term) -> @kernel.Thm raise {
    let (evs, bod) = @basics.strip_exists(tm_3)
    let eqs = @basics.conjuncts(bod)
    try {
      let eq = @lib.find(
        fn(tm_4 : @kernel.Term) -> Bool raise {
          if @basics.is_eq(tm_4) {
            let (l, r) = @kernel.dest_eq(tm_4)
            (evs.contains(l) && !@basics.free_in(l, r)) ||
            (evs.contains(r) && !@basics.free_in(r, l))
          } else {
            false
          }
        },
        eqs,
      )
      let (l_1, r_1) = @kernel.dest_eq(eq)
      let v = if evs.contains(l_1) && !@basics.free_in(l_1, r_1) {
        l_1
      } else {
        r_1
      }
      let cjs_p = @lib.subtract(eqs, @list.singleton(eq)).prepend(eq)
      let t1261 = 1L + Int32::to_int64(@lib.index(v, evs.rev()))
      let n = Int32::to_int64(evs.length()) - t1261
      let th1 = @canon.conj_aci_rule(
        @basics.mk_eq(bod, @bool.list_mk_conj(cjs_p)),
      )
      let th2 = @lib.itlist(@drule.mk_exists_rule, evs, th1)
      let t1265 = @kernel.rand(@kernel.concl(th2))
      let t1266 = push_exists_conv(baseconv)
      let th3 = @lib.funpow(@lib.int64_to_int(n), @equal.binder_conv, t1266)(
        t1265,
      )
      let t1267 = @kernel.trans(th2, th3)
      @equal.conv_rule(@equal.rand_conv(unwind_conv), t1267)
    } catch {
      Failure(_) => @kernel.refl(tm_3)
      e => raise e
    }
  }
  let unwind_conv_1 : @equal.Conv = unwind_conv
  let t1278 = @simp.gen_rewrite_conv(
    @equal.depth_conv,
    @list.singleton(@theorems.thm("EXISTS_SIMP")),
  )
  let t1274 = @simp.gen_rewrite_conv(
    @equal.depth_conv,
    List([
      @bool.eqt_intro(@bool.spec_all(@theorems.thm("EQ_REFL"))),
      @theorems.thm("AND_CLAUSES"),
    ]),
  )
  let t1270 = push_exists_conv(
    @equal.thenc(
      @simp.gen_rewrite_conv(
        fn(x1269 : @equal.Conv) -> @equal.Conv { x1269 },
        @list.singleton(pth_2),
      ),
      break_cons_conv,
    ),
  )
  let t1279 = @equal.rator_conv(
    @equal.land_conv(
      @equal.thenc(
        @equal.thenc(
          @equal.thenc(
            @equal.thenc(
              @equal.binder_conv(
                @equal.thenc(
                  @equal.rator_conv(@equal.beta_conv),
                  @equal.beta_conv,
                ),
              ),
              t1270,
            ),
            unwind_conv_1,
          ),
          t1274,
        ),
        t1278,
      ),
    ),
  )
  let match_seqpattern_conv : @equal.Conv = @equal.thenc(
    @simp.gen_rewrite_conv(
      fn(x1268 : @equal.Conv) -> @equal.Conv { x1268 },
      @list.singleton(pth_1),
    ),
    t1279,
  )
  let match_onepattern_conv : @equal.Conv = fn(
    tm_5 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let th1_1 = @simp.gen_rewrite_conv(
      fn(x1281 : @equal.Conv) -> @equal.Conv { x1281 },
      @list.singleton(pth_3),
    )(tm_5)
    let tm_p = @basics.body(
      @kernel.rand(@equal.lhand(@kernel.rand(@kernel.concl(th1_1)))),
    )
    let t1293 = @simp.gen_rewrite_conv(
      @equal.depth_conv,
      @list.singleton(@theorems.thm("EXISTS_SIMP")),
    )
    let t1289 = @simp.gen_rewrite_conv(
      @equal.depth_conv,
      List([
        @bool.eqt_intro(@bool.spec_all(@theorems.thm("EQ_REFL"))),
        @theorems.thm("AND_CLAUSES"),
      ]),
    )
    let t1283 = @equal.rand_conv(break_cons_conv)
    let t1284 = @equal.thenc(
      @simp.gen_rewrite_conv(
        fn(x1282 : @equal.Conv) -> @equal.Conv { x1282 },
        @list.singleton(pth_4),
      ),
      t1283,
    )
    let th2_1 = @equal.thenc(
      @equal.thenc(
        @equal.thenc(
          (x1285 : @kernel.Term) => inside_exists_conv(t1284, x1285),
          unwind_conv_1,
        ),
        t1289,
      ),
      t1293,
    )(tm_p)
    let conv_2 : @equal.Conv = fn(tm_6 : @kernel.Term) -> @kernel.Thm raise {
      if tm_6 == @equal.lhand(@kernel.concl(th2_1)) {
        th2_1
      } else {
        @lib.failure()
      }
    }
    let t1295 = @equal.binder_conv(conv_2)
    @equal.conv_rule(
      @equal.rand_conv(
        @equal.rator_conv(
          @equal.comb2_conv(@equal.rand_conv(@equal.binder_conv(conv_2)), t1295),
        ),
      ),
      th1_1,
    )
  }
  let match_seqpattern_conv_triv : @equal.Conv = @equal.thenc(
    match_seqpattern_conv,
    @simp.gen_rewrite_conv(
      fn(x1296 : @equal.Conv) -> @equal.Conv { x1296 },
      @list.singleton(@class.thm("COND_CLAUSES")),
    ),
  )
  let match_seqpattern_conv_gen : @equal.Conv = @equal.thenc(
    match_seqpattern_conv,
    @simp.gen_rewrite_conv(
      @equal.try_conv,
      @list.singleton(@class.thm("COND_CLAUSES")),
    ),
  )
  let match_onepattern_conv_triv : @equal.Conv = @equal.thenc(
    match_onepattern_conv,
    @simp.gen_rewrite_conv(
      fn(x1300 : @equal.Conv) -> @equal.Conv { x1300 },
      @list.singleton(pth_5),
    ),
  )
  let match_onepattern_conv_gen : @equal.Conv = @equal.thenc(
    match_onepattern_conv,
    @simp.gen_rewrite_conv(@equal.try_conv, List([pth_0, pth_5])),
  )
  let t1305 = (
    "FUN_ONEPATTERN_CONV",
    (
      @term_syntax.parse_term(
        "_FUNCTION((y : _) => (z : _) => (P : (_, _) -> Bool)(y, z), (x : _))",
      ),
      match_onepattern_conv_triv,
    ),
  )
  let t1306 = (
    "MATCH_ONEPATTERN_CONV",
    (
      @term_syntax.parse_term(
        "_MATCH((x : _), (y : _) => (z : _) => (P : (_, _) -> Bool)(y, z))",
      ),
      match_onepattern_conv_triv,
    ),
  )
  let t1307 = (
    "FUN_SEQPATTERN_CONV",
    (
      @term_syntax.parse_term(
        "_FUNCTION(_SEQPATTERN((r : (_, _) -> Bool), (s : (_, _) -> Bool)), (x : _))",
      ),
      match_seqpattern_conv_triv,
    ),
  )
  List([
    (
      "MATCH_SEQPATTERN_CONV",
      (
        @term_syntax.parse_term(
          "_MATCH((x : _), _SEQPATTERN((r : (_, _) -> Bool), (s : (_, _) -> Bool)))",
        ),
        match_seqpattern_conv_triv,
      ),
    ),
    t1307,
    t1306,
    t1305,
  ]).each(fn(x1304 : (String, (@kernel.Term, @equal.Conv))) -> Unit raise {
    @simp.extend_basic_convs(x1304.0, x1304.1)
  })
  let t1308 = @equal.orelsec(
    match_seqpattern_conv_gen, match_onepattern_conv_gen,
  )
  let (unwind_conv_2, match_conv) = (@equal.changed_conv(unwind_conv_1), t1308)
  unwind_conv_c.set(unwind_conv_2)
  match_conv_c.set(match_conv)
}

///|
/// FORALL_UNWIND_CONV
fn step_60() -> Unit raise {
  let econv : @equal.Conv = @simp.rewr_conv(@theorems.thm("SWAP_FORALL_THM"))
  fn conv(bc : @equal.Conv, tm : @kernel.Term) -> @kernel.Thm raise {
    @equal.thenc(
      econv,
      @equal.binder_conv((x1311 : @kernel.Term) => conv(bc, x1311)),
    )(tm) catch {
      Failure(_) => bc(tm)
      e => raise e
    }
  }
  let push_forall_conv : (@equal.Conv) -> @equal.Conv raise = fn(
    x1312 : @equal.Conv,
  ) -> @equal.Conv {
    fn(x1313 : @kernel.Term) -> @kernel.Thm raise { conv(x1312, x1313) }
  }
  let t1315 = @meson.meson(
    List([]),
    @term_syntax.parse_term(
      "(∀ x : _, (a : _) == x → (q : (_) -> Bool)(x)) == q(a)",
    ),
  )
  let t1316 = @meson.meson(
    List([]),
    @term_syntax.parse_term(
      "(∀ x : _, x == (a : _) → (q : (_) -> Bool)(x)) == q(a)",
    ),
  )
  let t1317 = @meson.meson(
    List([]),
    @term_syntax.parse_term(
      "(∀ x : _, (a : _) == x && (p : (_) -> Bool)(x) → (q : (_) -> Bool)(x)) == (p(a) → q(a))",
    ),
  )
  let baseconv : @equal.Conv = @simp.gen_rewrite_conv(
    fn(x1314 : @equal.Conv) -> @equal.Conv { x1314 },
    List([
      @meson.meson(
        List([]),
        @term_syntax.parse_term(
          "(∀ x : _, x == (a : _) && (p : (_) -> Bool)(x) → (q : (_) -> Bool)(x)) == (p(a) → q(a))",
        ),
      ),
      t1317,
      t1316,
      t1315,
    ]),
  )
  fn forall_unwind_conv_1(tm_1 : @kernel.Term) -> @kernel.Thm raise {
    try {
      let (avs, bod) = @basics.strip_forall(tm_1)
      let (ant, con) = @basics.dest_imp(bod)
      let eqs = @basics.conjuncts(ant)
      let eq = @lib.find(
        fn(tm_2 : @kernel.Term) -> Bool raise {
          if @basics.is_eq(tm_2) {
            let (l, r) = @kernel.dest_eq(tm_2)
            (avs.contains(l) && !@basics.free_in(l, r)) ||
            (avs.contains(r) && !@basics.free_in(r, l))
          } else {
            false
          }
        },
        eqs,
      )
      let (l_1, r_1) = @kernel.dest_eq(eq)
      let v = if avs.contains(l_1) && !@basics.free_in(l_1, r_1) {
        l_1
      } else {
        r_1
      }
      let cjs_p = @lib.subtract(eqs, @list.singleton(eq)).prepend(eq)
      let t1320 = 1L + Int32::to_int64(@lib.index(v, avs.rev()))
      let n = Int32::to_int64(avs.length()) - t1320
      let th1 = @canon.conj_aci_rule(
        @basics.mk_eq(ant, @bool.list_mk_conj(cjs_p)),
      )
      let th2 = @equal.ap_thm(
        @equal.ap_term(@kernel.rator(@kernel.rator(bod)), th1),
        con,
      )
      let th3 = @lib.itlist(@drule.mk_forall_rule, avs, th2)
      let t1324 = @kernel.rand(@kernel.concl(th3))
      let t1325 = push_forall_conv(baseconv)
      let th4 = @lib.funpow(@lib.int64_to_int(n), @equal.binder_conv, t1325)(
        t1324,
      )
      let t1326 = @kernel.trans(th3, th4)
      @equal.conv_rule(@equal.rand_conv(forall_unwind_conv_1), t1326)
    } catch {
      Failure(_) => @kernel.refl(tm_1)
      e => raise e
    }
  }
  forall_unwind_conv_c.set(forall_unwind_conv_1)
}

///|
let forall_unwind_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "FORALL_UNWIND_CONV",
)

///|
/// `FORALL_UNWIND_CONV`
pub fn forall_unwind_conv(x : @kernel.Term) -> @kernel.Thm raise {
  forall_unwind_conv_c.get()(x)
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
  step_46()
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
}
