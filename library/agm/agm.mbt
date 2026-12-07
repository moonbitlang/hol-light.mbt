// Translated from upstream Library/agm.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/agm")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Library/agm.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// FORALL_2
fn step_2() -> Unit raise {
  let t1 = @meson.meson_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("(1 <= (i : Num) && i <= 2) == (i == 1 || i == 2)"),
      ),
    ]),
  )
  thm_store.set("FORALL_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ i : Num, 1 <= i && i <= 2 → P(i)) == (P(1) && P(2))"),
      t1,
    ),
  )
}

///|
/// NUMSEG_2
fn step_3() -> Unit raise {
  let t2 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @sets.thm("EXTENSION"),
        @sets.thm("IN_INSERT"),
        @sets.thm("NOT_IN_EMPTY"),
        @iterate.thm("IN_NUMSEG"),
      ]),
    ),
    @int.arith_tac,
  )
  thm_store.set("NUMSEG_2", @tactics.prove(@term_syntax.parse_term("op_dot_dot(1, 2) == {1, 2}"), t2))
}

///|
/// AGM_2
fn step_4() -> Unit raise {
  let t3 = @simp.rewrite_tac(
    @list.List([
      @realarith.thm("REAL_LE_SQUARE"),
      @calc_rat.real_arith(
        @term_syntax.parse_term("((x : Real) * (y : Real) <= pow((x + y) / real_of_num(2), 2)) == (real_of_num(0) <= (x - y) * (x - y))"),
      ),
    ]),
  )
  thm_store.set("AGM_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ y : Real, x * y <= pow((x + y) / real_of_num(2), 2)"),
      t3,
    ),
  )
}

///|
/// SUM_SPLIT_2
fn step_5() -> Unit raise {
  let t4 = @simp.simp_tac(
    @list.List([
      @arith.thm("MULT_2"),
      @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1")),
      @iterate.thm("SUM_ADD_SPLIT"),
    ]),
  )
  thm_store.set("SUM_SPLIT_2",
    @tactics.prove(
      @term_syntax.parse_term("sum(op_dot_dot(1, 2 * (n : Num)), (f : (Num) -> Real)) == sum(op_dot_dot(1, n), f) + sum(op_dot_dot(n + 1, 2 * n), f)"),
      t4,
    ),
  )
}

///|
/// PRODUCT_SPLIT_2
fn step_6() -> Unit raise {
  let t5 = @simp.simp_tac(
    @list.List([
      @arith.thm("MULT_2"),
      @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1")),
      @products.thm("PRODUCT_ADD_SPLIT"),
    ]),
  )
  thm_store.set("PRODUCT_SPLIT_2",
    @tactics.prove(
      @term_syntax.parse_term("product(op_dot_dot(1, 2 * (n : Num)), (f : (Num) -> Real)) == product(op_dot_dot(1, n), f) * product(op_dot_dot(n + 1, 2 * n), f)"),
      t5,
    ),
  )
}

///|
/// CAUCHY_INDUCT
fn step_7() -> Unit raise {
  let t27 = @int.arith_rule(@term_syntax.parse_term("SUC(2 * (m : Num)) + 1 == 2 * (m + 1)"))
  let t28 = @meson.asm_meson_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("SUC(2 * (m : Num)) == 1 || m + 1 < SUC(2 * m)"),
      ),
      t27,
    ]),
  )
  let t26 = @simp.simp_tac(
    @list.List([@arith.thm("ODD_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t23 = @simp.gen_rewrite_rule(
    fn(
      x22 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x22
    },
    @list.List([@arith.thm("NOT_EVEN")]),
  )
  let t25 = @tactics.first_x_assum(fn(
    x24 : @kernel.Thm,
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
      x19 : @kernel.Thm,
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
      let s20 = @tactics.mp_tac(x19)
      fn(
        x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s20(x21)
      }
    })(t23(x24))
  })
  let t17 = @meson.asm_meson_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) == 0 || n < 2 * n"))]),
  )
  let t15 = @simp.gen_rewrite_rule(
    fn(
      x14 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x14
    },
    @list.List([@arith.thm("EVEN_EXISTS")]),
  )
  let t18 = @list.List([
    @tactics.then_tac(
      @tactics.first_x_assum(fn(
        x16 : @kernel.Thm,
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
          x11 : @kernel.Thm,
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
          let s12 = @tactics.mp_tac(x11)
          fn(
            x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s12(x13)
          }
        })(t15(x16))
      }),
      t17,
    ),
    @tactics.all_tac,
  ])
  let t10 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t9 = @list.List([
    @meson.asm_meson_tac(
      @list.List([
        @int.arith_rule(@term_syntax.parse_term("1 == 0 + 1 && 2 == 1 + 1")),
      ]),
    ),
    @tactics.all_tac,
  ])
  let t8 = @tactics.subgoal_then(
    @term_syntax.parse_term("(P : (Num) -> Bool)(0) && P(1)"),
    @tactics.strip_assume_tac,
  )
  let t7 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t6 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t29 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac),
                      t6,
                    ),
                    t7,
                  ),
                  @tactics.disch_tac,
                ),
                t8,
              ),
              t9,
            ),
            t10,
          ),
          t18,
        ),
        t25,
      ),
      t26,
    ),
    t28,
  )
  thm_store.set("CAUCHY_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, P(2) && (∀ n : Num, P(n) → P(2 * n)) && (∀ n : Num, P(n + 1) → P(n)) → (∀ n : Num, P(n))"),
      t29,
    ),
  )
}

///|
/// AGM
fn step_8() -> Unit raise {
  let t141 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")),
      @calc_int.thm("REAL_MUL_RZERO"),
      @realax.thm("REAL_LE_REFL"),
    ]),
  )
  let t140 = @simp.asm_rewrite_tac(
    @list.List([
      @realax.thm("real_pow"),
      @calc_int.thm("REAL_MUL_LZERO"),
      @products.thm("PRODUCT_CLAUSES_NUMSEG"),
    ]),
  )
  let t139 = @tactics.disch_then(
    @tactics.choose_then(fn(
      x136 : @kernel.Thm,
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
      let s137 = @tactics.subst_all_tac(x136)
      fn(
        x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s137(x138)
      }
    }),
  )
  let t135 = @simp.rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))]),
  )
  let t132 = @simp.gen_rewrite_rule(
    fn(
      x131 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x131
    },
    @list.List([@arith.thm("LE_EXISTS")]),
  )
  let t134 = @tactics.first_x_assum(fn(
    x133 : @kernel.Thm,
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
      x128 : @kernel.Thm,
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
      let s129 = @tactics.mp_tac(x128)
      fn(
        x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s129(x130)
      }
    })(t132(x133))
  })
  let t127 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t123 = @term_syntax.parse_term("(n : Num)")
  let t126 = @tactics.disch_then(fn(
    x125 : @kernel.Thm,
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
      x120 : @kernel.Thm,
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
      let s121 = @tactics.mp_tac(x120)
      fn(
        x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s121(x122)
      }
    })(((x124 : @kernel.Thm) => @bool.spec(t123, x124))(x125))
  })
  let t119 = @simp.asm_simp_tac(@list.List([]))
  let t116 = @term_syntax.parse_term("(n : Num)")
  let t117 = @term_syntax.parse_term("1")
  let t118 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t117, t116]),
      @iterate.thm("SUM_POS_EQ_0_NUMSEG"),
    ),
  )
  let t115 = @tactics.disch_then(fn(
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
  let t113 = @simp.asm_simp_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → !(n == 0)"))]),
  )
  let t112 = @simp.rewrite_tac(
    @list.List([
      @realax.thm("real_div"),
      @realarith.thm("REAL_ENTIRE"),
      @real.thm("REAL_INV_EQ_0"),
      @realax.thm("REAL_OF_NUM_EQ"),
    ]),
  )
  let t111 = @simp.expand_tac("A")
  let t109 = @simp.asm_simp_tac(
    @list.List([
      @iterate.thm("SUM_POS_LE"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  let t108 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t107 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t106 = @simp.expand_tac("A")
  let t105 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t104 = @equal.gsym(@realarith.thm("REAL_NOT_LT"))
  let t110 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.asm_rewrite_tac(
                @list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM")), t104]),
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
    @tactics.all_tac,
  ])
  let t103 = @tactics.subgoal_then(@term_syntax.parse_term("(A : Real) == real_of_num(0)"), fn(
    x100 : @kernel.Thm,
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
    let s101 = @tactics.mp_tac(x100)
    fn(
      x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s101(x102)
    }
  })
  let t99 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ")]))
  let t98 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (A : Real)"))
  let t97 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t96 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t94 = @calc_rat.real_field(
    @term_syntax.parse_term("real_of_num(1) <= real_of_num((n : Num)) → ((s : Real) + s / real_of_num(n)) / (real_of_num(n) + real_of_num(1)) == s / real_of_num(n)"),
  )
  let t95 = @simp.simp_tac(
    @list.List([
      @realax.thm("REAL_OF_NUM_LE"),
      @kernel.assume_rule(@term_syntax.parse_term("1 <= (n : Num)")),
      t94,
    ]),
  )
  let t93 = @simp.expand_tac("A")
  let t92 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]),
  )
  let t91 = @simp.simp_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num)) && !(SUC(n) <= n)")),
    ]),
  )
  let t90 = @simp.simp_tac(
    @list.List([
      @equal.gsym(@arith.thm("ADD1")),
      @products.thm("PRODUCT_CLAUSES_NUMSEG"),
      @iterate.thm("SUM_CLAUSES_NUMSEG"),
    ]),
  )
  let t89 = @simp.abbrev_tac(@term_syntax.parse_term("(A : Real) == sum(op_dot_dot(1, (n : Num)), (a : (Num) -> Real)) / real_of_num(n)"))
  let t87 = @simp.asm_simp_tac(
    @list.List([
      @iterate.thm("SUM_POS_LE"),
      @iterate.thm("FINITE_NUMSEG"),
      @iterate.thm("IN_NUMSEG"),
    ]),
  )
  let t86 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t85 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t84 = @simp.asm_simp_tac(@list.List([]))
  let t88 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.strip_tac),
              @class.cond_cases_tac,
            ),
            t84,
          ),
          t85,
        ),
        t86,
      ),
      t87,
    ),
    @tactics.all_tac,
  ])
  let t83 = @simp.rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1"))]),
  )
  let t79 = @term_syntax.parse_term("(i : Num) => if i <= (n : Num) { (a : (Num) -> Real)(i) } else { sum(op_dot_dot(1, n), a) / real_of_num(n) }")
  let t82 = @tactics.first_x_assum(fn(
    x81 : @kernel.Thm,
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
      x76 : @kernel.Thm,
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
      let s77 = @tactics.mp_tac(x76)
      fn(
        x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s77(x78)
      }
    })(((x80 : @kernel.Thm) => @bool.spec(t79, x80))(x81))
  })
  let t75 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : (Num) -> Real)"))
  let t142 = @tactics.then_tac(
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
                                                        @tactics.thenl(
                                                          @tactics.then_tac(
                                                            @tactics.then_tac(
                                                              @tactics.then_tac(
                                                                @tactics.then_tac(
                                                                  @tactics.then_tac(
                                                                    @tactics.then_tac(
                                                                      @tactics.x_gen_tac(
                                                                        @term_syntax.parse_term("(n : Num)"),
                                                                      ),
                                                                      @tactics.disch_tac,
                                                                    ),
                                                                    t75,
                                                                  ),
                                                                  @tactics.strip_tac,
                                                                ),
                                                                t82,
                                                              ),
                                                              t83,
                                                            ),
                                                            @tactics.ants_tac,
                                                          ),
                                                          t88,
                                                        ),
                                                        t89,
                                                      ),
                                                      t90,
                                                    ),
                                                    t91,
                                                  ),
                                                  t92,
                                                ),
                                                t93,
                                              ),
                                              t95,
                                            ),
                                            t96,
                                          ),
                                          t97,
                                        ),
                                        t98,
                                      ),
                                      t99,
                                    ),
                                    t103,
                                  ),
                                  t110,
                                ),
                                t111,
                              ),
                              t112,
                            ),
                            t113,
                          ),
                          @tactics.disch_tac,
                        ),
                        t115,
                      ),
                      t118,
                    ),
                    t119,
                  ),
                  t126,
                ),
                t127,
              ),
              @tactics.disch_tac,
            ),
            t134,
          ),
          t135,
        ),
        t139,
      ),
      t140,
    ),
    t141,
  )
  let t74 = @tactics.pop_assum_list(fn(
    x73 : @list.List[@kernel.Thm],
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
      x69 : @kernel.Thm,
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
      let s70 = @tactics.mp_tac(x69)
      fn(
        x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s70(x71)
      }
    })(
      ((x72 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x72))(x73),
    )
  })
  let t68 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t67 = @tactics.repeat_tac(@tactics.strip_tac)
  let t66 = @simp.rewrite_tac(
    @list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  let t65 = @tactics.match_mp_tac(@iterate.thm("SUM_POS_LE"))
  let t64 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t63 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t62 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t61 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realax.thm("real_div")), thm_store.get("AGM_2")]),
  )
  let t60 = @simp.rewrite_tac(
    @list.List([
      @calc_rat.real_arith(
        @term_syntax.parse_term("((x : Real) + (y : Real)) * ((a : Real) * (b : Real)) == (x * a + y * a) * b"),
      ),
    ]),
  )
  let t59 = @simp.rewrite_tac(
    @list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL")]),
  )
  let t58 = @tactics.subst1_tac(
    @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * real_of_num((n : Num)) == real_of_num(n) * real_of_num(2)")),
  )
  let t57 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]),
  )
  let t56 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE2"))
  let t54 = @equal.gsym(@real.thm("REAL_POW_POW"))
  let t55 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@real.thm("REAL_POW_MUL")), t54]),
  )
  let t47 = @int.arith_rule(@term_syntax.parse_term("1 <= 2 * (n : Num) → 1 <= n"))
  let t48 = @meson.asm_meson_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("1 <= (i : Num) && i <= (n : Num) → 1 <= i + n && i + n <= 2 * n"),
      ),
      t47,
    ]),
  )
  let t46 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t45 = @simp.rewrite_tac(
    @list.List([@products.thm("PRODUCT_OFFSET"), @iterate.thm("SUM_OFFSET")]),
  )
  let t44 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_2")]))
  let t49 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")])),
          t44,
        ),
        t45,
      ),
      t46,
    ),
    t48,
  )
  let t43 = @meson.asm_meson_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 <= (i : Num) → 1 <= i"))]),
  )
  let t42 = @simp.rewrite_tac(
    @list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  let t50 = @tactics.then_tac(
    @tactics.then_tac(@tactics.match_mp_tac(@products.thm("PRODUCT_POS_LE")), t42),
    t43,
  )
  let t40 = @int.arith_rule(@term_syntax.parse_term("1 <= 2 * (n : Num) → 1 <= n"))
  let t41 = @meson.asm_meson_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= 2 * n")),
      t40,
    ]),
  )
  let t51 = @tactics.then_tac(
    @tactics.first_x_assum(@tactics.match_mp_tac),
    t41,
  )
  let t39 = @meson.asm_meson_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= 2 * n"))]),
  )
  let t38 = @simp.rewrite_tac(
    @list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]),
  )
  let t52 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(@products.thm("PRODUCT_POS_LE")), t38),
      t39,
    ),
    t51,
    t50,
    t49,
  ])
  let t37 = @tactics.repeat_tac(@tactics.conj_tac)
  let t53 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_MUL2")), t37),
      t52,
    ),
    @tactics.all_tac,
  ])
  let t36 = @tactics.exists_tac(
    @term_syntax.parse_term("pow(sum(op_dot_dot(1, (n : Num)), (a : (Num) -> Real)) / real_of_num(n), n) * pow(sum(op_dot_dot(n + 1, 2 * n), a) / real_of_num(n), n)"),
  )
  let t35 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t34 = @simp.rewrite_tac(@list.List([thm_store.get("SUM_SPLIT_2"), thm_store.get("PRODUCT_SPLIT_2")]))
  let t33 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : (Num) -> Real)"))
  let t143 = @tactics.then_tac(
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
                                    @tactics.thenl(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.then_tac(
                                            @tactics.then_tac(
                                              @tactics.then_tac(
                                                @tactics.then_tac(
                                                  @tactics.then_tac(
                                                    @tactics.x_gen_tac(
                                                      @term_syntax.parse_term("(n : Num)"),
                                                    ),
                                                    @tactics.disch_tac,
                                                  ),
                                                  t33,
                                                ),
                                                @tactics.strip_tac,
                                              ),
                                              t34,
                                            ),
                                            t35,
                                          ),
                                          t36,
                                        ),
                                        @tactics.conj_tac,
                                      ),
                                      t53,
                                    ),
                                    t55,
                                  ),
                                  t56,
                                ),
                                t57,
                              ),
                              t58,
                            ),
                            t59,
                          ),
                          t60,
                        ),
                        t61,
                      ),
                      t62,
                    ),
                    @tactics.conj_tac,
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
      t74,
    ),
    @int.arith_tac,
  )
  let t32 = @simp.rewrite_tac(@list.List([thm_store.get("AGM_2")]))
  let t31 = @simp.simp_tac(
    @list.List([
      @iterate.thm("SUM_CLAUSES"),
      @iterate.thm("PRODUCT_CLAUSES"),
      @sets.thm("FINITE_RULES"),
      @sets.thm("IN_INSERT"),
      @sets.thm("NOT_IN_EMPTY"),
      @calc_num.thm("ARITH"),
      @realarith.thm("REAL_MUL_RID"),
      @calc_int.thm("REAL_ADD_RID"),
    ]),
  )
  let t144 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([thm_store.get("FORALL_2"), thm_store.get("NUMSEG_2")])),
        t31,
      ),
      t32,
    ),
    t143,
    t142,
  ])
  let t30 = @tactics.repeat_tac(@tactics.conj_tac)
  let t145 = @tactics.thenl(
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CAUCHY_INDUCT")), t30),
    t144,
  )
  thm_store.set("AGM",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ a : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n → real_of_num(0) <= a(i)) → product(op_dot_dot(1, n), a) <= pow(sum(op_dot_dot(1, n), a) / real_of_num(n), n)"),
      t145,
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
}
