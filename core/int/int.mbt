// Translated from upstream int.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("int")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// integer
fn step_1() -> Unit raise {
  thm_store.set("integer",
    @pair.new_definition(@term_syntax.parse_term("(integer : (Real) -> Bool)((x : Real)) == (∃ n : Num, abs(x) == real_of_num(n))")),
  )
}

///|
/// is_int
fn step_2() -> Unit raise {
  let t1 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([thm_store.get("integer")])),
        @tactics.ap_term_tac,
      ),
      @tactics.abs_tac,
    ),
    @calc_rat.real_arith_tac,
  )
  thm_store.set("is_int",
    @tactics.prove(
      @term_syntax.parse_term("integer((x : Real)) == (∃ n : Num, x == real_of_num(n) || x == -real_of_num(n))"),
      t1,
    ),
  )
}

///|
/// int_tybij
fn step_3() -> Unit raise {
  let t2 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("is_int"),
      @realax.thm("REAL_OF_NUM_EQ"),
      @theorems.thm("EXISTS_OR_THM"),
      @equal.gsym(@theorems.thm("EXISTS_REFL")),
    ]),
  )
  let t3 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t2)
  thm_store.set("int_tybij",
    @class.new_type_definition(
      "int",
      ("int_of_real", "real_of_int"),
      @tactics.prove(@term_syntax.parse_term("∃ x : Real, integer(x)"), t3),
    ),
  )
}

///|
/// int_abstr, int_rep
fn step_4() -> Unit raise {
  let t4 = @bool.spec_all(@bool.conjunct2(thm_store.get("int_tybij")))
  let (int_abstr, int_rep) = (@bool.spec_all(@bool.conjunct1(thm_store.get("int_tybij"))), t4)
  thm_store.set("int_abstr", int_abstr)
  thm_store.set("int_rep", int_rep)
}

///|
/// dest_int_rep
fn step_5() -> Unit raise {
  let t5 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("is_int")), thm_store.get("int_rep"), thm_store.get("int_abstr")]),
  )
  thm_store.set("dest_int_rep",
    @tactics.prove(
      @term_syntax.parse_term("∀ i : Int, ∃ n : Num, real_of_int(i) == real_of_num(n) || real_of_int(i) == -real_of_num(n)"),
      t5,
    ),
  )
}

///|
/// INTEGER_REAL_OF_INT
fn step_6() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([thm_store.get("int_tybij")]))
  thm_store.set("INTEGER_REAL_OF_INT",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, integer(real_of_int(x))"), t6),
  )
}

///|
/// int_eq
fn step_7() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([thm_store.get("int_abstr")]))
  let t11 = @term_syntax.parse_term("int_of_real")
  let t14 = @tactics.pop_assum(fn(
    x13 : @kernel.Thm,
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
      x8 : @kernel.Thm,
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
      let s9 = @tactics.mp_tac(x8)
      fn(
        x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s9(x10)
      }
    })(((x12 : @kernel.Thm) => @equal.ap_term(t11, x12))(x13))
  })
  let t7 = @simp.asm_rewrite_tac(@list.List([]))
  let t16 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.eq_tac,
          ),
          @tactics.disch_tac,
        ),
        t7,
      ),
      t14,
    ),
    t15,
  )
  thm_store.set("int_eq",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, (x == y) == (real_of_int(x) == real_of_int(y))"),
      t16,
    ),
  )
}

///|
/// int.ml:61
fn step_8() -> Unit raise {
  let t18 = ("&", @term_syntax.parse_term("(int_of_num : (Num) -> Int)"))
  let t19 = ("min", @term_syntax.parse_term("(int_min : (Int, Int) -> Int)"))
  let t20 = ("max", @term_syntax.parse_term("(int_max : (Int, Int) -> Int)"))
  let t21 = ("abs", @term_syntax.parse_term("(int_abs : (Int) -> Int)"))
  let t22 = ("pow", @term_syntax.parse_term("(int_pow : (Int, Num) -> Int)"))
  let t23 = ("--", @term_syntax.parse_term("(int_neg : (Int) -> Int)"))
  let t24 = (">=", @term_syntax.parse_term("(int_ge : (Int, Int) -> Bool)"))
  let t25 = (">", @term_syntax.parse_term("(int_gt : (Int, Int) -> Bool)"))
  let t26 = ("<=", @term_syntax.parse_term("(int_le : (Int, Int) -> Bool)"))
  let t27 = ("<", @term_syntax.parse_term("(int_lt : (Int, Int) -> Bool)"))
  let t28 = ("*", @term_syntax.parse_term("(int_mul : (Int, Int) -> Int)"))
  let t29 = ("-", @term_syntax.parse_term("(int_sub : (Int, Int) -> Int)"))
  @lib.do_list(
    fn(x17 : (String, @kernel.Term)) -> Unit raise {
      @preterm.overload_interface(x17.0, x17.1)
    },
    @list.List([
      ("+", @term_syntax.parse_term("(int_add : (Int, Int) -> Int)")),
      t29,
      t28,
      t27,
      t26,
      t25,
      t24,
      t23,
      t22,
      t21,
      t20,
      t19,
      t18,
    ]),
  )
}

///|
/// `prioritize_int`
pub fn prioritize_int(x30 : Unit) -> Unit raise {
  let _ = x30
  @preterm.prioritize_overload(@kernel.mk_type("int", @list.List([])))
}

///|
/// int_le
fn step_9() -> Unit raise {
  thm_store.set("int_le",
    @pair.new_definition(
      @term_syntax.parse_term("(int_le : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) <= real_of_int(y))"),
    ),
  )
}

///|
/// int_lt
fn step_10() -> Unit raise {
  thm_store.set("int_lt",
    @pair.new_definition(
      @term_syntax.parse_term("(int_lt : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) < real_of_int(y))"),
    ),
  )
}

///|
/// int_ge
fn step_11() -> Unit raise {
  thm_store.set("int_ge",
    @pair.new_definition(
      @term_syntax.parse_term("(int_ge : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) >= real_of_int(y))"),
    ),
  )
}

///|
/// int_gt
fn step_12() -> Unit raise {
  thm_store.set("int_gt",
    @pair.new_definition(
      @term_syntax.parse_term("(int_gt : (Int, Int) -> Bool)((x : Int), (y : Int)) == (real_of_int(x) > real_of_int(y))"),
    ),
  )
}

///|
/// int_of_num
fn step_13() -> Unit raise {
  thm_store.set("int_of_num",
    @pair.new_definition(@term_syntax.parse_term("(int_of_num : (Num) -> Int)((n : Num)) == int_of_real(real_of_num(n))")),
  )
}

///|
/// int_of_num_th
fn step_14() -> Unit raise {
  let t31 = @simp.rewrite_tac(
    @list.List([
      @realax.thm("REAL_OF_NUM_EQ"),
      @theorems.thm("EXISTS_OR_THM"),
      @equal.gsym(@theorems.thm("EXISTS_REFL")),
    ]),
  )
  let t32 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("int_of_num"), @equal.gsym(thm_store.get("int_rep")), thm_store.get("is_int")]),
    ),
    t31,
  )
  thm_store.set("int_of_num_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, real_of_int(int_of_num(n)) == real_of_num(n)"),
      t32,
    ),
  )
}

///|
/// int_neg
fn step_15() -> Unit raise {
  thm_store.set("int_neg",
    @pair.new_definition(
      @term_syntax.parse_term("(int_neg : (Int) -> Int)((i : Int)) == int_of_real(-real_of_int(i))"),
    ),
  )
}

///|
/// int_neg_th
fn step_16() -> Unit raise {
  let t34 = @simp.asm_rewrite_tac(
    @list.List([
      @calc_int.thm("REAL_NEG_NEG"),
      @theorems.thm("EXISTS_OR_THM"),
      @real.thm("REAL_EQ_NEG2"),
      @realax.thm("REAL_OF_NUM_EQ"),
      @equal.gsym(@theorems.thm("EXISTS_REFL")),
    ]),
  )
  let t33 = @tactics.strip_assume_tac(
    @bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("dest_int_rep")),
  )
  let t35 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(
          @list.List([thm_store.get("int_neg"), @equal.gsym(thm_store.get("int_rep")), thm_store.get("is_int")]),
        ),
        @tactics.gen_tac,
      ),
      t33,
    ),
    t34,
  )
  thm_store.set("int_neg_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, real_of_int(int_neg(x)) == -real_of_int(x)"),
      t35,
    ),
  )
}

///|
/// int_add
fn step_17() -> Unit raise {
  thm_store.set("int_add",
    @pair.new_definition(
      @term_syntax.parse_term("(int_add : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(real_of_int(x) + real_of_int(y))"),
    ),
  )
}

///|
/// int_add_th
fn step_18() -> Unit raise {
  let t56 = @equal.gsym(@theorems.thm("EXISTS_REFL"))
  let t57 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("EXISTS_OR_THM"),
      @equal.gsym(@calc_int.thm("REAL_NEG_ADD")),
      @real.thm("REAL_EQ_NEG2"),
      @realax.thm("REAL_OF_NUM_ADD"),
      @realax.thm("REAL_OF_NUM_EQ"),
      t56,
    ]),
  )
  let t55 = @tactics.try_tac(
    @tactics.then_tac(
      @tactics.exists_tac(@term_syntax.parse_term("(d : Num)")),
      @calc_rat.real_arith_tac,
    ),
  )
  let t54 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(@realax.thm("REAL_OF_NUM_ADD")),
      @theorems.thm("OR_EXISTS_THM"),
      @calc_int.thm("REAL_NEG_ADD"),
    ]),
  )
  let t53 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(
      x50 : @kernel.Thm,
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
      let s51 = @tactics.subst1_tac(x50)
      fn(
        x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s51(x52)
      }
    }),
  )
  let t49 = @simp.rewrite_tac(@list.List([@arith.thm("LE_EXISTS")]))
  let t46 = @term_syntax.parse_term("(n : Num)")
  let t47 = @bool.specl(
    @list.List([@term_syntax.parse_term("(m : Num)"), t46]),
    @arith.thm("LE_CASES"),
  )
  let t48 = @tactics.disj_cases_then(fn(
    x43 : @kernel.Thm,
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
    let s44 = @tactics.mp_tac(x43)
    fn(
      x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s44(x45)
    }
  })(t47)
  let t42 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@theorems.thm("EXISTS_REFL"))]),
  )
  let t41 = @simp.asm_rewrite_tac(
    @list.List([
      @realax.thm("REAL_OF_NUM_ADD"),
      @realax.thm("REAL_OF_NUM_EQ"),
      @theorems.thm("EXISTS_OR_THM"),
    ]),
  )
  let t39 = @bool.spec(@term_syntax.parse_term("(y : Int)"), thm_store.get("dest_int_rep"))
  let t40 = @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(
    @tactics.disj_cases_tac,
  )(t39)
  let t37 = @bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("dest_int_rep"))
  let t38 = @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(
    @tactics.disj_cases_tac,
  )(t37)
  let t36 = @tactics.repeat_tac(@tactics.gen_tac)
  let t58 = @tactics.then_tac(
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
                            thm_store.get("int_add"),
                            @equal.gsym(thm_store.get("int_rep")),
                            thm_store.get("is_int"),
                          ]),
                        ),
                        t36,
                      ),
                      t38,
                    ),
                    t40,
                  ),
                  t41,
                ),
                t42,
              ),
              t48,
            ),
            t49,
          ),
          t53,
        ),
        t54,
      ),
      t55,
    ),
    t57,
  )
  thm_store.set("int_add_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, real_of_int(x + y) == real_of_int(x) + real_of_int(y)"),
      t58,
    ),
  )
}

///|
/// int_sub
fn step_19() -> Unit raise {
  thm_store.set("int_sub",
    @pair.new_definition(
      @term_syntax.parse_term("(int_sub : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(real_of_int(x) - real_of_int(y))"),
    ),
  )
}

///|
/// int_sub_th
fn step_20() -> Unit raise {
  let t60 = @simp.rewrite_tac(@list.List([thm_store.get("int_abstr")]))
  let t59 = @equal.gsym(thm_store.get("int_add_th"))
  let t61 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("int_sub"), @realax.thm("real_sub"), @equal.gsym(thm_store.get("int_neg_th")), t59]),
    ),
    t60,
  )
  thm_store.set("int_sub_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, real_of_int(x - y) == real_of_int(x) - real_of_int(y)"),
      t61,
    ),
  )
}

///|
/// int_mul
fn step_21() -> Unit raise {
  thm_store.set("int_mul",
    @pair.new_definition(
      @term_syntax.parse_term("(int_mul : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(real_of_int(x) * real_of_int(y))"),
    ),
  )
}

///|
/// int_mul_th
fn step_22() -> Unit raise {
  let t69 = @simp.rewrite_tac(
    @list.List([
      @real.thm("REAL_EQ_NEG2"),
      @realax.thm("REAL_OF_NUM_EQ"),
      @equal.gsym(@theorems.thm("EXISTS_REFL")),
    ]),
  )
  let t68 = @simp.rewrite_tac(
    @list.List([
      @calc_int.thm("REAL_MUL_LNEG"),
      @calc_int.thm("REAL_MUL_RNEG"),
      @calc_int.thm("REAL_NEG_NEG"),
      @realax.thm("REAL_OF_NUM_MUL"),
    ]),
  )
  let t67 = @simp.asm_rewrite_tac(
    @list.List([
      @realax.thm("REAL_OF_NUM_ADD"),
      @realax.thm("REAL_OF_NUM_EQ"),
      @theorems.thm("EXISTS_OR_THM"),
    ]),
  )
  let t65 = @bool.spec(@term_syntax.parse_term("(y : Int)"), thm_store.get("dest_int_rep"))
  let t66 = @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(
    @tactics.disj_cases_tac,
  )(t65)
  let t63 = @bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("dest_int_rep"))
  let t64 = @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(
    @tactics.disj_cases_tac,
  )(t63)
  let t62 = @simp.rewrite_tac(
    @list.List([thm_store.get("int_mul"), @equal.gsym(thm_store.get("int_rep")), thm_store.get("is_int")]),
  )
  let t70 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t62),
            t64,
          ),
          t66,
        ),
        t67,
      ),
      t68,
    ),
    t69,
  )
  thm_store.set("int_mul_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, real_of_int(x * y) == real_of_int(x) * real_of_int(y)"),
      t70,
    ),
  )
}

///|
/// int_abs
fn step_23() -> Unit raise {
  thm_store.set("int_abs",
    @pair.new_definition(
      @term_syntax.parse_term("(int_abs : (Int) -> Int)((x : Int)) == int_of_real(abs(real_of_int(x)))"),
    ),
  )
}

///|
/// int_abs_th
fn step_24() -> Unit raise {
  let t71 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("int_neg")), thm_store.get("int_neg_th"), thm_store.get("int_abstr")]),
  )
  let t72 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([thm_store.get("int_abs"), @realax.thm("real_abs")])),
      ),
      @class.cond_cases_tac,
    ),
    t71,
  )
  thm_store.set("int_abs_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, real_of_int(int_abs(x)) == abs(real_of_int(x))"),
      t72,
    ),
  )
}

///|
/// int_sgn
fn step_25() -> Unit raise {
  thm_store.set("int_sgn",
    @pair.new_definition(
      @term_syntax.parse_term("(int_sgn : (Int) -> Int)((x : Int)) == int_of_real(real_sgn(real_of_int(x)))"),
    ),
  )
}

///|
/// int_sgn_th
fn step_26() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([thm_store.get("is_int")]))
  let t73 = @tactics.repeat_tac(
    @tactics.then_tac(
      @class.cond_cases_tac,
      @simp.asm_rewrite_tac(@list.List([])),
    ),
  )
  let t75 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(
          @list.List([thm_store.get("int_sgn"), @real.thm("real_sgn"), @equal.gsym(thm_store.get("int_rep"))]),
        ),
      ),
      t73,
    ),
    t74,
  )
  thm_store.set("int_sgn_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, real_of_int(int_sgn(x)) == real_sgn(real_of_int(x))"),
      t75,
    ),
  )
}

///|
/// int_max
fn step_27() -> Unit raise {
  thm_store.set("int_max",
    @pair.new_definition(
      @term_syntax.parse_term("(int_max : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(max(real_of_int(x), real_of_int(y)))"),
    ),
  )
}

///|
/// int_max_th
fn step_28() -> Unit raise {
  let t77 = @simp.rewrite_tac(@list.List([thm_store.get("int_abstr")]))
  let t76 = @simp.rewrite_tac(@list.List([thm_store.get("int_max"), @realax.thm("real_max")]))
  let t78 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t76),
      @class.cond_cases_tac,
    ),
    t77,
  )
  thm_store.set("int_max_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, real_of_int(max(x, y)) == max(real_of_int(x), real_of_int(y))"),
      t78,
    ),
  )
}

///|
/// int_min
fn step_29() -> Unit raise {
  thm_store.set("int_min",
    @pair.new_definition(
      @term_syntax.parse_term("(int_min : (Int, Int) -> Int)((x : Int), (y : Int)) == int_of_real(min(real_of_int(x), real_of_int(y)))"),
    ),
  )
}

///|
/// int_min_th
fn step_30() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([thm_store.get("int_abstr")]))
  let t79 = @simp.rewrite_tac(@list.List([thm_store.get("int_min"), @realax.thm("real_min")]))
  let t81 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t79),
      @class.cond_cases_tac,
    ),
    t80,
  )
  thm_store.set("int_min_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, real_of_int(min(x, y)) == min(real_of_int(x), real_of_int(y))"),
      t81,
    ),
  )
}

///|
/// int_pow
fn step_31() -> Unit raise {
  thm_store.set("int_pow",
    @pair.new_definition(
      @term_syntax.parse_term("(int_pow : (Int, Num) -> Int)((x : Int), (n : Num)) == int_of_real(pow(real_of_int(x), n))"),
    ),
  )
}

///|
/// int_pow_th
fn step_32() -> Unit raise {
  let t87 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("int_mul")), thm_store.get("int_mul_th")]),
  )
  let t88 = @tactics.then_tac(
    @tactics.pop_assum(fn(
      x86 : @kernel.Thm,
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
        x83 : @kernel.Thm,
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
        let s84 = @tactics.subst1_tac(x83)
        fn(
          x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s84(x85)
        }
      })(@equal.sym(x86))
    }),
    t87,
  )
  let t89 = @list.List([
    @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("int_of_num")), thm_store.get("int_of_num_th")])),
    t88,
  ])
  let t82 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t90 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(@list.List([thm_store.get("int_pow")])),
        ),
        @nums.induct_tac,
      ),
      t82,
    ),
    t89,
  )
  thm_store.set("int_pow_th",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ n : Num, real_of_int(int_pow(x, n)) == pow(real_of_int(x), n)"),
      t90,
    ),
  )
}

///|
/// REAL_OF_INT_CLAUSES
fn step_33() -> Unit raise {
  let t91 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("int_eq"),
      thm_store.get("int_ge"),
      thm_store.get("int_gt"),
      thm_store.get("int_le"),
      thm_store.get("int_lt"),
      thm_store.get("int_max_th"),
      thm_store.get("int_min_th"),
      thm_store.get("int_of_num_th"),
      thm_store.get("int_neg_th"),
      thm_store.get("int_abs_th"),
      thm_store.get("int_max_th"),
      thm_store.get("int_min_th"),
      thm_store.get("int_sgn_th"),
      thm_store.get("int_add_th"),
      thm_store.get("int_sub_th"),
      thm_store.get("int_mul_th"),
      thm_store.get("int_pow_th"),
    ]),
  )
  thm_store.set("REAL_OF_INT_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("(∀ x : Int, ∀ y : Int, (real_of_int(x) == real_of_int(y)) == (x == y)) && (∀ x : Int, ∀ y : Int, (real_of_int(x) >= real_of_int(y)) == (x >= y)) && (∀ x : Int, ∀ y : Int, (real_of_int(x) > real_of_int(y)) == (x > y)) && (∀ x : Int, ∀ y : Int, (real_of_int(x) <= real_of_int(y)) == (x <= y)) && (∀ x : Int, ∀ y : Int, (real_of_int(x) < real_of_int(y)) == (x < y)) && (∀ x : Int, ∀ y : Int, max(real_of_int(x), real_of_int(y)) == real_of_int(max(x, y))) && (∀ x : Int, ∀ y : Int, min(real_of_int(x), real_of_int(y)) == real_of_int(min(x, y))) && (∀ n : Num, real_of_num(n) == real_of_int(int_of_num(n))) && (∀ x : Int, -real_of_int(x) == real_of_int(-x)) && (∀ x : Int, abs(real_of_int(x)) == real_of_int(abs(x))) && (∀ x : Int, ∀ y : Int, max(real_of_int(x), real_of_int(y)) == real_of_int(max(x, y))) && (∀ x : Int, ∀ y : Int, min(real_of_int(x), real_of_int(y)) == real_of_int(min(x, y))) && (∀ x : Int, real_sgn(real_of_int(x)) == real_of_int(int_sgn(x))) && (∀ x : Int, ∀ y : Int, real_of_int(x) + real_of_int(y) == real_of_int(x + y)) && (∀ x : Int, ∀ y : Int, real_of_int(x) - real_of_int(y) == real_of_int(x - y)) && (∀ x : Int, ∀ y : Int, real_of_int(x) * real_of_int(y) == real_of_int(x * y)) && (∀ x : Int, ∀ n : Num, pow(real_of_int(x), n) == real_of_int(pow(x, n)))"),
      t91,
    ),
  )
}

///|
/// INT_IMAGE
fn step_34() -> Unit raise {
  let t108 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("int_of_num")), thm_store.get("int_of_num_th")]),
  )
  let t107 = @simp.rewrite_tac(@list.List([thm_store.get("int_abstr")]))
  let t106 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t105 = @simp.rewrite_tac(@list.List([thm_store.get("int_of_num"), thm_store.get("int_neg")]))
  let t104 = @tactics.disch_then(fn(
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
  ) raise) {
    let s102 = @tactics.subst1_tac(x101)
    fn(
      x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s102(x103)
    }
  })
  let t100 = @simp.rewrite_tac(@list.List([thm_store.get("int_abstr")]))
  let t96 = @term_syntax.parse_term("int_of_real")
  let t99 = @tactics.pop_assum(fn(
    x98 : @kernel.Thm,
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
      x93 : @kernel.Thm,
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
      let s94 = @tactics.mp_tac(x93)
      fn(
        x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s94(x95)
      }
    })(((x97 : @kernel.Thm) => @equal.ap_term(t96, x97))(x98))
  })
  let t92 = @bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("dest_int_rep"))
  let t109 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.gen_tac,
                    @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(
                      @tactics.disj_cases_tac,
                    )(t92),
                  ),
                  t99,
                ),
                t100,
              ),
              t104,
            ),
            t105,
          ),
          @list.List([@tactics.disj1_tac, @tactics.disj2_tac]),
        ),
        t106,
      ),
      t107,
    ),
    t108,
  )
  thm_store.set("INT_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, (∃ n : Num, x == int_of_num(n)) || (∃ n : Num, x == int_neg(int_of_num(n)))"),
      t109,
    ),
  )
}

///|
/// FORALL_INT_CASES
fn step_35() -> Unit raise {
  let t110 = @meson.meson_tac(@list.List([thm_store.get("INT_IMAGE")]))
  thm_store.set("FORALL_INT_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, (∀ x : Int, P(x)) == ((∀ n : Num, P(int_of_num(n))) && (∀ n : Num, P(-int_of_num(n))))"),
      t110,
    ),
  )
}

///|
/// EXISTS_INT_CASES
fn step_36() -> Unit raise {
  let t111 = @meson.meson_tac(@list.List([thm_store.get("INT_IMAGE")]))
  thm_store.set("EXISTS_INT_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, (∃ x : Int, P(x)) == ((∃ n : Num, P(int_of_num(n))) || (∃ n : Num, P(-int_of_num(n))))"),
      t111,
    ),
  )
}

///|
/// INT_LT_DISCRETE
fn step_37() -> Unit raise {
  let t135 = @simp.rewrite_tac(
    @list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("LE_SUC_LT"), @arith.thm("LT_SUC_LE")]),
  )
  let t133 = @term_syntax.parse_term("SUC(0)")
  let t134 = @simp.rewrite_tac(
    @list.List([
      @equal.sym(@simp.rewrite_conv(@list.List([@calc_num.thm("ARITH_SUC")]))(t133)),
    ]),
  )
  let t130 = @equal.gsym(@arith.thm("ADD1"))
  let t131 = @simp.once_rewrite_rule(@list.List([@arith.thm("ADD_SYM")]))(t130)
  let t132 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1")), t131]))
  let t129 = @simp.rewrite_tac(
    @list.List([
      @realax.thm("REAL_OF_NUM_LE"),
      @real.thm("REAL_OF_NUM_LT"),
      @realax.thm("REAL_OF_NUM_ADD"),
    ]),
  )
  let t128 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realax.thm("real_sub")), @real.thm("REAL_LE_SUB_RADD")]),
  )
  let t127 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t126 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realax.thm("REAL_ADD_ASSOC"))]),
  )
  let t125 = @simp.rewrite_tac(
    @list.List([
      @calc_int.thm("REAL_LE_LNEG"),
      @real.thm("REAL_LT_LNEG"),
      @calc_int.thm("REAL_LE_RNEG"),
      @real.thm("REAL_LT_RNEG"),
    ]),
  )
  let t124 = @simp.rewrite_tac(
    @list.List([@calc_int.thm("REAL_LE_NEG2"), @real.thm("REAL_LT_NEG2")]),
  )
  let t123 = @simp.rewrite_tac(@list.List([thm_store.get("int_neg_th"), thm_store.get("int_of_num_th")]))
  let t121 = @bool.spec(@term_syntax.parse_term("(y : Int)"), thm_store.get("INT_IMAGE"))
  let t122 = @tactics.disj_cases_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(
      x118 : @kernel.Thm,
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
      let s119 = @tactics.subst1_tac(x118)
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
        s119(x120)
      }
    }),
  )(t121)
  let t116 = @bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("INT_IMAGE"))
  let t117 = @tactics.disj_cases_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(
      x113 : @kernel.Thm,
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
      let s114 = @tactics.subst1_tac(x113)
      fn(
        x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s114(x115)
      }
    }),
  )(t116)
  let t112 = @simp.rewrite_tac(@list.List([thm_store.get("int_le"), thm_store.get("int_lt"), thm_store.get("int_add_th")]))
  let t136 = @tactics.then_tac(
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
                            @tactics.repeat_tac(@tactics.gen_tac),
                            t112,
                          ),
                          t117,
                        ),
                        t122,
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
          t129,
        ),
        t132,
      ),
      t134,
    ),
    t135,
  )
  thm_store.set("INT_LT_DISCRETE",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_lt(x, y) == int_le(int_add(x, int_of_num(1)), y)"), t136),
  )
}

///|
/// INT_GT_DISCRETE
fn step_38() -> Unit raise {
  let t138 = @tactics.match_accept_tac(thm_store.get("INT_LT_DISCRETE"))
  let t137 = @equal.gsym(thm_store.get("int_lt"))
  let t139 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("int_gt"),
        thm_store.get("int_ge"),
        @realax.thm("real_ge"),
        @realax.thm("real_gt"),
        @equal.gsym(thm_store.get("int_le")),
        t137,
      ]),
    ),
    t138,
  )
  thm_store.set("INT_GT_DISCRETE",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_gt(x, y) == int_ge(x, int_add(y, int_of_num(1)))"), t139),
  )
}

///|
/// `is_intconst`
pub fn is_intconst(x140 : @kernel.Term) -> Bool raise {
  let tm = x140
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("int_of_num", _), n) =>
      @nums.is_numeral(n)
    @kernel.Term::Comb(
      @kernel.Term::Const("int_neg", _),
      @kernel.Term::Comb(@kernel.Term::Const("int_of_num", _), n_1)
    ) =>
      @nums.is_numeral(n_1) &&
      !@num.eq_num(@basics.dest_numeral(n_1), @num.num_0)
    _ => false
  }
}

///|
/// `dest_intconst`
pub fn dest_intconst(x141 : @kernel.Term) -> @num.Num raise {
  let tm = x141
  match tm {
    @kernel.Term::Comb(@kernel.Term::Const("int_of_num", _), n) =>
      @basics.dest_numeral(n)
    @kernel.Term::Comb(
      @kernel.Term::Const("int_neg", _),
      @kernel.Term::Comb(@kernel.Term::Const("int_of_num", _), n_1)
    ) => {
      let nn = @basics.dest_numeral(n_1)
      if @num.neq_num(nn, @num.num_0) {
        @num.minus_num(@basics.dest_numeral(n_1))
      } else {
        raise Failure("dest_intconst")
      }
    }
    _ => raise Failure("dest_intconst")
  }
}

///|
/// mk_intconst
fn step_39() -> Unit raise {
  let cast_tm = @term_syntax.parse_term("int_of_num")
  let neg_tm = @term_syntax.parse_term("int_neg")
  let mk_numconst : (@num.Num) -> @kernel.Term raise = fn(
    x142 : @num.Num,
  ) -> @kernel.Term raise {
    let n = x142
    @kernel.mk_comb(cast_tm, @nums.mk_numeral(n))
  }
  mk_intconst_c.set(fn(x143 : @num.Num) -> @kernel.Term raise {
    let x = x143
    if @num.lt_num(x, @num.num_0) {
      @kernel.mk_comb(neg_tm, mk_numconst(@num.minus_num(x)))
    } else {
      mk_numconst(x)
    }
  })
}

///|
let mk_intconst_c : @lib.Cell[(@num.Num) -> @kernel.Term raise] = @lib.Cell::new(
  "mk_intconst",
)

///|
/// `mk_intconst`
pub fn mk_intconst(x : @num.Num) -> @kernel.Term raise {
  mk_intconst_c.get()(x)
}

///|
/// INT_OF_REAL_THM
fn step_40() -> Unit raise {
  let dest = @term_syntax.parse_term("real_of_int")
  let real_ty = @term_syntax.parse_type("Real")
  let int_ty = @term_syntax.parse_type("Int")
  let t144 = @tactics.then_tac(
    @class.cond_cases_tac,
    @simp.rewrite_tac(@list.List([])),
  )
  let cond_th = @tactics.prove(
    @term_syntax.parse_term("real_of_int(if (b : Bool) { (x : Int) } else { (y : Int) }) == (if b { real_of_int(x) } else { real_of_int(y) })"),
    t144,
  )
  let thlist = @lib.map(
    @equal.gsym,
    @list.List([
      thm_store.get("int_eq"),
      thm_store.get("int_le"),
      thm_store.get("int_lt"),
      thm_store.get("int_ge"),
      thm_store.get("int_gt"),
      thm_store.get("int_of_num_th"),
      thm_store.get("int_neg_th"),
      thm_store.get("int_add_th"),
      thm_store.get("int_mul_th"),
      thm_store.get("int_sgn_th"),
      thm_store.get("int_sub_th"),
      thm_store.get("int_abs_th"),
      thm_store.get("int_max_th"),
      thm_store.get("int_min_th"),
      thm_store.get("int_pow_th"),
      cond_th,
    ]),
  )
  let rew_rule : (@kernel.Thm) -> @kernel.Thm raise = @simp.gen_rewrite_rule(
    fn(
      x145 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s146 = @equal.depth_conv(x145)
      fn(x147 : @kernel.Term) -> @kernel.Thm raise { s146(x147) }
    },
    thlist,
  )
  let int_tm_of_real_var : (@kernel.Term) -> @kernel.Term raise = fn(
    x148 : @kernel.Term,
  ) -> @kernel.Term raise {
    let v = x148
    let (s, ty) = @kernel.dest_var(v)
    if ty == real_ty {
      @kernel.mk_comb(dest, @kernel.mk_var(s, int_ty))
    } else {
      v
    }
  }
  let int_of_real_var : (@kernel.Term) -> @kernel.Term raise = fn(
    x149 : @kernel.Term,
  ) -> @kernel.Term raise {
    let v_1 = x149
    let (s_1, ty_1) = @kernel.dest_var(v_1)
    if ty_1 == real_ty {
      @kernel.mk_var(s_1, int_ty)
    } else {
      v_1
    }
  }
  let int_of_real_thm1 : (@kernel.Thm) -> @kernel.Thm raise = fn(
    x150 : @kernel.Thm,
  ) -> @kernel.Thm raise {
    let th = x150
    let t151 = @kernel.freesl(@kernel.hyp(th))
    let newavs = @lib.subtract(@kernel.frees(@kernel.concl(th)), t151)
    let (avs, _) = @basics.strip_forall(@kernel.concl(th))
    let allavs = newavs.concat(avs)
    let avs_p = @lib.map(int_tm_of_real_var, allavs)
    let avs_p_p = @lib.map(int_of_real_var, avs)
    @bool.genl(avs_p_p, rew_rule(@bool.specl(avs_p, @bool.genl(newavs, th))))
  }
  fn int_of_real_thm_1(x152 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x152
    if @basics.is_conj(@kernel.concl(th_1)) {
      let t153 = int_of_real_thm_1(@bool.conjunct2(th_1))
      @bool.conj(int_of_real_thm_1(@bool.conjunct1(th_1)), t153)
    } else {
      int_of_real_thm1(th_1)
    }
  }
  int_of_real_thm_c.set(int_of_real_thm_1)
}

///|
let int_of_real_thm_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_OF_REAL_THM",
)

///|
/// `INT_OF_REAL_THM`
pub fn int_of_real_thm(x : @kernel.Thm) -> @kernel.Thm raise {
  int_of_real_thm_c.get()(x)
}

///|
/// INT_ABS_0
fn step_41() -> Unit raise {
  thm_store.set("INT_ABS_0", int_of_real_thm(@real.thm("REAL_ABS_0")))
}

///|
/// INT_ABS_1
fn step_42() -> Unit raise {
  thm_store.set("INT_ABS_1", int_of_real_thm(@real.thm("REAL_ABS_1")))
}

///|
/// INT_ABS_ABS
fn step_43() -> Unit raise {
  thm_store.set("INT_ABS_ABS", int_of_real_thm(@real.thm("REAL_ABS_ABS")))
}

///|
/// INT_ABS_BETWEEN
fn step_44() -> Unit raise {
  thm_store.set("INT_ABS_BETWEEN", int_of_real_thm(@real.thm("REAL_ABS_BETWEEN")))
}

///|
/// INT_ABS_BETWEEN1
fn step_45() -> Unit raise {
  thm_store.set("INT_ABS_BETWEEN1", int_of_real_thm(@real.thm("REAL_ABS_BETWEEN1")))
}

///|
/// INT_ABS_BETWEEN2
fn step_46() -> Unit raise {
  thm_store.set("INT_ABS_BETWEEN2", int_of_real_thm(@real.thm("REAL_ABS_BETWEEN2")))
}

///|
/// INT_ABS_BOUND
fn step_47() -> Unit raise {
  thm_store.set("INT_ABS_BOUND", int_of_real_thm(@real.thm("REAL_ABS_BOUND")))
}

///|
/// INT_ABS_BOUNDS
fn step_48() -> Unit raise {
  thm_store.set("INT_ABS_BOUNDS", int_of_real_thm(@real.thm("REAL_ABS_BOUNDS")))
}

///|
/// INT_ABS_CASES
fn step_49() -> Unit raise {
  thm_store.set("INT_ABS_CASES", int_of_real_thm(@real.thm("REAL_ABS_CASES")))
}

///|
/// INT_ABS_CIRCLE
fn step_50() -> Unit raise {
  thm_store.set("INT_ABS_CIRCLE", int_of_real_thm(@real.thm("REAL_ABS_CIRCLE")))
}

///|
/// INT_ABS_LE
fn step_51() -> Unit raise {
  thm_store.set("INT_ABS_LE", int_of_real_thm(@real.thm("REAL_ABS_LE")))
}

///|
/// INT_ABS_MUL
fn step_52() -> Unit raise {
  thm_store.set("INT_ABS_MUL", int_of_real_thm(@real.thm("REAL_ABS_MUL")))
}

///|
/// INT_ABS_NEG
fn step_53() -> Unit raise {
  thm_store.set("INT_ABS_NEG", int_of_real_thm(@calc_int.thm("REAL_ABS_NEG")))
}

///|
/// INT_ABS_NUM
fn step_54() -> Unit raise {
  thm_store.set("INT_ABS_NUM", int_of_real_thm(@calc_int.thm("REAL_ABS_NUM")))
}

///|
/// INT_ABS_NZ
fn step_55() -> Unit raise {
  thm_store.set("INT_ABS_NZ", int_of_real_thm(@real.thm("REAL_ABS_NZ")))
}

///|
/// INT_ABS_POS
fn step_56() -> Unit raise {
  thm_store.set("INT_ABS_POS", int_of_real_thm(@real.thm("REAL_ABS_POS")))
}

///|
/// INT_ABS_POW
fn step_57() -> Unit raise {
  thm_store.set("INT_ABS_POW", int_of_real_thm(@real.thm("REAL_ABS_POW")))
}

///|
/// INT_ABS_REFL
fn step_58() -> Unit raise {
  thm_store.set("INT_ABS_REFL", int_of_real_thm(@real.thm("REAL_ABS_REFL")))
}

///|
/// INT_ABS_SGN
fn step_59() -> Unit raise {
  thm_store.set("INT_ABS_SGN", int_of_real_thm(@real.thm("REAL_ABS_SGN")))
}

///|
/// INT_ABS_SIGN
fn step_60() -> Unit raise {
  thm_store.set("INT_ABS_SIGN", int_of_real_thm(@real.thm("REAL_ABS_SIGN")))
}

///|
/// INT_ABS_SIGN2
fn step_61() -> Unit raise {
  thm_store.set("INT_ABS_SIGN2", int_of_real_thm(@real.thm("REAL_ABS_SIGN2")))
}

///|
/// INT_ABS_STILLNZ
fn step_62() -> Unit raise {
  thm_store.set("INT_ABS_STILLNZ", int_of_real_thm(@real.thm("REAL_ABS_STILLNZ")))
}

///|
/// INT_ABS_SUB
fn step_63() -> Unit raise {
  thm_store.set("INT_ABS_SUB", int_of_real_thm(@real.thm("REAL_ABS_SUB")))
}

///|
/// INT_ABS_SUB_ABS
fn step_64() -> Unit raise {
  thm_store.set("INT_ABS_SUB_ABS", int_of_real_thm(@real.thm("REAL_ABS_SUB_ABS")))
}

///|
/// INT_ABS_TRIANGLE
fn step_65() -> Unit raise {
  thm_store.set("INT_ABS_TRIANGLE", int_of_real_thm(@real.thm("REAL_ABS_TRIANGLE")))
}

///|
/// INT_ABS_ZERO
fn step_66() -> Unit raise {
  thm_store.set("INT_ABS_ZERO", int_of_real_thm(@real.thm("REAL_ABS_ZERO")))
}

///|
/// INT_ADD2_SUB2
fn step_67() -> Unit raise {
  thm_store.set("INT_ADD2_SUB2", int_of_real_thm(@real.thm("REAL_ADD2_SUB2")))
}

///|
/// INT_ADD_AC
fn step_68() -> Unit raise {
  thm_store.set("INT_ADD_AC", int_of_real_thm(@calc_int.thm("REAL_ADD_AC")))
}

///|
/// INT_ADD_ASSOC
fn step_69() -> Unit raise {
  thm_store.set("INT_ADD_ASSOC", int_of_real_thm(@realax.thm("REAL_ADD_ASSOC")))
}

///|
/// INT_ADD_LDISTRIB
fn step_70() -> Unit raise {
  thm_store.set("INT_ADD_LDISTRIB", int_of_real_thm(@realax.thm("REAL_ADD_LDISTRIB")))
}

///|
/// INT_ADD_LID
fn step_71() -> Unit raise {
  thm_store.set("INT_ADD_LID", int_of_real_thm(@realax.thm("REAL_ADD_LID")))
}

///|
/// INT_ADD_LINV
fn step_72() -> Unit raise {
  thm_store.set("INT_ADD_LINV", int_of_real_thm(@realax.thm("REAL_ADD_LINV")))
}

///|
/// INT_ADD_RDISTRIB
fn step_73() -> Unit raise {
  thm_store.set("INT_ADD_RDISTRIB", int_of_real_thm(@real.thm("REAL_ADD_RDISTRIB")))
}

///|
/// INT_ADD_RID
fn step_74() -> Unit raise {
  thm_store.set("INT_ADD_RID", int_of_real_thm(@calc_int.thm("REAL_ADD_RID")))
}

///|
/// INT_ADD_RINV
fn step_75() -> Unit raise {
  thm_store.set("INT_ADD_RINV", int_of_real_thm(@calc_int.thm("REAL_ADD_RINV")))
}

///|
/// INT_ADD_SUB
fn step_76() -> Unit raise {
  thm_store.set("INT_ADD_SUB", int_of_real_thm(@real.thm("REAL_ADD_SUB")))
}

///|
/// INT_ADD_SUB2
fn step_77() -> Unit raise {
  thm_store.set("INT_ADD_SUB2", int_of_real_thm(@real.thm("REAL_ADD_SUB2")))
}

///|
/// INT_ADD_SYM
fn step_78() -> Unit raise {
  thm_store.set("INT_ADD_SYM", int_of_real_thm(@realax.thm("REAL_ADD_SYM")))
}

///|
/// INT_BOUNDS_LE
fn step_79() -> Unit raise {
  thm_store.set("INT_BOUNDS_LE", int_of_real_thm(@real.thm("REAL_BOUNDS_LE")))
}

///|
/// INT_BOUNDS_LT
fn step_80() -> Unit raise {
  thm_store.set("INT_BOUNDS_LT", int_of_real_thm(@real.thm("REAL_BOUNDS_LT")))
}

///|
/// INT_DIFFSQ
fn step_81() -> Unit raise {
  thm_store.set("INT_DIFFSQ", int_of_real_thm(@real.thm("REAL_DIFFSQ")))
}

///|
/// INT_ENTIRE
fn step_82() -> Unit raise {
  thm_store.set("INT_ENTIRE", int_of_real_thm(@realarith.thm("REAL_ENTIRE")))
}

///|
/// INT_EQ_ADD_LCANCEL
fn step_83() -> Unit raise {
  thm_store.set("INT_EQ_ADD_LCANCEL", int_of_real_thm(@calc_int.thm("REAL_EQ_ADD_LCANCEL")))
}

///|
/// INT_EQ_ADD_LCANCEL_0
fn step_84() -> Unit raise {
  thm_store.set("INT_EQ_ADD_LCANCEL_0", int_of_real_thm(@real.thm("REAL_EQ_ADD_LCANCEL_0")))
}

///|
/// INT_EQ_ADD_RCANCEL
fn step_85() -> Unit raise {
  thm_store.set("INT_EQ_ADD_RCANCEL", int_of_real_thm(@calc_int.thm("REAL_EQ_ADD_RCANCEL")))
}

///|
/// INT_EQ_ADD_RCANCEL_0
fn step_86() -> Unit raise {
  thm_store.set("INT_EQ_ADD_RCANCEL_0", int_of_real_thm(@real.thm("REAL_EQ_ADD_RCANCEL_0")))
}

///|
/// INT_EQ_IMP_LE
fn step_87() -> Unit raise {
  thm_store.set("INT_EQ_IMP_LE", int_of_real_thm(@real.thm("REAL_EQ_IMP_LE")))
}

///|
/// INT_EQ_LCANCEL_IMP
fn step_88() -> Unit raise {
  thm_store.set("INT_EQ_LCANCEL_IMP", int_of_real_thm(@real.thm("REAL_EQ_LCANCEL_IMP")))
}

///|
/// INT_EQ_MUL_LCANCEL
fn step_89() -> Unit raise {
  thm_store.set("INT_EQ_MUL_LCANCEL", int_of_real_thm(@real.thm("REAL_EQ_MUL_LCANCEL")))
}

///|
/// INT_EQ_MUL_RCANCEL
fn step_90() -> Unit raise {
  thm_store.set("INT_EQ_MUL_RCANCEL", int_of_real_thm(@real.thm("REAL_EQ_MUL_RCANCEL")))
}

///|
/// INT_EQ_NEG2
fn step_91() -> Unit raise {
  thm_store.set("INT_EQ_NEG2", int_of_real_thm(@real.thm("REAL_EQ_NEG2")))
}

///|
/// INT_EQ_RCANCEL_IMP
fn step_92() -> Unit raise {
  thm_store.set("INT_EQ_RCANCEL_IMP", int_of_real_thm(@real.thm("REAL_EQ_RCANCEL_IMP")))
}

///|
/// INT_EQ_SGN_ABS
fn step_93() -> Unit raise {
  thm_store.set("INT_EQ_SGN_ABS", int_of_real_thm(@real.thm("REAL_EQ_SGN_ABS")))
}

///|
/// INT_EQ_SQUARE_ABS
fn step_94() -> Unit raise {
  thm_store.set("INT_EQ_SQUARE_ABS", int_of_real_thm(@real.thm("REAL_EQ_SQUARE_ABS")))
}

///|
/// INT_EQ_SUB_LADD
fn step_95() -> Unit raise {
  thm_store.set("INT_EQ_SUB_LADD", int_of_real_thm(@real.thm("REAL_EQ_SUB_LADD")))
}

///|
/// INT_EQ_SUB_RADD
fn step_96() -> Unit raise {
  thm_store.set("INT_EQ_SUB_RADD", int_of_real_thm(@real.thm("REAL_EQ_SUB_RADD")))
}

///|
/// INT_EVENPOW_ABS
fn step_97() -> Unit raise {
  thm_store.set("INT_EVENPOW_ABS", int_of_real_thm(@real.thm("REAL_EVENPOW_ABS")))
}

///|
/// INT_LET_ADD
fn step_98() -> Unit raise {
  thm_store.set("INT_LET_ADD", int_of_real_thm(@realarith.thm("REAL_LET_ADD")))
}

///|
/// INT_LET_ADD2
fn step_99() -> Unit raise {
  thm_store.set("INT_LET_ADD2", int_of_real_thm(@real.thm("REAL_LET_ADD2")))
}

///|
/// INT_LET_ANTISYM
fn step_100() -> Unit raise {
  thm_store.set("INT_LET_ANTISYM", int_of_real_thm(@real.thm("REAL_LET_ANTISYM")))
}

///|
/// INT_LET_TOTAL
fn step_101() -> Unit raise {
  thm_store.set("INT_LET_TOTAL", int_of_real_thm(@realarith.thm("REAL_LET_TOTAL")))
}

///|
/// INT_LET_TRANS
fn step_102() -> Unit raise {
  thm_store.set("INT_LET_TRANS", int_of_real_thm(@realarith.thm("REAL_LET_TRANS")))
}

///|
/// INT_LE_01
fn step_103() -> Unit raise {
  thm_store.set("INT_LE_01", int_of_real_thm(@real.thm("REAL_LE_01")))
}

///|
/// INT_LE_ADD
fn step_104() -> Unit raise {
  thm_store.set("INT_LE_ADD", int_of_real_thm(@realarith.thm("REAL_LE_ADD")))
}

///|
/// INT_LE_ADD2
fn step_105() -> Unit raise {
  thm_store.set("INT_LE_ADD2", int_of_real_thm(@real.thm("REAL_LE_ADD2")))
}

///|
/// INT_LE_ADDL
fn step_106() -> Unit raise {
  thm_store.set("INT_LE_ADDL", int_of_real_thm(@real.thm("REAL_LE_ADDL")))
}

///|
/// INT_LE_ADDR
fn step_107() -> Unit raise {
  thm_store.set("INT_LE_ADDR", int_of_real_thm(@real.thm("REAL_LE_ADDR")))
}

///|
/// INT_LE_ANTISYM
fn step_108() -> Unit raise {
  thm_store.set("INT_LE_ANTISYM", int_of_real_thm(@realax.thm("REAL_LE_ANTISYM")))
}

///|
/// INT_LE_DOUBLE
fn step_109() -> Unit raise {
  thm_store.set("INT_LE_DOUBLE", int_of_real_thm(@real.thm("REAL_LE_DOUBLE")))
}

///|
/// INT_LE_LADD
fn step_110() -> Unit raise {
  thm_store.set("INT_LE_LADD", int_of_real_thm(@real.thm("REAL_LE_LADD")))
}

///|
/// INT_LE_LADD_IMP
fn step_111() -> Unit raise {
  thm_store.set("INT_LE_LADD_IMP", int_of_real_thm(@realax.thm("REAL_LE_LADD_IMP")))
}

///|
/// INT_LE_LCANCEL_IMP
fn step_112() -> Unit raise {
  thm_store.set("INT_LE_LCANCEL_IMP", int_of_real_thm(@real.thm("REAL_LE_LCANCEL_IMP")))
}

///|
/// INT_LE_LMUL
fn step_113() -> Unit raise {
  thm_store.set("INT_LE_LMUL", int_of_real_thm(@real.thm("REAL_LE_LMUL")))
}

///|
/// INT_LE_LMUL_EQ
fn step_114() -> Unit raise {
  thm_store.set("INT_LE_LMUL_EQ", int_of_real_thm(@real.thm("REAL_LE_LMUL_EQ")))
}

///|
/// INT_LE_LNEG
fn step_115() -> Unit raise {
  thm_store.set("INT_LE_LNEG", int_of_real_thm(@calc_int.thm("REAL_LE_LNEG")))
}

///|
/// INT_LE_LT
fn step_116() -> Unit raise {
  thm_store.set("INT_LE_LT", int_of_real_thm(@realarith.thm("REAL_LE_LT")))
}

///|
/// INT_LE_MAX
fn step_117() -> Unit raise {
  thm_store.set("INT_LE_MAX", int_of_real_thm(@real.thm("REAL_LE_MAX")))
}

///|
/// INT_LE_MIN
fn step_118() -> Unit raise {
  thm_store.set("INT_LE_MIN", int_of_real_thm(@real.thm("REAL_LE_MIN")))
}

///|
/// INT_LE_MUL
fn step_119() -> Unit raise {
  thm_store.set("INT_LE_MUL", int_of_real_thm(@realax.thm("REAL_LE_MUL")))
}

///|
/// INT_LE_MUL2
fn step_120() -> Unit raise {
  thm_store.set("INT_LE_MUL2", int_of_real_thm(@real.thm("REAL_LE_MUL2")))
}

///|
/// INT_LE_MUL_EQ
fn step_121() -> Unit raise {
  thm_store.set("INT_LE_MUL_EQ", int_of_real_thm(@real.thm("REAL_LE_MUL_EQ")))
}

///|
/// INT_LE_NEG2
fn step_122() -> Unit raise {
  thm_store.set("INT_LE_NEG2", int_of_real_thm(@calc_int.thm("REAL_LE_NEG2")))
}

///|
/// INT_LE_NEGL
fn step_123() -> Unit raise {
  thm_store.set("INT_LE_NEGL", int_of_real_thm(@real.thm("REAL_LE_NEGL")))
}

///|
/// INT_LE_NEGR
fn step_124() -> Unit raise {
  thm_store.set("INT_LE_NEGR", int_of_real_thm(@real.thm("REAL_LE_NEGR")))
}

///|
/// INT_LE_NEGTOTAL
fn step_125() -> Unit raise {
  thm_store.set("INT_LE_NEGTOTAL", int_of_real_thm(@realarith.thm("REAL_LE_NEGTOTAL")))
}

///|
/// INT_LE_POW2
fn step_126() -> Unit raise {
  thm_store.set("INT_LE_POW2", int_of_real_thm(@real.thm("REAL_LE_POW2")))
}

///|
/// INT_LE_POW_2
fn step_127() -> Unit raise {
  thm_store.set("INT_LE_POW_2", int_of_real_thm(@real.thm("REAL_LE_POW_2")))
}

///|
/// INT_LE_RADD
fn step_128() -> Unit raise {
  thm_store.set("INT_LE_RADD", int_of_real_thm(@real.thm("REAL_LE_RADD")))
}

///|
/// INT_LE_RCANCEL_IMP
fn step_129() -> Unit raise {
  thm_store.set("INT_LE_RCANCEL_IMP", int_of_real_thm(@real.thm("REAL_LE_RCANCEL_IMP")))
}

///|
/// INT_LE_REFL
fn step_130() -> Unit raise {
  thm_store.set("INT_LE_REFL", int_of_real_thm(@realax.thm("REAL_LE_REFL")))
}

///|
/// INT_LE_RMUL
fn step_131() -> Unit raise {
  thm_store.set("INT_LE_RMUL", int_of_real_thm(@real.thm("REAL_LE_RMUL")))
}

///|
/// INT_LE_RMUL_EQ
fn step_132() -> Unit raise {
  thm_store.set("INT_LE_RMUL_EQ", int_of_real_thm(@real.thm("REAL_LE_RMUL_EQ")))
}

///|
/// INT_LE_RNEG
fn step_133() -> Unit raise {
  thm_store.set("INT_LE_RNEG", int_of_real_thm(@calc_int.thm("REAL_LE_RNEG")))
}

///|
/// INT_LE_SQUARE
fn step_134() -> Unit raise {
  thm_store.set("INT_LE_SQUARE", int_of_real_thm(@realarith.thm("REAL_LE_SQUARE")))
}

///|
/// INT_LE_SQUARE_ABS
fn step_135() -> Unit raise {
  thm_store.set("INT_LE_SQUARE_ABS", int_of_real_thm(@real.thm("REAL_LE_SQUARE_ABS")))
}

///|
/// INT_LE_SUB_LADD
fn step_136() -> Unit raise {
  thm_store.set("INT_LE_SUB_LADD", int_of_real_thm(@real.thm("REAL_LE_SUB_LADD")))
}

///|
/// INT_LE_SUB_RADD
fn step_137() -> Unit raise {
  thm_store.set("INT_LE_SUB_RADD", int_of_real_thm(@real.thm("REAL_LE_SUB_RADD")))
}

///|
/// INT_LE_TOTAL
fn step_138() -> Unit raise {
  thm_store.set("INT_LE_TOTAL", int_of_real_thm(@realax.thm("REAL_LE_TOTAL")))
}

///|
/// INT_LE_TRANS
fn step_139() -> Unit raise {
  thm_store.set("INT_LE_TRANS", int_of_real_thm(@realax.thm("REAL_LE_TRANS")))
}

///|
/// INT_LNEG_UNIQ
fn step_140() -> Unit raise {
  thm_store.set("INT_LNEG_UNIQ", int_of_real_thm(@real.thm("REAL_LNEG_UNIQ")))
}

///|
/// INT_LTE_ADD
fn step_141() -> Unit raise {
  thm_store.set("INT_LTE_ADD", int_of_real_thm(@realarith.thm("REAL_LTE_ADD")))
}

///|
/// INT_LTE_ADD2
fn step_142() -> Unit raise {
  thm_store.set("INT_LTE_ADD2", int_of_real_thm(@real.thm("REAL_LTE_ADD2")))
}

///|
/// INT_LTE_ANTISYM
fn step_143() -> Unit raise {
  thm_store.set("INT_LTE_ANTISYM", int_of_real_thm(@realarith.thm("REAL_LTE_ANTISYM")))
}

///|
/// INT_LTE_TOTAL
fn step_144() -> Unit raise {
  thm_store.set("INT_LTE_TOTAL", int_of_real_thm(@realarith.thm("REAL_LTE_TOTAL")))
}

///|
/// INT_LTE_TRANS
fn step_145() -> Unit raise {
  thm_store.set("INT_LTE_TRANS", int_of_real_thm(@realarith.thm("REAL_LTE_TRANS")))
}

///|
/// INT_LT_01
fn step_146() -> Unit raise {
  thm_store.set("INT_LT_01", int_of_real_thm(@real.thm("REAL_LT_01")))
}

///|
/// INT_LT_ADD
fn step_147() -> Unit raise {
  thm_store.set("INT_LT_ADD", int_of_real_thm(@realarith.thm("REAL_LT_ADD")))
}

///|
/// INT_LT_ADD1
fn step_148() -> Unit raise {
  thm_store.set("INT_LT_ADD1", int_of_real_thm(@real.thm("REAL_LT_ADD1")))
}

///|
/// INT_LT_ADD2
fn step_149() -> Unit raise {
  thm_store.set("INT_LT_ADD2", int_of_real_thm(@real.thm("REAL_LT_ADD2")))
}

///|
/// INT_LT_ADDL
fn step_150() -> Unit raise {
  thm_store.set("INT_LT_ADDL", int_of_real_thm(@real.thm("REAL_LT_ADDL")))
}

///|
/// INT_LT_ADDNEG
fn step_151() -> Unit raise {
  thm_store.set("INT_LT_ADDNEG", int_of_real_thm(@real.thm("REAL_LT_ADDNEG")))
}

///|
/// INT_LT_ADDNEG2
fn step_152() -> Unit raise {
  thm_store.set("INT_LT_ADDNEG2", int_of_real_thm(@real.thm("REAL_LT_ADDNEG2")))
}

///|
/// INT_LT_ADDR
fn step_153() -> Unit raise {
  thm_store.set("INT_LT_ADDR", int_of_real_thm(@real.thm("REAL_LT_ADDR")))
}

///|
/// INT_LT_ADD_SUB
fn step_154() -> Unit raise {
  thm_store.set("INT_LT_ADD_SUB", int_of_real_thm(@real.thm("REAL_LT_ADD_SUB")))
}

///|
/// INT_LT_ANTISYM
fn step_155() -> Unit raise {
  thm_store.set("INT_LT_ANTISYM", int_of_real_thm(@real.thm("REAL_LT_ANTISYM")))
}

///|
/// INT_LT_GT
fn step_156() -> Unit raise {
  thm_store.set("INT_LT_GT", int_of_real_thm(@real.thm("REAL_LT_GT")))
}

///|
/// INT_LT_IMP_LE
fn step_157() -> Unit raise {
  thm_store.set("INT_LT_IMP_LE", int_of_real_thm(@realarith.thm("REAL_LT_IMP_LE")))
}

///|
/// INT_LT_IMP_NE
fn step_158() -> Unit raise {
  thm_store.set("INT_LT_IMP_NE", int_of_real_thm(@real.thm("REAL_LT_IMP_NE")))
}

///|
/// INT_LT_LADD
fn step_159() -> Unit raise {
  thm_store.set("INT_LT_LADD", int_of_real_thm(@real.thm("REAL_LT_LADD")))
}

///|
/// INT_LT_LADD_IMP
fn step_160() -> Unit raise {
  thm_store.set("INT_LT_LADD_IMP", int_of_real_thm(@real.thm("REAL_LT_LADD_IMP")))
}

///|
/// INT_LT_LCANCEL_IMP
fn step_161() -> Unit raise {
  thm_store.set("INT_LT_LCANCEL_IMP", int_of_real_thm(@real.thm("REAL_LT_LCANCEL_IMP")))
}

///|
/// INT_LT_LE
fn step_162() -> Unit raise {
  thm_store.set("INT_LT_LE", int_of_real_thm(@realarith.thm("REAL_LT_LE")))
}

///|
/// INT_LT_LMUL
fn step_163() -> Unit raise {
  thm_store.set("INT_LT_LMUL", int_of_real_thm(@real.thm("REAL_LT_LMUL")))
}

///|
/// INT_LT_LMUL_EQ
fn step_164() -> Unit raise {
  thm_store.set("INT_LT_LMUL_EQ", int_of_real_thm(@real.thm("REAL_LT_LMUL_EQ")))
}

///|
/// INT_LT_LNEG
fn step_165() -> Unit raise {
  thm_store.set("INT_LT_LNEG", int_of_real_thm(@real.thm("REAL_LT_LNEG")))
}

///|
/// INT_LT_MAX
fn step_166() -> Unit raise {
  thm_store.set("INT_LT_MAX", int_of_real_thm(@real.thm("REAL_LT_MAX")))
}

///|
/// INT_LT_MIN
fn step_167() -> Unit raise {
  thm_store.set("INT_LT_MIN", int_of_real_thm(@real.thm("REAL_LT_MIN")))
}

///|
/// INT_LT_MUL
fn step_168() -> Unit raise {
  thm_store.set("INT_LT_MUL", int_of_real_thm(@real.thm("REAL_LT_MUL")))
}

///|
/// INT_LT_MUL2
fn step_169() -> Unit raise {
  thm_store.set("INT_LT_MUL2", int_of_real_thm(@real.thm("REAL_LT_MUL2")))
}

///|
/// INT_LT_MUL_EQ
fn step_170() -> Unit raise {
  thm_store.set("INT_LT_MUL_EQ", int_of_real_thm(@real.thm("REAL_LT_MUL_EQ")))
}

///|
/// INT_LT_NEG2
fn step_171() -> Unit raise {
  thm_store.set("INT_LT_NEG2", int_of_real_thm(@real.thm("REAL_LT_NEG2")))
}

///|
/// INT_LT_NEGTOTAL
fn step_172() -> Unit raise {
  thm_store.set("INT_LT_NEGTOTAL", int_of_real_thm(@real.thm("REAL_LT_NEGTOTAL")))
}

///|
/// INT_LT_POW2
fn step_173() -> Unit raise {
  thm_store.set("INT_LT_POW2", int_of_real_thm(@real.thm("REAL_LT_POW2")))
}

///|
/// INT_LT_POW_2
fn step_174() -> Unit raise {
  thm_store.set("INT_LT_POW_2", int_of_real_thm(@real.thm("REAL_LT_POW_2")))
}

///|
/// INT_LT_RADD
fn step_175() -> Unit raise {
  thm_store.set("INT_LT_RADD", int_of_real_thm(@real.thm("REAL_LT_RADD")))
}

///|
/// INT_LT_RCANCEL_IMP
fn step_176() -> Unit raise {
  thm_store.set("INT_LT_RCANCEL_IMP", int_of_real_thm(@real.thm("REAL_LT_RCANCEL_IMP")))
}

///|
/// INT_LT_REFL
fn step_177() -> Unit raise {
  thm_store.set("INT_LT_REFL", int_of_real_thm(@realarith.thm("REAL_LT_REFL")))
}

///|
/// INT_LT_RMUL
fn step_178() -> Unit raise {
  thm_store.set("INT_LT_RMUL", int_of_real_thm(@real.thm("REAL_LT_RMUL")))
}

///|
/// INT_LT_RMUL_EQ
fn step_179() -> Unit raise {
  thm_store.set("INT_LT_RMUL_EQ", int_of_real_thm(@real.thm("REAL_LT_RMUL_EQ")))
}

///|
/// INT_LT_RNEG
fn step_180() -> Unit raise {
  thm_store.set("INT_LT_RNEG", int_of_real_thm(@real.thm("REAL_LT_RNEG")))
}

///|
/// INT_LT_SQUARE
fn step_181() -> Unit raise {
  thm_store.set("INT_LT_SQUARE", int_of_real_thm(@real.thm("REAL_LT_SQUARE")))
}

///|
/// INT_LT_SQUARE_ABS
fn step_182() -> Unit raise {
  thm_store.set("INT_LT_SQUARE_ABS", int_of_real_thm(@real.thm("REAL_LT_SQUARE_ABS")))
}

///|
/// INT_LT_SUB_LADD
fn step_183() -> Unit raise {
  thm_store.set("INT_LT_SUB_LADD", int_of_real_thm(@real.thm("REAL_LT_SUB_LADD")))
}

///|
/// INT_LT_SUB_RADD
fn step_184() -> Unit raise {
  thm_store.set("INT_LT_SUB_RADD", int_of_real_thm(@real.thm("REAL_LT_SUB_RADD")))
}

///|
/// INT_LT_TOTAL
fn step_185() -> Unit raise {
  thm_store.set("INT_LT_TOTAL", int_of_real_thm(@real.thm("REAL_LT_TOTAL")))
}

///|
/// INT_LT_TRANS
fn step_186() -> Unit raise {
  thm_store.set("INT_LT_TRANS", int_of_real_thm(@realarith.thm("REAL_LT_TRANS")))
}

///|
/// INT_MAX_ACI
fn step_187() -> Unit raise {
  thm_store.set("INT_MAX_ACI", int_of_real_thm(@real.thm("REAL_MAX_ACI")))
}

///|
/// INT_MAX_ASSOC
fn step_188() -> Unit raise {
  thm_store.set("INT_MAX_ASSOC", int_of_real_thm(@real.thm("REAL_MAX_ASSOC")))
}

///|
/// INT_MAX_LE
fn step_189() -> Unit raise {
  thm_store.set("INT_MAX_LE", int_of_real_thm(@real.thm("REAL_MAX_LE")))
}

///|
/// INT_MAX_LT
fn step_190() -> Unit raise {
  thm_store.set("INT_MAX_LT", int_of_real_thm(@real.thm("REAL_MAX_LT")))
}

///|
/// INT_MAX_MAX
fn step_191() -> Unit raise {
  thm_store.set("INT_MAX_MAX", int_of_real_thm(@real.thm("REAL_MAX_MAX")))
}

///|
/// INT_MAX_MIN
fn step_192() -> Unit raise {
  thm_store.set("INT_MAX_MIN", int_of_real_thm(@real.thm("REAL_MAX_MIN")))
}

///|
/// INT_MAX_SYM
fn step_193() -> Unit raise {
  thm_store.set("INT_MAX_SYM", int_of_real_thm(@real.thm("REAL_MAX_SYM")))
}

///|
/// INT_MIN_ACI
fn step_194() -> Unit raise {
  thm_store.set("INT_MIN_ACI", int_of_real_thm(@real.thm("REAL_MIN_ACI")))
}

///|
/// INT_MIN_ASSOC
fn step_195() -> Unit raise {
  thm_store.set("INT_MIN_ASSOC", int_of_real_thm(@real.thm("REAL_MIN_ASSOC")))
}

///|
/// INT_MIN_LE
fn step_196() -> Unit raise {
  thm_store.set("INT_MIN_LE", int_of_real_thm(@real.thm("REAL_MIN_LE")))
}

///|
/// INT_MIN_LT
fn step_197() -> Unit raise {
  thm_store.set("INT_MIN_LT", int_of_real_thm(@real.thm("REAL_MIN_LT")))
}

///|
/// INT_MIN_MAX
fn step_198() -> Unit raise {
  thm_store.set("INT_MIN_MAX", int_of_real_thm(@real.thm("REAL_MIN_MAX")))
}

///|
/// INT_MIN_MIN
fn step_199() -> Unit raise {
  thm_store.set("INT_MIN_MIN", int_of_real_thm(@real.thm("REAL_MIN_MIN")))
}

///|
/// INT_MIN_SYM
fn step_200() -> Unit raise {
  thm_store.set("INT_MIN_SYM", int_of_real_thm(@real.thm("REAL_MIN_SYM")))
}

///|
/// INT_MUL_2
fn step_201() -> Unit raise {
  thm_store.set("INT_MUL_2", int_of_real_thm(@real.thm("REAL_MUL_2")))
}

///|
/// INT_MUL_AC
fn step_202() -> Unit raise {
  thm_store.set("INT_MUL_AC", int_of_real_thm(@real.thm("REAL_MUL_AC")))
}

///|
/// INT_MUL_ASSOC
fn step_203() -> Unit raise {
  thm_store.set("INT_MUL_ASSOC", int_of_real_thm(@realax.thm("REAL_MUL_ASSOC")))
}

///|
/// INT_MUL_LID
fn step_204() -> Unit raise {
  thm_store.set("INT_MUL_LID", int_of_real_thm(@realax.thm("REAL_MUL_LID")))
}

///|
/// INT_MUL_LNEG
fn step_205() -> Unit raise {
  thm_store.set("INT_MUL_LNEG", int_of_real_thm(@calc_int.thm("REAL_MUL_LNEG")))
}

///|
/// INT_MUL_LZERO
fn step_206() -> Unit raise {
  thm_store.set("INT_MUL_LZERO", int_of_real_thm(@calc_int.thm("REAL_MUL_LZERO")))
}

///|
/// INT_MUL_POS_LE
fn step_207() -> Unit raise {
  thm_store.set("INT_MUL_POS_LE", int_of_real_thm(@real.thm("REAL_MUL_POS_LE")))
}

///|
/// INT_MUL_POS_LT
fn step_208() -> Unit raise {
  thm_store.set("INT_MUL_POS_LT", int_of_real_thm(@real.thm("REAL_MUL_POS_LT")))
}

///|
/// INT_MUL_RID
fn step_209() -> Unit raise {
  thm_store.set("INT_MUL_RID", int_of_real_thm(@realarith.thm("REAL_MUL_RID")))
}

///|
/// INT_MUL_RNEG
fn step_210() -> Unit raise {
  thm_store.set("INT_MUL_RNEG", int_of_real_thm(@calc_int.thm("REAL_MUL_RNEG")))
}

///|
/// INT_MUL_RZERO
fn step_211() -> Unit raise {
  thm_store.set("INT_MUL_RZERO", int_of_real_thm(@calc_int.thm("REAL_MUL_RZERO")))
}

///|
/// INT_MUL_SYM
fn step_212() -> Unit raise {
  thm_store.set("INT_MUL_SYM", int_of_real_thm(@realax.thm("REAL_MUL_SYM")))
}

///|
/// INT_NEG_0
fn step_213() -> Unit raise {
  thm_store.set("INT_NEG_0", int_of_real_thm(@calc_int.thm("REAL_NEG_0")))
}

///|
/// INT_NEG_ADD
fn step_214() -> Unit raise {
  thm_store.set("INT_NEG_ADD", int_of_real_thm(@calc_int.thm("REAL_NEG_ADD")))
}

///|
/// INT_NEG_EQ
fn step_215() -> Unit raise {
  thm_store.set("INT_NEG_EQ", int_of_real_thm(@real.thm("REAL_NEG_EQ")))
}

///|
/// INT_NEG_EQ_0
fn step_216() -> Unit raise {
  thm_store.set("INT_NEG_EQ_0", int_of_real_thm(@real.thm("REAL_NEG_EQ_0")))
}

///|
/// INT_NEG_GE0
fn step_217() -> Unit raise {
  thm_store.set("INT_NEG_GE0", int_of_real_thm(@real.thm("REAL_NEG_GE0")))
}

///|
/// INT_NEG_GT0
fn step_218() -> Unit raise {
  thm_store.set("INT_NEG_GT0", int_of_real_thm(@real.thm("REAL_NEG_GT0")))
}

///|
/// INT_NEG_LE0
fn step_219() -> Unit raise {
  thm_store.set("INT_NEG_LE0", int_of_real_thm(@real.thm("REAL_NEG_LE0")))
}

///|
/// INT_NEG_LMUL
fn step_220() -> Unit raise {
  thm_store.set("INT_NEG_LMUL", int_of_real_thm(@real.thm("REAL_NEG_LMUL")))
}

///|
/// INT_NEG_LT0
fn step_221() -> Unit raise {
  thm_store.set("INT_NEG_LT0", int_of_real_thm(@real.thm("REAL_NEG_LT0")))
}

///|
/// INT_NEG_MINUS1
fn step_222() -> Unit raise {
  thm_store.set("INT_NEG_MINUS1", int_of_real_thm(@real.thm("REAL_NEG_MINUS1")))
}

///|
/// INT_NEG_MUL2
fn step_223() -> Unit raise {
  thm_store.set("INT_NEG_MUL2", int_of_real_thm(@real.thm("REAL_NEG_MUL2")))
}

///|
/// INT_NEG_NEG
fn step_224() -> Unit raise {
  thm_store.set("INT_NEG_NEG", int_of_real_thm(@calc_int.thm("REAL_NEG_NEG")))
}

///|
/// INT_NEG_RMUL
fn step_225() -> Unit raise {
  thm_store.set("INT_NEG_RMUL", int_of_real_thm(@real.thm("REAL_NEG_RMUL")))
}

///|
/// INT_NEG_SUB
fn step_226() -> Unit raise {
  thm_store.set("INT_NEG_SUB", int_of_real_thm(@realarith.thm("REAL_NEG_SUB")))
}

///|
/// INT_NOT_EQ
fn step_227() -> Unit raise {
  thm_store.set("INT_NOT_EQ", int_of_real_thm(@real.thm("REAL_NOT_EQ")))
}

///|
/// INT_NOT_LE
fn step_228() -> Unit raise {
  thm_store.set("INT_NOT_LE", int_of_real_thm(@real.thm("REAL_NOT_LE")))
}

///|
/// INT_NOT_LT
fn step_229() -> Unit raise {
  thm_store.set("INT_NOT_LT", int_of_real_thm(@realarith.thm("REAL_NOT_LT")))
}

///|
/// INT_OF_NUM_ADD
fn step_230() -> Unit raise {
  thm_store.set("INT_OF_NUM_ADD", int_of_real_thm(@realax.thm("REAL_OF_NUM_ADD")))
}

///|
/// INT_OF_NUM_CLAUSES
fn step_231() -> Unit raise {
  thm_store.set("INT_OF_NUM_CLAUSES", int_of_real_thm(@real.thm("REAL_OF_NUM_CLAUSES")))
}

///|
/// INT_OF_NUM_EQ
fn step_232() -> Unit raise {
  thm_store.set("INT_OF_NUM_EQ", int_of_real_thm(@realax.thm("REAL_OF_NUM_EQ")))
}

///|
/// INT_OF_NUM_GE
fn step_233() -> Unit raise {
  thm_store.set("INT_OF_NUM_GE", int_of_real_thm(@real.thm("REAL_OF_NUM_GE")))
}

///|
/// INT_OF_NUM_GT
fn step_234() -> Unit raise {
  thm_store.set("INT_OF_NUM_GT", int_of_real_thm(@real.thm("REAL_OF_NUM_GT")))
}

///|
/// INT_OF_NUM_LE
fn step_235() -> Unit raise {
  thm_store.set("INT_OF_NUM_LE", int_of_real_thm(@realax.thm("REAL_OF_NUM_LE")))
}

///|
/// INT_OF_NUM_LT
fn step_236() -> Unit raise {
  thm_store.set("INT_OF_NUM_LT", int_of_real_thm(@real.thm("REAL_OF_NUM_LT")))
}

///|
/// INT_OF_NUM_MAX
fn step_237() -> Unit raise {
  thm_store.set("INT_OF_NUM_MAX", int_of_real_thm(@real.thm("REAL_OF_NUM_MAX")))
}

///|
/// INT_OF_NUM_MIN
fn step_238() -> Unit raise {
  thm_store.set("INT_OF_NUM_MIN", int_of_real_thm(@real.thm("REAL_OF_NUM_MIN")))
}

///|
/// INT_OF_NUM_MOD
fn step_239() -> Unit raise {
  thm_store.set("INT_OF_NUM_MOD", int_of_real_thm(@real.thm("REAL_OF_NUM_MOD")))
}

///|
/// INT_OF_NUM_MUL
fn step_240() -> Unit raise {
  thm_store.set("INT_OF_NUM_MUL", int_of_real_thm(@realax.thm("REAL_OF_NUM_MUL")))
}

///|
/// INT_OF_NUM_POW
fn step_241() -> Unit raise {
  thm_store.set("INT_OF_NUM_POW", int_of_real_thm(@calc_int.thm("REAL_OF_NUM_POW")))
}

///|
/// INT_OF_NUM_SUB
fn step_242() -> Unit raise {
  thm_store.set("INT_OF_NUM_SUB", int_of_real_thm(@real.thm("REAL_OF_NUM_SUB")))
}

///|
/// INT_OF_NUM_SUB_CASES
fn step_243() -> Unit raise {
  thm_store.set("INT_OF_NUM_SUB_CASES", int_of_real_thm(@real.thm("REAL_OF_NUM_SUB_CASES")))
}

///|
/// INT_OF_NUM_SUC
fn step_244() -> Unit raise {
  thm_store.set("INT_OF_NUM_SUC", int_of_real_thm(@real.thm("REAL_OF_NUM_SUC")))
}

///|
/// INT_POS
fn step_245() -> Unit raise {
  thm_store.set("INT_POS", int_of_real_thm(@realarith.thm("REAL_POS")))
}

///|
/// INT_POS_EQ_SQUARE
fn step_246() -> Unit raise {
  thm_store.set("INT_POS_EQ_SQUARE", int_of_real_thm(@real.thm("REAL_POS_EQ_SQUARE")))
}

///|
/// INT_POS_NZ
fn step_247() -> Unit raise {
  thm_store.set("INT_POS_NZ", int_of_real_thm(@real.thm("REAL_LT_IMP_NZ")))
}

///|
/// INT_POW2_ABS
fn step_248() -> Unit raise {
  thm_store.set("INT_POW2_ABS", int_of_real_thm(@real.thm("REAL_POW2_ABS")))
}

///|
/// INT_POW_1
fn step_249() -> Unit raise {
  thm_store.set("INT_POW_1", int_of_real_thm(@real.thm("REAL_POW_1")))
}

///|
/// INT_POW_1_LE
fn step_250() -> Unit raise {
  thm_store.set("INT_POW_1_LE", int_of_real_thm(@real.thm("REAL_POW_1_LE")))
}

///|
/// INT_POW_1_LT
fn step_251() -> Unit raise {
  thm_store.set("INT_POW_1_LT", int_of_real_thm(@real.thm("REAL_POW_1_LT")))
}

///|
/// INT_POW_2
fn step_252() -> Unit raise {
  thm_store.set("INT_POW_2", int_of_real_thm(@realarith.thm("REAL_POW_2")))
}

///|
/// INT_POW_ADD
fn step_253() -> Unit raise {
  thm_store.set("INT_POW_ADD", int_of_real_thm(@real.thm("REAL_POW_ADD")))
}

///|
/// INT_POW_EQ
fn step_254() -> Unit raise {
  thm_store.set("INT_POW_EQ", int_of_real_thm(@real.thm("REAL_POW_EQ")))
}

///|
/// INT_POW_EQ_0
fn step_255() -> Unit raise {
  thm_store.set("INT_POW_EQ_0", int_of_real_thm(@real.thm("REAL_POW_EQ_0")))
}

///|
/// INT_POW_EQ_1
fn step_256() -> Unit raise {
  thm_store.set("INT_POW_EQ_1", int_of_real_thm(@real.thm("REAL_POW_EQ_1")))
}

///|
/// INT_POW_EQ_1_IMP
fn step_257() -> Unit raise {
  thm_store.set("INT_POW_EQ_1_IMP", int_of_real_thm(@real.thm("REAL_POW_EQ_1_IMP")))
}

///|
/// INT_POW_EQ_ABS
fn step_258() -> Unit raise {
  thm_store.set("INT_POW_EQ_ABS", int_of_real_thm(@real.thm("REAL_POW_EQ_ABS")))
}

///|
/// INT_POW_EQ_EQ
fn step_259() -> Unit raise {
  thm_store.set("INT_POW_EQ_EQ", int_of_real_thm(@real.thm("REAL_POW_EQ_EQ")))
}

///|
/// INT_POW_EQ_ODD
fn step_260() -> Unit raise {
  thm_store.set("INT_POW_EQ_ODD", int_of_real_thm(@real.thm("REAL_POW_EQ_ODD")))
}

///|
/// INT_POW_EQ_ODD_EQ
fn step_261() -> Unit raise {
  thm_store.set("INT_POW_EQ_ODD_EQ", int_of_real_thm(@real.thm("REAL_POW_EQ_ODD_EQ")))
}

///|
/// INT_POW_LBOUND
fn step_262() -> Unit raise {
  thm_store.set("INT_POW_LBOUND", int_of_real_thm(@real.thm("REAL_POW_LBOUND")))
}

///|
/// INT_POW_LE
fn step_263() -> Unit raise {
  thm_store.set("INT_POW_LE", int_of_real_thm(@real.thm("REAL_POW_LE")))
}

///|
/// INT_POW_LE2
fn step_264() -> Unit raise {
  thm_store.set("INT_POW_LE2", int_of_real_thm(@real.thm("REAL_POW_LE2")))
}

///|
/// INT_POW_LE2_ODD
fn step_265() -> Unit raise {
  thm_store.set("INT_POW_LE2_ODD", int_of_real_thm(@real.thm("REAL_POW_LE2_ODD")))
}

///|
/// INT_POW_LE2_ODD_EQ
fn step_266() -> Unit raise {
  thm_store.set("INT_POW_LE2_ODD_EQ", int_of_real_thm(@real.thm("REAL_POW_LE2_ODD_EQ")))
}

///|
/// INT_POW_LE2_REV
fn step_267() -> Unit raise {
  thm_store.set("INT_POW_LE2_REV", int_of_real_thm(@real.thm("REAL_POW_LE2_REV")))
}

///|
/// INT_POW_LE_1
fn step_268() -> Unit raise {
  thm_store.set("INT_POW_LE_1", int_of_real_thm(@real.thm("REAL_POW_LE_1")))
}

///|
/// INT_POW_LT
fn step_269() -> Unit raise {
  thm_store.set("INT_POW_LT", int_of_real_thm(@real.thm("REAL_POW_LT")))
}

///|
/// INT_POW_LT2
fn step_270() -> Unit raise {
  thm_store.set("INT_POW_LT2", int_of_real_thm(@real.thm("REAL_POW_LT2")))
}

///|
/// INT_POW_LT2_ODD
fn step_271() -> Unit raise {
  thm_store.set("INT_POW_LT2_ODD", int_of_real_thm(@real.thm("REAL_POW_LT2_ODD")))
}

///|
/// INT_POW_LT2_ODD_EQ
fn step_272() -> Unit raise {
  thm_store.set("INT_POW_LT2_ODD_EQ", int_of_real_thm(@real.thm("REAL_POW_LT2_ODD_EQ")))
}

///|
/// INT_POW_LT2_REV
fn step_273() -> Unit raise {
  thm_store.set("INT_POW_LT2_REV", int_of_real_thm(@real.thm("REAL_POW_LT2_REV")))
}

///|
/// INT_POW_LT_1
fn step_274() -> Unit raise {
  thm_store.set("INT_POW_LT_1", int_of_real_thm(@real.thm("REAL_POW_LT_1")))
}

///|
/// INT_POW_MONO
fn step_275() -> Unit raise {
  thm_store.set("INT_POW_MONO", int_of_real_thm(@real.thm("REAL_POW_MONO")))
}

///|
/// INT_POW_MONO_LT
fn step_276() -> Unit raise {
  thm_store.set("INT_POW_MONO_LT", int_of_real_thm(@real.thm("REAL_POW_MONO_LT")))
}

///|
/// INT_POW_MUL
fn step_277() -> Unit raise {
  thm_store.set("INT_POW_MUL", int_of_real_thm(@real.thm("REAL_POW_MUL")))
}

///|
/// INT_POW_NEG
fn step_278() -> Unit raise {
  thm_store.set("INT_POW_NEG", int_of_real_thm(@calc_int.thm("REAL_POW_NEG")))
}

///|
/// INT_POW_NZ
fn step_279() -> Unit raise {
  thm_store.set("INT_POW_NZ", int_of_real_thm(@real.thm("REAL_POW_NZ")))
}

///|
/// INT_POW_ONE
fn step_280() -> Unit raise {
  thm_store.set("INT_POW_ONE", int_of_real_thm(@real.thm("REAL_POW_ONE")))
}

///|
/// INT_POW_POW
fn step_281() -> Unit raise {
  thm_store.set("INT_POW_POW", int_of_real_thm(@real.thm("REAL_POW_POW")))
}

///|
/// INT_POW_ZERO
fn step_282() -> Unit raise {
  thm_store.set("INT_POW_ZERO", int_of_real_thm(@real.thm("REAL_POW_ZERO")))
}

///|
/// INT_RNEG_UNIQ
fn step_283() -> Unit raise {
  thm_store.set("INT_RNEG_UNIQ", int_of_real_thm(@real.thm("REAL_RNEG_UNIQ")))
}

///|
/// INT_SGN
fn step_284() -> Unit raise {
  thm_store.set("INT_SGN", int_of_real_thm(@real.thm("real_sgn")))
}

///|
/// INT_SGNS_EQ
fn step_285() -> Unit raise {
  thm_store.set("INT_SGNS_EQ", int_of_real_thm(@real.thm("REAL_SGNS_EQ")))
}

///|
/// INT_SGNS_EQ_ALT
fn step_286() -> Unit raise {
  thm_store.set("INT_SGNS_EQ_ALT", int_of_real_thm(@real.thm("REAL_SGNS_EQ_ALT")))
}

///|
/// INT_SGN_0
fn step_287() -> Unit raise {
  thm_store.set("INT_SGN_0", int_of_real_thm(@real.thm("REAL_SGN_0")))
}

///|
/// INT_SGN_ABS
fn step_288() -> Unit raise {
  thm_store.set("INT_SGN_ABS", int_of_real_thm(@real.thm("REAL_SGN_ABS")))
}

///|
/// INT_SGN_ABS_ALT
fn step_289() -> Unit raise {
  thm_store.set("INT_SGN_ABS_ALT", int_of_real_thm(@real.thm("REAL_SGN_ABS_ALT")))
}

///|
/// INT_SGN_CASES
fn step_290() -> Unit raise {
  thm_store.set("INT_SGN_CASES", int_of_real_thm(@real.thm("REAL_SGN_CASES")))
}

///|
/// INT_SGN_EQ
fn step_291() -> Unit raise {
  thm_store.set("INT_SGN_EQ", int_of_real_thm(@real.thm("REAL_SGN_EQ")))
}

///|
/// INT_SGN_EQ_INEQ
fn step_292() -> Unit raise {
  thm_store.set("INT_SGN_EQ_INEQ", int_of_real_thm(@real.thm("REAL_SGN_EQ_INEQ")))
}

///|
/// INT_SGN_INEQS
fn step_293() -> Unit raise {
  thm_store.set("INT_SGN_INEQS", int_of_real_thm(@real.thm("REAL_SGN_INEQS")))
}

///|
/// INT_SGN_INT_SGN
fn step_294() -> Unit raise {
  thm_store.set("INT_SGN_INT_SGN", int_of_real_thm(@real.thm("REAL_SGN_REAL_SGN")))
}

///|
/// INT_SGN_MUL
fn step_295() -> Unit raise {
  thm_store.set("INT_SGN_MUL", int_of_real_thm(@real.thm("REAL_SGN_MUL")))
}

///|
/// INT_SGN_NEG
fn step_296() -> Unit raise {
  thm_store.set("INT_SGN_NEG", int_of_real_thm(@real.thm("REAL_SGN_NEG")))
}

///|
/// INT_SGN_POW
fn step_297() -> Unit raise {
  thm_store.set("INT_SGN_POW", int_of_real_thm(@real.thm("REAL_SGN_POW")))
}

///|
/// INT_SGN_POW_2
fn step_298() -> Unit raise {
  thm_store.set("INT_SGN_POW_2", int_of_real_thm(@real.thm("REAL_SGN_POW_2")))
}

///|
/// INT_SOS_EQ_0
fn step_299() -> Unit raise {
  thm_store.set("INT_SOS_EQ_0", int_of_real_thm(@real.thm("REAL_SOS_EQ_0")))
}

///|
/// INT_SUB_0
fn step_300() -> Unit raise {
  thm_store.set("INT_SUB_0", int_of_real_thm(@realarith.thm("REAL_SUB_0")))
}

///|
/// INT_SUB_ABS
fn step_301() -> Unit raise {
  thm_store.set("INT_SUB_ABS", int_of_real_thm(@real.thm("REAL_SUB_ABS")))
}

///|
/// INT_SUB_ADD
fn step_302() -> Unit raise {
  thm_store.set("INT_SUB_ADD", int_of_real_thm(@real.thm("REAL_SUB_ADD")))
}

///|
/// INT_SUB_ADD2
fn step_303() -> Unit raise {
  thm_store.set("INT_SUB_ADD2", int_of_real_thm(@real.thm("REAL_SUB_ADD2")))
}

///|
/// INT_SUB_LDISTRIB
fn step_304() -> Unit raise {
  thm_store.set("INT_SUB_LDISTRIB", int_of_real_thm(@real.thm("REAL_SUB_LDISTRIB")))
}

///|
/// INT_SUB_LE
fn step_305() -> Unit raise {
  thm_store.set("INT_SUB_LE", int_of_real_thm(@realarith.thm("REAL_SUB_LE")))
}

///|
/// INT_SUB_LNEG
fn step_306() -> Unit raise {
  thm_store.set("INT_SUB_LNEG", int_of_real_thm(@real.thm("REAL_SUB_LNEG")))
}

///|
/// INT_SUB_LT
fn step_307() -> Unit raise {
  thm_store.set("INT_SUB_LT", int_of_real_thm(@realarith.thm("REAL_SUB_LT")))
}

///|
/// INT_SUB_LZERO
fn step_308() -> Unit raise {
  thm_store.set("INT_SUB_LZERO", int_of_real_thm(@real.thm("REAL_SUB_LZERO")))
}

///|
/// INT_SUB_NEG2
fn step_309() -> Unit raise {
  thm_store.set("INT_SUB_NEG2", int_of_real_thm(@real.thm("REAL_SUB_NEG2")))
}

///|
/// INT_SUB_RDISTRIB
fn step_310() -> Unit raise {
  thm_store.set("INT_SUB_RDISTRIB", int_of_real_thm(@real.thm("REAL_SUB_RDISTRIB")))
}

///|
/// INT_SUB_REFL
fn step_311() -> Unit raise {
  thm_store.set("INT_SUB_REFL", int_of_real_thm(@real.thm("REAL_SUB_REFL")))
}

///|
/// INT_SUB_RNEG
fn step_312() -> Unit raise {
  thm_store.set("INT_SUB_RNEG", int_of_real_thm(@real.thm("REAL_SUB_RNEG")))
}

///|
/// INT_SUB_RZERO
fn step_313() -> Unit raise {
  thm_store.set("INT_SUB_RZERO", int_of_real_thm(@real.thm("REAL_SUB_RZERO")))
}

///|
/// INT_SUB_SUB
fn step_314() -> Unit raise {
  thm_store.set("INT_SUB_SUB", int_of_real_thm(@real.thm("REAL_SUB_SUB")))
}

///|
/// INT_SUB_SUB2
fn step_315() -> Unit raise {
  thm_store.set("INT_SUB_SUB2", int_of_real_thm(@real.thm("REAL_SUB_SUB2")))
}

///|
/// INT_SUB_TRIANGLE
fn step_316() -> Unit raise {
  thm_store.set("INT_SUB_TRIANGLE", int_of_real_thm(@real.thm("REAL_SUB_TRIANGLE")))
}

///|
/// INT_WLOG_LE
fn step_317() -> Unit raise {
  let t154 = @meson.meson_tac(@list.List([thm_store.get("INT_LE_TOTAL")]))
  thm_store.set("INT_WLOG_LE",
    @tactics.prove(
      @term_syntax.parse_term("(∀ x : Int, ∀ y : Int, (P : (Int, Int) -> Bool)(x, y) == P(y, x)) && (∀ x : Int, ∀ y : Int, x <= y → P(x, y)) → (∀ x : Int, ∀ y : Int, P(x, y))"),
      t154,
    ),
  )
}

///|
/// INT_WLOG_LT
fn step_318() -> Unit raise {
  let t155 = @meson.meson_tac(@list.List([thm_store.get("INT_LT_TOTAL")]))
  thm_store.set("INT_WLOG_LT",
    @tactics.prove(
      @term_syntax.parse_term("(∀ x : Int, (P : (Int, Int) -> Bool)(x, x)) && (∀ x : Int, ∀ y : Int, P(x, y) == P(y, x)) && (∀ x : Int, ∀ y : Int, x < y → P(x, y)) → (∀ x : Int, ∀ y : Int, P(x, y))"),
      t155,
    ),
  )
}

///|
/// INT_WLOG_LE_3
fn step_319() -> Unit raise {
  let t156 = @meson.meson_tac(@list.List([thm_store.get("INT_LE_TOTAL")]))
  thm_store.set("INT_WLOG_LE_3",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int, Int, Int) -> Bool, (∀ x : Int, ∀ y : Int, ∀ z : Int, P(x, y, z) → P(y, x, z) && P(x, z, y)) && (∀ x : Int, ∀ y : Int, ∀ z : Int, x <= y && y <= z → P(x, y, z)) → (∀ x : Int, ∀ y : Int, ∀ z : Int, P(x, y, z))"),
      t156,
    ),
  )
}

///|
/// INT_FORALL_POS
fn step_320() -> Unit raise {
  let t167 = @simp.rewrite_tac(@list.List([thm_store.get("INT_OF_NUM_LE"), @arith.thm("LE_0")]))
  let t168 = @tactics.then_tac(
    @tactics.first_assum(@tactics.match_mp_tac),
    t167,
  )
  let t166 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_NEG_0")]))
  let t165 = @tactics.disch_then(fn(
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
  ) raise) {
    let s163 = @tactics.subst1_tac(x162)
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
      s163(x164)
    }
  })
  let t161 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_LE_RNEG"), thm_store.get("INT_ADD_LID"), thm_store.get("INT_OF_NUM_LE"), @arith.thm("LE")]),
  )
  let t160 = @bool.spec(@term_syntax.parse_term("(i : Int)"), thm_store.get("INT_IMAGE"))
  let t169 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.disj_cases_then(
            @tactics.choose_then(fn(
              x157 : @kernel.Thm,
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
              let s158 = @tactics.subst1_tac(x157)
              fn(
                x159 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                s158(x159)
              }
            }),
          )(t160),
          t161,
        ),
        t165,
      ),
      t166,
    ),
    t168,
  ])
  let t170 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
        @tactics.disch_tac,
      ),
      @tactics.gen_tac,
    ),
    t169,
  )
  thm_store.set("INT_FORALL_POS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, (∀ n : Num, P(int_of_num(n))) == (∀ i : Int, int_le(int_of_num(0), i) → P(i))"),
      t170,
    ),
  )
}

///|
/// INT_EXISTS_POS
fn step_321() -> Unit raise {
  let t173 = @meson.meson_tac(@list.List([]))
  let t172 = @simp.rewrite_tac(
    @list.List([@class.thm("NOT_EXISTS_THM"), thm_store.get("INT_FORALL_POS")]),
  )
  let t174 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.gen_rewrite_tac(
          fn(
            x171 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x171
          },
          @list.List([
            @class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (!p == !q)")),
          ]),
        ),
      ),
      t172,
    ),
    t173,
  )
  thm_store.set("INT_EXISTS_POS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, (∃ n : Num, P(int_of_num(n))) == (∃ i : Int, int_le(int_of_num(0), i) && P(i))"),
      t174,
    ),
  )
}

///|
/// INT_FORALL_ABS
fn step_322() -> Unit raise {
  let t175 = @meson.meson_tac(@list.List([thm_store.get("INT_ABS_POS"), thm_store.get("INT_ABS_REFL")]))
  let t176 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INT_FORALL_POS")])),
    t175,
  )
  thm_store.set("INT_FORALL_ABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, (∀ n : Num, P(int_of_num(n))) == (∀ x : Int, P(int_abs(x)))"),
      t176,
    ),
  )
}

///|
/// INT_EXISTS_ABS
fn step_323() -> Unit raise {
  let t179 = @meson.meson_tac(@list.List([]))
  let t178 = @simp.rewrite_tac(
    @list.List([@class.thm("NOT_EXISTS_THM"), thm_store.get("INT_FORALL_ABS")]),
  )
  let t180 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.gen_rewrite_tac(
          fn(
            x177 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x177
          },
          @list.List([
            @class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (!p == !q)")),
          ]),
        ),
      ),
      t178,
    ),
    t179,
  )
  thm_store.set("INT_EXISTS_ABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Int) -> Bool, (∃ n : Num, P(int_of_num(n))) == (∃ x : Int, P(int_abs(x)))"),
      t180,
    ),
  )
}

///|
/// INT_POW
fn step_324() -> Unit raise {
  let t181 = @simp.rewrite_tac(
    @lib.map(int_of_real_thm, @bool.conjuncts_rule(@realax.thm("real_pow"))),
  )
  thm_store.set("INT_POW",
    @tactics.prove(
      @term_syntax.parse_term("pow((x : Int), 0) == int_of_num(1) && (∀ n : Num, pow(x, SUC(n)) == x * pow(x, n))"),
      t181,
    ),
  )
}

///|
/// INT_ABS
fn step_325() -> Unit raise {
  let t182 = @simp.rewrite_tac(@list.List([thm_store.get("int_eq")]))
  let t183 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @tactics.mp_tac(
          int_of_real_thm(
            @bool.spec(@term_syntax.parse_term("(x : Real)"), @realax.thm("real_abs")),
          ),
        ),
      ),
      @class.cond_cases_tac,
    ),
    t182,
  )
  thm_store.set("INT_ABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, int_abs(x) == (if int_le(int_of_num(0), x) { x } else { int_neg(x) })"),
      t183,
    ),
  )
}

///|
/// INT_GE
fn step_326() -> Unit raise {
  let t184 = @simp.rewrite_tac(
    @list.List([thm_store.get("int_ge"), thm_store.get("int_le"), @realax.thm("real_ge")]),
  )
  thm_store.set("INT_GE",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_ge(x, y) == int_le(y, x)"), t184),
  )
}

///|
/// INT_GT
fn step_327() -> Unit raise {
  let t185 = @simp.rewrite_tac(
    @list.List([thm_store.get("int_gt"), thm_store.get("int_lt"), @realax.thm("real_gt")]),
  )
  thm_store.set("INT_GT",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_gt(x, y) == int_lt(y, x)"), t185),
  )
}

///|
/// INT_LT
fn step_328() -> Unit raise {
  let t186 = @simp.rewrite_tac(
    @list.List([thm_store.get("int_lt"), thm_store.get("int_le"), @realax.thm("real_lt")]),
  )
  thm_store.set("INT_LT",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_lt(x, y) == !int_le(y, x)"), t186),
  )
}

///|
/// INT_ARITH
fn step_329() -> Unit raise {
  let t187 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_NOT_LE"), thm_store.get("INT_NOT_LT"), thm_store.get("INT_NOT_EQ"), thm_store.get("INT_LT_DISCRETE")]),
  )
  let pth = @tactics.prove(
    @term_syntax.parse_term("!((x : Int) <= (y : Int)) == (y + int_of_num(1) <= x) && !(x < y) == (y <= x) && !(x == y) == (x + int_of_num(1) <= y || y + int_of_num(1) <= x) && (x < y) == (x + int_of_num(1) <= y)"),
    t187,
  )
  let atom_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x188 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x188
    },
    @list.List([pth]),
  )
  let bub_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x189 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s190 = @equal.top_sweep_conv(x189)
      fn(x191 : @kernel.Term) -> @kernel.Thm raise { s190(x191) }
    },
    @list.List([
      thm_store.get("int_eq"),
      thm_store.get("int_le"),
      thm_store.get("int_lt"),
      thm_store.get("int_ge"),
      thm_store.get("int_gt"),
      thm_store.get("int_of_num_th"),
      thm_store.get("int_neg_th"),
      thm_store.get("int_add_th"),
      thm_store.get("int_mul_th"),
      thm_store.get("int_sub_th"),
      thm_store.get("int_pow_th"),
      thm_store.get("int_abs_th"),
      thm_store.get("int_max_th"),
      thm_store.get("int_min_th"),
    ]),
  )
  let base_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.try_conv(atom_conv),
    bub_conv,
  )
  let nnf_norm_conv : (@kernel.Term) -> @kernel.Thm raise = @canon.gen_nnf_conv(
    false,
  )(
    (
      base_conv,
      fn(x192 : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
        let t = x192
        let t193 = base_conv(@bool.mk_neg(t))
        (base_conv(t), t193)
      },
    ),
  )
  let t198 = @equal.depth_binop_conv(
    @term_syntax.parse_term("op_bslash_slash"),
    @canon.conds_elim_conv,
  )
  let t197 = @simp.gen_rewrite_conv(
    fn(
      x194 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s195 = @equal.depth_conv(x194)
      fn(x196 : @kernel.Term) -> @kernel.Thm raise { s195(x196) }
    },
    @list.List([thm_store.get("INT_GT"), thm_store.get("INT_GE")]),
  )
  let init_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.thenc(
      @equal.thenc(
        @equal.thenc(
          @equal.thenc(
            @equal.top_depth_conv(@equal.beta_conv),
            @canon.presimp_conv,
          ),
          t197,
        ),
        @canon.nnf_conv,
      ),
      t198,
    ),
    nnf_norm_conv,
  )
  let p_tm = @term_syntax.parse_term("(p : Bool)")
  let not_tm = @term_syntax.parse_term("op_tilde")
  let pth_1 = @class.taut(@basics.mk_eq(@bool.mk_neg(@bool.mk_neg(p_tm)), p_tm))
  int_arith_v1_c.set(fn(x199 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x199
    let th0 = @kernel.inst_rule(@list.List([(tm, p_tm)]), pth_1)
    let th1 = init_conv(@bool.mk_neg(tm))
    let th2 = @calc_rat.real_arith(
      @bool.mk_neg(@kernel.rand(@kernel.concl(th1))),
    )
    @kernel.eq_mp(
      th0,
      @kernel.eq_mp(@equal.ap_term(not_tm, @equal.sym(th1)), th2),
    )
  })
}

///|
let int_arith_v1_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_ARITH",
)

///|
/// `INT_ARITH`
pub fn int_arith_v1(x : @kernel.Term) -> @kernel.Thm raise {
  int_arith_v1_c.get()(x)
}

///|
/// INT_ARITH_TAC
fn step_330() -> Unit {
  int_arith_tac_v1_c.set(
    @tactics.conv_tac(fn(x200 : @kernel.Term) -> @kernel.Thm raise {
      @bool.eqt_intro(int_arith_v1(x200))
    }),
  )
}

///|
let int_arith_tac_v1_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "INT_ARITH_TAC",
)

///|
/// `INT_ARITH_TAC`
pub fn int_arith_tac_v1(x : @tactics.Goal) -> @tactics.Goalstate raise {
  int_arith_tac_v1_c.get()(x)
}

///|
/// ASM_INT_ARITH_TAC
fn step_331() -> Unit {
  asm_int_arith_tac_v1_c.set(
    @tactics.then_tac(
      @tactics.repeat_tac(
        @tactics.first_x_assum(fn(
          x210 : @kernel.Thm,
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
            x201 : @kernel.Thm,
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
            let s202 = @tactics.mp_tac(x201)
            fn(
              x203 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s202(x203)
            }
          })(
            ((x209 : @kernel.Thm) => {
              @lib.check(
                fn(x208 : @kernel.Thm) -> Bool {
                  (fn(x206 : @kernel.Term) -> Bool {
                    (fn(x204 : Bool) -> Bool { !x204 })(
                      (fn(x205 : @kernel.Term) -> Bool {
                        @basics.is_forall(x205)
                      })(x206),
                    )
                  })(
                    (fn(x207 : @kernel.Thm) -> @kernel.Term {
                      @kernel.concl(x207)
                    })(x208),
                  )
                },
                x209,
              )
            })(x210),
          )
        }),
      ),
      int_arith_tac_v1,
    ),
  )
}

///|
let asm_int_arith_tac_v1_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "ASM_INT_ARITH_TAC",
)

///|
/// `ASM_INT_ARITH_TAC`
pub fn asm_int_arith_tac_v1(x : @tactics.Goal) -> @tactics.Goalstate raise {
  asm_int_arith_tac_v1_c.get()(x)
}

///|
/// INT_SUB
fn step_332() -> Unit raise {
  thm_store.set("INT_SUB", int_arith_v1(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_sub(x, y) == int_add(x, int_neg(y))")))
}

///|
/// INT_MAX
fn step_333() -> Unit raise {
  thm_store.set("INT_MAX",
    int_arith_v1(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_max(x, y) == (if int_le(x, y) { y } else { x })")),
  )
}

///|
/// INT_MIN
fn step_334() -> Unit raise {
  thm_store.set("INT_MIN",
    int_arith_v1(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_min(x, y) == (if int_le(x, y) { x } else { y })")),
  )
}

///|
/// INT_OF_NUM_EXISTS
fn step_335() -> Unit raise {
  let t214 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t213 = @simp.rewrite_tac(@list.List([@theorems.thm("OR_EXISTS_THM")]))
  let t212 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(x : Int)"), thm_store.get("INT_IMAGE")),
  )
  let t211 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_POS")]))
  let t215 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
              @tactics.strip_tac,
            ),
            t211,
          ),
          t212,
        ),
        t213,
      ),
      t214,
    ),
    asm_int_arith_tac_v1,
  )
  thm_store.set("INT_OF_NUM_EXISTS",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, (∃ n : Num, x == int_of_num(n)) == int_le(int_of_num(0), x)"), t215),
  )
}

///|
/// INT_LE_DISCRETE
fn step_336() -> Unit raise {
  thm_store.set("INT_LE_DISCRETE",
    int_arith_v1(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_le(x, y) == int_lt(x, int_add(y, int_of_num(1)))")),
  )
}

///|
/// INT_LE_TRANS_LE
fn step_337() -> Unit raise {
  let t216 = @meson.meson_tac(@list.List([thm_store.get("INT_LE_TRANS"), thm_store.get("INT_LE_REFL")]))
  thm_store.set("INT_LE_TRANS_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_le(x, y) == (∀ z : Int, int_le(y, z) → int_le(x, z))"),
      t216,
    ),
  )
}

///|
/// INT_LE_TRANS_LT
fn step_338() -> Unit raise {
  let t220 = @term_syntax.parse_term("int_add((y : Int), int_of_num(1))")
  let t223 = @tactics.disch_then(fn(
    x222 : @kernel.Thm,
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
      x217 : @kernel.Thm,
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
      let s218 = @tactics.mp_tac(x217)
      fn(
        x219 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s218(x219)
      }
    })(((x221 : @kernel.Thm) => @bool.spec(t220, x221))(x222))
  })
  let t224 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.eq_tac,
        ),
        @list.List([int_arith_tac_v1, @tactics.all_tac]),
      ),
      t223,
    ),
    int_arith_tac_v1,
  )
  thm_store.set("INT_LE_TRANS_LT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_le(x, y) == (∀ z : Int, int_lt(y, z) → int_lt(x, z))"),
      t224,
    ),
  )
}

///|
/// INT_MUL_EQ_1
fn step_339() -> Unit raise {
  let t230 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_EQ_1")]))
  let t228 = int_arith_v1(@term_syntax.parse_term("!(int_of_num((n : Num)) == int_neg(int_of_num(1)))"))
  let t229 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("INT_MUL_LNEG"),
      thm_store.get("INT_MUL_RNEG"),
      thm_store.get("INT_NEG_NEG"),
      int_arith_v1(@term_syntax.parse_term("!(int_neg(int_of_num((n : Num))) == int_of_num(1))")),
      thm_store.get("INT_OF_NUM_MUL"),
      t228,
      thm_store.get("INT_OF_NUM_EQ"),
      thm_store.get("INT_NEG_EQ"),
    ]),
  )
  let t227 = @tactics.repeat_tac(@tactics.strip_tac)
  let t226 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(y : Int)"), thm_store.get("INT_IMAGE")),
  )
  let t225 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(x : Int)"), thm_store.get("INT_IMAGE")),
  )
  let t231 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t225),
          t226,
        ),
        t227,
      ),
      t229,
    ),
    t230,
  )
  thm_store.set("INT_MUL_EQ_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, (x * y == int_of_num(1)) == (x == int_of_num(1) && y == int_of_num(1) || x == -int_of_num(1) && y == -int_of_num(1))"),
      t231,
    ),
  )
}

///|
/// INT_ABS_MUL_1
fn step_340() -> Unit raise {
  let t239 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_FORALL_POS")),
      thm_store.get("INT_OF_NUM_MUL"),
      thm_store.get("INT_OF_NUM_EQ"),
      @arith.thm("MULT_EQ_1"),
    ]),
  )
  let t237 = @term_syntax.parse_term("(a : Int)")
  let t238 = @tactics.spec_tac(@term_syntax.parse_term("int_abs((x : Int))"), t237)
  let t236 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(x : Int)"), thm_store.get("INT_ABS_POS")),
  )
  let t234 = @term_syntax.parse_term("(b : Int)")
  let t235 = @tactics.spec_tac(@term_syntax.parse_term("int_abs((y : Int))"), t234)
  let t233 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(y : Int)"), thm_store.get("INT_ABS_POS")),
  )
  let t232 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ABS_MUL")]))
  let t240 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t232),
            t233,
          ),
          t235,
        ),
        t236,
      ),
      t238,
    ),
    t239,
  )
  thm_store.set("INT_ABS_MUL_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, (abs(x * y) == int_of_num(1)) == (abs(x) == int_of_num(1) && abs(y) == int_of_num(1))"),
      t240,
    ),
  )
}

///|
/// INT_WOP
fn step_341() -> Unit raise {
  let t247 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@arith.thm("NOT_LE")), @class.thm("CONTRAPOS_THM")]),
  )
  let t246 = @simp.gen_rewrite_tac(
    fn(
      x243 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s244 = @equal.land_conv(x243)
      fn(x245 : @kernel.Term) -> @kernel.Thm raise { s244(x245) }
    },
    @list.List([@arith.thm("num_WOP")]),
  )
  let t242 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")]))
  let t241 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("IMP_CONJ"),
      @equal.gsym(thm_store.get("INT_FORALL_POS")),
      thm_store.get("INT_OF_NUM_LE"),
    ]),
  )
  let t248 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.once_rewrite_tac(
            @list.List([
              @meson.meson(
                @list.List([]),
                @term_syntax.parse_term("(∃ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) == !(∀ x : _, P(x) → !Q(x))"),
              ),
            ]),
          ),
          t241,
        ),
        t242,
      ),
      t246,
    ),
    t247,
  )
  thm_store.set("INT_WOP",
    @tactics.prove(
      @term_syntax.parse_term("(∃ x : Int, int_of_num(0) <= x && (P : (Int) -> Bool)(x)) == (∃ x : Int, int_of_num(0) <= x && P(x) && (∀ y : Int, int_of_num(0) <= y && P(y) → x <= y))"),
      t248,
    ),
  )
}

///|
/// INT_ARCH
fn step_342() -> Unit raise {
  let t272 = int_arith_v1(
    @term_syntax.parse_term("!((d : Int) == int_of_num(0)) → int_lt(int_of_num(0), d) || int_lt(int_of_num(0), int_neg(d))"),
  )
  let t273 = @meson.asm_meson_tac(
    @list.List([int_arith_v1(@term_syntax.parse_term("int_mul(int_neg((x : Int)), (y : Int)) == int_mul(x, int_neg(y))")), t272]),
  )
  let t270 = int_arith_v1(
    @term_syntax.parse_term("!((d : Int) == int_of_num(0)) → int_lt(int_of_num(0), d) || int_lt(int_of_num(0), int_neg(d))"),
  )
  let t271 = @list.List([
    @meson.asm_meson_tac(
      @list.List([int_arith_v1(@term_syntax.parse_term("int_mul(int_neg((x : Int)), (y : Int)) == int_mul(x, int_neg(y))")), t270]),
    ),
    @tactics.all_tac,
  ])
  let t269 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ x : Int, ∀ d : Int, !(d == int_of_num(0)) → (∃ c : Int, int_lt(x, int_mul(c, d)))"),
    fn(
      x266 : @kernel.Thm,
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
      let s267 = @tactics.assume_tac(x266)
      fn(
        x268 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s267(x268)
      }
    },
  )
  let t264 = @meson.asm_meson_tac(
    @list.List([
      thm_store.get("INT_POS"),
      thm_store.get("INT_LE_LMUL"),
      int_arith_v1(
        @term_syntax.parse_term("(x : Int) + int_of_num(1) <= int_of_num((n : Num)) && int_of_num(n) * int_of_num(1) <= int_of_num(n) * (d : Int) → x + int_of_num(1) <= int_of_num(n) * d"),
      ),
    ]),
  )
  let t263 = @simp.rewrite_tac(@list.List([thm_store.get("INT_LT_DISCRETE"), thm_store.get("INT_ADD_LID")]))
  let t265 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t263),
      t264,
    ),
    @tactics.all_tac,
  ])
  let t262 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ x : Int, ∀ d : Int, int_lt(int_of_num(0), d) → (∃ c : Int, int_lt(x, int_mul(c, d)))"),
    fn(
      x259 : @kernel.Thm,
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
      let s260 = @tactics.assume_tac(x259)
      fn(
        x261 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s260(x261)
      }
    },
  )
  let t258 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("INT_LE_TOTAL")])),
    @tactics.all_tac,
  ])
  let t257 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Int, ∃ n : Num, int_le(x, int_of_num(n))"), fn(
    x254 : @kernel.Thm,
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
    let s255 = @tactics.assume_tac(x254)
    fn(
      x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s255(x256)
    }
  })
  let t252 = @meson.meson_tac(@list.List([@arith.thm("LE_REFL")]))
  let t253 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@equal.gsym(thm_store.get("INT_FORALL_POS")), thm_store.get("INT_OF_NUM_LE")]),
      ),
      t252,
    ),
    @tactics.all_tac,
  ])
  let t274 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.subgoal_then(
                    @term_syntax.parse_term("∀ x : Int, int_le(int_of_num(0), x) → (∃ n : Num, int_le(x, int_of_num(n)))"),
                    fn(
                      x249 : @kernel.Thm,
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
                      let s250 = @tactics.assume_tac(x249)
                      fn(
                        x251 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                        s250(x251)
                      }
                    },
                  ),
                  t253,
                ),
                t257,
              ),
              t258,
            ),
            t262,
          ),
          t265,
        ),
        t269,
      ),
      t271,
    ),
    t273,
  )
  thm_store.set("INT_ARCH",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ d : Int, !(d == int_of_num(0)) → (∃ c : Int, int_lt(x, int_mul(c, d)))"),
      t274,
    ),
  )
}

///|
/// INT_DIVMOD_EXIST_0
fn step_343() -> Unit raise {
  let t316 = @term_syntax.parse_term("if int_le(int_of_num(0), (n : Int)) { int_add((q : Int), int_of_num(1)) } else { int_sub(q, int_of_num(1)) }")
  let t319 = @tactics.disch_then(fn(
    x318 : @kernel.Thm,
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
      x313 : @kernel.Thm,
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
      let s314 = @tactics.mp_tac(x313)
      fn(
        x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s314(x315)
      }
    })(((x317 : @kernel.Thm) => @bool.spec(t316, x317))(x318))
  })
  let t312 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t308 = @term_syntax.parse_term("int_sub((r : Int), int_abs((n : Int)))")
  let t311 = @tactics.first_x_assum(fn(
    x310 : @kernel.Thm,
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
      x305 : @kernel.Thm,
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
      let s306 = @tactics.mp_tac(x305)
      fn(
        x307 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s306(x307)
      }
    })(((x309 : @kernel.Thm) => @bool.spec(t308, x309))(x310))
  })
  let t304 = @simp.asm_rewrite_tac(@list.List([]))
  let t303 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Int)"))
  let t302 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t301 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_AND_EXISTS_THM"),
      @theorems.thm("RIGHT_AND_EXISTS_THM"),
    ]),
  )
  let t300 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Int)"))
  let t299 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t320 = @tactics.then_tac(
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
                        @simp.gen_rewrite_tac(
                          fn(
                            x296 : (@kernel.Term) -> @kernel.Thm raise,
                          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                            let s297 = @equal.land_conv(x296)
                            fn(x298 : @kernel.Term) -> @kernel.Thm raise {
                              s297(x298)
                            }
                          },
                          @list.List([thm_store.get("INT_WOP")]),
                        ),
                        t299,
                      ),
                      t300,
                    ),
                    t301,
                  ),
                  t302,
                ),
                t303,
              ),
              @tactics.strip_tac,
            ),
            t304,
          ),
          t311,
        ),
        t312,
      ),
      t319,
    ),
    asm_int_arith_tac_v1,
  )
  let t295 = @list.List([
    asm_int_arith_tac_v1,
    @tactics.then_tac(
      @tactics.exists_tac(@term_syntax.parse_term("int_neg((s : Int))")),
      int_arith_tac_v1,
    ),
  ])
  let t294 = @tactics.exists_tac(@term_syntax.parse_term("int_add((m : Int), int_mul((s : Int), (n : Int)))"))
  let t291 = @term_syntax.parse_term("(s : Int)")
  let t293 = @tactics.disch_then((x292 : @kernel.Thm) => {
    @tactics.x_choose_tac(t291, x292)
  })
  let t289 = @drule.match_mp(thm_store.get("INT_ARCH"))
  let t286 = @term_syntax.parse_term("int_neg((m : Int))")
  let t321 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.first_assum(fn(
              x290 : @kernel.Thm,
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
                x288 : @kernel.Thm,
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
                  x283 : @kernel.Thm,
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
                  let s284 = @tactics.mp_tac(x283)
                  fn(
                    x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                    s284(x285)
                  }
                })(((x287 : @kernel.Thm) => @bool.spec(t286, x287))(x288))
              })(t289(x290))
            }),
            t293,
          ),
          t294,
        ),
        @tactics.conj_tac,
      ),
      t295,
    ),
    t320,
  ])
  let t282 = @tactics.subgoal_then(
    @term_syntax.parse_term("∃ r : Int, int_le(int_of_num(0), r) && (∃ q : Int, (m : Int) == int_add(int_mul((n : Int), q), r))"),
    fn(
      x279 : @kernel.Thm,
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
      let s280 = @tactics.mp_tac(x279)
      fn(
        x281 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s280(x281)
      }
    },
  )
  let t278 = @simp.gen_rewrite_tac(
    fn(
      x277 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x277
    },
    @list.List([@theorems.thm("SWAP_EXISTS_THM")]),
  )
  let t276 = @simp.asm_rewrite_tac(
    @list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]),
  )
  let t275 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t322 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t275),
          t276,
        ),
        t278,
      ),
      t282,
    ),
    t321,
  )
  thm_store.set("INT_DIVMOD_EXIST_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∃ q : Int, ∃ r : Int, (if n == int_of_num(0) { q == int_of_num(0) && r == m } else { int_of_num(0) <= r && r < abs(n) && m == q * n + r })"),
      t322,
    ),
  )
}

///|
/// int.ml:816
fn step_344() -> Unit {
  @printer.parse_as_infix("div", (22L, "left"))
}

///|
/// int.ml:817
fn step_345() -> Unit {
  @printer.parse_as_infix("rem", (22L, "left"))
}

///|
/// INT_DIVISION_0
fn step_346() -> Unit raise {
  let t323 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(
    thm_store.get("INT_DIVMOD_EXIST_0"),
  )
  thm_store.set("INT_DIVISION_0",
    @nums.new_specification(@list.List(["div", "rem"]))(t323),
  )
}

///|
/// INT_DIVISION
fn step_347() -> Unit raise {
  let t324 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVISION_0")]))
  thm_store.set("INT_DIVISION",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, !(n == int_of_num(0)) → m == div(m, n) * n + rem(m, n) && int_of_num(0) <= rem(m, n) && rem(m, n) < abs(n)"),
      t324,
    ),
  )
}

///|
/// INT_DIVISION_SIMP
fn step_348() -> Unit raise {
  let t327 = @tactics.conv_tac(int_arith_v1)
  let t326 = @simp.asm_simp_tac(@list.List([]))
  let t325 = @tactics.repeat_tac(
    @tactics.then_tac(
      @tactics.match_mp_tac(@theorems.thm("MONO_FORALL")),
      @tactics.gen_tac,
    ),
  )
  let t328 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.mp_tac(thm_store.get("INT_DIVISION_0")), t325),
        @class.cond_cases_tac,
      ),
      t326,
    ),
    t327,
  )
  thm_store.set("INT_DIVISION_SIMP",
    @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, int_add(int_mul(div(m, n), n), rem(m, n)) == m"), t328),
  )
}

///|
/// INT_REM_POS
fn step_349() -> Unit raise {
  let t329 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVISION")]))
  thm_store.set("INT_REM_POS",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, !(b == int_of_num(0)) → int_le(int_of_num(0), rem(a, b))"),
      t329,
    ),
  )
}

///|
/// INT_DIV_0
fn step_350() -> Unit raise {
  let t330 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVISION_0")]))
  thm_store.set("INT_DIV_0", @tactics.prove(@term_syntax.parse_term("∀ m : Int, div(m, int_of_num(0)) == int_of_num(0)"), t330))
}

///|
/// INT_REM_0
fn step_351() -> Unit raise {
  let t331 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVISION_0")]))
  thm_store.set("INT_REM_0", @tactics.prove(@term_syntax.parse_term("∀ m : Int, rem(m, int_of_num(0)) == m"), t331))
}

///|
/// INT_REM_POS_EQ
fn step_352() -> Unit raise {
  let t333 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_REM_POS")]))
  let t332 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t334 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t332),
    t333,
  )
  thm_store.set("INT_REM_POS_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, int_le(int_of_num(0), rem(m, n)) == (n == int_of_num(0) → int_le(int_of_num(0), m))"),
      t334,
    ),
  )
}

///|
/// INT_REM_DIV
fn step_353() -> Unit raise {
  let t335 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIVISION_SIMP")]))
  let t336 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        int_arith_v1(@term_syntax.parse_term("((a : Int) == int_sub((b : Int), (c : Int))) == (int_add(c, a) == b)")),
      ]),
    ),
    t335,
  )
  thm_store.set("INT_REM_DIV",
    @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, rem(m, n) == int_sub(m, int_mul(div(m, n), n))"), t336),
  )
}

///|
/// INT_LT_REM
fn step_354() -> Unit raise {
  let t337 = @meson.meson_tac(
    @list.List([
      thm_store.get("INT_DIVISION"),
      thm_store.get("INT_LT_REFL"),
      int_arith_v1(@term_syntax.parse_term("int_lt(int_of_num(0), (n : Int)) → int_abs(n) == n")),
    ]),
  )
  thm_store.set("INT_LT_REM",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ n : Int, int_lt(int_of_num(0), n) → int_lt(rem(x, n), n)"), t337),
  )
}

///|
/// INT_LT_REM_EQ
fn step_355() -> Unit raise {
  let t342 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_REM_POS")]))
  let t341 = @tactics.match_mp_tac(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("INT_LET_TRANS")),
  )
  let t340 = @simp.rewrite_tac(@list.List([thm_store.get("INT_LT_REM")]))
  let t339 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_LT_REFL")]))
  let t338 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t343 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t338),
            t339,
          ),
          @tactics.eq_tac,
        ),
        t340,
      ),
      t341,
    ),
    t342,
  )
  thm_store.set("INT_LT_REM_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, int_lt(rem(m, n), n) == (int_lt(int_of_num(0), n) || n == int_of_num(0) && int_lt(m, int_of_num(0)))"),
      t343,
    ),
  )
}

///|
let int_le_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_LE_CONV")

///|
/// `INT_LE_CONV`
pub fn int_le_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_le_conv_c.get()(x)
}

///|
let int_lt_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_LT_CONV")

///|
/// `INT_LT_CONV`
pub fn int_lt_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_lt_conv_c.get()(x)
}

///|
let int_ge_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_GE_CONV")

///|
/// `INT_GE_CONV`
pub fn int_ge_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_ge_conv_c.get()(x)
}

///|
let int_gt_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_GT_CONV")

///|
/// `INT_GT_CONV`
pub fn int_gt_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_gt_conv_c.get()(x)
}

///|
let int_eq_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_EQ_CONV")

///|
/// `INT_EQ_CONV`
pub fn int_eq_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_eq_conv_c.get()(x)
}

///|
/// INT_LE_CONV, INT_LT_CONV, INT_GE_CONV, INT_GT_CONV, INT_EQ_CONV
fn step_356() -> Unit raise {
  let tth = @class.taut(
    @term_syntax.parse_term("(false && false) == false && (false && true) == false && (true && false) == false && (true && true) == true"),
  )
  let nth = @class.taut(@term_syntax.parse_term("!true == false && !false == true"))
  let t345 = @simp.gen_rewrite_conv(
    fn(
      x344 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x344
    },
    @list.List([tth]),
  )
  let num2_eq_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.binop_conv(@calc_num.num_eq_conv),
    t345,
  )
  let t347 = @simp.gen_rewrite_conv(
    fn(
      x346 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x346
    },
    @list.List([nth]),
  )
  let num2_ne_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.rand_conv(num2_eq_conv),
    t347,
  )
  let t351 = @simp.rewrite_tac(@list.List([@arith.thm("LE"), @arith.thm("ADD_EQ_0")]))
  let t350 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_OF_NUM_ADD"), thm_store.get("INT_OF_NUM_LE"), @arith.thm("LE_0")]),
  )
  let t349 = @simp.rewrite_tac(@list.List([thm_store.get("INT_LE_LNEG"), thm_store.get("INT_LE_RNEG")]))
  let t352 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("INT_LE_NEG2")])), t349),
      t350,
    ),
    t351,
  )
  let t353 = (
    @term_syntax.parse_term("(-int_of_num((m : Num)) <= int_of_num((n : Num))) == true && (int_of_num(m) <= int_of_num(n)) == (m <= n) && (-int_of_num(m) <= -int_of_num(n)) == (n <= m) && (int_of_num(m) <= -int_of_num(n)) == (m == 0 && n == 0)"),
    t352,
  )
  let (int_le_conv_1, int_lt_conv_1, int_ge_conv_1, int_gt_conv_1, int_eq_conv_1
  ) = match
    @bool.conjuncts_rule(
      (fn(
        x348 : (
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
        @tactics.prove(x348.0, x348.1)
      })(t353),
    ) {
    More(
      pth_le1,
      tail=More(pth_le2a, tail=More(pth_le2b, tail=More(pth_le3, tail=Empty)))
    ) => {
      let t357 = @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x356 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x356
          },
          @list.List([pth_le3]),
        ),
        num2_eq_conv,
      )
      let t358 = @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x355 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x355
          },
          @list.List([pth_le2a, pth_le2b]),
        ),
        @calc_num.num_le_conv,
      )
      let int_le_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.first_conv(
        @list.List([
          @simp.gen_rewrite_conv(
            fn(
              x354 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              x354
            },
            @list.List([pth_le1]),
          ),
          t358,
          t357,
        ]),
      )
      let t360 = @tactics.conv_tac(@class.taut)
      let t361 = @tactics.then_tac(
        @simp.rewrite_tac(
          @list.List([
            pth_le1,
            pth_le2a,
            pth_le2b,
            pth_le3,
            @equal.gsym(@arith.thm("NOT_LE")),
            thm_store.get("INT_LT"),
          ]),
        ),
        t360,
      )
      let t362 = (
        @term_syntax.parse_term("(int_of_num((m : Num)) < -int_of_num((n : Num))) == false && (int_of_num(m) < int_of_num(n)) == (m < n) && (-int_of_num(m) < -int_of_num(n)) == (n < m) && (-int_of_num(m) < int_of_num(n)) == !(m == 0 && n == 0)"),
        t361,
      )
      match
        @bool.conjuncts_rule(
          (fn(
            x359 : (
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
            @tactics.prove(x359.0, x359.1)
          })(t362),
        ) {
        More(
          pth_lt1,
          tail=More(
            pth_lt2a,
            tail=More(pth_lt2b, tail=More(pth_lt3, tail=Empty))
          )
        ) => {
          let t366 = @equal.thenc(
            @simp.gen_rewrite_conv(
              fn(
                x365 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                x365
              },
              @list.List([pth_lt3]),
            ),
            num2_ne_conv,
          )
          let t367 = @equal.thenc(
            @simp.gen_rewrite_conv(
              fn(
                x364 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                x364
              },
              @list.List([pth_lt2a, pth_lt2b]),
            ),
            @calc_num.num_lt_conv,
          )
          let int_lt_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.first_conv(
            @list.List([
              @simp.gen_rewrite_conv(
                fn(
                  x363 : (@kernel.Term) -> @kernel.Thm raise,
                ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                  x363
                },
                @list.List([pth_lt1]),
              ),
              t367,
              t366,
            ]),
          )
          let t369 = @tactics.conv_tac(@class.taut)
          let t370 = @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([pth_le1, pth_le2a, pth_le2b, pth_le3, thm_store.get("INT_GE")]),
            ),
            t369,
          )
          let t371 = (
            @term_syntax.parse_term("(int_of_num((m : Num)) >= -int_of_num((n : Num))) == true && (int_of_num(m) >= int_of_num(n)) == (n <= m) && (-int_of_num(m) >= -int_of_num(n)) == (m <= n) && (-int_of_num(m) >= int_of_num(n)) == (m == 0 && n == 0)"),
            t370,
          )
          match
            @bool.conjuncts_rule(
              (fn(
                x368 : (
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
                  ) raise,
                ),
              ) -> @kernel.Thm raise {
                @tactics.prove(x368.0, x368.1)
              })(t371),
            ) {
            More(
              pth_ge1,
              tail=More(
                pth_ge2a,
                tail=More(pth_ge2b, tail=More(pth_ge3, tail=Empty))
              )
            ) => {
              let t375 = @equal.thenc(
                @simp.gen_rewrite_conv(
                  fn(
                    x374 : (@kernel.Term) -> @kernel.Thm raise,
                  ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                    x374
                  },
                  @list.List([pth_ge3]),
                ),
                num2_eq_conv,
              )
              let t376 = @equal.thenc(
                @simp.gen_rewrite_conv(
                  fn(
                    x373 : (@kernel.Term) -> @kernel.Thm raise,
                  ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                    x373
                  },
                  @list.List([pth_ge2a, pth_ge2b]),
                ),
                @calc_num.num_le_conv,
              )
              let int_ge_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.first_conv(
                @list.List([
                  @simp.gen_rewrite_conv(
                    fn(
                      x372 : (@kernel.Term) -> @kernel.Thm raise,
                    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                      x372
                    },
                    @list.List([pth_ge1]),
                  ),
                  t376,
                  t375,
                ]),
              )
              let t378 = @tactics.conv_tac(@class.taut)
              let t379 = @tactics.then_tac(
                @simp.rewrite_tac(
                  @list.List([pth_lt1, pth_lt2a, pth_lt2b, pth_lt3, thm_store.get("INT_GT")]),
                ),
                t378,
              )
              let t380 = (
                @term_syntax.parse_term("(-int_of_num((m : Num)) > int_of_num((n : Num))) == false && (int_of_num(m) > int_of_num(n)) == (n < m) && (-int_of_num(m) > -int_of_num(n)) == (m < n) && (int_of_num(m) > -int_of_num(n)) == !(m == 0 && n == 0)"),
                t379,
              )
              match
                @bool.conjuncts_rule(
                  (fn(
                    x377 : (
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
                      ) raise,
                    ),
                  ) -> @kernel.Thm raise {
                    @tactics.prove(x377.0, x377.1)
                  })(t380),
                ) {
                More(
                  pth_gt1,
                  tail=More(
                    pth_gt2a,
                    tail=More(pth_gt2b, tail=More(pth_gt3, tail=Empty))
                  )
                ) => {
                  let t384 = @equal.thenc(
                    @simp.gen_rewrite_conv(
                      fn(
                        x383 : (@kernel.Term) -> @kernel.Thm raise,
                      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                        x383
                      },
                      @list.List([pth_gt3]),
                    ),
                    num2_ne_conv,
                  )
                  let t385 = @equal.thenc(
                    @simp.gen_rewrite_conv(
                      fn(
                        x382 : (@kernel.Term) -> @kernel.Thm raise,
                      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                        x382
                      },
                      @list.List([pth_gt2a, pth_gt2b]),
                    ),
                    @calc_num.num_lt_conv,
                  )
                  let int_gt_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.first_conv(
                    @list.List([
                      @simp.gen_rewrite_conv(
                        fn(
                          x381 : (@kernel.Term) -> @kernel.Thm raise,
                        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                          x381
                        },
                        @list.List([pth_gt1]),
                      ),
                      t385,
                      t384,
                    ]),
                  )
                  let t389 = @tactics.conv_tac(@class.taut)
                  let t388 = @simp.rewrite_tac(
                    @list.List([
                      pth_le1,
                      pth_le2a,
                      pth_le2b,
                      pth_le3,
                      @arith.thm("LE"),
                      @arith.thm("LE_0"),
                    ]),
                  )
                  let t387 = @equal.gsym(@arith.thm("LE_ANTISYM"))
                  let t390 = @tactics.then_tac(
                    @tactics.then_tac(
                      @simp.rewrite_tac(
                        @list.List([@equal.gsym(thm_store.get("INT_LE_ANTISYM")), t387]),
                      ),
                      t388,
                    ),
                    t389,
                  )
                  let t391 = (
                    @term_syntax.parse_term("(int_of_num((m : Num)) == int_of_num((n : Num))) == (m == n) && (-int_of_num(m) == -int_of_num(n)) == (m == n) && (-int_of_num(m) == int_of_num(n)) == (m == 0 && n == 0) && (int_of_num(m) == -int_of_num(n)) == (m == 0 && n == 0)"),
                    t390,
                  )
                  match
                    @bool.conjuncts_rule(
                      (fn(
                        x386 : (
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
                          ) raise,
                        ),
                      ) -> @kernel.Thm raise {
                        @tactics.prove(x386.0, x386.1)
                      })(t391),
                    ) {
                    More(
                      pth_eq1a,
                      tail=More(
                        pth_eq1b,
                        tail=More(pth_eq2a, tail=More(pth_eq2b, tail=Empty))
                      )
                    ) => {
                      let t394 = @equal.thenc(
                        @simp.gen_rewrite_conv(
                          fn(
                            x393 : (@kernel.Term) -> @kernel.Thm raise,
                          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                            x393
                          },
                          @list.List([pth_eq2a, pth_eq2b]),
                        ),
                        num2_eq_conv,
                      )
                      let int_eq_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.first_conv(
                        @list.List([
                          @equal.thenc(
                            @simp.gen_rewrite_conv(
                              fn(
                                x392 : (@kernel.Term) -> @kernel.Thm raise,
                              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                x392
                              },
                              @list.List([pth_eq1a, pth_eq1b]),
                            ),
                            @calc_num.num_eq_conv,
                          ),
                          t394,
                        ]),
                      )
                      (
                        int_le_conv, int_lt_conv, int_ge_conv, int_gt_conv, int_eq_conv,
                      )
                    }
                    _ => raise @lib.MatchFailure("tscript.ml:927")
                  }
                }
                _ => raise @lib.MatchFailure("tscript.ml:916")
              }
            }
            _ => raise @lib.MatchFailure("tscript.ml:905")
          }
        }
        _ => raise @lib.MatchFailure("tscript.ml:893")
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:880")
  }
  int_le_conv_c.set(int_le_conv_1)
  int_lt_conv_c.set(int_lt_conv_1)
  int_ge_conv_c.set(int_ge_conv_1)
  int_gt_conv_c.set(int_gt_conv_1)
  int_eq_conv_c.set(int_eq_conv_1)
}

///|
/// INT_NEG_CONV
fn step_357() -> Unit raise {
  let t395 = @simp.rewrite_tac(@list.List([thm_store.get("INT_NEG_NEG"), thm_store.get("INT_NEG_0")]))
  let pth = @tactics.prove(
    @term_syntax.parse_term("int_neg(int_of_num(0)) == int_of_num(0) && int_neg(int_neg(int_of_num((x : Num)))) == int_of_num(x)"),
    t395,
  )
  int_neg_conv_c.set(
    @simp.gen_rewrite_conv(
      fn(
        x396 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x396
      },
      @list.List([pth]),
    ),
  )
}

///|
let int_neg_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_NEG_CONV")

///|
/// `INT_NEG_CONV`
pub fn int_neg_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_neg_conv_c.get()(x)
}

///|
/// INT_MUL_CONV
fn step_358() -> Unit raise {
  let t397 = @simp.rewrite_tac(@list.List([thm_store.get("INT_MUL_LZERO"), thm_store.get("INT_MUL_RZERO")]))
  let pth0 = @tactics.prove(
    @term_syntax.parse_term("int_of_num(0) * int_of_num((x : Num)) == int_of_num(0) && int_of_num(0) * -int_of_num(x) == int_of_num(0) && int_of_num(x) * int_of_num(0) == int_of_num(0) && -int_of_num(x) * int_of_num(0) == int_of_num(0)"),
    t397,
  )
  let t399 = @simp.rewrite_tac(@list.List([thm_store.get("INT_OF_NUM_MUL")]))
  let t400 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("INT_MUL_LNEG"), thm_store.get("INT_MUL_RNEG"), thm_store.get("INT_NEG_NEG")]),
    ),
    t399,
  )
  let t401 = (
    @term_syntax.parse_term("(int_of_num((m : Num)) * int_of_num((n : Num)) == int_of_num(m * n) && -int_of_num(m) * -int_of_num(n) == int_of_num(m * n)) && -int_of_num(m) * int_of_num(n) == -int_of_num(m * n) && int_of_num(m) * -int_of_num(n) == -int_of_num(m * n)"),
    t400,
  )
  let (pth1, pth2) = @bool.conj_pair(
    (fn(
      x398 : (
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
      @tactics.prove(x398.0, x398.1)
    })(t401),
  )
  let t406 = @equal.rand_conv(@equal.rand_conv(@calc_num.num_mult_conv))
  let t407 = @equal.thenc(
    @simp.gen_rewrite_conv(
      fn(
        x405 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x405
      },
      @list.List([pth2]),
    ),
    t406,
  )
  let t404 = @equal.rand_conv(@calc_num.num_mult_conv)
  let t408 = @equal.thenc(
    @simp.gen_rewrite_conv(
      fn(
        x403 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x403
      },
      @list.List([pth1]),
    ),
    t404,
  )
  int_mul_conv_c.set(
    @equal.first_conv(
      @list.List([
        @simp.gen_rewrite_conv(
          fn(
            x402 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x402
          },
          @list.List([pth0]),
        ),
        t408,
        t407,
      ]),
    ),
  )
}

///|
let int_mul_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_MUL_CONV")

///|
/// `INT_MUL_CONV`
pub fn int_mul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_mul_conv_c.get()(x)
}

///|
/// INT_ADD_CONV
fn step_359() -> Unit raise {
  let neg_tm = @term_syntax.parse_term("int_neg")
  let amp_tm = @term_syntax.parse_term("int_of_num")
  let add_tm = @term_syntax.parse_term("int_add")
  let t409 = @term_syntax.parse_term("int_add")
  let dest : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = (
    x410 : @kernel.Term,
  ) => @basics.dest_binop(t409, x410)
  let m_tm = @term_syntax.parse_term("(m : Num)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let t411 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ADD_LINV"), thm_store.get("INT_ADD_RINV")]))
  let pth0 = @tactics.prove(
    @term_syntax.parse_term("int_add(int_neg(int_of_num((m : Num))), int_of_num(m)) == int_of_num(0) && int_add(int_of_num(m), int_neg(int_of_num(m))) == int_of_num(0)"),
    t411,
  )
  let t417 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ADD_RINV"), thm_store.get("INT_ADD_LID")]))
  let t416 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_ADD_ASSOC"), thm_store.get("INT_ADD_LINV"), thm_store.get("INT_ADD_LID")]),
  )
  let t415 = @simp.once_rewrite_tac(@list.List([thm_store.get("INT_ADD_SYM")]))
  let t414 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ADD_RINV"), thm_store.get("INT_ADD_LID")]))
  let t413 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_ADD_ASSOC"), thm_store.get("INT_ADD_LINV"), thm_store.get("INT_ADD_LID")]),
  )
  let t418 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([@equal.gsym(thm_store.get("INT_OF_NUM_ADD")), thm_store.get("INT_NEG_ADD")]),
            ),
            t413,
          ),
          t414,
        ),
        t415,
      ),
      t416,
    ),
    t417,
  )
  let t419 = (
    @term_syntax.parse_term("-int_of_num((m : Num)) + -int_of_num((n : Num)) == -int_of_num(m + n) && -int_of_num(m) + int_of_num(m + n) == int_of_num(n) && -int_of_num(m + n) + int_of_num(m) == -int_of_num(n) && int_of_num(m + n) + -int_of_num(m) == int_of_num(n) && int_of_num(m) + -int_of_num(m + n) == -int_of_num(n) && int_of_num(m) + int_of_num(n) == int_of_num(m + n)"),
    t418,
  )
  int_add_conv_c.set(
    match
      @bool.conjuncts_rule(
        (fn(
          x412 : (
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
          @tactics.prove(x412.0, x412.1)
        })(t419),
      ) {
      More(
        pth1,
        tail=More(
          pth2,
          tail=More(
            pth3,
            tail=More(pth4, tail=More(pth5, tail=More(pth6, tail=Empty)))
          )
        )
      ) =>
        @equal.orelsec(
          @simp.gen_rewrite_conv(
            fn(
              x420 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              x420
            },
            @list.List([pth0]),
          ),
          fn(x421 : @kernel.Term) -> @kernel.Thm raise {
            let tm = x421
            try {
              let (l, r) = dest(tm)
              if !is_intconst(l) || !is_intconst(r) {
                raise Failure("")
              } else if @kernel.rator(l) == neg_tm {
                if @kernel.rator(r) == neg_tm {
                  let t422 = (@kernel.rand(@kernel.rand(r)), n_tm)
                  let th1 = @kernel.inst_rule(
                    @list.List([(@kernel.rand(@kernel.rand(l)), m_tm), t422]),
                    pth1,
                  )
                  let tm1 = @kernel.rand(
                    @kernel.rand(@kernel.rand(@kernel.concl(th1))),
                  )
                  let th2 = @equal.ap_term(
                    neg_tm,
                    @equal.ap_term(amp_tm, @calc_num.num_add_conv(tm1)),
                  )
                  @kernel.trans(th1, th2)
                } else {
                  let m = @kernel.rand(@kernel.rand(l))
                  let n = @kernel.rand(r)
                  let m_p = @basics.dest_numeral(m)
                  let n_p = @basics.dest_numeral(n)
                  if @num.le_num(m_p, n_p) {
                    let p = @nums.mk_numeral(@num.sub_num(n_p, m_p))
                    let th1_1 = @kernel.inst_rule(
                      @list.List([(m, m_tm), (p, n_tm)]),
                      pth2,
                    )
                    let th2_1 = @calc_num.num_add_conv(
                      @kernel.rand(
                        @kernel.rand(@equal.lhand(@kernel.concl(th1_1))),
                      ),
                    )
                    let t423 = @equal.ap_term(amp_tm, @equal.sym(th2_1))
                    let th3 = @equal.ap_term(@kernel.rator(tm), t423)
                    @kernel.trans(th3, th1_1)
                  } else {
                    let p_1 = @nums.mk_numeral(@num.sub_num(m_p, n_p))
                    let th1_2 = @kernel.inst_rule(
                      @list.List([(n, m_tm), (p_1, n_tm)]),
                      pth3,
                    )
                    let th2_2 = @calc_num.num_add_conv(
                      @kernel.rand(
                        @kernel.rand(
                          @equal.lhand(@equal.lhand(@kernel.concl(th1_2))),
                        ),
                      ),
                    )
                    let th3_1 = @equal.ap_term(
                      neg_tm,
                      @equal.ap_term(amp_tm, @equal.sym(th2_2)),
                    )
                    let t424 = @kernel.rand(tm)
                    let th4 = @equal.ap_thm(@equal.ap_term(add_tm, th3_1), t424)
                    @kernel.trans(th4, th1_2)
                  }
                }
              } else if @kernel.rator(r) == neg_tm {
                let m_1 = @kernel.rand(l)
                let n_1 = @kernel.rand(@kernel.rand(r))
                let m_p_1 = @basics.dest_numeral(m_1)
                let n_p_1 = @basics.dest_numeral(n_1)
                if @num.le_num(n_p_1, m_p_1) {
                  let p_2 = @nums.mk_numeral(@num.sub_num(m_p_1, n_p_1))
                  let th1_3 = @kernel.inst_rule(
                    @list.List([(n_1, m_tm), (p_2, n_tm)]),
                    pth4,
                  )
                  let th2_3 = @calc_num.num_add_conv(
                    @kernel.rand(
                      @equal.lhand(@equal.lhand(@kernel.concl(th1_3))),
                    ),
                  )
                  let th3_2 = @equal.ap_term(
                    add_tm,
                    @equal.ap_term(amp_tm, @equal.sym(th2_3)),
                  )
                  let th4_1 = @equal.ap_thm(th3_2, @kernel.rand(tm))
                  @kernel.trans(th4_1, th1_3)
                } else {
                  let p_3 = @nums.mk_numeral(@num.sub_num(n_p_1, m_p_1))
                  let th1_4 = @kernel.inst_rule(
                    @list.List([(m_1, m_tm), (p_3, n_tm)]),
                    pth5,
                  )
                  let th2_4 = @calc_num.num_add_conv(
                    @kernel.rand(
                      @kernel.rand(
                        @kernel.rand(@equal.lhand(@kernel.concl(th1_4))),
                      ),
                    ),
                  )
                  let th3_3 = @equal.ap_term(
                    neg_tm,
                    @equal.ap_term(amp_tm, @equal.sym(th2_4)),
                  )
                  let th4_2 = @equal.ap_term(@kernel.rator(tm), th3_3)
                  @kernel.trans(th4_2, th1_4)
                }
              } else {
                let t425 = (@kernel.rand(r), n_tm)
                let th1_5 = @kernel.inst_rule(
                  @list.List([(@kernel.rand(l), m_tm), t425]),
                  pth6,
                )
                let tm1_1 = @kernel.rand(@kernel.rand(@kernel.concl(th1_5)))
                let th2_5 = @equal.ap_term(
                  amp_tm,
                  @calc_num.num_add_conv(tm1_1),
                )
                @kernel.trans(th1_5, th2_5)
              }
            } catch {
              Failure(_) => raise Failure("INT_ADD_CONV")
              e => raise e
            }
          },
        )
      _ => raise @lib.MatchFailure("tscript.ml:977")
    },
  )
}

///|
let int_add_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_ADD_CONV")

///|
/// `INT_ADD_CONV`
pub fn int_add_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_add_conv_c.get()(x)
}

///|
/// INT_SUB_CONV
fn step_360() -> Unit raise {
  let t427 = @equal.try_conv(@equal.rand_conv(int_neg_conv))
  int_sub_conv_c.set(
    @equal.thenc(
      @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x426 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x426
          },
          @list.List([thm_store.get("INT_SUB")]),
        ),
        t427,
      ),
      int_add_conv,
    ),
  )
}

///|
let int_sub_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_SUB_CONV")

///|
/// `INT_SUB_CONV`
pub fn int_sub_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_sub_conv_c.get()(x)
}

///|
/// INT_POW_CONV
fn step_361() -> Unit raise {
  let t429 = @simp.rewrite_tac(@list.List([thm_store.get("INT_OF_NUM_POW"), thm_store.get("INT_POW_NEG")]))
  let t430 = (
    @term_syntax.parse_term("pow(int_of_num((x : Num)), (n : Num)) == int_of_num(EXP(x, n)) && pow(-int_of_num(x), n) == (if EVEN(n) { int_of_num(EXP(x, n)) } else { -int_of_num(EXP(x, n)) })"),
    t429,
  )
  let (pth1, pth2) = @bool.conj_pair(
    (fn(
      x428 : (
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
      @tactics.prove(x428.0, x428.1)
    })(t430),
  )
  let t431 = @simp.rewrite_tac(@list.List([]))
  let tth = @tactics.prove(
    @term_syntax.parse_term("(if true { (x : Int) } else { (y : Int) }) == x && (if false { x } else { y }) == y"),
    t431,
  )
  let neg_tm = @term_syntax.parse_term("int_neg")
  let t437 = @simp.gen_rewrite_conv(
    fn(
      x436 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x436
    },
    @list.List([tth]),
  )
  let t435 = @equal.rator_conv(
    @equal.rator_conv(@equal.rand_conv(@calc_num.num_even_conv)),
  )
  let t439 = @equal.thenc(
    @equal.thenc(
      @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x434 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x434
          },
          @list.List([pth2]),
        ),
        t435,
      ),
      t437,
    ),
    fn(x438 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x438
      if @kernel.rator(tm) == neg_tm {
        @equal.rand_conv(@equal.rand_conv(@calc_num.num_exp_conv))(tm)
      } else {
        @equal.rand_conv(@calc_num.num_exp_conv)(tm)
      }
    },
  )
  let t433 = @equal.rand_conv(@calc_num.num_exp_conv)
  int_pow_conv_c.set(
    @equal.orelsec(
      @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x432 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x432
          },
          @list.List([pth1]),
        ),
        t433,
      ),
      t439,
    ),
  )
}

///|
let int_pow_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_POW_CONV")

///|
/// `INT_POW_CONV`
pub fn int_pow_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_pow_conv_c.get()(x)
}

///|
/// INT_ABS_CONV
fn step_362() -> Unit raise {
  let t440 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ABS_NEG"), thm_store.get("INT_ABS_NUM")]))
  let pth = @tactics.prove(
    @term_syntax.parse_term("int_abs(int_neg(int_of_num((x : Num)))) == int_of_num(x) && int_abs(int_of_num(x)) == int_of_num(x)"),
    t440,
  )
  int_abs_conv_c.set(
    @simp.gen_rewrite_conv(
      fn(
        x441 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x441
      },
      @list.List([pth]),
    ),
  )
}

///|
let int_abs_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_ABS_CONV")

///|
/// `INT_ABS_CONV`
pub fn int_abs_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_abs_conv_c.get()(x)
}

///|
/// INT_MAX_CONV
fn step_363() -> Unit raise {
  let t444 = @simp.gen_rewrite_conv(
    fn(
      x443 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x443
    },
    @list.List([@class.thm("COND_CLAUSES")]),
  )
  let t442 = @equal.rator_conv(@equal.rator_conv(@equal.rand_conv(int_le_conv)))
  int_max_conv_c.set(
    @equal.thenc(@equal.thenc(@simp.rewr_conv(thm_store.get("INT_MAX")), t442), t444),
  )
}

///|
let int_max_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_MAX_CONV")

///|
/// `INT_MAX_CONV`
pub fn int_max_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_max_conv_c.get()(x)
}

///|
/// INT_MIN_CONV
fn step_364() -> Unit raise {
  let t447 = @simp.gen_rewrite_conv(
    fn(
      x446 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x446
    },
    @list.List([@class.thm("COND_CLAUSES")]),
  )
  let t445 = @equal.rator_conv(@equal.rator_conv(@equal.rand_conv(int_le_conv)))
  int_min_conv_c.set(
    @equal.thenc(@equal.thenc(@simp.rewr_conv(thm_store.get("INT_MIN")), t445), t447),
  )
}

///|
let int_min_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_MIN_CONV")

///|
/// `INT_MIN_CONV`
pub fn int_min_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_min_conv_c.get()(x)
}

///|
/// INT_SGN_CONV
fn step_365() -> Unit raise {
  let t454 = @simp.gen_rewrite_conv(
    fn(
      x453 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x453
    },
    @list.List([@class.thm("COND_CLAUSES")]),
  )
  let t452 = @equal.rator_conv(@equal.land_conv(int_lt_conv))
  let t455 = @equal.thenc(
    @equal.thenc(
      @simp.gen_rewrite_conv(
        fn(
          x451 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          x451
        },
        @list.List([@bool.conjunct2(@bool.spec_all(@class.thm("COND_CLAUSES")))]),
      ),
      t452,
    ),
    t454,
  )
  let t456 = @equal.orelsec(
    @simp.gen_rewrite_conv(
      fn(
        x450 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x450
      },
      @list.List([@bool.conjunct1(@bool.spec_all(@class.thm("COND_CLAUSES")))]),
    ),
    t455,
  )
  let t449 = @equal.rator_conv(@equal.land_conv(int_lt_conv))
  int_sgn_conv_c.set(
    @equal.thenc(
      @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x448 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x448
          },
          @list.List([thm_store.get("INT_SGN")]),
        ),
        t449,
      ),
      t456,
    ),
  )
}

///|
let int_sgn_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("INT_SGN_CONV")

///|
/// `INT_SGN_CONV`
pub fn int_sgn_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_sgn_conv_c.get()(x)
}

///|
/// INT_POLY_CONV
fn step_366() -> Unit raise {
  let t457 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INT_POW")])),
    int_arith_tac_v1,
  )
  let sth = @tactics.prove(
    @term_syntax.parse_term("(∀ x : Int, ∀ y : Int, ∀ z : Int, x + (y + z) == x + y + z) && (∀ x : Int, ∀ y : Int, x + y == y + x) && (∀ x : Int, int_of_num(0) + x == x) && (∀ x : Int, ∀ y : Int, ∀ z : Int, x * (y * z) == x * y * z) && (∀ x : Int, ∀ y : Int, x * y == y * x) && (∀ x : Int, int_of_num(1) * x == x) && (∀ x : Int, int_of_num(0) * x == int_of_num(0)) && (∀ x : Int, ∀ y : Int, ∀ z : Int, x * (y + z) == x * y + x * z) && (∀ x : Int, pow(x, 0) == int_of_num(1)) && (∀ x : Int, ∀ n : Num, pow(x, SUC(n)) == x * pow(x, n))"),
    t457,
  )
  let rth = @tactics.prove(
    @term_syntax.parse_term("(∀ x : Int, -x == -int_of_num(1) * x) && (∀ x : Int, ∀ y : Int, x - y == x + -int_of_num(1) * y)"),
    int_arith_tac_v1,
  )
  let is_semiring_constant : (@kernel.Term) -> Bool raise = is_intconst
  let semiring_add_conv : (@kernel.Term) -> @kernel.Thm raise = int_add_conv
  let semiring_mul_conv : (@kernel.Term) -> @kernel.Thm raise = int_mul_conv
  let semiring_pow_conv : (@kernel.Term) -> @kernel.Thm raise = int_pow_conv
  let (_, _, _, _, _, int_poly_conv_1) = @normalizer.semiring_normalizers_conv(
    sth,
  )(rth)(
    (
      is_semiring_constant, semiring_add_conv, semiring_mul_conv, semiring_pow_conv,
    ),
  )(fn(x458 : @kernel.Term) -> ((@kernel.Term) -> Bool raise) {
    fn(x459 : @kernel.Term) -> Bool { Compare::compare(x458, x459) < 0 }
  })
  int_poly_conv_c.set(int_poly_conv_1)
}

///|
let int_poly_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_POLY_CONV",
)

///|
/// `INT_POLY_CONV`
pub fn int_poly_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_poly_conv_c.get()(x)
}

///|
let int_ring_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_RING",
)

///|
/// `INT_RING`
pub fn int_ring(x : @kernel.Term) -> @kernel.Thm raise {
  int_ring_c.get()(x)
}

///|
let int_ideal_cofactors_c : @lib.Cell[
  (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @list.List[@kernel.Term] raise),
] = @lib.Cell::new("int_ideal_cofactors")

///|
/// `int_ideal_cofactors`
pub fn int_ideal_cofactors(
  x : @list.List[@kernel.Term],
) -> ((@kernel.Term) -> @list.List[@kernel.Term] raise) {
  int_ideal_cofactors_c.get()(x)
}

///|
/// INT_RING, int_ideal_cofactors
fn step_367() -> Unit raise {
  let t464 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_ENTIRE"))]))
  let t463 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_SUB_0"))]))
  let t460 = @equal.gsym(thm_store.get("INT_OF_NUM_MUL"))
  let t461 = @equal.gsym(thm_store.get("INT_OF_NUM_ADD"))
  let t462 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_OF_NUM_EQ")), t461, t460]),
  )
  let t465 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(
            @list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("EQ_ADD_LCANCEL")]),
          ),
          t462,
        ),
        t463,
      ),
      t464,
    ),
    int_arith_tac_v1,
  )
  let int_integral = @tactics.prove(
    @term_syntax.parse_term("(∀ x : Int, int_of_num(0) * x == int_of_num(0)) && (∀ x : Int, ∀ y : Int, ∀ z : Int, (x + y == x + z) == (y == z)) && (∀ w : Int, ∀ x : Int, ∀ y : Int, ∀ z : Int, (w * y + x * z == w * z + x * y) == (w == x || y == z))"),
    t465,
  )
  let int_ty = @term_syntax.parse_type("Int")
  let t466 = @term_syntax.parse_term("int_pow")
  let t467 = @basics.genvar(@kernel.bool_ty)
  let t468 = @term_syntax.parse_term("int_mul")
  let t469 = @basics.genvar(@kernel.bool_ty)
  let t470 = @term_syntax.parse_term("int_sub")
  let t471 = @term_syntax.parse_term("int_add")
  let (pure_, ideal) = @grobner.ring_and_ideal_conv(
    (
      dest_intconst,
      mk_intconst,
      int_eq_conv,
      @term_syntax.parse_term("int_neg"),
      t471,
      t470,
      t469,
      t468,
      t467,
      t466,
      int_integral,
      @bool.thm("TRUTH"),
      int_poly_conv,
    ),
  )
  let (int_ring, int_ideal_cofactors) = (
    pure_,
    fn(
      x472 : @list.List[@kernel.Term],
    ) -> ((@kernel.Term) -> @list.List[@kernel.Term] raise) {
      let tms = x472
      fn(x473 : @kernel.Term) -> @list.List[@kernel.Term] raise {
        let tm = x473
        if @lib.forall(
            fn(x474 : @kernel.Term) -> Bool {
              let t = x474
              @kernel.type_of(t) == int_ty
            },
            tms.prepend(tm),
          ) {
          ideal(tms)(tm)
        } else {
          raise Failure("int_ideal_cofactors: not all terms have type :int")
        }
      }
    },
  )
  int_ring_c.set(int_ring)
  int_ideal_cofactors_c.set(int_ideal_cofactors)
}

///|
/// int.ml:1151
fn step_368() -> Unit raise {
  @preterm.make_overloadable("divides", @term_syntax.parse_type("(A, A) -> Bool"))
}

///|
/// int.ml:1152
fn step_369() -> Unit raise {
  @preterm.make_overloadable("mod", @term_syntax.parse_type("(A, A, A) -> Bool"))
}

///|
/// int.ml:1153
fn step_370() -> Unit raise {
  @preterm.make_overloadable("coprime", @term_syntax.parse_type("((A, A)) -> Bool"))
}

///|
/// int.ml:1154
fn step_371() -> Unit raise {
  @preterm.make_overloadable("gcd", @term_syntax.parse_type("((A, A)) -> A"))
}

///|
/// int.ml:1155
fn step_372() -> Unit raise {
  @preterm.make_overloadable("lcm", @term_syntax.parse_type("((A, A)) -> A"))
}

///|
/// int.ml:1161
fn step_373() -> Unit {
  @printer.parse_as_infix("==", (10L, "right"))
}

///|
/// cong
fn step_374() -> Unit raise {
  thm_store.set("cong",
    @pair.new_definition(
      @term_syntax.parse_term("(op_eq_eq : (A, A, (A, A) -> Bool) -> Bool)((x : A), (y : A), (rel : (A, A) -> Bool)) == rel(x, y)"),
    ),
  )
}

///|
/// real_mod
fn step_375() -> Unit raise {
  thm_store.set("real_mod",
    @pair.new_definition(
      @term_syntax.parse_term("(real_mod : (Real, Real, Real) -> Bool)((n : Real), (x : Real), (y : Real)) == (∃ q : Real, integer(q) && x - y == q * n)"),
    ),
  )
}

///|
/// int.ml:1173
fn step_376() -> Unit raise {
  @preterm.overload_interface("mod", @term_syntax.parse_term("real_mod"))
}

///|
/// int.ml:1179
fn step_377() -> Unit {
  @printer.parse_as_infix("divides", (12L, "right"))
}

///|
/// int.ml:1180
fn step_378() -> Unit raise {
  @preterm.overload_interface(
    "divides",
    @term_syntax.parse_term("(int_divides : (Int, Int) -> Bool)"),
  )
}

///|
/// int_divides
fn step_379() -> Unit raise {
  thm_store.set("int_divides",
    @pair.new_definition(
      @term_syntax.parse_term("(int_divides : (Int, Int) -> Bool)((a : Int), (b : Int)) == (∃ x : Int, b == a * x)"),
    ),
  )
}

///|
/// INT_DIVIDES_LE
fn step_380() -> Unit raise {
  let t478 = @tactics.match_mp_tac(thm_store.get("INT_LE_MUL"))
  let t477 = @tactics.repeat_tac(@tactics.strip_tac)
  let t476 = @simp.rewrite_tac(
    @list.List([
      int_arith_v1(@term_syntax.parse_term("((x : Int) <= x * (y : Int)) == (int_of_num(0) <= x * (y - int_of_num(1)))")),
    ]),
  )
  let t475 = @simp.rewrite_tac(
    @list.List([
      @class.taut(@term_syntax.parse_term("((p : Bool) || (q : Bool) || (r : Bool)) == (!q && !r → p)")),
    ]),
  )
  let t479 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.simp_tac(
              @list.List([
                thm_store.get("int_divides"),
                @theorems.thm("LEFT_IMP_EXISTS_THM"),
                thm_store.get("INT_ABS_MUL"),
                thm_store.get("INT_ENTIRE"),
              ]),
            ),
            t475,
          ),
          t476,
        ),
        t477,
      ),
      t478,
    ),
    asm_int_arith_tac_v1,
  )
  thm_store.set("INT_DIVIDES_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, divides(x, y) → abs(x) <= abs(y) || y == int_of_num(0)"),
      t479,
    ),
  )
}

///|
/// int.ml:1196
fn step_381() -> Unit {
  @printer.parse_as_prefix("mod")
}

///|
/// int.ml:1197
fn step_382() -> Unit raise {
  @preterm.overload_interface(
    "mod",
    @term_syntax.parse_term("(int_mod : (Int, Int, Int) -> Bool)"),
  )
}

///|
/// int_mod
fn step_383() -> Unit raise {
  thm_store.set("int_mod",
    @pair.new_definition(@term_syntax.parse_term("(int_mod : (Int, Int, Int) -> Bool)((n : Int), (x : Int), (y : Int)) == divides(n, x - y)")),
  )
}

///|
/// int_congruent
fn step_384() -> Unit raise {
  let t480 = @simp.rewrite_tac(@list.List([thm_store.get("int_mod"), thm_store.get("cong"), thm_store.get("int_divides")]))
  thm_store.set("int_congruent",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, ∀ n : Int, op_eq_eq(x, y, int_mod(n)) == (∃ d : Int, x - y == n * d)"),
      t480,
    ),
  )
}

///|
/// INT_CONG_IMP_EQ
fn step_385() -> Unit raise {
  let t485 = @drule.match_mp(thm_store.get("INT_DIVIDES_LE"))
  let t487 = @tactics.first_assum(fn(
    x486 : @kernel.Thm,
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
      x482 : @kernel.Thm,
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
      let s483 = @tactics.mp_tac(x482)
      fn(
        x484 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s483(x484)
      }
    })(t485(x486))
  })
  let t481 = @tactics.repeat_tac(@tactics.strip_tac)
  let t488 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(
          @list.List([thm_store.get("int_congruent"), @equal.gsym(thm_store.get("int_divides"))]),
        ),
        t481,
      ),
      t487,
    ),
    asm_int_arith_tac_v1,
  )
  thm_store.set("INT_CONG_IMP_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, ∀ n : Int, abs(x - y) < n && op_eq_eq(x, y, mod(n)) → x == y"),
      t488,
    ),
  )
}

///|
/// int.ml:1216
fn step_386() -> Unit raise {
  @preterm.overload_interface(
    "coprime",
    @term_syntax.parse_term("(int_coprime : ((Int, Int)) -> Bool)"),
  )
}

///|
/// int_coprime
fn step_387() -> Unit raise {
  thm_store.set("int_coprime",
    @pair.new_definition(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, (int_coprime : ((Int, Int)) -> Bool)((a, b)) == (∃ x : Int, ∃ y : Int, a * x + b * y == int_of_num(1))"),
    ),
  )
}

///|
/// INTEGER_TAC
fn step_388() -> Unit raise {
  let int_ty = @term_syntax.parse_type("Int")
  let t490 = @equal.land_conv(int_poly_conv)
  let int_polyeq_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @simp.gen_rewrite_conv(
      fn(
        x489 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x489
      },
      @list.List([@equal.gsym(thm_store.get("INT_SUB_0"))]),
    ),
    t490,
  )
  let pth = int_arith_v1(@term_syntax.parse_term("∀ a : Int, ∀ x : Int, (a == int_of_num(0)) == (x == x + a)"))
  let is_defined : (@kernel.Term) -> ((@kernel.Term) -> Bool raise) raise = fn(
    x491 : @kernel.Term,
  ) -> ((@kernel.Term) -> Bool raise) {
    let v = x491
    fn(x492 : @kernel.Term) -> Bool raise {
      let t = x492
      let mons = @lib.striplist(
        (x493 : @kernel.Term) => @basics.dest_binary("int_add", x493),
        t,
      )
      @lib.mem(v, mons) &&
      @lib.forall(
        fn(x494 : @kernel.Term) -> Bool {
          let m = x494
          v == m || !@basics.free_in(v, m)
        },
        mons,
      )
    }
  }
  let isolate_variable : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(
    x495 : @list.List[@kernel.Term],
  ) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let vars = x495
    fn(x496 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x496
      let th = int_polyeq_conv(tm)
      let th_p = @equal.thenc(@equal.sym_conv, int_polyeq_conv)(tm)
      let (v_3, th1) = (
        @lib.find(
          fn(x497 : @kernel.Term) -> Bool raise {
            let v_1 = x497
            let t498 = @equal.lhand(@kernel.rand(@kernel.concl(th)))
            is_defined(v_1)(t498)
          },
          vars,
        ),
        th_p,
      ) catch {
        Failure(_) =>
          (
            @lib.find(
              fn(x499 : @kernel.Term) -> Bool raise {
                let v_2 = x499
                let t500 = @equal.lhand(@kernel.rand(@kernel.concl(th_p)))
                is_defined(v_2)(t500)
              },
              vars,
            ),
            th,
          )
        e => raise e
      }
      let th2 = @kernel.trans(
        th1,
        @bool.specl(
          @list.List([@equal.lhs(@kernel.rand(@kernel.concl(th1))), v_3]),
          pth,
        ),
      )
      @equal.conv_rule(@equal.rand_conv(@equal.rand_conv(int_poly_conv)), th2)
    }
  }
  let unwind_polys_conv : (@kernel.Term) -> @kernel.Thm raise = fn(
    x501 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let tm_1 = x501
    let (vars_1, bod) = @basics.strip_exists(tm_1)
    let cjs = @basics.conjuncts(bod)
    let th1_1 = @lib.tryfind(isolate_variable(vars_1), cjs)
    let eq = @equal.lhand(@kernel.concl(th1_1))
    let bod_p = @bool.list_mk_conj(
      @lib.subtract(cjs, @list.List([eq])).prepend(eq),
    )
    let th2_1 = @canon.conj_aci_rule(@basics.mk_eq(bod, bod_p))
    let th3 = @kernel.trans(
      th2_1,
      @drule.mk_conj_rule(
        th1_1,
        @kernel.refl(@kernel.rand(@kernel.rand(@kernel.concl(th2_1)))),
      ),
    )
    let v_4 = @equal.lhs(@equal.lhand(@kernel.rand(@kernel.concl(th3))))
    let vars_p = @lib.subtract(vars_1, @list.List([v_4])).concat(
      @list.List([v_4]),
    )
    let t502 = @drule.mk_exists_rule(v_4, th3)
    let th4 = @equal.conv_rule(
      @equal.rand_conv(@simp.rewr_conv(@theorems.thm("UNWIND_THM2"))),
      t502,
    )
    let imp_rule : (@list.List[@kernel.Term]) -> ((@list.List[@kernel.Term]) -> @kernel.Thm raise) raise = fn(
      x503 : @list.List[@kernel.Term],
    ) -> ((@list.List[@kernel.Term]) -> @kernel.Thm raise) {
      let v_5 = x503
      fn(x504 : @list.List[@kernel.Term]) -> @kernel.Thm raise {
        let v_p = x504
        @bool.disch_all(
          @lib.itlist(
            @bool.simple_choose,
            v_5,
            @lib.itlist(@bool.simple_exists, v_p, @kernel.assume_rule(bod)),
          ),
        )
      }
    }
    let t505 = imp_rule(vars_p)(vars_1)
    let th5 = @bool.imp_antisym_rule(imp_rule(vars_1)(vars_p), t505)
    @kernel.trans(
      th5,
      @lib.itlist(
        @drule.mk_exists_rule,
        @lib.subtract(vars_1, @list.List([v_4])),
        th4,
      ),
    )
  }
  let zero_tm = @term_syntax.parse_term("int_of_num(0)")
  let one_tm = @term_syntax.parse_term("int_of_num(1)")
  let mul_tm = @term_syntax.parse_term("int_mul")
  let add_tm = @term_syntax.parse_term("int_add")
  let neg_tm = @term_syntax.parse_term("op_minus_minus")
  let dest_mul : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = (
    x506 : @kernel.Term,
  ) => @basics.dest_binop(mul_tm, x506)
  let dest_add : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = (
    x507 : @kernel.Term,
  ) => @basics.dest_binop(add_tm, x507)
  let mk_mul : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(
    x510 : @kernel.Term,
  ) -> ((@kernel.Term) -> @kernel.Term raise) {
    fn(x511 : @kernel.Term) -> @kernel.Term raise {
      ((x508 : @kernel.Term, x509 : @kernel.Term) => {
        @basics.mk_binop(mul_tm, x508, x509)
      })(x510, x511)
    }
  }
  let mk_add : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(
    x514 : @kernel.Term,
  ) -> ((@kernel.Term) -> @kernel.Term raise) {
    fn(x515 : @kernel.Term) -> @kernel.Term raise {
      ((x512 : @kernel.Term, x513 : @kernel.Term) => {
        @basics.mk_binop(add_tm, x512, x513)
      })(x514, x515)
    }
  }
  let scrub_var : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(
    x516 : @kernel.Term,
  ) -> ((@kernel.Term) -> @kernel.Term raise) {
    let v_6 = x516
    fn(x517 : @kernel.Term) -> @kernel.Term raise {
      let m_1 = x517
      let ps = @lib.striplist(dest_mul, m_1)
      let ps_p = @lib.subtract(ps, @list.List([v_6]))
      if ps_p == @list.List([]) {
        one_tm
      } else {
        @lib.end_itlist(
          fn(x518 : @kernel.Term, x519 : @kernel.Term) -> @kernel.Term raise {
            let s520 = mk_mul(x518)
            s520(x519)
          },
          ps_p,
        )
      }
    }
  }
  let find_multipliers : (@kernel.Term) -> ((@list.List[@kernel.Term]) -> @kernel.Term raise) raise = fn(
    x521 : @kernel.Term,
  ) -> ((@list.List[@kernel.Term]) -> @kernel.Term raise) {
    let v_7 = x521
    fn(x522 : @list.List[@kernel.Term]) -> @kernel.Term raise {
      let mons_1 = x522
      let mons1 = @lib.filter(
        fn(x523 : @kernel.Term) -> Bool {
          let m_2 = x523
          @basics.free_in(v_7, m_2)
        },
        mons_1,
      )
      let mons2 = @lib.map(scrub_var(v_7), mons1)
      if mons2 == @list.List([]) {
        zero_tm
      } else {
        @lib.end_itlist(
          fn(x524 : @kernel.Term, x525 : @kernel.Term) -> @kernel.Term raise {
            let s526 = mk_add(x524)
            s526(x525)
          },
          mons2,
        )
      }
    }
  }
  let isolate_monomials : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> (
    @list.List[@kernel.Term],
    @kernel.Term,
  ) raise) raise = fn(
    x527 : @list.List[@kernel.Term],
  ) -> ((@kernel.Term) -> (@list.List[@kernel.Term], @kernel.Term) raise) {
    let vars_2 = x527
    fn(x528 : @kernel.Term) -> (@list.List[@kernel.Term], @kernel.Term) raise {
      let tm_2 = x528
      let (cmons, vmons) = @lib.partition(
        fn(x529 : @kernel.Term) -> Bool {
          let m_3 = x529
          @lib.intersect(@kernel.frees(m_3), vars_2) == @list.List([])
        },
        @lib.striplist(dest_add, tm_2),
      )
      let cofactors = @lib.map(
        fn(x530 : @kernel.Term) -> @kernel.Term raise {
          let v_8 = x530
          find_multipliers(v_8)(vmons)
        },
        vars_2,
      )
      let cnc = if cmons == @list.List([]) {
        zero_tm
      } else {
        @kernel.mk_comb(
          neg_tm,
          @lib.end_itlist(
            fn(x531 : @kernel.Term, x532 : @kernel.Term) -> @kernel.Term raise {
              let s533 = mk_add(x531)
              s533(x532)
            },
            cmons,
          ),
        )
      }
      (cofactors, cnc)
    }
  }
  let isolate_variables : (@list.List[@kernel.Term]) -> ((
    @list.List[@kernel.Term],
  ) -> ((@kernel.Term) -> (
    @kernel.Term,
    @list.List[(@kernel.Term, @kernel.Term)],
  ) raise) raise) raise = fn(
    x534 : @list.List[@kernel.Term],
  ) -> ((@list.List[@kernel.Term]) -> ((@kernel.Term) -> (
    @kernel.Term,
    @list.List[(@kernel.Term, @kernel.Term)],
  ) raise) raise) {
    let evs = x534
    fn(
      x535 : @list.List[@kernel.Term],
    ) -> ((@kernel.Term) -> (
      @kernel.Term,
      @list.List[(@kernel.Term, @kernel.Term)],
    ) raise) {
      let ps_1 = x535
      fn(
        x536 : @kernel.Term,
      ) -> (@kernel.Term, @list.List[(@kernel.Term, @kernel.Term)]) raise {
        let eq_1 = x536
        let vars_3 = @lib.filter(
          fn(x537 : @kernel.Term) -> Bool {
            let v_9 = x537
            @kernel.vfree_in(v_9, eq_1)
          },
          evs,
        )
        let (qs, p) = isolate_monomials(vars_3)(eq_1)
        let rs = @lib.filter(
          fn(x538 : @kernel.Term) -> Bool {
            let t_1 = x538
            @kernel.type_of(t_1) == int_ty
          },
          qs.concat(ps_1),
        )
        let rs_1 = int_ideal_cofactors(rs)(p)
        (eq_1, @lib.zip(@lib.chop_list(@lib.length(qs), rs_1).0, vars_3))
      }
    }
  }
  let subst_in_poly : (@list.List[(@kernel.Term, @kernel.Term)]) -> ((
    @kernel.Term,
  ) -> @kernel.Term raise) raise = fn(
    x539 : @list.List[(@kernel.Term, @kernel.Term)],
  ) -> ((@kernel.Term) -> @kernel.Term raise) {
    let i = x539
    fn(x540 : @kernel.Term) -> @kernel.Term raise {
      let p_1 = x540
      @equal.rhs(@kernel.concl(int_poly_conv(@kernel.vsubst(i, p_1))))
    }
  }
  fn solve_idealism(
    x541 : @list.List[@kernel.Term],
    x542 : @list.List[@kernel.Term],
    x543 : @list.List[@kernel.Term],
  ) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
    let evs_1 = x541
    let ps_2 = x542
    let eqs = x543
    if evs_1 == @list.List([]) {
      @list.List([])
    } else {
      let (eq_2, cfs) = @lib.tryfind(isolate_variables(evs_1)(ps_2), eqs)
      let evs_p = @lib.subtract(
        evs_1,
        @lib.map(
          fn(x544 : (@kernel.Term, @kernel.Term)) -> @kernel.Term {
            x544.1
          },
          cfs,
        ),
      )
      let t545 = @lib.subtract(eqs, @list.List([eq_2]))
      let eqs_p = @lib.map(subst_in_poly(cfs), t545)
      cfs.concat(solve_idealism(evs_p, ps_2, eqs_p))
    }
  }
  fn genvar_exists_conv(x546 : @kernel.Term) -> @kernel.Thm raise {
    let tm_3 = x546
    if !@basics.is_exists(tm_3) {
      @kernel.refl(tm_3)
    } else {
      let (ev, _) = @basics.dest_exists(tm_3)
      let gv = @basics.genvar(@kernel.type_of(ev))
      let t547 = @equal.binder_conv(genvar_exists_conv)
      @equal.thenc(@equal.gen_alpha_conv(gv), t547)(tm_3)
    }
  }
  let exists_poly_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise = fn(
    x548 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
    let (asl, w) as gl = x548
    let (evs_2, bod_2) = @basics.strip_exists(w)
    let ps_3 = @lib.mapfilter(
      fn(x555 : (String, @kernel.Thm)) -> @kernel.Term raise {
        (fn(x553 : @kernel.Thm) -> @kernel.Term raise {
          (fn(x551 : @kernel.Term) -> @kernel.Term raise {
            ((x550 : @kernel.Term) => {
              @lib.check(
                fn(x549 : @kernel.Term) -> Bool {
                  let t_2 = x549
                  @kernel.type_of(t_2) == int_ty
                },
                x550,
              )
            })(@equal.lhs(x551))
          })(
            (fn(x552 : @kernel.Thm) -> @kernel.Term {
              @kernel.concl(x552)
            })(x553),
          )
        })(
          (fn(x554 : (String, @kernel.Thm)) -> @kernel.Thm { x554.1 })(
            x555,
          ),
        )
      },
      asl,
    )
    let cfs_1 = solve_idealism(
      evs_2,
      ps_3,
      @lib.map(@equal.lhs, @basics.conjuncts(bod_2)),
    )
    let t564 = @tactics.conv_tac(int_ring)
    let t563 = @tactics.repeat_tac(
      @tactics.pop_assum(fn(
        x560 : @kernel.Thm,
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
        let s561 = @tactics.mp_tac(x560)
        fn(
          x562 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s561(x562)
        }
      }),
    )
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.map_every(
          fn(
            x556 : @kernel.Term,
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
            let s557 = @tactics.exists_tac(x556)
            fn(
              x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s557(x558)
            }
          },
          @lib.map(
            fn(x559 : @kernel.Term) -> @kernel.Term {
              let v_10 = x559
              @lib.rev_assocd(v_10, cfs_1, zero_tm)
            },
            evs_2,
          ),
        ),
        t563,
      ),
      t564,
    )(gl)
  }
  let t565 = @drule.match_mp(
    @meson.meson(
      @list.List([]),
      @term_syntax.parse_term("!((x : _) == (y : _)) → x == y || (p : Bool) → p"),
    ),
  )
  let scrub_neq_tac : (@kernel.Thm) -> ((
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
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise) raise = fn(
    x566 : @kernel.Thm,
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
    @tactics.match_mp_tac(t565(x566))
  }
  let t584 = @tactics.conv_tac(@equal.once_depth_conv(int_polyeq_conv))
  let t583 = @tactics.conv_tac(genvar_exists_conv)
  let t582 = @tactics.repeat_tac(@tactics.disch_tac)
  let t581 = @tactics.pop_assum_list(fn(
    _ : @list.List[@kernel.Thm],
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
  let t578 = @class.taut(
    @term_syntax.parse_term("((a : Bool) || (b : Bool) && (c : Bool)) == ((a || b) && (a || c))"),
  )
  let t579 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_ENTIRE")), t578]))
  let t577 = @tactics.conv_tac(@equal.once_depth_conv(int_polyeq_conv))
  let t576 = @tactics.repeat_tac(
    @tactics.first_x_assum(fn(
      x575 : @kernel.Thm,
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
        x572 : @kernel.Thm,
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
        let s573 = @tactics.mp_tac(x572)
        fn(
          x574 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s573(x574)
        }
      })(@equal.sym(x575))
    }),
  )
  let t571 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_AND_EXISTS_THM"),
      @theorems.thm("RIGHT_AND_EXISTS_THM"),
      @theorems.thm("LEFT_OR_EXISTS_THM"),
      @theorems.thm("RIGHT_OR_EXISTS_THM"),
    ]),
  )
  let t570 = @tactics.repeat_tac(@tactics.first_x_assum(scrub_neq_tac))
  let t569 = @tactics.conv_tac(@equal.repeatc(unwind_polys_conv))
  let t568 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_AND_EXISTS_THM"),
      @theorems.thm("RIGHT_AND_EXISTS_THM"),
      @theorems.thm("LEFT_OR_EXISTS_THM"),
      @theorems.thm("RIGHT_OR_EXISTS_THM"),
    ]),
  )
  let t567 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac),
  )
  integer_tac_v1_c.set(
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
                              @simp.rewrite_tac(
                                @list.List([
                                  thm_store.get("int_coprime"),
                                  thm_store.get("int_congruent"),
                                  thm_store.get("int_divides"),
                                ]),
                              ),
                              t567,
                            ),
                            t568,
                          ),
                          t569,
                        ),
                        t570,
                      ),
                      t571,
                    ),
                    t576,
                  ),
                  t577,
                ),
                t579,
              ),
              t581,
            ),
            t582,
          ),
          t583,
        ),
        t584,
      ),
      exists_poly_tac,
    ),
  )
}

///|
let integer_tac_v1_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "INTEGER_TAC",
)

///|
/// `INTEGER_TAC`
pub fn integer_tac_v1(x : @tactics.Goal) -> @tactics.Goalstate raise {
  integer_tac_v1_c.get()(x)
}

///|
/// `INTEGER_RULE`
pub fn integer_rule_v1(x585 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x585
  @tactics.prove(tm, integer_tac_v1)
}

///|
/// INT_DIVMOD_UNIQ
fn step_389() -> Unit raise {
  let t611 = @tactics.conv_tac(int_ring)
  let t612 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.ap_term_tac,
      @tactics.repeat_tac(
        @tactics.pop_assum(fn(
          x608 : @kernel.Thm,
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
          let s609 = @tactics.mp_tac(x608)
          fn(
            x610 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s609(x610)
          }
        }),
      ),
    ),
    t611,
  )
  let t613 = @list.List([
    @tactics.then_tac(
      @tactics.match_mp_tac(thm_store.get("INT_LE_RMUL")),
      asm_int_arith_tac_v1,
    ),
    t612,
  ])
  let t607 = @tactics.match_mp_tac(
    int_arith_v1(
      @term_syntax.parse_term("int_of_num(1) * abs((n : Int)) <= abs((q : Int) - div((m : Int), n)) * abs(n) && abs(rem(m, n) - (r : Int)) == abs((q - div(m, n)) * n) → !(abs(rem(m, n) - r) < abs(n))"),
    ),
  )
  let t606 = @list.List([
    asm_int_arith_tac_v1,
    @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)"))),
  ])
  let t605 = @tactics.subgoal_then(
    @term_syntax.parse_term("abs(rem((m : Int), (n : Int)) - (r : Int)) < abs(n)"),
    fn(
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
    },
  )
  let t600 = @tactics.conv_tac(int_ring)
  let t601 = @list.List([
    @tactics.then_tac(
      @tactics.repeat_tac(
        @tactics.pop_assum(fn(
          x597 : @kernel.Thm,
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
          let s598 = @tactics.mp_tac(x597)
          fn(
            x599 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s598(x599)
          }
        }),
      ),
      t600,
    ),
    @tactics.all_tac,
  ])
  let t596 = @class.asm_cases_tac(@term_syntax.parse_term("div((m : Int), (n : Int)) == (q : Int)"))
  let t593 = @drule.match_mp(thm_store.get("INT_DIVISION"))
  let t590 = @term_syntax.parse_term("(m : Int)")
  let t595 = @tactics.disch_then(fn(
    x594 : @kernel.Thm,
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
      x592 : @kernel.Thm,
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
      @tactics.strip_assume_tac(
        ((x591 : @kernel.Thm) => @bool.spec(t590, x591))(x592),
      )
    })(t593(x594))
  })
  let t589 = @tactics.subgoal_then(@term_syntax.parse_term("!((n : Int) == int_of_num(0))"), fn(
    x586 : @kernel.Thm,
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
    let s587 = @tactics.mp_tac(x586)
    fn(
      x588 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s587(x588)
    }
  })
  let t614 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.repeat_tac(@tactics.gen_tac),
                        @tactics.strip_tac,
                      ),
                      t589,
                    ),
                    @list.List([asm_int_arith_tac_v1, @tactics.all_tac]),
                  ),
                  t595,
                ),
                t596,
              ),
              t601,
            ),
            t605,
          ),
          t606,
        ),
        t607,
      ),
      @tactics.conj_tac,
    ),
    t613,
  )
  thm_store.set("INT_DIVMOD_UNIQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ q : Int, ∀ r : Int, m == q * n + r && int_of_num(0) <= r && r < abs(n) → div(m, n) == q && rem(m, n) == r"),
      t614,
    ),
  )
}

///|
/// INT_DIV_UNIQ
fn step_390() -> Unit raise {
  let t615 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVMOD_UNIQ")]))
  thm_store.set("INT_DIV_UNIQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ q : Int, ∀ r : Int, m == q * n + r && int_of_num(0) <= r && r < abs(n) → div(m, n) == q"),
      t615,
    ),
  )
}

///|
/// INT_REM_UNIQ
fn step_391() -> Unit raise {
  let t616 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVMOD_UNIQ")]))
  thm_store.set("INT_REM_UNIQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ q : Int, ∀ r : Int, m == q * n + r && int_of_num(0) <= r && r < abs(n) → rem(m, n) == r"),
      t616,
    ),
  )
}

///|
/// INT_DIV_LT, INT_REM_LT
fn step_392() -> Unit raise {
  let t622 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t621 = @simp.rewrite_tac(
    @list.List([
      @class.taut(
        @term_syntax.parse_term("(((p : Bool) → (q : Bool)) && (p → (r : Bool))) == (p → q && r)"),
      ),
    ]),
  )
  let t620 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0")]))
  let t619 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t618 = @tactics.repeat_tac(@tactics.gen_tac)
  let t623 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
                t618,
              ),
              t619,
            ),
            t620,
          ),
          t621,
        ),
        @tactics.strip_tac,
      ),
      t622,
    ),
    asm_int_arith_tac_v1,
  )
  let t624 = (
    @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, (!(n == int_of_num(0)) → int_of_num(0) <= m) && m < n → div(m, n) == int_of_num(0)) && (∀ m : Int, ∀ n : Int, (!(n == int_of_num(0)) → int_of_num(0) <= m) && m < n → rem(m, n) == m)"),
    t623,
  )
  let (int_div_lt, int_rem_lt) = @bool.conj_pair(
    (fn(
      x617 : (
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
      @tactics.prove(x617.0, x617.1)
    })(t624),
  )
  thm_store.set("INT_DIV_LT", int_div_lt)
  thm_store.set("INT_REM_LT", int_rem_lt)
}

///|
/// INT_DIV_RNEG, INT_REM_RNEG
fn step_393() -> Unit raise {
  let t630 = @term_syntax.parse_term("(n : Int)")
  let t631 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(m : Int)"), t630]), thm_store.get("INT_DIVISION")),
  )
  let t629 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t628 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0"), thm_store.get("INT_NEG_0")]),
  )
  let t627 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t626 = @tactics.repeat_tac(@tactics.gen_tac)
  let t632 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
              t626,
            ),
            t627,
          ),
          t628,
        ),
        t629,
      ),
      t631,
    ),
    asm_int_arith_tac_v1,
  )
  let t633 = (
    @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, div(m, -n) == -div(m, n)) && (∀ m : Int, ∀ n : Int, rem(m, -n) == rem(m, n))"),
    t632,
  )
  let (int_div_rneg, int_rem_rneg) = @bool.conj_pair(
    (fn(
      x625 : (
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
      @tactics.prove(x625.0, x625.1)
    })(t633),
  )
  thm_store.set("INT_DIV_RNEG", int_div_rneg)
  thm_store.set("INT_REM_RNEG", int_rem_rneg)
}

///|
/// INT_REM_RABS
fn step_394() -> Unit raise {
  let t634 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("FORALL_INT_CASES"),
      thm_store.get("INT_ABS_NEG"),
      thm_store.get("INT_REM_RNEG"),
      thm_store.get("INT_ABS_NUM"),
    ]),
  )
  thm_store.set("INT_REM_RABS",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, ∀ y : Int, rem(x, abs(y)) == rem(x, y)"), t634),
  )
}

///|
/// INT_REM_REM
fn step_395() -> Unit raise {
  let t640 = @meson.asm_meson_tac(@list.List([thm_store.get("INT_DIVISION")]))
  let t639 = @simp.rewrite_tac(@list.List([thm_store.get("INT_MUL_LZERO"), thm_store.get("INT_ADD_LID")]))
  let t638 = @tactics.exists_tac(@term_syntax.parse_term("int_of_num(0)"))
  let t637 = @tactics.match_mp_tac(thm_store.get("INT_REM_UNIQ"))
  let t636 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_REM_0")]))
  let t635 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t641 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t635),
            t636,
          ),
          t637,
        ),
        t638,
      ),
      t639,
    ),
    t640,
  )
  thm_store.set("INT_REM_REM",
    @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, rem(rem(m, n), n) == rem(m, n)"), t641),
  )
}

///|
/// INT_REM_EQ
fn step_396() -> Unit raise {
  let t661 = @tactics.conv_tac(int_ring)
  let t660 = @simp.asm_simp_tac(@list.List([]))
  let t658 = @term_syntax.parse_term("(p : Int)")
  let t659 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(n : Int)"), t658]), thm_store.get("INT_DIVISION")),
  )
  let t657 = @tactics.exists_tac(@term_syntax.parse_term("div((n : Int), (p : Int)) + (d : Int)"))
  let t656 = @tactics.match_mp_tac(thm_store.get("INT_REM_UNIQ"))
  let t655 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_MUL_LZERO"), thm_store.get("INT_ADD_LID")]),
  )
  let t654 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Int) == int_of_num(0)"))
  let t653 = @tactics.disch_then(fn(
    x650 : @kernel.Thm,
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
    let s651 = @tactics.subst1_tac(x650)
    fn(
      x652 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s651(x652)
    }
  })
  let t649 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Int)"))
  let t662 = @tactics.then_tac(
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
                        @theorems.thm("LEFT_IMP_EXISTS_THM"),
                        thm_store.get("INT_EQ_SUB_RADD"),
                      ]),
                    ),
                    t649,
                  ),
                  t653,
                ),
                t654,
              ),
              t655,
            ),
            t656,
          ),
          t657,
        ),
        t659,
      ),
      t660,
    ),
    t661,
  )
  let t648 = @tactics.conv_tac(int_ring)
  let t647 = @simp.asm_rewrite_tac(@list.List([]))
  let t645 = @term_syntax.parse_term("(p : Int)")
  let t646 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(n : Int)"), t645]),
      thm_store.get("INT_DIVISION_SIMP"),
    ),
  )
  let t643 = @term_syntax.parse_term("(p : Int)")
  let t644 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(m : Int)"), t643]),
      thm_store.get("INT_DIVISION_SIMP"),
    ),
  )
  let t663 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.disch_tac,
              @tactics.exists_tac(@term_syntax.parse_term("div((m : Int), (p : Int)) - div((n : Int), p)")),
            ),
            t644,
          ),
          t646,
        ),
        t647,
      ),
      t648,
    ),
    t662,
  ])
  let t642 = @simp.rewrite_tac(@list.List([thm_store.get("int_congruent")]))
  let t664 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t642),
      @tactics.eq_tac,
    ),
    t663,
  )
  thm_store.set("INT_REM_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, (rem(m, p) == rem(n, p)) == op_eq_eq(m, n, mod(p))"),
      t664,
    ),
  )
}

///|
/// INT_DIV_ZERO, INT_REM_ZERO
fn step_397() -> Unit raise {
  let t668 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t667 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0")]))
  let t666 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t669 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
            @tactics.gen_tac,
          ),
          t666,
        ),
        t667,
      ),
      t668,
    ),
    asm_int_arith_tac_v1,
  )
  let t670 = (
    @term_syntax.parse_term("(∀ n : Int, div(int_of_num(0), n) == int_of_num(0)) && (∀ n : Int, rem(int_of_num(0), n) == int_of_num(0))"),
    t669,
  )
  let (int_div_zero, int_rem_zero) = @bool.conj_pair(
    (fn(
      x665 : (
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
      @tactics.prove(x665.0, x665.1)
    })(t670),
  )
  thm_store.set("INT_DIV_ZERO", int_div_zero)
  thm_store.set("INT_REM_ZERO", int_rem_zero)
}

///|
/// INT_REM_EQ_0
fn step_398() -> Unit raise {
  let t673 = @tactics.conv_tac(integer_rule_v1)
  let t672 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ")]))
  let t671 = @tactics.subst1_tac(
    @equal.sym(@bool.spec(@term_syntax.parse_term("(n : Int)"), thm_store.get("INT_REM_ZERO"))),
  )
  let t674 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t671),
      t672,
    ),
    t673,
  )
  thm_store.set("INT_REM_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, (rem(m, n) == int_of_num(0)) == divides(n, m)"),
      t674,
    ),
  )
}

///|
/// INT_MUL_DIV_EQ
fn step_399() -> Unit raise {
  let t679 = @tactics.conv_tac(int_ring)
  let t678 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_REM_EQ_0"))]))
  let t676 = @term_syntax.parse_term("(n : Int)")
  let t677 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(m : Int)"), t676]),
      thm_store.get("INT_DIVISION_SIMP"),
    ),
  )
  let t675 = @tactics.repeat_tac(@tactics.gen_tac)
  let t680 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
          t675,
        ),
        t677,
      ),
      t678,
    ),
    t679,
  )
  thm_store.set("INT_MUL_DIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, (n * div(m, n) == m) == divides(n, m)) && (∀ m : Int, ∀ n : Int, (div(m, n) * n == m) == divides(n, m))"),
      t680,
    ),
  )
}

///|
/// INT_CONG_LREM
fn step_400() -> Unit raise {
  let t681 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_REM_EQ")), thm_store.get("INT_REM_REM")]),
  )
  thm_store.set("INT_CONG_LREM",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, ∀ n : Int, op_eq_eq(rem(x, n), y, mod(n)) == op_eq_eq(x, y, mod(n))"),
      t681,
    ),
  )
}

///|
/// INT_CONG_RREM
fn step_401() -> Unit raise {
  let t682 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_REM_EQ")), thm_store.get("INT_REM_REM")]),
  )
  thm_store.set("INT_CONG_RREM",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, ∀ n : Int, op_eq_eq(x, rem(y, n), mod(n)) == op_eq_eq(x, y, mod(n))"),
      t682,
    ),
  )
}

///|
/// INT_REM_MOD_SELF
fn step_402() -> Unit raise {
  let t683 = @tactics.conv_tac(integer_rule_v1)
  let t684 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INT_CONG_LREM")])),
    t683,
  )
  thm_store.set("INT_REM_MOD_SELF",
    @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, op_eq_eq(rem(m, n), m, mod(n))"), t684),
  )
}

///|
/// INT_REM_REM_MUL
fn step_403() -> Unit raise {
  let t690 = @tactics.conv_tac(integer_rule_v1)
  let t687 = @term_syntax.parse_term("(n : Int) * (p : Int)")
  let t688 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(m : Int)"), t687]),
      thm_store.get("INT_REM_MOD_SELF"),
    ),
  )
  let t686 = @term_syntax.parse_term("(n : Int) * (p : Int)")
  let t689 = @list.List([
    @tactics.mp_tac(
      @bool.ispecl(
        @list.List([@term_syntax.parse_term("(m : Int)"), t686]),
        thm_store.get("INT_REM_MOD_SELF"),
      ),
    ),
    t688,
  ])
  let t685 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ")]))
  let t691 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t685),
      t689,
    ),
    t690,
  )
  thm_store.set("INT_REM_REM_MUL",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, ∀ p : Int, rem(rem(m, n * p), n) == rem(m, n)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, rem(rem(m, n * p), p) == rem(m, p))"),
      t691,
    ),
  )
}

///|
/// INT_CONG_SOLVE_BOUNDS
fn step_404() -> Unit raise {
  let t692 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVISION"), thm_store.get("INT_REM_MOD_SELF")]))
  thm_store.set("INT_CONG_SOLVE_BOUNDS",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ n : Int, !(n == int_of_num(0)) → (∃ x : Int, int_of_num(0) <= x && x < abs(n) && op_eq_eq(x, a, mod(n)))"),
      t692,
    ),
  )
}

///|
/// INT_NEG_REM
fn step_405() -> Unit raise {
  let t695 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_MOD_SELF")]))
  let t694 = @tactics.match_mp_tac(
    integer_rule_v1(
      @term_syntax.parse_term("op_eq_eq((a : Int), (b : Int), mod((n : Int))) → op_eq_eq(-a, -b, mod(n))"),
    ),
  )
  let t693 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ")]))
  let t696 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t693),
      t694,
    ),
    t695,
  )
  thm_store.set("INT_NEG_REM",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, ∀ p : Int, rem(-rem(n, p), p) == rem(-n, p)"),
      t696,
    ),
  )
}

///|
/// INT_ADD_REM
fn step_406() -> Unit raise {
  let t699 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_MOD_SELF")]))
  let t698 = @tactics.match_mp_tac(
    integer_rule_v1(
      @term_syntax.parse_term("op_eq_eq((x : Int), (x' : Int), mod((n : Int))) && op_eq_eq((y : Int), (y' : Int), mod(n)) → op_eq_eq(x + y, x' + y', mod(n))"),
    ),
  )
  let t697 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ")]))
  let t700 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t697),
      t698,
    ),
    t699,
  )
  thm_store.set("INT_ADD_REM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, rem(rem(m, p) + rem(n, p), p) == rem(m + n, p)"),
      t700,
    ),
  )
}

///|
/// INT_SUB_REM
fn step_407() -> Unit raise {
  let t703 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_MOD_SELF")]))
  let t702 = @tactics.match_mp_tac(
    integer_rule_v1(
      @term_syntax.parse_term("op_eq_eq((x : Int), (x' : Int), mod((n : Int))) && op_eq_eq((y : Int), (y' : Int), mod(n)) → op_eq_eq(x - y, x' - y', mod(n))"),
    ),
  )
  let t701 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ")]))
  let t704 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t701),
      t702,
    ),
    t703,
  )
  thm_store.set("INT_SUB_REM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, rem(rem(m, p) - rem(n, p), p) == rem(m - n, p)"),
      t704,
    ),
  )
}

///|
/// INT_MUL_REM
fn step_408() -> Unit raise {
  let t707 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_MOD_SELF")]))
  let t706 = @tactics.match_mp_tac(
    integer_rule_v1(
      @term_syntax.parse_term("op_eq_eq((x : Int), (x' : Int), mod((n : Int))) && op_eq_eq((y : Int), (y' : Int), mod(n)) → op_eq_eq(x * y, x' * y', mod(n))"),
    ),
  )
  let t705 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ")]))
  let t708 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t705),
      t706,
    ),
    t707,
  )
  thm_store.set("INT_MUL_REM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, rem(rem(m, p) * rem(n, p), p) == rem(m * n, p)"),
      t708,
    ),
  )
}

///|
/// INT_POW_REM
fn step_409() -> Unit raise {
  let t716 = @simp.rewrite_tac(@list.List([thm_store.get("INT_MUL_REM")]))
  let t715 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_REM")]))
  let t714 = @simp.asm_rewrite_tac(@list.List([]))
  let t713 = @simp.gen_rewrite_tac(
    fn(
      x710 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s711 = @equal.land_conv(x710)
      fn(x712 : @kernel.Term) -> @kernel.Thm raise { s711(x712) }
    },
    @list.List([@equal.gsym(thm_store.get("INT_MUL_REM"))]),
  )
  let t709 = @simp.rewrite_tac(@list.List([thm_store.get("INT_POW")]))
  let t717 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
              t709,
            ),
            @tactics.gen_tac,
          ),
          t713,
        ),
        t714,
      ),
      t715,
    ),
    t716,
  )
  thm_store.set("INT_POW_REM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Num, ∀ p : Int, rem(pow(rem(m, p), n), p) == rem(pow(m, n), p)"),
      t717,
    ),
  )
}

///|
/// INT_OF_NUM_DIV, INT_OF_NUM_REM
fn step_410() -> Unit raise {
  let t726 = @simp.asm_rewrite_tac(@list.List([]))
  let t725 = @tactics.match_mp_tac(@arith.thm("DIVISION"))
  let t724 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_POS"), thm_store.get("INT_OF_NUM_EQ"), thm_store.get("INT_OF_NUM_LT")]),
  )
  let t723 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_OF_NUM_MUL"), thm_store.get("INT_OF_NUM_ADD"), thm_store.get("INT_ABS_NUM")]),
  )
  let t722 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t721 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0"), @arith.thm("DIV_ZERO"), @arith.thm("MOD_ZERO")]),
  )
  let t720 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t719 = @tactics.repeat_tac(@tactics.gen_tac)
  let t727 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
                  t719,
                ),
                t720,
              ),
              t721,
            ),
            t722,
          ),
          t723,
        ),
        t724,
      ),
      t725,
    ),
    t726,
  )
  let t728 = (
    @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, div(int_of_num(m), int_of_num(n)) == int_of_num(DIV(m, n))) && (∀ m : Num, ∀ n : Num, rem(int_of_num(m), int_of_num(n)) == int_of_num(MOD(m, n)))"),
    t727,
  )
  let (int_of_num_div, int_of_num_rem) = @bool.conj_pair(
    (fn(
      x718 : (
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
      @tactics.prove(x718.0, x718.1)
    })(t728),
  )
  thm_store.set("INT_OF_NUM_DIV", int_of_num_div)
  thm_store.set("INT_OF_NUM_REM", int_of_num_rem)
}

///|
/// INT_DIV_REFL, INT_REM_REFL
fn step_411() -> Unit raise {
  let t732 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t731 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0")])),
    @tactics.all_tac,
  ])
  let t730 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Int)"))
  let t733 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
            t730,
          ),
          @class.cond_cases_tac,
        ),
        t731,
      ),
      t732,
    ),
    asm_int_arith_tac_v1,
  )
  let t734 = (
    @term_syntax.parse_term("(∀ n : Int, div(n, n) == (if n == int_of_num(0) { int_of_num(0) } else { int_of_num(1) })) && (∀ n : Int, rem(n, n) == int_of_num(0))"),
    t733,
  )
  let (int_div_refl, int_rem_refl) = @bool.conj_pair(
    (fn(
      x729 : (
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
      @tactics.prove(x729.0, x729.1)
    })(t734),
  )
  thm_store.set("INT_DIV_REFL", int_div_refl)
  thm_store.set("INT_REM_REFL", int_rem_refl)
}

///|
/// INT_DIV_LNEG, INT_REM_LNEG
fn step_412() -> Unit raise {
  let t751 = @simp.asm_rewrite_tac(@list.List([]))
  let t750 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("INT_SGN_ABS_ALT"),
      int_arith_v1(
        @term_syntax.parse_term("(-(m : Int) == (-(x : Int) - (y : Int)) * (z : Int) + (w : Int)) == (m == x * z + (y * z - w))"),
      ),
    ]),
  )
  let t747 = @drule.match_mp(thm_store.get("INT_DIVISION"))
  let t744 = @term_syntax.parse_term("(m : Int)")
  let t749 = @tactics.first_assum(fn(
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
  ) raise) raise {
    (fn(
      x746 : @kernel.Thm,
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
        x741 : @kernel.Thm,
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
        let s742 = @tactics.mp_tac(x741)
        fn(
          x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s742(x743)
        }
      })(((x745 : @kernel.Thm) => @bool.spec(t744, x745))(x746))
    })(t747(x748))
  })
  let t740 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t739 = @list.List([
    @tactics.then_tac(
      @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0"), thm_store.get("INT_SGN_0")])),
      int_arith_tac_v1,
    ),
    @tactics.all_tac,
  ])
  let t738 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t736 = @term_syntax.parse_term("(n : Int)")
  let t737 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(m : Int)"), t736]),
  )
  let t752 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
                    t737,
                  ),
                  t738,
                ),
                t739,
              ),
              t740,
            ),
            t749,
          ),
          @class.cond_cases_tac,
        ),
        t750,
      ),
      t751,
    ),
    asm_int_arith_tac_v1,
  )
  let t753 = (
    @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, div(-m, n) == (if rem(m, n) == int_of_num(0) { -div(m, n) } else { -div(m, n) - int_sgn(n) })) && (∀ m : Int, ∀ n : Int, rem(-m, n) == (if rem(m, n) == int_of_num(0) { int_of_num(0) } else { abs(n) - rem(m, n) }))"),
    t752,
  )
  let (int_div_lneg, int_rem_lneg) = @bool.conj_pair(
    (fn(
      x735 : (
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
      @tactics.prove(x735.0, x735.1)
    })(t753),
  )
  thm_store.set("INT_DIV_LNEG", int_div_lneg)
  thm_store.set("INT_REM_LNEG", int_rem_lneg)
}

///|
/// INT_DIV_NEG2
fn step_413() -> Unit raise {
  let t754 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("INT_DIV_RNEG"), thm_store.get("INT_DIV_LNEG"), thm_store.get("INT_SGN_NEG"), thm_store.get("INT_REM_RNEG")]),
    ),
    int_arith_tac_v1,
  )
  thm_store.set("INT_DIV_NEG2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, div(-m, -n) == (if rem(m, n) == int_of_num(0) { div(m, n) } else { div(m, n) + int_sgn(n) })"),
      t754,
    ),
  )
}

///|
/// INT_REM_NEG2
fn step_414() -> Unit raise {
  let t755 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_LNEG"), thm_store.get("INT_REM_RNEG")])),
    int_arith_tac_v1,
  )
  thm_store.set("INT_REM_NEG2",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, rem(-m, -n) == (if rem(m, n) == int_of_num(0) { int_of_num(0) } else { abs(n) - rem(m, n) })"),
      t755,
    ),
  )
}

///|
/// INT_DIV_1, INT_REM_1
fn step_415() -> Unit raise {
  let t757 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t758 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
        @tactics.gen_tac,
      ),
      t757,
    ),
    int_arith_tac_v1,
  )
  let t759 = (
    @term_syntax.parse_term("(∀ n : Int, div(n, int_of_num(1)) == n) && (∀ n : Int, rem(n, int_of_num(1)) == int_of_num(0))"),
    t758,
  )
  let (int_div_1, int_rem_1) = @bool.conj_pair(
    (fn(
      x756 : (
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
      @tactics.prove(x756.0, x756.1)
    })(t759),
  )
  thm_store.set("INT_DIV_1", int_div_1)
  thm_store.set("INT_REM_1", int_rem_1)
}

///|
/// INT_DIV_MUL, INT_REM_MUL
fn step_416() -> Unit raise {
  let t766 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t765 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_MUL_RZERO")]))
  let t764 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t763 = @tactics.repeat_tac(@tactics.gen_tac)
  let t761 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t762 = @list.List([@meson.meson_tac(@list.List([thm_store.get("INT_MUL_SYM")])), t761])
  let t767 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.match_mp_tac(
                  @class.taut(
                    @term_syntax.parse_term("(((p : Bool) → (p' : Bool)) && ((q : Bool) → (q' : Bool))) && p && q → (p && p') && q && q'"),
                  ),
                ),
                @tactics.conj_tac,
              ),
              t762,
            ),
            t763,
          ),
          t764,
        ),
        t765,
      ),
      t766,
    ),
    asm_int_arith_tac_v1,
  )
  let t768 = (
    @term_syntax.parse_term("((∀ m : Int, ∀ n : Int, !(n == int_of_num(0)) → div(m * n, n) == m) && (∀ m : Int, ∀ n : Int, !(m == int_of_num(0)) → div(m * n, m) == n)) && (∀ m : Int, ∀ n : Int, rem(m * n, n) == int_of_num(0)) && (∀ m : Int, ∀ n : Int, rem(m * n, m) == int_of_num(0))"),
    t767,
  )
  let (int_div_mul, int_rem_mul) = @bool.conj_pair(
    (fn(
      x760 : (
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
      @tactics.prove(x760.0, x760.1)
    })(t768),
  )
  thm_store.set("INT_DIV_MUL", int_div_mul)
  thm_store.set("INT_REM_MUL", int_rem_mul)
}

///|
/// INT_DIV_LT_EQ
fn step_417() -> Unit raise {
  let t793 = @meson.asm_meson_tac(@list.List([thm_store.get("INT_REM_MUL")]))
  let t792 = @simp.rewrite_tac(
    @list.List([
      int_arith_v1(
        @term_syntax.parse_term("(!((m : Int) < (n : Int) * -(c : Int)) == (-m < n * c)) == !(m == n * -c)"),
      ),
    ]),
  )
  let t791 = @simp.asm_rewrite_tac(
    @list.List([int_arith_v1(@term_syntax.parse_term("(-(a : Int) <= (b : Int)) == !(a < -b)"))]),
  )
  let t790 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_LT_SUB_RADD"), @equal.gsym(thm_store.get("INT_LE_DISCRETE"))]),
  )
  let t789 = @simp.asm_simp_tac(
    @list.List([thm_store.get("INT_SGN"), thm_store.get("INT_OF_NUM_LT"), @arith.thm("LE_1")]),
  )
  let t787 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_LT_LMUL_EQ"), thm_store.get("INT_OF_NUM_LT")]))
  let t786 = @simp.rewrite_tac(
    @list.List([
      int_arith_v1(@term_syntax.parse_term("-((q : Int) * int_of_num((n : Num)) + int_of_num(0)) == int_of_num(n) * -q")),
    ]),
  )
  let t785 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_OF_NUM_EQ"), @arith.thm("LE_1")]))
  let t783 = @term_syntax.parse_term("(r : Int) == rem(int_of_num((m : Num)), int_of_num((n : Num)))")
  let t784 = @tactics.map_every(
    @simp.abbrev_tac,
    @list.List([@term_syntax.parse_term("(q : Int) == div(int_of_num((m : Num)), int_of_num((n : Num)))"), t783]),
  )
  let t782 = @term_syntax.parse_term("int_of_num((n : Num))")
  let t788 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.mp_tac(
                @bool.specl(
                  @list.List([@term_syntax.parse_term("int_of_num((m : Num))"), t782]),
                  thm_store.get("INT_DIVISION"),
                ),
              ),
              t784,
            ),
            t785,
          ),
          @tactics.disch_tac,
        ),
        t786,
      ),
      t787,
    ),
    @tactics.all_tac,
  ])
  let t781 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIV_LNEG")]))
  let t780 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t778 = @simp.asm_simp_tac(
    @list.List([@arith.thm("RDIV_LT_EQ"), @arith.thm("LE_1")]),
  )
  let t777 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("INT_OF_NUM_LT"),
      int_arith_v1(@term_syntax.parse_term("!(int_of_num((m : Num)) < -int_of_num((n : Num)))")),
    ]),
  )
  let t776 = @simp.rewrite_tac(@list.List([thm_store.get("INT_MUL_RNEG"), thm_store.get("INT_OF_NUM_MUL")]))
  let t779 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([thm_store.get("INT_OF_NUM_DIV"), thm_store.get("FORALL_INT_CASES")])),
          t776,
        ),
        t777,
      ),
      t778,
    ),
    @tactics.disch_tac,
  ])
  let t775 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")),
  )
  let t774 = @simp.gen_rewrite_tac(
    fn(
      x773 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x773
    },
    @list.List([thm_store.get("FORALL_INT_CASES")]),
  )
  let t772 = @simp.rewrite_tac(
    @list.List([@theorems.thm("RIGHT_FORALL_IMP_THM"), thm_store.get("INT_OF_NUM_LT")]),
  )
  let t771 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t770 = @simp.rewrite_tac(
    @list.List([int_arith_v1(@term_syntax.parse_term("!(int_of_num(0) < -int_of_num((n : Num)))"))]),
  )
  let t794 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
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
                                    @simp.gen_rewrite_tac(
                                      fn(
                                        x769 : (@kernel.Term) -> @kernel.Thm raise,
                                      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                        x769
                                      },
                                      @list.List([thm_store.get("FORALL_INT_CASES")]),
                                    ),
                                    t770,
                                  ),
                                  t771,
                                ),
                                t772,
                              ),
                              @tactics.disch_tac,
                            ),
                            t774,
                          ),
                          t775,
                        ),
                        @tactics.conj_tac,
                      ),
                      t779,
                    ),
                    t780,
                  ),
                  t781,
                ),
                @class.cond_cases_tac,
              ),
              t788,
            ),
            t789,
          ),
          t790,
        ),
        t791,
      ),
      t792,
    ),
    t793,
  )
  thm_store.set("INT_DIV_LT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∀ c : Int, int_of_num(0) < a → (div(b, a) < c) == (b < a * c)"),
      t794,
    ),
  )
}

///|
/// INT_LE_DIV_EQ
fn step_418() -> Unit raise {
  let t795 = @simp.simp_tac(
    @list.List([@equal.gsym(thm_store.get("INT_NOT_LT")), thm_store.get("INT_DIV_LT_EQ")]),
  )
  thm_store.set("INT_LE_DIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∀ c : Int, int_of_num(0) < a → (c <= div(b, a)) == (a * c <= b)"),
      t795,
    ),
  )
}

///|
/// INT_DIV_LE_EQ
fn step_419() -> Unit raise {
  let t796 = @simp.simp_tac(@list.List([thm_store.get("INT_LE_DISCRETE"), thm_store.get("INT_DIV_LT_EQ")]))
  thm_store.set("INT_DIV_LE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∀ c : Int, int_of_num(0) < a → (div(b, a) <= c) == (b < a * (c + int_of_num(1)))"),
      t796,
    ),
  )
}

///|
/// INT_LT_DIV_EQ
fn step_420() -> Unit raise {
  let t797 = @simp.simp_tac(
    @list.List([@equal.gsym(thm_store.get("INT_NOT_LE")), thm_store.get("INT_DIV_LE_EQ")]),
  )
  thm_store.set("INT_LT_DIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∀ c : Int, int_of_num(0) < a → (c < div(b, a)) == (a * (c + int_of_num(1)) <= b)"),
      t797,
    ),
  )
}

///|
/// INT_DIV_LE
fn step_421() -> Unit raise {
  let t814 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_OF_NUM_LE"), @arith.thm("LE_1")]))
  let t813 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ABS_POS")]))
  let t812 = @tactics.match_mp_tac(thm_store.get("INT_LE_LMUL"))
  let t811 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_OF_NUM_LT"), @arith.thm("LE_1")]))
  let t810 = @tactics.match_mp_tac(
    int_arith_v1(
      @term_syntax.parse_term("int_of_num(0) < (n : Int) && abs((m : Int)) * int_of_num(1) <= abs(m) * n → n * -abs(m) <= m && m < n * (abs(m) + int_of_num(1))"),
    ),
  )
  let t809 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Int)"))
  let t808 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("INT_LE_DIV_EQ"),
      thm_store.get("INT_DIV_LE_EQ"),
      thm_store.get("INT_OF_NUM_LT"),
      @arith.thm("LE_1"),
    ]),
  )
  let t807 = @simp.rewrite_tac(
    @list.List([
      int_arith_v1(
        @term_syntax.parse_term("(abs((x : Int)) <= (a : Int)) == (-a <= x && x <= a)"),
      ),
    ]),
  )
  let t806 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_ABS_NUM"), thm_store.get("INT_ABS_POS")]),
  )
  let t805 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t804 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t803 = @simp.gen_rewrite_tac(
    fn(
      x802 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x802
    },
    @list.List([@theorems.thm("SWAP_FORALL_THM")]),
  )
  let t801 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIV_RNEG"), thm_store.get("INT_ABS_NEG")]))
  let t815 = @tactics.then_tac(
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
                            @simp.gen_rewrite_tac(
                              fn(
                                x798 : (@kernel.Term) -> @kernel.Thm raise,
                              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                let s799 = @equal.binder_conv(x798)
                                fn(x800 : @kernel.Term) -> @kernel.Thm raise {
                                  s799(x800)
                                }
                              },
                              @list.List([thm_store.get("FORALL_INT_CASES")]),
                            ),
                            t801,
                          ),
                          t803,
                        ),
                        t804,
                      ),
                      t805,
                    ),
                    t806,
                  ),
                  t807,
                ),
                t808,
              ),
              t809,
            ),
            t810,
          ),
          t811,
        ),
        t812,
      ),
      t813,
    ),
    t814,
  )
  thm_store.set("INT_DIV_LE",
    @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, abs(div(m, n)) <= abs(m)"), t815),
  )
}

///|
/// INT_DIV_DIV, INT_REM_MUL_REM
fn step_422() -> Unit raise {
  let t835 = @tactics.match_mp_tac(thm_store.get("INT_LE_RMUL"))
  let t836 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          int_arith_v1(@term_syntax.parse_term("(n : Int) * ((p : Int) - int_of_num(1)) + n == n * p")),
          thm_store.get("INT_ABS_MUL"),
        ]),
      ),
      t835,
    ),
    int_arith_tac_v1,
  )
  let t834 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_DIVISION")]))
  let t833 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("INT_LE_LMUL_EQ"),
      thm_store.get("INT_LE_SUB_LADD"),
      @equal.gsym(thm_store.get("INT_LT_DISCRETE")),
    ]),
  )
  let t832 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_LT_REM")]))
  let t837 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("INT_LET_ADD2")), t832),
        t833,
      ),
      t834,
    ),
    t836,
  ])
  let t831 = @term_syntax.parse_term("(n : Int) * (abs((p : Int)) - int_of_num(1)) + n")
  let t838 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.trans_tac(thm_store.get("INT_LTE_TRANS"))(t831),
      @tactics.conj_tac,
    ),
    t837,
  )
  let t839 = @simp.asm_simp_tac(
    @list.List([thm_store.get("INT_LE_ADD"), thm_store.get("INT_LE_MUL"), thm_store.get("INT_LT_IMP_LE"), thm_store.get("INT_DIVISION")]),
  )
  let t840 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_DIV")])),
      int_arith_tac_v1,
    ),
    t839,
    t838,
  ])
  let t830 = @tactics.repeat_tac(@tactics.conj_tac)
  let t829 = @tactics.match_mp_tac(thm_store.get("INT_DIVMOD_UNIQ"))
  let t828 = @simp.gen_rewrite_tac(
    fn(
      x825 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s826 = @equal.land_conv(x825)
      fn(x827 : @kernel.Term) -> @kernel.Thm raise { s826(x827) }
    },
    @list.List([@theorems.thm("EQ_SYM_EQ")]),
  )
  let t824 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_DIV")])),
      int_arith_tac_v1,
    ),
    @tactics.all_tac,
  ])
  let t823 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_MUL_RZERO"), thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0")]),
  )
  let t822 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Int) == int_of_num(0)"))
  let t821 = @simp.asm_rewrite_tac(@list.List([]))
  let t820 = @class.asm_cases_tac(@term_syntax.parse_term("int_of_num(0) < (n : Int)"))
  let t819 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("INT_MUL_LZERO"),
      thm_store.get("INT_DIV_0"),
      thm_store.get("INT_REM_0"),
      thm_store.get("INT_DIV_ZERO"),
      thm_store.get("INT_ADD_LID"),
      thm_store.get("INT_LE_LT"),
    ]),
  )
  let t818 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t817 = @tactics.repeat_tac(@tactics.gen_tac)
  let t841 = @tactics.thenl(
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
                          @simp.rewrite_tac(
                            @list.List([@theorems.thm("AND_FORALL_THM")]),
                          ),
                          t817,
                        ),
                        t818,
                      ),
                      t819,
                    ),
                    t820,
                  ),
                  t821,
                ),
                t822,
              ),
              t823,
            ),
            t824,
          ),
          t828,
        ),
        t829,
      ),
      t830,
    ),
    t840,
  )
  let t842 = (
    @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, ∀ p : Int, int_of_num(0) <= n → div(div(m, n), p) == div(m, n * p)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, int_of_num(0) <= n → rem(m, n * p) == n * rem(div(m, n), p) + rem(m, n))"),
    t841,
  )
  let (int_div_div, int_rem_mul_rem) = @bool.conj_pair(
    (fn(
      x816 : (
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
      @tactics.prove(x816.0, x816.1)
    })(t842),
  )
  thm_store.set("INT_DIV_DIV", int_div_div)
  thm_store.set("INT_REM_MUL_REM", int_rem_mul_rem)
}

///|
/// INT_DIV_EQ_0
fn step_423() -> Unit raise {
  let t851 = @simp.asm_simp_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_LE_ANTISYM")),
      thm_store.get("INT_DIV_LE_EQ"),
      thm_store.get("INT_LE_DIV_EQ"),
      @theorems.thm("CONJ_SYM"),
      thm_store.get("INT_OF_NUM_LT"),
      @arith.thm("LE_1"),
      thm_store.get("INT_ADD_LID"),
      thm_store.get("INT_MUL_RZERO"),
      thm_store.get("INT_MUL_RID"),
    ]),
  )
  let t850 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_OF_NUM_EQ"), thm_store.get("INT_ABS_NUM")]),
  )
  let t849 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t847 = @term_syntax.parse_term("(n : Num)")
  let t848 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(m : Int)"), t847]),
  )
  let t846 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_DIV_RNEG"), thm_store.get("INT_NEG_EQ_0"), thm_store.get("INT_ABS_NEG")]),
  )
  let t852 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.gen_rewrite_tac(
              fn(
                x843 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s844 = @equal.binder_conv(x843)
                fn(x845 : @kernel.Term) -> @kernel.Thm raise { s844(x845) }
              },
              @list.List([thm_store.get("FORALL_INT_CASES")]),
            ),
            t846,
          ),
          t848,
        ),
        t849,
      ),
      t850,
    ),
    t851,
  )
  thm_store.set("INT_DIV_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, (div(m, n) == int_of_num(0)) == (n == int_of_num(0) || int_of_num(0) <= m && m < abs(n))"),
      t852,
    ),
  )
}

///|
/// INT_REM_EQ_SELF
fn step_424() -> Unit raise {
  let t853 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIV_EQ_0"), thm_store.get("INT_ENTIRE")]))
  let t854 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          thm_store.get("INT_REM_DIV"),
          int_arith_v1(@term_syntax.parse_term("((m : Int) - (x : Int) == m) == (x == int_of_num(0))")),
        ]),
      ),
      t853,
    ),
    int_arith_tac_v1,
  )
  thm_store.set("INT_REM_EQ_SELF",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, (rem(m, n) == m) == (n == int_of_num(0) || int_of_num(0) <= m && m < abs(n))"),
      t854,
    ),
  )
}

///|
/// INT_REM_UNIQUE
fn step_425() -> Unit raise {
  let t863 = @simp.asm_simp_tac(
    @list.List([@equal.gsym(thm_store.get("INT_REM_EQ")), thm_store.get("INT_REM_EQ_SELF")]),
  )
  let t862 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_REM_EQ")), thm_store.get("INT_REM_REM")]),
  )
  let t861 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_DIVISION")]))
  let t864 = @tactics.thenl(
    @tactics.eq_tac,
    @list.List([
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.disch_then(fn(
            x860 : @kernel.Thm,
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
              x857 : @kernel.Thm,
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
              let s858 = @tactics.subst1_tac(x857)
              fn(
                x859 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                s858(x859)
              }
            })(@equal.sym(x860))
          }),
          t861,
        ),
        t862,
      ),
      t863,
    ]),
  )
  let t856 = @tactics.conv_tac(integer_rule_v1)
  let t865 = @list.List([
    @tactics.then_tac(
      @simp.asm_rewrite_tac(
        @list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_ABS_0"), thm_store.get("INT_LET_ANTISYM")]),
      ),
      t856,
    ),
    t864,
  ])
  let t855 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t866 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t855),
    t865,
  )
  thm_store.set("INT_REM_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, (rem(m, n) == p) == ((n == int_of_num(0) && m == p || int_of_num(0) <= p && p < abs(n)) && op_eq_eq(m, p, mod(n)))"),
      t866,
    ),
  )
}

///|
/// INT_DIV_REM
fn step_426() -> Unit raise {
  let t874 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ADD_AC"), thm_store.get("INT_MUL_AC")]))
  let t873 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_DIVISION")]))
  let t872 = @tactics.exists_tac(@term_syntax.parse_term("rem((m : Int), (n : Int))"))
  let t871 = @tactics.match_mp_tac(thm_store.get("INT_DIV_UNIQ"))
  let t870 = @tactics.conv_tac(@equal.sym_conv)
  let t869 = @simp.asm_simp_tac(
    @list.List([thm_store.get("INT_REM_MUL_REM"), thm_store.get("INT_LT_IMP_LE")]),
  )
  let t868 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_LE_LT"), thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_ZERO")]),
  )
  let t867 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t875 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t867),
                  t868,
                ),
                @tactics.disch_tac,
              ),
              t869,
            ),
            t870,
          ),
          t871,
        ),
        t872,
      ),
      t873,
    ),
    t874,
  )
  thm_store.set("INT_DIV_REM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, int_of_num(0) <= n → rem(div(m, n), p) == div(rem(m, n * p), n)"),
      t875,
    ),
  )
}

///|
/// INT_REM_REM_LE
fn step_427() -> Unit raise {
  let t881 = @meson.asm_meson_tac(@list.List([thm_store.get("INT_DIVISION")]))
  let t879 = @term_syntax.parse_term("abs((n : Int))")
  let t880 = @tactics.trans_tac(thm_store.get("INT_LTE_TRANS"))(t879)
  let t878 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_REM_POS_EQ")]))
  let t877 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Int) == int_of_num(0)"))
  let t876 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ_SELF")]))
  let t882 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t876),
          t877,
        ),
        t878,
      ),
      t880,
    ),
    t881,
  )
  thm_store.set("INT_REM_REM_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, !(n == int_of_num(0)) && abs(n) <= abs(p) → rem(rem(m, n), p) == rem(m, n)"),
      t882,
    ),
  )
}

///|
/// INT_LE_DIV
fn step_428() -> Unit raise {
  let t883 = @simp.rewrite_tac(@list.List([thm_store.get("INT_OF_NUM_DIV"), thm_store.get("INT_POS")]))
  let t884 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @equal.gsym(thm_store.get("INT_FORALL_POS")),
        @theorems.thm("IMP_CONJ"),
        @theorems.thm("RIGHT_FORALL_IMP_THM"),
      ]),
    ),
    t883,
  )
  thm_store.set("INT_LE_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, int_of_num(0) <= m && int_of_num(0) <= n → int_of_num(0) <= div(m, n)"),
      t884,
    ),
  )
}

///|
/// INT_LT_DIV
fn step_429() -> Unit raise {
  let t886 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INT_DIV_EQ_0")])),
    asm_int_arith_tac_v1,
  )
  let t887 = @list.List([
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("INT_LE_DIV")), asm_int_arith_tac_v1),
    t886,
  ])
  let t885 = @simp.rewrite_tac(
    @list.List([
      int_arith_v1(@term_syntax.parse_term("(int_of_num(0) < (x : Int)) == (int_of_num(0) <= x && !(x == int_of_num(0)))")),
    ]),
  )
  let t888 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t885),
      @tactics.conj_tac,
    ),
    t887,
  )
  thm_store.set("INT_LT_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, int_of_num(0) < n && n <= m → int_of_num(0) < div(m, n)"),
      t888,
    ),
  )
}

///|
/// INT_REM_LE_EQ
fn step_430() -> Unit raise {
  let t899 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_OF_NUM_CLAUSES"), thm_store.get("INT_OF_NUM_REM"), @arith.thm("MOD_LE")]),
  )
  let t897 = @equal.gsym(thm_store.get("INT_FORALL_ABS"))
  let t898 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_FORALL_POS")), t897]),
  )
  let t895 = @term_syntax.parse_term("(n : Int)")
  let t896 = @tactics.map_every(
    fn(
      x893 : @kernel.Term,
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
      let t = x893
      @tactics.spec_tac(t, t)
    },
    @list.List([@term_syntax.parse_term("(m : Int)"), t895]),
  )
  let t892 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_REM_RABS"))]))
  let t891 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("INT_REM_POS"), thm_store.get("INT_LE_TRANS")])),
    @tactics.all_tac,
  ])
  let t890 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_LE_REFL")]))
  let t889 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t900 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t889),
                t890,
              ),
              @tactics.eq_tac,
            ),
            t891,
          ),
          t892,
        ),
        t896,
      ),
      t898,
    ),
    t899,
  )
  thm_store.set("INT_REM_LE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, (rem(m, n) <= m) == (n == int_of_num(0) || int_of_num(0) <= m)"),
      t900,
    ),
  )
}

///|
/// INT_REM_LE
fn step_431() -> Unit raise {
  let t901 = @meson.meson_tac(@list.List([thm_store.get("INT_REM_LE_EQ"), thm_store.get("INT_LE_TRANS")]))
  thm_store.set("INT_REM_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ p : Int, (n == int_of_num(0) || int_of_num(0) <= m) && m <= p → rem(m, n) <= p"),
      t901,
    ),
  )
}

///|
/// INT_REM_MUL_ADD
fn step_432() -> Unit raise {
  let t902 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_REM_MUL"), thm_store.get("INT_ADD_LID"), thm_store.get("INT_ADD_RID"), thm_store.get("INT_REM_REM")]),
  )
  let t903 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_ADD_REM"))])),
    t902,
  )
  thm_store.set("INT_REM_MUL_ADD",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, ∀ p : Int, rem(m * n + p, n) == rem(p, n)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, rem(n * m + p, n) == rem(p, n)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, rem(p + m * n, n) == rem(p, n)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, rem(p + n * m, n) == rem(p, n))"),
      t903,
    ),
  )
}

///|
/// INT_DIV_MUL_ADD
fn step_433() -> Unit raise {
  let t908 = @simp.asm_rewrite_tac(@list.List([]))
  let t906 = @term_syntax.parse_term("(n : Int)")
  let t907 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(p : Int)"), t906]), thm_store.get("INT_DIVISION")),
  )
  let t905 = @tactics.exists_tac(@term_syntax.parse_term("rem((p : Int), (n : Int))"))
  let t904 = @tactics.match_mp_tac(thm_store.get("INT_DIV_UNIQ"))
  let t909 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t904),
          t905,
        ),
        t907,
      ),
      t908,
    ),
    asm_int_arith_tac_v1,
  )
  thm_store.set("INT_DIV_MUL_ADD",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Int, ∀ n : Int, ∀ p : Int, !(n == int_of_num(0)) → div(m * n + p, n) == m + div(p, n)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, !(n == int_of_num(0)) → div(n * m + p, n) == m + div(p, n)) && (∀ m : Int, ∀ n : Int, ∀ p : Int, !(n == int_of_num(0)) → div(p + m * n, n) == div(p, n) + m) && (∀ m : Int, ∀ n : Int, ∀ p : Int, !(n == int_of_num(0)) → div(p + n * m, n) == div(p, n) + m)"),
      t909,
    ),
  )
}

///|
/// INT_CONG_DIV2
fn step_434() -> Unit raise {
  let t916 = @simp.simp_tac(
    @list.List([@equal.gsym(thm_store.get("INT_REM_EQ")), thm_store.get("INT_DIV_REM"), thm_store.get("INT_POS")]),
  )
  let t914 = integer_rule_v1(
    @term_syntax.parse_term("op_eq_eq((a : Int), (b : Int), mod(-(n : Int))) == op_eq_eq(a, b, mod(n))"),
  )
  let t915 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("INT_DIV_RNEG"),
      thm_store.get("INT_MUL_LNEG"),
      integer_rule_v1(
        @term_syntax.parse_term("op_eq_eq(-(a : Int), -(b : Int), mod((n : Int))) == op_eq_eq(a, b, mod(n))"),
      ),
      t914,
    ]),
  )
  let t917 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.gen_rewrite_tac(
        (x913 : (@kernel.Term) -> @kernel.Thm raise) => {
          @lib.funpow(
            2,
            fn(
              x910 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s911 = @equal.binder_conv(x910)
              fn(x912 : @kernel.Term) -> @kernel.Thm raise { s911(x912) }
            },
            x913,
          )
        },
        @list.List([thm_store.get("FORALL_INT_CASES")]),
      ),
      t915,
    ),
    t916,
  )
  thm_store.set("INT_CONG_DIV2",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∀ m : Int, ∀ n : Int, op_eq_eq(a, b, mod(m * n)) → op_eq_eq(div(a, m), div(b, m), mod(n))"),
      t917,
    ),
  )
}

///|
/// INT_REM_2_CASES
fn step_435() -> Unit raise {
  let t918 = @term_syntax.parse_term("int_of_num(2)")
  let t919 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.mp_tac(
        @bool.specl(
          @list.List([@term_syntax.parse_term("(n : Int)"), t918]),
          thm_store.get("INT_DIVISION"),
        ),
      ),
    ),
    int_arith_tac_v1,
  )
  thm_store.set("INT_REM_2_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, rem(n, int_of_num(2)) == int_of_num(0) || rem(n, int_of_num(2)) == int_of_num(1)"),
      t919,
    ),
  )
}

///|
/// NOT_INT_REM_2
fn step_436() -> Unit raise {
  let t921 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t920 = @tactics.mp_tac(thm_store.get("INT_REM_2_CASES"))
  let t922 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])),
        t920,
      ),
      t921,
    ),
    int_arith_tac_v1,
  )
  thm_store.set("NOT_INT_REM_2",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Int, !(rem(n, int_of_num(2)) == int_of_num(0)) == (rem(n, int_of_num(2)) == int_of_num(1))) && (∀ n : Int, !(rem(n, int_of_num(2)) == int_of_num(1)) == (rem(n, int_of_num(2)) == int_of_num(0)))"),
      t922,
    ),
  )
}

///|
/// INT_REM_2_DIVIDES
fn step_437() -> Unit raise {
  let t923 = @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_EQ_0")]))
  let t924 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@equal.gsym(@bool.conjunct1(thm_store.get("NOT_INT_REM_2")))]),
    ),
    t923,
  )
  thm_store.set("INT_REM_2_DIVIDES",
    @tactics.prove(
      @term_syntax.parse_term("(∀ n : Int, (rem(n, int_of_num(2)) == int_of_num(0)) == divides(int_of_num(2), n)) && (∀ n : Int, (rem(n, int_of_num(2)) == int_of_num(1)) == !divides(int_of_num(2), n))"),
      t924,
    ),
  )
}

///|
/// INT_REM_2_EXPAND
fn step_438() -> Unit raise {
  let t925 = @meson.meson_tac(@list.List([thm_store.get("INT_REM_2_DIVIDES")]))
  thm_store.set("INT_REM_2_EXPAND",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, rem(x, int_of_num(2)) == (if divides(int_of_num(2), x) { int_of_num(0) } else { int_of_num(1) })"),
      t925,
    ),
  )
}

///|
/// INT_REM_2_NEG
fn step_439() -> Unit raise {
  let t926 = @simp.rewrite_tac(
    @list.List([
      integer_rule_v1(@term_syntax.parse_term("divides((a : Int), -(x : Int)) == divides(a, x)")),
    ]),
  )
  let t927 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_2_EXPAND")])),
    ),
    t926,
  )
  thm_store.set("INT_REM_2_NEG",
    @tactics.prove(@term_syntax.parse_term("∀ x : Int, rem(-x, int_of_num(2)) == rem(x, int_of_num(2))"), t927),
  )
}

///|
/// INT_DIVIDES_DIV_SELF
fn step_440() -> Unit raise {
  let t928 = @meson.meson_tac(@list.List([thm_store.get("INT_MUL_DIV_EQ"), thm_store.get("int_divides")]))
  thm_store.set("INT_DIVIDES_DIV_SELF",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, ∀ d : Int, divides(d, n) → divides(div(n, d), n)"),
      t928,
    ),
  )
}

///|
/// INT_DIV_BY_DIV
fn step_441() -> Unit raise {
  let t929 = @meson.meson_tac(
    @list.List([
      thm_store.get("INT_DIVIDES_DIV_SELF"),
      thm_store.get("INT_MUL_DIV_EQ"),
      int_ring(
        @term_syntax.parse_term("(a : Int) * (x : Int) == (n : Int) && a * (y : Int) == n && !(n == int_of_num(0)) → x == y"),
      ),
    ]),
  )
  thm_store.set("INT_DIV_BY_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, !(n == int_of_num(0)) && divides(m, n) → div(n, div(n, m)) == m"),
      t929,
    ),
  )
}

///|
/// INT_DIVIDES_DIV_DIVIDES
fn step_442() -> Unit raise {
  let t939 = @simp.asm_rewrite_tac(@list.List([]))
  let t938 = @class.asm_cases_tac(@term_syntax.parse_term("(e : Int) == int_of_num(0)"))
  let t937 = @simp.gen_rewrite_tac(
    fn(
      x936 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x930 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s931 = @equal.land_conv(x930)
        fn(x932 : @kernel.Term) -> @kernel.Thm raise { s931(x932) }
      })(
        (fn(
          x933 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s934 = @equal.land_conv(x933)
          fn(x935 : @kernel.Term) -> @kernel.Thm raise { s934(x935) }
        })(x936),
      )
    },
    @list.List([@equal.gsym(@bool.conjunct1(thm_store.get("INT_MUL_DIV_EQ")))]),
  )
  let t940 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t937),
        t938,
      ),
      t939,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_DIVIDES_DIV_DIVIDES",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, ∀ d : Int, ∀ e : Int, divides(d, n) && (n == int_of_num(0) → e == int_of_num(0)) → divides(div(n, d), e) == divides(n, d * e)"),
      t940,
    ),
  )
}

///|
/// INT_DIVIDES_DIVIDES_DIV
fn step_443() -> Unit raise {
  let t946 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_DIV_ZERO"), thm_store.get("INT_DIV_0")]))
  let t945 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Int) == int_of_num(0)"))
  let t944 = @simp.gen_rewrite_tac(
    fn(
      x941 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s942 = @equal.land_conv(x941)
      fn(x943 : @kernel.Term) -> @kernel.Thm raise { s942(x943) }
    },
    @list.List([@equal.gsym(@bool.conjunct1(thm_store.get("INT_MUL_DIV_EQ")))]),
  )
  let t947 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t944),
        t945,
      ),
      t946,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_DIVIDES_DIVIDES_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, ∀ d : Int, ∀ e : Int, divides(d, n) → divides(e, div(n, d)) == divides(d * e, n)"),
      t947,
    ),
  )
}

///|
/// INT_DIVIDES_DIVIDES_DIV_EQ
fn step_444() -> Unit raise {
  let t949 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIVIDES_DIVIDES_DIV")]))
  let t948 = @tactics.match_mp_tac(
    @class.taut(
      @term_syntax.parse_term("((r : Bool) → (p : Bool)) && (p → (q : Bool) == r) → (p && q) == r"),
    ),
  )
  let t950 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t948),
      t949,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_DIVIDES_DIVIDES_DIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, ∀ d : Int, ∀ e : Int, (divides(d, n) && divides(e, div(n, d))) == divides(d * e, n)"),
      t950,
    ),
  )
}

///|
let int_div_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_DIV_CONV",
)

///|
/// `INT_DIV_CONV`
pub fn int_div_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_div_conv_c.get()(x)
}

///|
let int_rem_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_REM_CONV",
)

///|
/// `INT_REM_CONV`
pub fn int_rem_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_rem_conv_c.get()(x)
}

///|
/// INT_DIV_CONV, INT_REM_CONV
fn step_445() -> Unit raise {
  let t951 = @meson.meson_tac(@list.List([thm_store.get("INT_DIVMOD_UNIQ")]))
  let pth = @tactics.prove(
    @term_syntax.parse_term("(q : Int) * (n : Int) + (r : Int) == (m : Int) → int_of_num(0) <= r → r < abs(n) → div(m, n) == q && rem(m, n) == r"),
    t951,
  )
  let m = @term_syntax.parse_term("(m : Int)")
  let n = @term_syntax.parse_term("(n : Int)")
  let q = @term_syntax.parse_term("(q : Int)")
  let r = @term_syntax.parse_term("(r : Int)")
  let dtm = @term_syntax.parse_term("div")
  let mtm = @term_syntax.parse_term("rem")
  let emod_num : (@num.Num) -> ((@num.Num) -> @num.Num raise) raise = fn(
    x952 : @num.Num,
  ) -> ((@num.Num) -> @num.Num raise) {
    let x = x952
    fn(x953 : @num.Num) -> @num.Num raise {
      let y = x953
      let r_1 = @num.mod_num(x, y)
      if @num.lt_num(r_1, @num.num_of_int64(0L)) {
        @num.add_num(r_1, @num.abs_num(y))
      } else {
        r_1
      }
    }
  }
  let equo_num : (@num.Num) -> ((@num.Num) -> @num.Num raise) raise = fn(
    x954 : @num.Num,
  ) -> ((@num.Num) -> @num.Num raise) {
    let x_1 = x954
    fn(x955 : @num.Num) -> @num.Num raise {
      let y_1 = x955
      @num.quo_num(@num.sub_num(x_1, emod_num(x_1)(y_1)), y_1)
    }
  }
  let int_divmod_conv : (@num.Num) -> ((@num.Num) -> @kernel.Thm raise) raise = fn(
    x956 : @num.Num,
  ) -> ((@num.Num) -> @kernel.Thm raise) {
    let x_2 = x956
    fn(x957 : @num.Num) -> @kernel.Thm raise {
      let y_2 = x957
      let k = equo_num(x_2)(y_2)
      let l = emod_num(x_2)(y_2)
      let t958 = (mk_intconst(l), r)
      let t959 = (mk_intconst(k), q)
      let t960 = (mk_intconst(y_2), n)
      let th0 = @kernel.inst_rule(
        @list.List([(mk_intconst(x_2), m), t960, t959, t958]),
        pth,
      )
      let tm0 = @equal.lhand(@equal.lhand(@kernel.concl(th0)))
      let th1 = @equal.thenc(@equal.land_conv(int_mul_conv), int_add_conv)(tm0)
      let th2 = @bool.mp(th0, th1)
      let tm2 = @equal.lhand(@kernel.concl(th2))
      let th3 = @bool.mp(th2, @bool.eqt_elim(int_le_conv(tm2)))
      let tm3 = @equal.lhand(@kernel.concl(th3))
      @bool.mp(
        th3,
        @bool.eqt_elim(
          @equal.thenc(@equal.rand_conv(int_abs_conv), int_lt_conv)(tm3),
        ),
      )
    }
  }
  let (int_div_conv, int_rem_conv) = (
    fn(x961 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x961
      try {
        let (l_1, r_2) = @basics.dest_binop(dtm, tm)
        let t962 = dest_intconst(r_2)
        @bool.conjunct1(int_divmod_conv(dest_intconst(l_1))(t962))
      } catch {
        Failure(_) => raise Failure("INT_DIV_CONV")
        e => raise e
      }
    },
    fn(x963 : @kernel.Term) -> @kernel.Thm raise {
      let tm_1 = x963
      try {
        let (l_2, r_3) = @basics.dest_binop(mtm, tm_1)
        let t964 = dest_intconst(r_3)
        @bool.conjunct2(int_divmod_conv(dest_intconst(l_2))(t964))
      } catch {
        Failure(_) => raise Failure("INT_MOD_CONV")
        e => raise e
      }
    },
  )
  int_div_conv_c.set(int_div_conv)
  int_rem_conv_c.set(int_rem_conv)
}

///|
/// int_red_conv_list
fn step_446() -> Unit raise {
  let t966 = (@term_syntax.parse_term("min((x : Int), (y : Int))"), int_min_conv)
  let t967 = (@term_syntax.parse_term("max((x : Int), (y : Int))"), int_max_conv)
  let t968 = (@term_syntax.parse_term("pow((x : Int), (n : Num))"), int_pow_conv)
  let t969 = (@term_syntax.parse_term("rem((x : Int), (y : Int))"), int_rem_conv)
  let t970 = (@term_syntax.parse_term("div((x : Int), (y : Int))"), int_div_conv)
  let t971 = (@term_syntax.parse_term("(x : Int) * (y : Int)"), int_mul_conv)
  let t972 = (@term_syntax.parse_term("(x : Int) - (y : Int)"), int_sub_conv)
  let t973 = (@term_syntax.parse_term("(x : Int) + (y : Int)"), int_add_conv)
  let t974 = (@term_syntax.parse_term("abs((x : Int))"), int_abs_conv)
  let t975 = (@term_syntax.parse_term("int_sgn((x : Int))"), int_sgn_conv)
  let t965 = @equal.changed_conv(int_neg_conv)
  let t976 = (@term_syntax.parse_term("-(x : Int)"), t965)
  let t977 = (@term_syntax.parse_term("(x : Int) == (y : Int)"), int_eq_conv)
  let t978 = (@term_syntax.parse_term("(x : Int) > (y : Int)"), int_gt_conv)
  let t979 = (@term_syntax.parse_term("(x : Int) >= (y : Int)"), int_ge_conv)
  let t980 = (@term_syntax.parse_term("(x : Int) < (y : Int)"), int_lt_conv)
  int_red_conv_list_c.set(
    @list.List([
      (@term_syntax.parse_term("(x : Int) <= (y : Int)"), int_le_conv),
      t980,
      t979,
      t978,
      t977,
      t976,
      t975,
      t974,
      t973,
      t972,
      t971,
      t970,
      t969,
      t968,
      t967,
      t966,
    ]),
  )
}

///|
let int_red_conv_list_c : @lib.Cell[@list.List[(@kernel.Term, @equal.Conv)]] = @lib.Cell::new(
  "int_red_conv_list",
)

///|
/// `int_red_conv_list`
pub fn int_red_conv_list() -> @list.List[(@kernel.Term, @equal.Conv)] {
  int_red_conv_list_c.get()
}

///|
/// INT_RED_CONV
fn step_447() -> Unit raise {
  let gconv_net = @lib.itlist(
    fn(
      x985 : (@kernel.Term, (@kernel.Term) -> @kernel.Thm raise),
      x986 : @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]],
    ) -> @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]] raise {
      let s987 = ((x984 : (@kernel.Term, (@kernel.Term) -> @kernel.Thm raise)) => {
        @lib.uncurry(
          fn(
            x981 : @kernel.Term,
            x982 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]]) -> @nets.Net[
            @simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise],
          ] raise) {
            fn(
              x983 : @nets.Net[
                @simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise],
              ],
            ) -> @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]] {
              @simp.net_of_conv(x981, x982, x983)
            }
          },
          x984,
        )
      })(x985)
      s987(x986)
    },
    int_red_conv_list(),
    @simp.basic_net(),
  )
  int_red_conv_c.set(@simp.rewrites_conv(gconv_net))
}

///|
let int_red_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_RED_CONV",
)

///|
/// `INT_RED_CONV`
pub fn int_red_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_red_conv_c.get()(x)
}

///|
/// INT_REDUCE_CONV
fn step_448() -> Unit {
  int_reduce_conv_c.set(@equal.depth_conv(int_red_conv))
}

///|
let int_reduce_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "INT_REDUCE_CONV",
)

///|
/// `INT_REDUCE_CONV`
pub fn int_reduce_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_reduce_conv_c.get()(x)
}

///|
/// int_compute_add_convs
fn step_449() -> Unit {
  let convlist = @lib.map(
    fn(
      x988 : (@kernel.Term, (@kernel.Term) -> @kernel.Thm raise),
    ) -> (@kernel.Term, Int64, (@kernel.Term) -> @kernel.Thm raise) {
      let (pat, the_conv) = x988
      let (c, args) = @basics.strip_comb(pat)
      (c, Int::to_int64(@lib.length(args)), the_conv)
    },
    int_red_conv_list(),
  )
  int_compute_add_convs_c.set(fn(x989 : @compute.Compset) -> Unit raise {
    let _ as compset = x989
    @lib.itlist(
      fn(
        x990 : (@kernel.Term, Int64, (@kernel.Term) -> @kernel.Thm raise),
        x991 : Unit,
      ) -> Unit raise {
        let newc = x990
        let _ = x991
        @compute.add_conv(newc, compset)
      },
      convlist,
      (),
    )
  })
}

///|
let int_compute_add_convs_c : @lib.Cell[(@compute.Compset) -> Unit raise] = @lib.Cell::new(
  "int_compute_add_convs",
)

///|
/// `int_compute_add_convs`
pub fn int_compute_add_convs(x : @compute.Compset) -> Unit raise {
  int_compute_add_convs_c.get()(x)
}

///|
/// INT_COMPUTE_CONV
fn step_450() -> Unit raise {
  let cs = @compute.bool_compset(())
  let t992 = Some(1L)
  @compute.set_skip(cs, @term_syntax.parse_term("(COND : (Bool, A, A) -> A)"), t992)
  int_compute_add_convs(cs)
  int_compute_conv_c.set(@compute.weak_cbv_conv(cs))
}

///|
let int_compute_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_COMPUTE_CONV",
)

///|
/// `INT_COMPUTE_CONV`
pub fn int_compute_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_compute_conv_c.get()(x)
}

///|
/// INT_2_DIVIDES_ADD
fn step_451() -> Unit raise {
  let t998 = @tactics.conv_tac(int_reduce_conv)
  let t997 = @simp.asm_rewrite_tac(@list.List([]))
  let t996 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(n : Int)"), thm_store.get("INT_REM_2_CASES")),
  )
  let t995 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(m : Int)"), thm_store.get("INT_REM_2_CASES")),
  )
  let t994 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_ADD_REM"))]))
  let t993 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_REM_2_DIVIDES"))]))
  let t999 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t993),
            t994,
          ),
          t995,
        ),
        t996,
      ),
      t997,
    ),
    t998,
  )
  thm_store.set("INT_2_DIVIDES_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, divides(int_of_num(2), m + n) == (divides(int_of_num(2), m) == divides(int_of_num(2), n))"),
      t999,
    ),
  )
}

///|
/// INT_2_DIVIDES_SUB
fn step_452() -> Unit raise {
  let t1005 = @tactics.conv_tac(int_reduce_conv)
  let t1004 = @simp.asm_rewrite_tac(@list.List([]))
  let t1003 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(n : Int)"), thm_store.get("INT_REM_2_CASES")),
  )
  let t1002 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(m : Int)"), thm_store.get("INT_REM_2_CASES")),
  )
  let t1001 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_SUB_REM"))]))
  let t1000 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_REM_2_DIVIDES"))]))
  let t1006 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1000),
            t1001,
          ),
          t1002,
        ),
        t1003,
      ),
      t1004,
    ),
    t1005,
  )
  thm_store.set("INT_2_DIVIDES_SUB",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, divides(int_of_num(2), m - n) == (divides(int_of_num(2), m) == divides(int_of_num(2), n))"),
      t1006,
    ),
  )
}

///|
/// INT_2_DIVIDES_MUL
fn step_453() -> Unit raise {
  let t1012 = @tactics.conv_tac(int_reduce_conv)
  let t1011 = @simp.asm_rewrite_tac(@list.List([]))
  let t1010 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(n : Int)"), thm_store.get("INT_REM_2_CASES")),
  )
  let t1009 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(m : Int)"), thm_store.get("INT_REM_2_CASES")),
  )
  let t1008 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_MUL_REM"))]))
  let t1007 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_REM_2_DIVIDES"))]))
  let t1013 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1007),
            t1008,
          ),
          t1009,
        ),
        t1010,
      ),
      t1011,
    ),
    t1012,
  )
  thm_store.set("INT_2_DIVIDES_MUL",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, divides(int_of_num(2), m * n) == (divides(int_of_num(2), m) || divides(int_of_num(2), n))"),
      t1013,
    ),
  )
}

///|
/// INT_2_DIVIDES_POW
fn step_454() -> Unit raise {
  let t1016 = @tactics.conv_tac(@class.taut)
  let t1017 = @tactics.then_tac(
    @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_2_DIVIDES_MUL"), @nums.thm("NOT_SUC")])),
    t1016,
  )
  let t1015 = @tactics.conv_tac(int_reduce_conv)
  let t1018 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@equal.gsym(@bool.conjunct2(thm_store.get("INT_REM_2_DIVIDES")))]),
      ),
      t1015,
    ),
    t1017,
  ])
  let t1014 = @simp.rewrite_tac(@list.List([thm_store.get("INT_POW")]))
  let t1019 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
      t1014,
    ),
    t1018,
  )
  thm_store.set("INT_2_DIVIDES_POW",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, ∀ k : Num, divides(int_of_num(2), pow(n, k)) == (divides(int_of_num(2), n) && !(k == 0))"),
      t1019,
    ),
  )
}

///|
/// INT_REM_DOWN_CONV
fn step_455() -> Unit raise {
  let t1021 = @equal.gsym(thm_store.get("INT_POW_REM"))
  let t1022 = @equal.gsym(thm_store.get("INT_MUL_REM"))
  let t1023 = @equal.gsym(thm_store.get("INT_SUB_REM"))
  let t1024 = @equal.gsym(thm_store.get("INT_ADD_REM"))
  let addmul_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1020 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1020
    },
    @list.List([@equal.gsym(thm_store.get("INT_NEG_REM")), t1024, t1023, t1022, t1021]),
  )
  let mod_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1025 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1025
    },
    @list.List([thm_store.get("INT_REM_REM")]),
  )
  let upconv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1026 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1027 = @equal.depth_conv(x1026)
      fn(x1028 : @kernel.Term) -> @kernel.Thm raise { s1027(x1028) }
    },
    @list.List([
      thm_store.get("INT_NEG_REM"),
      thm_store.get("INT_ADD_REM"),
      thm_store.get("INT_SUB_REM"),
      thm_store.get("INT_MUL_REM"),
      thm_store.get("INT_POW_REM"),
      thm_store.get("INT_REM_REM"),
    ]),
  )
  fn downconv(x1029 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1029
    let t1031 = @equal.sub_conv(downconv)
    let t1030 = @equal.thenc(mod_conv, downconv)
    @equal.orelsec(
      @equal.orelsec(
        @equal.thenc(addmul_conv, @equal.land_conv(downconv)),
        t1030,
      ),
      t1031,
    )(tm)
  }
  int_rem_down_conv_c.set(@equal.thenc(downconv, upconv))
}

///|
let int_rem_down_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "INT_REM_DOWN_CONV",
)

///|
/// `INT_REM_DOWN_CONV`
pub fn int_rem_down_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_rem_down_conv_c.get()(x)
}

///|
/// INT_POW_REM_CONV
fn step_456() -> Unit raise {
  let t1035 = @tactics.conv_tac(int_rem_down_conv)
  let t1033 = @equal.gsym(thm_store.get("INT_OF_NUM_REM"))
  let t1034 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_OF_NUM_CLAUSES")), t1033]),
  )
  let t1036 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([thm_store.get("INT_REM_RNEG"), thm_store.get("INT_POW_NEG")])),
          @class.cond_cases_tac,
        ),
        t1034,
      ),
      t1035,
    ),
    @tactics.refl_tac,
  )
  let t1037 = (
    @term_syntax.parse_term("(rem(pow(int_of_num((m : Num)), (k : Num)), int_of_num((n : Num))) == int_of_num(MOD(EXP(m, k), n)) && rem(pow(int_of_num(m), k), -int_of_num(n)) == int_of_num(MOD(EXP(m, k), n))) && rem(pow(-int_of_num(m), k), int_of_num(n)) == (if EVEN(k) { int_of_num(MOD(EXP(m, k), n)) } else { rem(-int_of_num(MOD(EXP(m, k), n)), int_of_num(n)) }) && rem(pow(-int_of_num(m), k), -int_of_num(n)) == (if EVEN(k) { int_of_num(MOD(EXP(m, k), n)) } else { rem(-int_of_num(MOD(EXP(m, k), n)), int_of_num(n)) })"),
    t1036,
  )
  let (pth_0, pth_1) = @bool.conj_pair(
    (fn(
      x1032 : (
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
      @tactics.prove(x1032.0, x1032.1)
    })(t1037),
  )
  let t1044 = @equal.try_conv(int_neg_conv)
  let t1045 = @equal.thenc(
    @equal.land_conv(
      @equal.rand_conv(
        @equal.thenc(@equal.rand_conv(@calc_num.exp_mod_conv), t1044),
      ),
    ),
    int_rem_conv,
  )
  let t1046 = @equal.orelsec(@equal.rand_conv(@calc_num.exp_mod_conv), t1045)
  let t1043 = @simp.gen_rewrite_conv(
    fn(
      x1042 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1042
    },
    @list.List([@class.thm("COND_CLAUSES")]),
  )
  let t1041 = @equal.rator_conv(@equal.land_conv(@calc_num.num_even_conv))
  let t1047 = @equal.thenc(
    @equal.thenc(
      @equal.thenc(
        @simp.gen_rewrite_conv(
          fn(
            x1040 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x1040
          },
          @list.List([pth_1]),
        ),
        t1041,
      ),
      t1043,
    ),
    t1046,
  )
  let t1039 = @equal.rand_conv(@calc_num.exp_mod_conv)
  let conv : (@kernel.Term) -> @kernel.Thm raise = @equal.orelsec(
    @equal.thenc(
      @simp.gen_rewrite_conv(
        fn(
          x1038 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          x1038
        },
        @list.List([pth_0]),
      ),
      t1039,
    ),
    t1047,
  )
  int_pow_rem_conv_c.set(fn(x1048 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1048
    match tm {
      @kernel.Term::Comb(
        @kernel.Term::Comb(
          @kernel.Term::Const("rem", _),
          @kernel.Term::Comb(
            @kernel.Term::Comb(@kernel.Term::Const("int_pow", _), m),
            k
          )
        ),
        n
      ) if is_intconst(m) && @nums.is_numeral(k) && is_intconst(n) => conv(tm)
      _ => raise Failure("INT_POW_REM_CONV")
    }
  })
}

///|
let int_pow_rem_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_POW_REM_CONV",
)

///|
/// `INT_POW_REM_CONV`
pub fn int_pow_rem_conv(x : @kernel.Term) -> @kernel.Thm raise {
  int_pow_rem_conv_c.get()(x)
}

///|
/// WF_INT_MEASURE
fn step_457() -> Unit raise {
  let t1055 = @meson.asm_meson_tac(@list.List([]))
  let t1054 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_OF_NUM_LT")), thm_store.get("INT_FORALL_POS")]),
  )
  let t1053 = @list.List([
    @tactics.match_mp_tac(@arith.thm("num_WF")),
    @tactics.all_tac,
  ])
  let t1052 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ n : Num, ∀ x : A, (m : (A) -> Int)(x) == int_of_num(n) → (P : (A) -> Bool)(x)"),
    fn(
      x1049 : @kernel.Thm,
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
      let s1050 = @tactics.mp_tac(x1049)
      fn(
        x1051 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1050(x1051)
      }
    },
  )
  let t1056 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1052),
        t1053,
      ),
      t1054,
    ),
    t1055,
  )
  thm_store.set("WF_INT_MEASURE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ m : (A) -> Int, (∀ x : A, int_of_num(0) <= m(x)) && (∀ x : A, (∀ y : A, m(y) < m(x) → P(y)) → P(x)) → (∀ x : A, P(x))"),
      t1056,
    ),
  )
}

///|
/// WF_INT_MEASURE_2
fn step_458() -> Unit raise {
  let t1057 = @simp.rewrite_tac(
    @list.List([
      @pair.thm("FORALL_UNCURRY"),
      @equal.gsym(@pair.thm("FORALL_PAIR_THM")),
      thm_store.get("WF_INT_MEASURE"),
    ]),
  )
  thm_store.set("WF_INT_MEASURE_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A, B) -> Bool, ∀ m : (A, B) -> Int, (∀ x : A, ∀ y : B, int_of_num(0) <= m(x, y)) && (∀ x : A, ∀ y : B, (∀ x' : A, ∀ y' : B, m(x', y') < m(x, y) → P(x', y')) → P(x, y)) → (∀ x : A, ∀ y : B, P(x, y))"),
      t1057,
    ),
  )
}

///|
/// INT_GCD_EXISTS
fn step_459() -> Unit raise {
  let int_gcd_exists_cases = int_arith_v1(
    @term_syntax.parse_term("((a : Int) == int_of_num(0) || (b : Int) == int_of_num(0)) || abs(a - b) + abs(b) < abs(a) + abs(b) || abs(a + b) + abs(b) < abs(a) + abs(b) || abs(a) + abs(b - a) < abs(a) + abs(b) || abs(a) + abs(b + a) < abs(a) + abs(b)"),
  )
  let t1071 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1070 = @tactics.ante_res_then(fn(
    x1067 : @kernel.Thm,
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
    let s1068 = @tactics.mp_tac(x1067)
    fn(
      x1069 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1068(x1069)
    }
  })
  let t1072 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(t1070)),
      t1071,
    ),
    integer_tac_v1,
  )
  let t1066 = @meson.meson_tac(
    @list.List([
      integer_rule_v1(@term_syntax.parse_term("divides((d : Int), d)")),
      thm_store.get("INT_MUL_RID"),
    ]),
  )
  let t1065 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_MUL_LZERO"), thm_store.get("INT_ADD_LID"), thm_store.get("INT_ADD_RID")]),
  )
  let t1073 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.strip_tac,
          @simp.asm_rewrite_tac(
            @list.List([integer_rule_v1(@term_syntax.parse_term("divides((d : Int), int_of_num(0))"))]),
          ),
        ),
        t1065,
      ),
      t1066,
    ),
    t1072,
  ])
  let t1064 = @tactics.disj_cases_then(fn(
    x1061 : @kernel.Thm,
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
    let s1062 = @tactics.mp_tac(x1061)
    fn(
      x1063 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1062(x1063)
    }
  })(int_gcd_exists_cases)
  let t1060 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1059 = @simp.rewrite_tac(@list.List([]))
  let t1058 = @tactics.exists_tac(@term_syntax.parse_term("(x : Int) => (y : Int) => abs(x) + abs(y)"))
  let t1074 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("WF_INT_MEASURE_2")), t1058),
            t1059,
          ),
          t1060,
        ),
        @list.List([int_arith_tac_v1, @tactics.all_tac]),
      ),
      t1064,
    ),
    t1073,
  )
  thm_store.set("INT_GCD_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∃ d : Int, divides(d, a) && divides(d, b) && (∃ x : Int, ∃ y : Int, d == a * x + b * y)"),
      t1074,
    ),
  )
}

///|
/// INT_GCD_EXISTS_POS
fn step_460() -> Unit raise {
  let t1079 = int_arith_v1(
    @term_syntax.parse_term("(a : Int) * -(x : Int) + (b : Int) * -(y : Int) == -(a * x + b * y)"),
  )
  let t1080 = @meson.asm_meson_tac(
    @list.List([
      integer_rule_v1(@term_syntax.parse_term("divides(-(d : Int), (x : Int)) == divides(d, x)")),
      t1079,
    ]),
  )
  let t1078 = @tactics.disj_cases_tac(
    @bool.spec(@term_syntax.parse_term("(d : Int)"), thm_store.get("INT_LE_NEGTOTAL")),
  )
  let t1075 = @term_syntax.parse_term("(b : Int)")
  let t1076 = @bool.specl(
    @list.List([@term_syntax.parse_term("(a : Int)"), t1075]),
    thm_store.get("INT_GCD_EXISTS"),
  )
  let t1077 = @tactics.x_choose_tac(@term_syntax.parse_term("(d : Int)"), t1076)
  let t1081 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1077),
      t1078,
    ),
    t1080,
  )
  thm_store.set("INT_GCD_EXISTS_POS",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Int, ∀ b : Int, ∃ d : Int, int_of_num(0) <= d && divides(d, a) && divides(d, b) && (∃ x : Int, ∃ y : Int, d == a * x + b * y)"),
      t1081,
    ),
  )
}

///|
/// int.ml:1973
fn step_461() -> Unit raise {
  @preterm.overload_interface("gcd", @term_syntax.parse_term("(int_gcd : ((Int, Int)) -> Int)"))
}

///|
/// int.ml:1974
fn step_462() -> Unit raise {
  @preterm.overload_interface("lcm", @term_syntax.parse_term("(int_lcm : ((Int, Int)) -> Int)"))
}

///|
/// int_gcd
fn step_463() -> Unit raise {
  let t1082 = @simp.rewrite_rule(
    @list.List([@pair.thm("EXISTS_UNCURRY"), @class.thm("SKOLEM_THM")]),
  )(thm_store.get("INT_GCD_EXISTS_POS"))
  thm_store.set("int_gcd", @nums.new_specification(@list.List(["int_gcd"]))(t1082))
}

///|
/// int_lcm
fn step_464() -> Unit raise {
  thm_store.set("int_lcm",
    @pair.new_definition(
      @term_syntax.parse_term("(int_lcm : ((Int, Int)) -> Int)(((m : Int), (n : Int))) == (if m * n == int_of_num(0) { int_of_num(0) } else { div(abs(m * n), gcd((m, n))) })"),
    ),
  )
}

///|
/// INT_DIVIDES_LABS
fn step_465() -> Unit raise {
  let t1083 = @simp.simp_tac(@list.List([thm_store.get("INT_ABS")]))
  let t1084 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1083),
      @class.cond_cases_tac,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_DIVIDES_LABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ d : Int, ∀ n : Int, divides(abs(d), n) == divides(d, n)"),
      t1084,
    ),
  )
}

///|
/// INT_DIVIDES_RABS
fn step_466() -> Unit raise {
  let t1085 = @simp.simp_tac(@list.List([thm_store.get("INT_ABS")]))
  let t1086 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1085),
      @class.cond_cases_tac,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_DIVIDES_RABS",
    @tactics.prove(
      @term_syntax.parse_term("∀ d : Int, ∀ n : Int, divides(d, abs(n)) == divides(d, n)"),
      t1086,
    ),
  )
}

///|
/// INT_DIVIDES_ABS
fn step_467() -> Unit raise {
  let t1087 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_DIVIDES_LABS"), thm_store.get("INT_DIVIDES_RABS")]),
  )
  thm_store.set("INT_DIVIDES_ABS",
    @tactics.prove(
      @term_syntax.parse_term("(∀ d : Int, ∀ n : Int, divides(abs(d), n) == divides(d, n)) && (∀ d : Int, ∀ n : Int, divides(d, abs(n)) == divides(d, n))"),
      t1087,
    ),
  )
}

///|
/// INT_LCM_POS
fn step_468() -> Unit raise {
  let t1089 = @simp.asm_simp_tac(
    @list.List([thm_store.get("INT_POS"), thm_store.get("INT_ABS_POS"), thm_store.get("INT_LE_DIV"), thm_store.get("int_gcd")]),
  )
  let t1088 = @simp.rewrite_tac(@list.List([thm_store.get("int_lcm")]))
  let t1090 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1088),
      @class.cond_cases_tac,
    ),
    t1089,
  )
  thm_store.set("INT_LCM_POS",
    @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, int_of_num(0) <= lcm((m, n))"), t1090),
  )
}

///|
/// INT_MUL_GCD_LCM
fn step_469() -> Unit raise {
  let t1095 = @meson.asm_meson_tac(
    @list.List([
      thm_store.get("int_gcd"),
      integer_rule_v1(
        @term_syntax.parse_term("divides((d : Int), (m : Int)) → divides(d, m * (n : Int)) && divides(d, -(m * n))"),
      ),
    ]),
  )
  let t1094 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ABS")]))
  let t1093 = @simp.rewrite_tac(@list.List([thm_store.get("INT_MUL_DIV_EQ")]))
  let t1092 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_MUL_RZERO"), thm_store.get("INT_ABS_NUM")]),
  )
  let t1091 = @simp.rewrite_tac(@list.List([thm_store.get("int_lcm")]))
  let t1096 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1091),
            @class.cond_cases_tac,
          ),
          t1092,
        ),
        t1093,
      ),
      t1094,
    ),
    t1095,
  )
  thm_store.set("INT_MUL_GCD_LCM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, gcd((m, n)) * lcm((m, n)) == abs(m * n)"),
      t1096,
    ),
  )
}

///|
/// INT_MUL_LCM_GCD
fn step_470() -> Unit raise {
  let t1097 = @meson.meson_tac(@list.List([thm_store.get("INT_MUL_SYM"), thm_store.get("INT_MUL_GCD_LCM")]))
  thm_store.set("INT_MUL_LCM_GCD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, lcm((m, n)) * gcd((m, n)) == abs(m * n)"),
      t1097,
    ),
  )
}

///|
/// INT_DIVIDES_LCM_GCD
fn step_471() -> Unit raise {
  let t1114 = @simp.rewrite_tac(@list.List([thm_store.get("INT_MUL_SYM")]))
  let t1115 = @tactics.then_tac(
    @tactics.disch_then(fn(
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
    ) raise) {
      let s1112 = @tactics.subst1_tac(x1111)
      fn(
        x1113 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1112(x1113)
      }
    }),
    t1114,
  )
  let t1116 = @list.List([
    @meson.meson_tac(
      @list.List([
        thm_store.get("int_gcd"),
        integer_rule_v1(
          @term_syntax.parse_term("divides((d : Int), (m : Int)) → divides(d, m * (n : Int))"),
        ),
      ]),
    ),
    t1115,
  ])
  let t1110 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_ABS_ZERO"), thm_store.get("INT_DIVIDES_ABS")]),
  )
  let t1104 = @drule.part_match(
    fn(x1103 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x1103))
    },
    thm_store.get("INT_DIVIDES_DIVIDES_DIV"),
  )
  let t1099 = @simp.asm_rewrite_tac(@list.List([]))
  let t1098 = @simp.rewrite_tac(@list.List([thm_store.get("int_lcm")]))
  let t1117 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1098),
                @class.cond_cases_tac,
              ),
              t1099,
            ),
            @list.List([integer_tac_v1, @tactics.all_tac]),
          ),
          fn(
            x1109 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              x1108 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                x1106 : @kernel.Term,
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
                  x1105 : @kernel.Term,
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
                    x1100 : @kernel.Thm,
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
                    let s1101 = @tactics.mp_tac(x1100)
                    fn(
                      x1102 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                      s1101(x1102)
                    }
                  })(t1104(x1105))
                })(@equal.lhand(x1106))
              })(
                (fn(
                  x1107 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                ) -> @kernel.Term {
                  x1107.1
                })(x1108),
              )
            })(x1109)(x1109)
          },
        ),
        t1110,
      ),
      @tactics.ants_tac,
    ),
    t1116,
  )
  thm_store.set("INT_DIVIDES_LCM_GCD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ d : Int, divides(d, lcm((m, n))) == divides(d * gcd((m, n)), m * n)"),
      t1117,
    ),
  )
}

///|
/// INT_LCM_DIVIDES
fn step_472() -> Unit raise {
  let t1136 = @term_syntax.parse_term("(n : Int)")
  let t1137 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(m : Int)"), t1136]), thm_store.get("int_gcd")),
  )
  let t1134 = @tactics.disch_then(fn(
    x1131 : @kernel.Thm,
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
    let s1132 = @tactics.subst1_tac(x1131)
    fn(
      x1133 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1132(x1133)
    }
  })
  let t1135 = @list.List([
    @meson.meson_tac(
      @list.List([
        thm_store.get("int_gcd"),
        integer_rule_v1(
          @term_syntax.parse_term("divides((d : Int), (m : Int)) → divides(d, m * (n : Int))"),
        ),
      ]),
    ),
    t1134,
  ])
  let t1130 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_ABS_ZERO"), thm_store.get("INT_DIVIDES_ABS")]),
  )
  let t1124 = @drule.part_match(
    fn(x1123 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x1123))
    },
    thm_store.get("INT_DIVIDES_DIV_DIVIDES"),
  )
  let t1119 = @simp.asm_rewrite_tac(@list.List([]))
  let t1118 = @simp.rewrite_tac(@list.List([thm_store.get("int_lcm")]))
  let t1138 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t1118,
                    ),
                    @class.cond_cases_tac,
                  ),
                  t1119,
                ),
                @list.List([integer_tac_v1, @tactics.all_tac]),
              ),
              fn(
                x1129 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                  x1128 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                    x1126 : @kernel.Term,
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
                      x1125 : @kernel.Term,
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
                        x1120 : @kernel.Thm,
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
                        let s1121 = @tactics.mp_tac(x1120)
                        fn(
                          x1122 : (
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
                          s1121(x1122)
                        }
                      })(t1124(x1125))
                    })(@equal.lhand(x1126))
                  })(
                    (fn(
                      x1127 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
                    ) -> @kernel.Term {
                      x1127.1
                    })(x1128),
                  )
                })(x1129)(x1129)
              },
            ),
            t1130,
          ),
          @tactics.ants_tac,
        ),
        t1135,
      ),
      t1137,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_LCM_DIVIDES",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, ∀ d : Int, divides(lcm((m, n)), d) == (divides(m, d) && divides(n, d))"),
      t1138,
    ),
  )
}

///|
/// INT_LCM
fn step_473() -> Unit raise {
  let t1140 = @term_syntax.parse_term("(n : Int)")
  let t1141 = @tactics.mp_tac(
    @bool.specl(@list.List([@term_syntax.parse_term("(m : Int)"), t1140]), thm_store.get("int_gcd")),
  )
  let t1139 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1142 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(
          @list.List([thm_store.get("INT_LCM_DIVIDES"), thm_store.get("INT_DIVIDES_LCM_GCD")]),
        ),
        t1139,
      ),
      t1141,
    ),
    integer_tac_v1,
  )
  thm_store.set("INT_LCM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Int, ∀ n : Int, divides(m, lcm((m, n))) && divides(n, lcm((m, n))) && (∀ d : Int, divides(m, d) && divides(n, d) → divides(lcm((m, n)), d))"),
      t1142,
    ),
  )
}

///|
/// INTEGER_TAC
fn step_474() -> Unit raise {
  let gcd_tm = @term_syntax.parse_term("gcd")
  let dest_gcd : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = fn(
    x1143 : @kernel.Term,
  ) -> (@kernel.Term, @kernel.Term) raise {
    let tm = x1143
    let (l, r) = @kernel.dest_comb(tm)
    if l == gcd_tm {
      @pair.dest_pair(r)
    } else {
      raise Failure("dest_gcd")
    }
  }
  let gcd_elim_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), fn(
    x1158 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      x1144 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      let (_, w) = x1144
      let gts = @basics.find_terms(
        (x1146 : @kernel.Term) => @lib.can(dest_gcd, x1146),
        w,
      )
      let ths = @lib.map(
        fn(x1147 : @kernel.Term) -> @kernel.Thm raise {
          let tm_1 = x1147
          let (a, b) = dest_gcd(tm_1)
          @bool.specl(@list.List([a, b]), thm_store.get("int_gcd"))
        },
        gts,
      )
      let t1157 = @tactics.map_every(
        fn(
          x1151 : (@kernel.Term, @kernel.Term),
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
          let s1152 = @tactics.spec_tac(x1151.0, x1151.1)
          fn(
            x1153 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s1152(x1153)
          }
        },
        @lib.zip(
          gts,
          @lib.map(
            fn(x1156 : @kernel.Term) -> @kernel.Term {
              (fn(x1154 : @kernel.HolType) -> @kernel.Term {
                @basics.genvar(x1154)
              })(
                (fn(x1155 : @kernel.Term) -> @kernel.HolType {
                  @kernel.type_of(x1155)
                })(x1156),
              )
            },
            gts,
          ),
        ),
      )
      @tactics.then_tac(
        @tactics.map_every(
          fn(
            x1148 : @kernel.Thm,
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
            let s1149 = @tactics.mp_tac(x1148)
            fn(
              x1150 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s1149(x1150)
            }
          },
          ths,
        ),
        t1157,
      )
    })(x1158)(x1158)
  })
  let t1159 = @tactics.then_tac(gcd_elim_tac, integer_tac_v1)
  let pth = @tactics.prove(
    @term_syntax.parse_term("∀ d : Int, ∀ a : Int, ∀ b : Int, divides(d, gcd((a, b))) == (divides(d, a) && divides(d, b))"),
    t1159,
  )
  let t1163 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac),
  )
  integer_tac_c.set(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.gen_rewrite_tac(
            fn(
              x1160 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s1161 = @equal.top_depth_conv(x1160)
              fn(x1162 : @kernel.Term) -> @kernel.Thm raise { s1161(x1162) }
            },
            @list.List([
              pth,
              thm_store.get("INT_DIVIDES_ABS"),
              thm_store.get("INT_DIVIDES_LCM_GCD"),
              thm_store.get("INT_LCM_DIVIDES"),
            ]),
          ),
          t1163,
        ),
        gcd_elim_tac,
      ),
      integer_tac_v1,
    ),
  )
}

///|
let integer_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("INTEGER_TAC")

///|
/// `INTEGER_TAC`
pub fn integer_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  integer_tac_c.get()(x)
}

///|
/// `INTEGER_RULE`
pub fn integer_rule(x1164 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x1164
  @tactics.prove(tm, integer_tac)
}

///|
/// num_of_int
fn step_475() -> Unit raise {
  thm_store.set("num_of_int",
    @pair.new_definition(@term_syntax.parse_term("(num_of_int : (Int) -> Num)((x : Int)) == select((n : Num) => int_of_num(n) == x)")),
  )
}

///|
/// NUM_OF_INT_OF_NUM
fn step_476() -> Unit raise {
  let t1165 = @simp.rewrite_tac(
    @list.List([thm_store.get("num_of_int"), thm_store.get("INT_OF_NUM_EQ"), @class.thm("SELECT_UNIQUE")]),
  )
  thm_store.set("NUM_OF_INT_OF_NUM",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, num_of_int(int_of_num(n)) == n"), t1165),
  )
}

///|
/// INT_OF_NUM_OF_INT
fn step_477() -> Unit raise {
  let t1167 = @meson.meson_tac(@list.List([]))
  let t1166 = @tactics.conv_tac(@class.select_conv)
  let t1168 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(
          @list.List([@equal.gsym(thm_store.get("INT_FORALL_POS")), thm_store.get("num_of_int")]),
        ),
        @tactics.gen_tac,
      ),
      t1166,
    ),
    t1167,
  )
  thm_store.set("INT_OF_NUM_OF_INT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, int_of_num(0) <= x → int_of_num(num_of_int(x)) == x"),
      t1168,
    ),
  )
}

///|
/// NUM_OF_INT
fn step_478() -> Unit raise {
  let t1169 = @meson.meson_tac(@list.List([thm_store.get("INT_OF_NUM_OF_INT"), thm_store.get("INT_POS")]))
  thm_store.set("NUM_OF_INT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, (int_of_num(0) <= x) == (int_of_num(num_of_int(x)) == x)"),
      t1169,
    ),
  )
}

///|
/// NUM_OF_INT_ADD
fn step_479() -> Unit raise {
  let t1170 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_FORALL_POS")),
      thm_store.get("INT_OF_NUM_ADD"),
      thm_store.get("NUM_OF_INT_OF_NUM"),
    ]),
  )
  let t1171 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@theorems.thm("RIGHT_FORALL_IMP_THM"), @theorems.thm("IMP_CONJ")]),
    ),
    t1170,
  )
  thm_store.set("NUM_OF_INT_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_of_num(0) <= x && int_of_num(0) <= y → num_of_int(x + y) == num_of_int(x) + num_of_int(y)"),
      t1171,
    ),
  )
}

///|
/// NUM_OF_INT_MUL
fn step_480() -> Unit raise {
  let t1172 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_FORALL_POS")),
      thm_store.get("INT_OF_NUM_MUL"),
      thm_store.get("NUM_OF_INT_OF_NUM"),
    ]),
  )
  let t1173 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@theorems.thm("RIGHT_FORALL_IMP_THM"), @theorems.thm("IMP_CONJ")]),
    ),
    t1172,
  )
  thm_store.set("NUM_OF_INT_MUL",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, int_of_num(0) <= x && int_of_num(0) <= y → num_of_int(x * y) == num_of_int(x) * num_of_int(y)"),
      t1173,
    ),
  )
}

///|
/// NUM_OF_INT_POW
fn step_481() -> Unit raise {
  let t1175 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_FORALL_POS")),
      thm_store.get("INT_OF_NUM_POW"),
      thm_store.get("NUM_OF_INT_OF_NUM"),
    ]),
  )
  let t1176 = @tactics.then_tac(
    @simp.gen_rewrite_tac(
      fn(
        x1174 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x1174
      },
      @list.List([@theorems.thm("SWAP_FORALL_THM")]),
    ),
    t1175,
  )
  thm_store.set("NUM_OF_INT_POW",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ n : Num, int_of_num(0) <= x → num_of_int(pow(x, n)) == EXP(num_of_int(x), n)"),
      t1176,
    ),
  )
}

///|
/// int.ml:2108
fn step_482() -> Unit raise {
  @preterm.overload_interface(
    "divides",
    @term_syntax.parse_term("(num_divides : (Num, Num) -> Bool)"),
  )
}

///|
/// int.ml:2109
fn step_483() -> Unit raise {
  @preterm.overload_interface(
    "mod",
    @term_syntax.parse_term("(num_mod : (Num, Num, Num) -> Bool)"),
  )
}

///|
/// int.ml:2110
fn step_484() -> Unit raise {
  @preterm.overload_interface(
    "coprime",
    @term_syntax.parse_term("(num_coprime : ((Num, Num)) -> Bool)"),
  )
}

///|
/// int.ml:2111
fn step_485() -> Unit raise {
  @preterm.overload_interface("gcd", @term_syntax.parse_term("(num_gcd : ((Num, Num)) -> Num)"))
}

///|
/// int.ml:2112
fn step_486() -> Unit raise {
  @preterm.overload_interface("lcm", @term_syntax.parse_term("(num_lcm : ((Num, Num)) -> Num)"))
}

///|
/// num_divides
fn step_487() -> Unit raise {
  thm_store.set("num_divides",
    @pair.new_definition(@term_syntax.parse_term("(num_divides : (Num, Num) -> Bool)((a : Num), (b : Num)) == divides(int_of_num(a), int_of_num(b))")),
  )
}

///|
/// num_mod
fn step_488() -> Unit raise {
  thm_store.set("num_mod",
    @pair.new_definition(
      @term_syntax.parse_term("(num_mod : (Num, Num, Num) -> Bool)((n : Num), (x : Num), (y : Num)) == mod(int_of_num(n), int_of_num(x), int_of_num(y))"),
    ),
  )
}

///|
/// num_congruent
fn step_489() -> Unit raise {
  let t1177 = @simp.rewrite_tac(@list.List([thm_store.get("cong"), thm_store.get("num_mod")]))
  thm_store.set("num_congruent",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, op_eq_eq(x, y, num_mod(n)) == op_eq_eq(int_of_num(x), int_of_num(y), mod(int_of_num(n)))"),
      t1177,
    ),
  )
}

///|
/// num_coprime
fn step_490() -> Unit raise {
  thm_store.set("num_coprime",
    @pair.new_definition(@term_syntax.parse_term("(num_coprime : ((Num, Num)) -> Bool)(((a : Num), (b : Num))) == coprime((int_of_num(a), int_of_num(b)))")),
  )
}

///|
/// num_gcd
fn step_491() -> Unit raise {
  thm_store.set("num_gcd",
    @pair.new_definition(
      @term_syntax.parse_term("(num_gcd : ((Num, Num)) -> Num)(((a : Num), (b : Num))) == num_of_int(gcd((int_of_num(a), int_of_num(b))))"),
    ),
  )
}

///|
/// num_lcm
fn step_492() -> Unit raise {
  thm_store.set("num_lcm",
    @pair.new_definition(
      @term_syntax.parse_term("(num_lcm : ((Num, Num)) -> Num)(((a : Num), (b : Num))) == num_of_int(lcm((int_of_num(a), int_of_num(b))))"),
    ),
  )
}

///|
/// NUM_TO_INT_CONV
fn step_493() -> Unit raise {
  let t1178 = @meson.meson_tac(@list.List([]))
  let t1179 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INT_EXISTS_POS"), thm_store.get("INT_FORALL_POS")])),
    t1178,
  )
  let pth_relativize = @tactics.prove(
    @term_syntax.parse_term("(∀ n : Num, (P : (Int) -> Bool)(int_of_num(n))) == (∀ i : Int, !(int_of_num(0) <= i) || P(i)) && (∃ n : Num, P(int_of_num(n))) == (∃ i : Int, int_of_num(0) <= i && P(i))"),
    t1179,
  )
  let relation_conv : (@kernel.Term) -> @kernel.Thm raise = ((
    x1183 : @list.List[@kernel.Thm],
  ) => {
    @simp.gen_rewrite_conv(
      fn(
        x1180 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1181 = @equal.top_sweep_conv(x1180)
        fn(x1182 : @kernel.Term) -> @kernel.Thm raise { s1181(x1182) }
      },
      x1183,
    )
  })(
    ((x1184 : @list.List[@kernel.Thm]) => @lib.map(@equal.gsym, x1184))(
      @list.List([
        thm_store.get("INT_OF_NUM_EQ"),
        thm_store.get("INT_OF_NUM_LE"),
        thm_store.get("INT_OF_NUM_LT"),
        thm_store.get("INT_OF_NUM_GE"),
        thm_store.get("INT_OF_NUM_GT"),
        thm_store.get("INT_OF_NUM_SUC"),
        thm_store.get("INT_OF_NUM_ADD"),
        thm_store.get("INT_OF_NUM_MUL"),
        thm_store.get("INT_OF_NUM_POW"),
      ]),
    ),
  )
  let quantifier_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1185 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1186 = @equal.depth_conv(x1185)
      fn(x1187 : @kernel.Term) -> @kernel.Thm raise { s1186(x1187) }
    },
    @list.List([pth_relativize]),
  )
  num_to_int_conv_c.set(
    @equal.thenc(
      @equal.thenc(@grobner.num_simplify_conv, relation_conv),
      quantifier_conv,
    ),
  )
}

///|
let num_to_int_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "NUM_TO_INT_CONV",
)

///|
/// `NUM_TO_INT_CONV`
pub fn num_to_int_conv(x : @kernel.Term) -> @kernel.Thm raise {
  num_to_int_conv_c.get()(x)
}

///|
/// ARITH_RULE
fn step_494() -> Unit raise {
  let t1198 = @list.List([
    thm_store.get("INT_OF_NUM_EQ"),
    thm_store.get("INT_OF_NUM_LE"),
    thm_store.get("INT_OF_NUM_LT"),
    thm_store.get("INT_OF_NUM_GE"),
    thm_store.get("INT_OF_NUM_GT"),
    thm_store.get("INT_OF_NUM_ADD"),
    @bool.spec(@term_syntax.parse_term("NUMERAL((k : Num))"), thm_store.get("INT_OF_NUM_MUL")),
    thm_store.get("INT_OF_NUM_MAX"),
    thm_store.get("INT_OF_NUM_MIN"),
  ])
  let t1199 = ((x1196 : @list.List[@kernel.Thm]) => {
    @simp.gen_rewrite_conv(
      fn(
        x1193 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1194 = @equal.top_sweep_conv(x1193)
        fn(x1195 : @kernel.Term) -> @kernel.Thm raise { s1194(x1195) }
      },
      x1196,
    )
  })(((x1197 : @list.List[@kernel.Thm]) => @lib.map(@equal.gsym, x1197))(t1198))
  let t1191 = @equal.binop_conv(@normalizer.num_normalize_conv)
  let init_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.thenc(
      @equal.thenc(
        @equal.thenc(
          @grobner.num_simplify_conv,
          @simp.gen_rewrite_conv(
            fn(
              x1188 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s1189 = @equal.depth_conv(x1188)
              fn(x1190 : @kernel.Term) -> @kernel.Thm raise { s1189(x1190) }
            },
            @list.List([@arith.thm("ADD1")]),
          ),
        ),
        (x1192 : @kernel.Term) => @canon.prop_atom_conv(t1191, x1192),
      ),
      @canon.prenex_conv,
    ),
    t1199,
  )
  let is_numimage : (@kernel.Term) -> Bool raise = fn(
    x1200 : @kernel.Term,
  ) -> Bool raise {
    let t = x1200
    match t {
      @kernel.Term::Comb(@kernel.Term::Const("int_of_num", _), n) if !@nums.is_numeral(
          n,
        ) => true
      _ => false
    }
  }
  arith_rule_c.set(fn(x1201 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1201
    try {
      let th1 = init_conv(tm)
      let tm1 = @kernel.rand(@kernel.concl(th1))
      let (avs, bod) = @basics.strip_forall(tm1)
      let nim = @lib.setify(@basics.find_terms(is_numimage, bod))
      let gvs = @lib.map(
        fn(x1204 : @kernel.Term) -> @kernel.Term {
          (fn(x1202 : @kernel.HolType) -> @kernel.Term {
            @basics.genvar(x1202)
          })(
            (fn(x1203 : @kernel.Term) -> @kernel.HolType {
              @kernel.type_of(x1203)
            })(x1204),
          )
        },
        nim,
      )
      let pths = @lib.map(
        fn(x1205 : @kernel.Term) -> @kernel.Thm raise {
          let v = x1205
          @bool.spec(@kernel.rand(v), thm_store.get("INT_POS"))
        },
        nim,
      )
      let ibod = @lib.itlist(
        fn(x1212 : @kernel.Thm, x1213 : @kernel.Term) -> @kernel.Term raise {
          (fn(
            x1209 : @kernel.Term,
          ) -> ((@kernel.Term) -> @kernel.Term raise) {
            fn(x1210 : @kernel.Term) -> @kernel.Term raise {
              ((x1207 : @kernel.Term, x1208 : @kernel.Term) => {
                @lib.curry(
                  fn(
                    x1206 : (@kernel.Term, @kernel.Term),
                  ) -> @kernel.Term raise {
                    @bool.mk_imp(x1206.0, x1206.1)
                  },
                  x1207,
                  x1208,
                )
              })(x1209, x1210)
            }
          })(
            (fn(x1211 : @kernel.Thm) -> @kernel.Term {
              @kernel.concl(x1211)
            })(x1212),
          )(x1213)
        },
        pths,
        bod,
      )
      let gbod = @basics.subst(@lib.zip(gvs, nim), ibod)
      let t1214 = int_arith_v1(gbod)
      let th2 = @kernel.inst_rule(@lib.zip(nim, gvs), t1214)
      let th3 = @bool.genl(
        avs,
        @lib.rev_itlist(
          fn(x1217 : @kernel.Thm, x1218 : @kernel.Thm) -> @kernel.Thm raise {
            (fn(
              x1215 : @kernel.Thm,
            ) -> ((@kernel.Thm) -> @kernel.Thm raise) {
              fn(x1216 : @kernel.Thm) -> @kernel.Thm raise {
                @bool.mp(x1215, x1216)
              }
            })(x1218)(x1217)
          },
          pths,
          th2,
        ),
      )
      @kernel.eq_mp(@equal.sym(th1), th3)
    } catch {
      Failure(msg) => {
        let t1219 = "`: " + msg
        raise Failure("ARITH_RULE `" + (@printer.string_of_term(tm) + t1219))
      }
      e => raise e
    }
  })
}

///|
let arith_rule_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "ARITH_RULE",
)

///|
/// `ARITH_RULE`
pub fn arith_rule(x : @kernel.Term) -> @kernel.Thm raise {
  arith_rule_c.get()(x)
}

///|
/// ARITH_TAC
fn step_495() -> Unit {
  arith_tac_c.set(
    @tactics.conv_tac(fn(x1220 : @kernel.Term) -> @kernel.Thm raise {
      @bool.eqt_intro(arith_rule(x1220))
    }),
  )
}

///|
let arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("ARITH_TAC")

///|
/// `ARITH_TAC`
pub fn arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  arith_tac_c.get()(x)
}

///|
/// ASM_ARITH_TAC
fn step_496() -> Unit {
  asm_arith_tac_c.set(
    @tactics.then_tac(
      @tactics.repeat_tac(
        @tactics.first_x_assum(fn(
          x1230 : @kernel.Thm,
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
            x1221 : @kernel.Thm,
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
            let s1222 = @tactics.mp_tac(x1221)
            fn(
              x1223 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s1222(x1223)
            }
          })(
            ((x1229 : @kernel.Thm) => {
              @lib.check(
                fn(x1228 : @kernel.Thm) -> Bool {
                  (fn(x1226 : @kernel.Term) -> Bool {
                    (fn(x1224 : Bool) -> Bool { !x1224 })(
                      (fn(x1225 : @kernel.Term) -> Bool {
                        @basics.is_forall(x1225)
                      })(x1226),
                    )
                  })(
                    (fn(x1227 : @kernel.Thm) -> @kernel.Term {
                      @kernel.concl(x1227)
                    })(x1228),
                  )
                },
                x1229,
              )
            })(x1230),
          )
        }),
      ),
      arith_tac,
    ),
  )
}

///|
let asm_arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "ASM_ARITH_TAC",
)

///|
/// `ASM_ARITH_TAC`
pub fn asm_arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  asm_arith_tac_c.get()(x)
}

///|
/// INT_ARITH
fn step_497() -> Unit raise {
  let t1231 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_NOT_LE"), thm_store.get("INT_NOT_LT"), thm_store.get("INT_NOT_EQ"), thm_store.get("INT_LT_DISCRETE")]),
  )
  let pth = @tactics.prove(
    @term_syntax.parse_term("!((x : Int) <= (y : Int)) == (y + int_of_num(1) <= x) && !(x < y) == (y <= x) && !(x == y) == (x + int_of_num(1) <= y || y + int_of_num(1) <= x) && (x < y) == (x + int_of_num(1) <= y)"),
    t1231,
  )
  let atom_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1232 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1232
    },
    @list.List([pth]),
  )
  let bub_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1233 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1234 = @equal.top_sweep_conv(x1233)
      fn(x1235 : @kernel.Term) -> @kernel.Thm raise { s1234(x1235) }
    },
    @list.List([
      thm_store.get("int_eq"),
      thm_store.get("int_le"),
      thm_store.get("int_lt"),
      thm_store.get("int_ge"),
      thm_store.get("int_gt"),
      thm_store.get("int_of_num_th"),
      thm_store.get("int_neg_th"),
      thm_store.get("int_add_th"),
      thm_store.get("int_mul_th"),
      thm_store.get("int_sub_th"),
      thm_store.get("int_pow_th"),
      thm_store.get("int_abs_th"),
      thm_store.get("int_max_th"),
      thm_store.get("int_min_th"),
    ]),
  )
  let base_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.try_conv(atom_conv),
    bub_conv,
  )
  let nnf_norm_conv : (@kernel.Term) -> @kernel.Thm raise = @canon.gen_nnf_conv(
    false,
  )(
    (
      base_conv,
      fn(x1236 : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
        let t = x1236
        let t1237 = base_conv(@bool.mk_neg(t))
        (base_conv(t), t1237)
      },
    ),
  )
  let x_tm = @term_syntax.parse_term("(x : Int)")
  let y_tm = @term_syntax.parse_term("(y : Int)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let pth_pos = @bool.spec(n_tm, thm_store.get("INT_POS"))
  let pth_add = @bool.specl(@list.List([x_tm, y_tm]), thm_store.get("INT_LE_ADD"))
  let pth_mul = @bool.specl(@list.List([x_tm, y_tm]), thm_store.get("INT_LE_MUL"))
  let pth_pow = @bool.specl(@list.List([x_tm, n_tm]), thm_store.get("INT_POW_LE"))
  fn rule(x1238 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1238
    match tm {
      @kernel.Term::Comb(@kernel.Term::Const("int_of_num", _), rtm) =>
        @kernel.inst_rule(@list.List([(rtm, n_tm)]), pth_pos)
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("int_add", _), ltm),
        rtm_1
      ) => {
        let lth = rule(ltm)
        let rth = rule(rtm_1)
        let t1239 = @bool.conj(lth, rth)
        @bool.mp(
          @kernel.inst_rule(@list.List([(ltm, x_tm), (rtm_1, y_tm)]), pth_add),
          t1239,
        )
      }
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("int_mul", _), ltm_1),
        rtm_2
      ) => {
        let lth_1 = rule(ltm_1)
        let rth_1 = rule(rtm_2)
        let t1240 = @bool.conj(lth_1, rth_1)
        @bool.mp(
          @kernel.inst_rule(@list.List([(ltm_1, x_tm), (rtm_2, y_tm)]), pth_mul),
          t1240,
        )
      }
      @kernel.Term::Comb(
        @kernel.Term::Comb(@kernel.Term::Const("int_pow", _), ltm_2),
        rtm_3
      ) => {
        let lth_2 = rule(ltm_2)
        @bool.mp(
          @kernel.inst_rule(@list.List([(ltm_2, x_tm), (rtm_3, n_tm)]), pth_pow),
          lth_2,
        )
      }
      _ => raise Failure("INT_POS_RULE")
    }
  }
  let int_pos_rule : (@kernel.Term) -> @kernel.Thm raise = rule
  let t1250 = @metis.asm_metis_tac(@list.List([thm_store.get("INT_DIVMOD_UNIQ")]))
  let t1249 = @simp.asm_simp_tac(@list.List([thm_store.get("INT_DIVISION"), thm_store.get("INT_LE_DIV")]))
  let t1248 = @term_syntax.parse_term("rem((m : Int), (n : Int))")
  let t1251 = @list.List([
    @tactics.then_tac(
      @tactics.map_every(
        fn(
          x1245 : @kernel.Term,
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
          let s1246 = @tactics.exists_tac(x1245)
          fn(
            x1247 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            s1246(x1247)
          }
        },
        @list.List([@term_syntax.parse_term("div((m : Int), (n : Int))"), t1248]),
      ),
      t1249,
    ),
    t1250,
  ])
  let t1252 = @tactics.thenl(
    @tactics.then_tac(@tactics.eq_tac, @tactics.strip_tac),
    t1251,
  )
  let t1244 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIV_0"), thm_store.get("INT_REM_0")]))
  let t1243 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("UNWIND_THM2"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
      @theorems.thm("RIGHT_EXISTS_AND_THM"),
    ]),
  )
  let t1253 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_ABS_NUM"), thm_store.get("INT_LET_ANTISYM")])),
        t1243,
      ),
      t1244,
    ),
    t1252,
  ])
  let t1242 = @simp.asm_rewrite_tac(@list.List([]))
  let t1241 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (
    (
      @list.List[@kernel.Term],
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
    ),
    @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)],
    (
      (
        @list.List[(Int64, @kernel.Term)],
        @list.List[(@kernel.Term, @kernel.Term)],
        @list.List[(@kernel.HolType, @kernel.HolType)],
      ),
      @list.List[@kernel.Thm],
    ) -> @kernel.Thm raise,
  ) raise = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_LT_DISCRETE"))])),
        t1241,
      ),
      t1242,
    ),
    t1253,
  )
  let divrem_elim_thm = @tactics.prove(
    @term_syntax.parse_term("(P : (Int, Int) -> Bool)(div((m : Int), (n : Int)), rem(m, n)) == (∃ q : Int, ∃ r : Int, (n == int_of_num(0) && q == int_of_num(0) && r == m || m == q * n + r && int_of_num(0) <= r && r + int_of_num(1) <= abs(n)) && P(q, r))"),
    tac,
  )
  let divrem_elim_thm_p = @tactics.prove(
    @term_syntax.parse_term("(P : (Int, Int) -> Bool)(div((m : Int), (n : Int)), rem(m, n)) == (∃ q : Int, ∃ r : Int, (n == int_of_num(0) && q == int_of_num(0) && r == m || m == q * n + r && (int_of_num(0) <= m && int_of_num(0) <= n → int_of_num(0) <= q) && int_of_num(0) <= r && r + int_of_num(1) <= abs(n)) && P(q, r))"),
    tac,
  )
  let t1254 = @simp.simp_tac(@list.List([divrem_elim_thm_p, thm_store.get("INT_ABS")]))
  let divrem_elim_thm_pos = @tactics.prove(
    @term_syntax.parse_term("int_of_num(0) <= (m : Int) && int_of_num(0) <= (n : Int) → (P : (Int, Int) -> Bool)(div(m, n), rem(m, n)) == (∃ q : Int, ∃ r : Int, (n == int_of_num(0) && q == int_of_num(0) && r == m || m == q * n + r && int_of_num(0) <= q && int_of_num(0) <= r && r + int_of_num(1) <= n) && P(q, r))"),
    t1254,
  )
  let beta2_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.rator_conv(@equal.beta_conv),
    @equal.beta_conv,
  )
  let div_tm = @term_syntax.parse_term("div")
  let rem_tm = @term_syntax.parse_term("rem")
  let p_tm = @term_syntax.parse_term("(P : (Int, Int) -> Bool)")
  let m_tm = @term_syntax.parse_term("(m : Int)")
  let n_tm_1 = @term_syntax.parse_term("(n : Int)")
  let is_div : (@kernel.Term) -> Bool raise = fn(
    x1256 : @kernel.Term,
  ) -> Bool {
    ((x1255 : @kernel.Term) => @basics.is_binop(div_tm, x1255))(x1256)
  }
  let is_rem : (@kernel.Term) -> Bool raise = fn(
    x1258 : @kernel.Term,
  ) -> Bool {
    ((x1257 : @kernel.Term) => @basics.is_binop(rem_tm, x1257))(x1258)
  }
  let is_divrem : (@kernel.Term) -> Bool raise = fn(
    x1259 : @kernel.Term,
  ) -> Bool raise {
    let tm_1 = x1259
    is_div(tm_1) || is_rem(tm_1)
  }
  fn conv(x1260 : @kernel.Term) -> @kernel.Thm raise {
    let tm_2 = x1260
    try {
      let t_2 = @lib.hd(
        @lib.sort(
          fn(x1261 : @kernel.Term, x1262 : @kernel.Term) -> Bool {
            @basics.free_in(x1261, x1262)
          },
          @basics.find_terms(
            fn(x1263 : @kernel.Term) -> Bool raise {
              let t_1 = x1263
              is_divrem(t_1) && @basics.free_in(t_1, tm_2)
            },
            tm_2,
          ),
        ),
      )
      let x = @equal.lhand(t_2)
      let y = @kernel.rand(t_2)
      let dtm = @kernel.mk_comb(@kernel.mk_comb(div_tm, x), y)
      let rtm_4 = @kernel.mk_comb(@kernel.mk_comb(rem_tm, x), y)
      let vd = @basics.genvar(@kernel.type_of(dtm))
      let vr = @basics.genvar(@kernel.type_of(rtm_4))
      let p = @basics.list_mk_abs(
        @list.List([vd, vr]),
        @basics.subst(@list.List([(vd, dtm), (vr, rtm_4)]), tm_2),
      )
      let th0 = @kernel.inst_rule(
        @list.List([(p, p_tm), (x, m_tm), (y, n_tm_1)]),
        divrem_elim_thm_pos,
      )
      let th1 = try {
        let (ltm_3, rtm_5) = @basics.dest_conj(@equal.lhand(@kernel.concl(th0)))
        let t1264 = int_pos_rule(@kernel.rand(rtm_5))
        @bool.mp(th0, @bool.conj(int_pos_rule(@kernel.rand(ltm_3)), t1264))
      } catch {
        Failure(_) =>
          @kernel.inst_rule(
            @list.List([(p, p_tm), (x, m_tm), (y, n_tm_1)]),
            divrem_elim_thm,
          )
        e => raise e
      }
      let t1268 = @lib.funpow(
        2,
        fn(
          x1265 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1266 = @equal.binder_conv(x1265)
          fn(x1267 : @kernel.Term) -> @kernel.Thm raise { s1266(x1267) }
        },
        @equal.rand_conv(beta2_conv),
      )
      let th2 = @equal.conv_rule(
        @equal.comb2_conv(@equal.rand_conv(beta2_conv), t1268),
        th1,
      )
      let th3 = @equal.conv_rule(
        @equal.rand_conv(
          @lib.funpow(
            2,
            fn(
              x1269 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s1270 = @equal.binder_conv(x1269)
              fn(x1271 : @kernel.Term) -> @kernel.Thm raise { s1270(x1271) }
            },
            int_reduce_conv,
          ),
        ),
        th2,
      )
      @equal.conv_rule(
        @equal.rand_conv(
          @equal.binder_conv(@equal.binder_conv(@equal.rand_conv(conv))),
        ),
        th3,
      )
    } catch {
      Failure(_) => @kernel.refl(tm_2)
      e => raise e
    }
  }
  fn topconv(x1272 : @kernel.Term) -> @kernel.Thm raise {
    let tm_3 = x1272
    if @basics.is_forall(tm_3) || @basics.is_exists(tm_3) {
      @equal.binder_conv(topconv)(tm_3)
    } else {
      conv(tm_3)
    }
  }
  let int_divrem_elim_conv : (@kernel.Term) -> @kernel.Thm raise = topconv
  let t1277 = @equal.depth_binop_conv(
    @term_syntax.parse_term("op_bslash_slash"),
    @canon.conds_elim_conv,
  )
  let t1276 = @simp.gen_rewrite_conv(
    fn(
      x1273 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1274 = @equal.depth_conv(x1273)
      fn(x1275 : @kernel.Term) -> @kernel.Thm raise { s1274(x1275) }
    },
    @list.List([thm_store.get("INT_GT"), thm_store.get("INT_GE")]),
  )
  let init_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.thenc(
      @equal.thenc(
        @equal.thenc(
          @equal.thenc(
            @equal.thenc(
              @equal.thenc(
                @equal.top_depth_conv(@equal.beta_conv),
                @canon.presimp_conv,
              ),
              t1276,
            ),
            @canon.nnf_conv,
          ),
          t1277,
        ),
        int_reduce_conv,
      ),
      int_divrem_elim_conv,
    ),
    nnf_norm_conv,
  )
  let p_tm_1 = @term_syntax.parse_term("(p : Bool)")
  let not_tm = @term_syntax.parse_term("op_tilde")
  let pth_1 = @class.taut(
    @basics.mk_eq(@bool.mk_neg(@bool.mk_neg(p_tm_1)), p_tm_1),
  )
  int_arith_c.set(fn(x1278 : @kernel.Term) -> @kernel.Thm raise {
    let tm_4 = x1278
    try {
      let th0_1 = @kernel.inst_rule(@list.List([(tm_4, p_tm_1)]), pth_1)
      let th1_1 = init_conv(@bool.mk_neg(tm_4))
      let th2_1 = @calc_rat.real_arith(
        @bool.mk_neg(@kernel.rand(@kernel.concl(th1_1))),
      )
      @kernel.eq_mp(
        th0_1,
        @kernel.eq_mp(@equal.ap_term(not_tm, @equal.sym(th1_1)), th2_1),
      )
    } catch {
      Failure(m) => {
        let t1279 = "`: " + m
        raise Failure("INT_ARITH `" + (@printer.string_of_term(tm_4) + t1279))
      }
      e => raise e
    }
  })
}

///|
let int_arith_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "INT_ARITH",
)

///|
/// `INT_ARITH`
pub fn int_arith(x : @kernel.Term) -> @kernel.Thm raise {
  int_arith_c.get()(x)
}

///|
/// INT_ARITH_TAC
fn step_498() -> Unit {
  int_arith_tac_c.set(
    @tactics.conv_tac(fn(x1280 : @kernel.Term) -> @kernel.Thm raise {
      @bool.eqt_intro(int_arith(x1280))
    }),
  )
}

///|
let int_arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "INT_ARITH_TAC",
)

///|
/// `INT_ARITH_TAC`
pub fn int_arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  int_arith_tac_c.get()(x)
}

///|
/// ASM_INT_ARITH_TAC
fn step_499() -> Unit {
  asm_int_arith_tac_c.set(
    @tactics.then_tac(
      @tactics.repeat_tac(
        @tactics.first_x_assum(fn(
          x1290 : @kernel.Thm,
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
            x1281 : @kernel.Thm,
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
            let s1282 = @tactics.mp_tac(x1281)
            fn(
              x1283 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s1282(x1283)
            }
          })(
            ((x1289 : @kernel.Thm) => {
              @lib.check(
                fn(x1288 : @kernel.Thm) -> Bool {
                  (fn(x1286 : @kernel.Term) -> Bool {
                    (fn(x1284 : Bool) -> Bool { !x1284 })(
                      (fn(x1285 : @kernel.Term) -> Bool {
                        @basics.is_forall(x1285)
                      })(x1286),
                    )
                  })(
                    (fn(x1287 : @kernel.Thm) -> @kernel.Term {
                      @kernel.concl(x1287)
                    })(x1288),
                  )
                },
                x1289,
              )
            })(x1290),
          )
        }),
      ),
      int_arith_tac,
    ),
  )
}

///|
let asm_int_arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new(
  "ASM_INT_ARITH_TAC",
)

///|
/// `ASM_INT_ARITH_TAC`
pub fn asm_int_arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  asm_int_arith_tac_c.get()(x)
}

///|
/// BINARY_INDUCT
fn step_500() -> Unit raise {
  let t1293 = @meson.asm_meson_tac(@list.List([]))
  let t1292 = @tactics.strip_assume_tac(
    arith_rule(
      @term_syntax.parse_term("(n : Num) == 0 || DIV(n, 2) < n && (n == 2 * DIV(n, 2) || n == 2 * DIV(n, 2) + 1)"),
    ),
  )
  let t1291 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t1294 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac),
          t1291,
        ),
        @tactics.gen_tac,
      ),
      t1292,
    ),
    t1293,
  )
  thm_store.set("BINARY_INDUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && (∀ n : Num, P(n) → P(2 * n) && P(2 * n + 1)) → (∀ n : Num, P(n))"),
      t1294,
    ),
  )
}

///|
/// NUM_CASES_BINARY
fn step_501() -> Unit raise {
  let t1295 = @meson.meson_tac(
    @list.List([
      arith_rule(@term_syntax.parse_term("(n : Num) == 2 * DIV(n, 2) || n == 2 * DIV(n, 2) + 1")),
    ]),
  )
  thm_store.set("NUM_CASES_BINARY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ n : Num, P(n)) == ((∀ n : Num, P(2 * n)) && (∀ n : Num, P(2 * n + 1)))"),
      t1295,
    ),
  )
}

///|
/// num_WF_DOWN
fn step_502() -> Unit raise {
  let t1318 = @meson.asm_meson_tac(
    @list.List([
      arith_rule(@term_syntax.parse_term("!((m : Num) <= (n : Num)) → n == m - 1 - (m - 1 - n)")),
    ]),
  )
  let t1317 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1316 = @simp.asm_simp_tac(
    @list.List([
      arith_rule(@term_syntax.parse_term("!((m : Num) <= (p : Num)) → m - 1 - (m - 1 - p) == p")),
    ]),
  )
  let t1312 = @term_syntax.parse_term("(m : Num) - 1 - (p : Num)")
  let t1315 = @tactics.first_x_assum(fn(
    x1314 : @kernel.Thm,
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
      x1309 : @kernel.Thm,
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
      let s1310 = @tactics.mp_tac(x1309)
      fn(
        x1311 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1310(x1311)
      }
    })(((x1313 : @kernel.Thm) => @bool.spec(t1312, x1313))(x1314))
  })
  let t1308 = @simp.asm_simp_tac(@list.List([]))
  let t1307 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (p : Num)"))
  let t1306 = @list.List([
    asm_arith_tac,
    @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)")),
  ])
  let t1305 = @tactics.disch_then(fn(
    x1302 : @kernel.Thm,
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
    let th = x1302
    let t1304 = @tactics.assume_tac(th)
    @tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1304)
  })
  let t1319 = @list.List([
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
                          @tactics.match_mp_tac(@arith.thm("num_WF")),
                          @tactics.gen_tac,
                        ),
                        t1305,
                      ),
                      @tactics.conj_tac,
                    ),
                    t1306,
                  ),
                  t1307,
                ),
                t1308,
              ),
              @tactics.strip_tac,
            ),
            t1315,
          ),
          t1316,
        ),
        t1317,
      ),
      asm_arith_tac,
    ),
    t1318,
  ])
  let t1301 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, (P : (Num) -> Bool)((m : Num) - 1 - i)"), fn(
    x1298 : @kernel.Thm,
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
    let s1299 = @tactics.mp_tac(x1298)
    fn(
      x1300 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1299(x1300)
    }
  })
  let t1297 = @list.List([
    @meson.asm_meson_tac(@list.List([@arith.thm("LE_0")])),
    @tactics.all_tac,
  ])
  let t1296 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t1320 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.strip_tac,
          ),
          t1296,
        ),
        t1297,
      ),
      t1301,
    ),
    t1319,
  )
  thm_store.set("num_WF_DOWN",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (Num) -> Bool, ∀ m : Num, (∀ n : Num, m <= n → P(n)) && (∀ n : Num, n < m && (∀ p : Num, n < p → P(p)) → P(n)) → (∀ n : Num, P(n))"),
      t1320,
    ),
  )
}

///|
/// INT_REM_REM_POW_MIN
fn step_503() -> Unit raise {
  let t1343 = @simp.asm_simp_tac(@list.List([@arith.thm("LT_IMP_LE")]))
  let t1342 = @tactics.match_mp_tac(thm_store.get("INT_POW_MONO"))
  let t1341 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_POW_EQ_0"), thm_store.get("INT_ABS_POW")]))
  let t1340 = @tactics.match_mp_tac(thm_store.get("INT_REM_REM_LE"))
  let t1338 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(@list.List([@arith.thm("NOT_LE")])),
  )
  let t1337 = @simp.rewrite_tac(@list.List([thm_store.get("INT_POW_ADD"), thm_store.get("INT_REM_REM_MUL")]))
  let t1334 = @simp.gen_rewrite_rule(
    fn(
      x1333 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1333
    },
    @list.List([@arith.thm("LE_EXISTS")]),
  )
  let t1335 = @tactics.choose_then(fn(
    x1330 : @kernel.Thm,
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
    let s1331 = @tactics.subst1_tac(x1330)
    fn(
      x1332 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1331(x1332)
    }
  })
  let t1339 = @list.List([
    @tactics.then_tac(
      @tactics.first_x_assum(fn(
        x1336 : @kernel.Thm,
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
        t1335(t1334(x1336))
      }),
      t1337,
    ),
    t1338,
  ])
  let t1329 = @simp.asm_rewrite_tac(@list.List([]))
  let t1327 = @simp.rewrite_tac(
    @list.List([
      arith_rule(@term_syntax.parse_term("MIN((m : Num), (n : Num)) == (if n <= m { n } else { m })")),
    ]),
  )
  let t1326 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_REM_0"), thm_store.get("INT_REM_1")]))
  let t1324 = @term_syntax.parse_term("(n : Num) == 0")
  let t1325 = @tactics.map_every(
    @class.asm_cases_tac,
    @list.List([@term_syntax.parse_term("(m : Num) == 0"), t1324]),
  )
  let t1328 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.asm_rewrite_tac(
          @list.List([
            thm_store.get("INT_POW_ZERO"),
            arith_rule(@term_syntax.parse_term("(MIN((a : Num), (b : Num)) == 0) == (a == 0 || b == 0)")),
          ]),
        ),
        t1325,
      ),
      t1326,
    ),
    t1327,
  ])
  let t1323 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Int) == int_of_num(0)"))
  let t1322 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INT_REM_ZERO")]))
  let t1321 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Int) == int_of_num(0)"))
  let t1344 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.repeat_tac(@tactics.gen_tac),
                          t1321,
                        ),
                        t1322,
                      ),
                      t1323,
                    ),
                    t1328,
                  ),
                  @class.cond_cases_tac,
                ),
                t1329,
              ),
              t1339,
            ),
            t1340,
          ),
          t1341,
        ),
        t1342,
      ),
      t1343,
    ),
    asm_int_arith_tac,
  )
  thm_store.set("INT_REM_REM_POW_MIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ p : Int, ∀ m : Num, ∀ n : Num, rem(rem(x, pow(p, m)), pow(p, n)) == rem(x, pow(p, MIN(m, n)))"),
      t1344,
    ),
  )
}

///|
/// NUM_GCD
fn step_504() -> Unit raise {
  let t1345 = @simp.rewrite_tac(
    @list.List([thm_store.get("num_gcd"), @equal.gsym(thm_store.get("NUM_OF_INT")), thm_store.get("int_gcd")]),
  )
  thm_store.set("NUM_GCD",
    @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, int_of_num(num_gcd((a, b))) == gcd((int_of_num(a), int_of_num(b)))"), t1345),
  )
}

///|
/// NUM_LCM
fn step_505() -> Unit raise {
  let t1346 = @simp.rewrite_tac(
    @list.List([thm_store.get("num_lcm"), @equal.gsym(thm_store.get("NUM_OF_INT")), thm_store.get("INT_LCM_POS")]),
  )
  thm_store.set("NUM_LCM",
    @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, int_of_num(num_lcm((a, b))) == lcm((int_of_num(a), int_of_num(b)))"), t1346),
  )
}

///|
/// CONG
fn step_506() -> Unit raise {
  let t1347 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("num_congruent"),
      @equal.gsym(thm_store.get("INT_REM_EQ")),
      thm_store.get("INT_OF_NUM_REM"),
      thm_store.get("INT_OF_NUM_EQ"),
    ]),
  )
  thm_store.set("CONG",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, op_eq_eq(x, y, num_mod(n)) == (MOD(x, n) == MOD(y, n))"),
      t1347,
    ),
  )
}

///|
/// CONG_LMOD
fn step_507() -> Unit raise {
  let t1348 = @simp.rewrite_tac(@list.List([thm_store.get("CONG"), @arith.thm("MOD_MOD_REFL")]))
  thm_store.set("CONG_LMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, op_eq_eq(MOD(x, n), y, num_mod(n)) == op_eq_eq(x, y, num_mod(n))"),
      t1348,
    ),
  )
}

///|
/// CONG_RMOD
fn step_508() -> Unit raise {
  let t1349 = @simp.rewrite_tac(@list.List([thm_store.get("CONG"), @arith.thm("MOD_MOD_REFL")]))
  thm_store.set("CONG_RMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, op_eq_eq(x, MOD(y, n), num_mod(n)) == op_eq_eq(x, y, num_mod(n))"),
      t1349,
    ),
  )
}

///|
/// CONG_DIV2
fn step_509() -> Unit raise {
  let t1350 = @simp.simp_tac(@list.List([thm_store.get("CONG"), @arith.thm("DIV_MOD")]))
  thm_store.set("CONG_DIV2",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ m : Num, ∀ n : Num, op_eq_eq(a, b, mod(m * n)) → op_eq_eq(DIV(a, m), DIV(b, m), mod(n))"),
      t1350,
    ),
  )
}

///|
/// divides
fn step_510() -> Unit raise {
  let t1359 = @simp.simp_tac(
    @list.List([thm_store.get("INT_OF_NUM_OF_INT"), thm_store.get("INT_ABS_POS"), thm_store.get("INT_ABS_ABS")]),
  )
  let t1358 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("INT_OF_NUM_MUL")), thm_store.get("INT_ABS_MUL")]),
  )
  let t1356 = int_arith(
    @term_syntax.parse_term("(int_of_num((m : Num)) == int_of_num((n : Num))) == (abs(int_of_num(m)) == abs(int_of_num(n)))"),
  )
  let t1357 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("INT_OF_NUM_EQ")), t1356]))
  let t1355 = @tactics.exists_tac(@term_syntax.parse_term("num_of_int(abs((x : Int)))"))
  let t1352 = @term_syntax.parse_term("(x : Int)")
  let t1354 = @tactics.disch_then((x1353 : @kernel.Thm) => {
    @tactics.x_choose_tac(t1352, x1353)
  })
  let t1351 = @list.List([
    @tactics.all_tac,
    @meson.meson_tac(@list.List([thm_store.get("INT_OF_NUM_MUL"), thm_store.get("INT_OF_NUM_EQ")])),
  ])
  let t1360 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @simp.rewrite_tac(@list.List([thm_store.get("num_divides"), thm_store.get("int_divides")])),
                @tactics.eq_tac,
              ),
              t1351,
            ),
            t1354,
          ),
          t1355,
        ),
        t1357,
      ),
      t1358,
    ),
    t1359,
  )
  thm_store.set("divides",
    @tactics.prove(
      @term_syntax.parse_term("num_divides((a : Num), (b : Num)) == (∃ x : Num, b == a * x)"),
      t1360,
    ),
  )
}

///|
/// DIVIDES_LE
fn step_511() -> Unit raise {
  let t1363 = @simp.rewrite_tac(
    @list.List([
      @arith.thm("LE_MULT_LCANCEL"),
      @arith.thm("MULT_EQ_0"),
      arith_rule(@term_syntax.parse_term("((m : Num) <= m * (n : Num)) == (m * 1 <= m * n)")),
    ]),
  )
  let t1364 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.subgoal_then(
        @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= m * n || m * n == 0"),
        fn(
          x1361 : @kernel.Thm,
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
          let th = x1361
          @meson.meson_tac(@list.List([thm_store.get("divides"), th]))
        },
      ),
      t1363,
    ),
    asm_arith_tac,
  )
  thm_store.set("DIVIDES_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, num_divides(m, n) → m <= n || n == 0"),
      t1364,
    ),
  )
}

///|
/// DIVIDES_LE_STRONG
fn step_512() -> Unit raise {
  let t1368 = @meson.meson_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t1367 = @simp.rewrite_tac(@list.List([thm_store.get("divides")]))
  let t1366 = @simp.asm_simp_tac(
    @list.List([thm_store.get("DIVIDES_LE"), @arith.thm("LE_1"), @arith.thm("LE_0")]),
  )
  let t1365 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t1369 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1365),
        t1366,
      ),
      t1367,
    ),
    t1368,
  )
  thm_store.set("DIVIDES_LE_STRONG",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, num_divides(m, n) → 1 <= m && m <= n || n == 0"),
      t1369,
    ),
  )
}

///|
/// DIVIDES_LE_IMP
fn step_513() -> Unit raise {
  let t1370 = @meson.meson_tac(@list.List([thm_store.get("DIVIDES_LE"), @arith.thm("LE_REFL")]))
  thm_store.set("DIVIDES_LE_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, num_divides(m, n) && (n == 0 → m == 0) → m <= n"),
      t1370,
    ),
  )
}

///|
/// PROPERLY_DIVIDES_LE_IMP
fn step_514() -> Unit raise {
  let t1374 = @simp.simp_tac(
    @list.List([@arith.thm("LE_MULT_LCANCEL"), @arith.thm("MULT_EQ_0")]),
  )
  let t1373 = @simp.rewrite_tac(
    @list.List([
      @grobner.num_ring(
        @term_syntax.parse_term("!((m : Num) == m * (d : Num)) == (!(m == 0) && !(d == 1))"),
      ),
    ]),
  )
  let t1372 = @simp.simp_tac(
    @list.List([
      @theorems.thm("IMP_CONJ"),
      thm_store.get("divides"),
      @theorems.thm("LEFT_IMP_EXISTS_THM"),
    ]),
  )
  let t1371 = @simp.once_rewrite_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t1375 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1371),
          t1372,
        ),
        t1373,
      ),
      t1374,
    ),
    arith_tac,
  )
  thm_store.set("PROPERLY_DIVIDES_LE_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, divides(m, n) && !(n == 0) && !(m == n) → 2 * m <= n"),
      t1375,
    ),
  )
}

///|
/// DIVIDES_ANTISYM
fn step_515() -> Unit raise {
  let t1381 = @drule.match_mp(thm_store.get("DIVIDES_LE_STRONG"))
  let t1383 = @tactics.disch_then(
    @tactics.conjuncts_then(fn(
      x1382 : @kernel.Thm,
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
        x1378 : @kernel.Thm,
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
        let s1379 = @tactics.mp_tac(x1378)
        fn(
          x1380 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
          s1379(x1380)
        }
      })(t1381(x1382))
    }),
  )
  let t1376 = @meson.meson_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t1377 = @list.List([
    @tactics.all_tac,
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("divides")])), t1376),
  ])
  let t1384 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.eq_tac,
        ),
        t1377,
      ),
      t1383,
    ),
    arith_tac,
  )
  thm_store.set("DIVIDES_ANTISYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (num_divides(m, n) && num_divides(n, m)) == (m == n)"),
      t1384,
    ),
  )
}

///|
/// DIVIDES_ONE
fn step_516() -> Unit raise {
  let t1385 = @meson.meson_tac(
    @list.List([@arith.thm("MULT_EQ_1"), @arith.thm("MULT_CLAUSES")]),
  )
  let t1386 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("divides")])),
    t1385,
  )
  thm_store.set("DIVIDES_ONE",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, num_divides(n, 1) == (n == 1)"), t1386),
  )
}

///|
/// DIV_ADD
fn step_517() -> Unit raise {
  let t1390 = @simp.asm_simp_tac(
    @list.List([@arith.thm("DIV_MULT_ADD"), @arith.thm("DIV_MULT")]),
  )
  let t1389 = @simp.rewrite_tac(@list.List([thm_store.get("divides")]))
  let t1388 = @simp.asm_simp_tac(
    @list.List([@arith.thm("DIV_ZERO"), @arith.thm("ADD_CLAUSES")]),
  )
  let t1387 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == 0"))
  let t1391 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1387),
          t1388,
        ),
        t1389,
      ),
      @tactics.strip_tac,
    ),
    t1390,
  )
  thm_store.set("DIV_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ d : Num, ∀ a : Num, ∀ b : Num, divides(d, a) || divides(d, b) → DIV(a + b, d) == DIV(a, d) + DIV(b, d)"),
      t1391,
    ),
  )
}

///|
/// DIVIDES_MOD
fn step_518() -> Unit raise {
  let t1392 = @meson.meson_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t1393 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("divides"), @arith.thm("MOD_EQ_0")])),
    t1392,
  )
  thm_store.set("DIVIDES_MOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, num_divides(m, n) == (MOD(n, m) == 0)"),
      t1393,
    ),
  )
}

///|
/// DIVIDES_DIV_MULT
fn step_519() -> Unit raise {
  let t1394 = @equal.gsym(thm_store.get("num_divides"))
  let t1395 = @equal.gsym(thm_store.get("INT_OF_NUM_DIV"))
  let t1396 = @equal.gsym(thm_store.get("INT_OF_NUM_MUL"))
  let t1397 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_OF_NUM_EQ")),
      t1396,
      t1395,
      thm_store.get("INT_MUL_DIV_EQ"),
      t1394,
    ]),
  )
  thm_store.set("DIVIDES_DIV_MULT",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, num_divides(m, n) == (DIV(n, m) * m == n)"),
      t1397,
    ),
  )
}

///|
/// DIV_BY_DIV
fn step_520() -> Unit raise {
  let t1398 = @equal.gsym(thm_store.get("INT_OF_NUM_DIV"))
  let t1399 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_OF_NUM_EQ")),
      t1398,
      thm_store.get("num_divides"),
      thm_store.get("INT_DIV_BY_DIV"),
    ]),
  )
  thm_store.set("DIV_BY_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(n == 0) && divides(m, n) → DIV(n, DIV(n, m)) == m"),
      t1399,
    ),
  )
}

///|
/// DIVIDES_DIV_DIVIDES
fn step_521() -> Unit raise {
  let t1400 = @equal.gsym(thm_store.get("INT_OF_NUM_MUL"))
  let t1401 = @equal.gsym(thm_store.get("INT_OF_NUM_DIV"))
  let t1402 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_OF_NUM_EQ")),
      t1401,
      thm_store.get("num_divides"),
      t1400,
      thm_store.get("INT_DIVIDES_DIV_DIVIDES"),
    ]),
  )
  thm_store.set("DIVIDES_DIV_DIVIDES",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ d : Num, ∀ e : Num, divides(d, n) && (n == 0 → e == 0) → divides(DIV(n, d), e) == divides(n, d * e)"),
      t1402,
    ),
  )
}

///|
/// DIVIDES_DIV_SELF
fn step_522() -> Unit raise {
  let t1403 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("num_divides"),
      @equal.gsym(thm_store.get("INT_OF_NUM_DIV")),
      thm_store.get("INT_DIVIDES_DIV_SELF"),
    ]),
  )
  thm_store.set("DIVIDES_DIV_SELF",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ d : Num, num_divides(d, n) → num_divides(DIV(n, d), n)"),
      t1403,
    ),
  )
}

///|
/// DIVIDES_DIVIDES_DIV
fn step_523() -> Unit raise {
  let t1404 = @equal.gsym(thm_store.get("INT_OF_NUM_MUL"))
  let t1405 = @equal.gsym(thm_store.get("INT_OF_NUM_DIV"))
  let t1406 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(thm_store.get("INT_OF_NUM_EQ")),
      t1405,
      thm_store.get("num_divides"),
      t1404,
      thm_store.get("INT_DIVIDES_DIVIDES_DIV"),
    ]),
  )
  thm_store.set("DIVIDES_DIVIDES_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ d : Num, ∀ e : Num, divides(d, n) → divides(e, DIV(n, d)) == divides(d * e, n)"),
      t1406,
    ),
  )
}

///|
/// DIVIDES_DIVIDES_DIV_EQ
fn step_524() -> Unit raise {
  let t1408 = @simp.rewrite_tac(@list.List([thm_store.get("INT_DIVIDES_DIVIDES_DIV_EQ")]))
  let t1407 = @equal.gsym(thm_store.get("INT_OF_NUM_MUL"))
  let t1409 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("num_divides"), @equal.gsym(thm_store.get("INT_OF_NUM_DIV")), t1407]),
    ),
    t1408,
  )
  thm_store.set("DIVIDES_DIVIDES_DIV_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ d : Num, ∀ e : Num, (divides(d, n) && divides(e, DIV(n, d))) == divides(d * e, n)"),
      t1409,
    ),
  )
}

///|
/// DIVIDES_DIVIDES_DIV_IMP
fn step_525() -> Unit raise {
  let t1410 = @meson.meson_tac(@list.List([thm_store.get("DIVIDES_DIVIDES_DIV_EQ")]))
  thm_store.set("DIVIDES_DIVIDES_DIV_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ d : Num, ∀ e : Num, num_divides(d * e, n) → num_divides(e, DIV(n, d))"),
      t1410,
    ),
  )
}

///|
/// MULT_DIV
fn step_526() -> Unit raise {
  let t1415 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MULT_CLAUSES"),
      @arith.thm("DIV_0"),
      @equal.gsym(@arith.thm("MULT_ASSOC")),
      @arith.thm("DIV_MULT"),
    ]),
  )
  let t1414 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1413 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1411 = @simp.simp_tac(
    @list.List([thm_store.get("divides"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1412 = @list.List([
    @meson.meson_tac(@list.List([@arith.thm("MULT_SYM")])),
    t1411,
  ])
  let t1416 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.match_mp_tac(
              @class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && a → a && b")),
            ),
            @tactics.conj_tac,
          ),
          t1412,
        ),
        t1413,
      ),
      t1414,
    ),
    t1415,
  )
  thm_store.set("MULT_DIV",
    @tactics.prove(
      @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, ∀ p : Num, divides(p, m) → DIV(m * n, p) == DIV(m, p) * n) && (∀ m : Num, ∀ n : Num, ∀ p : Num, divides(p, n) → DIV(m * n, p) == m * DIV(n, p))"),
      t1416,
    ),
  )
}

///|
/// NUMBER_TAC
fn step_527() -> Unit raise {
  let conva : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1417 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1418 = @equal.try_conv(x1417)
      fn(x1419 : @kernel.Term) -> @kernel.Thm raise { s1418(x1419) }
    },
    @list.List([@equal.gsym(thm_store.get("DIVIDES_ANTISYM"))]),
  )
  fn antisym_conv(x1420 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1420
    if @basics.is_forall(tm) || @basics.is_exists(tm) {
      @equal.binder_conv(antisym_conv)(tm)
    } else if @basics.is_conj(tm) || @basics.is_disj(tm) {
      @equal.binop_conv(antisym_conv)(tm)
    } else if @basics.is_imp(tm) {
      @equal.rand_conv(antisym_conv)(tm)
    } else {
      conva(tm)
    }
  }
  let t1425 = @meson.meson_tac(@list.List([]))
  let t1424 = @simp.rewrite_tac(
    @list.List([@class.thm("NOT_EXISTS_THM"), thm_store.get("INT_FORALL_POS")]),
  )
  let t1426 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.gen_rewrite_tac(
        fn(
          x1421 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1422 = @equal.rand_conv(x1421)
          fn(x1423 : @kernel.Term) -> @kernel.Thm raise { s1422(x1423) }
        },
        @list.List([
          @class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == (!a == !b)")),
        ]),
      ),
      t1424,
    ),
    t1425,
  )
  let pth_relativize = @tactics.prove(
    @term_syntax.parse_term("(∀ n : Num, (P : (Int) -> Bool)(int_of_num(n))) == (∀ i : Int, int_of_num(0) <= i → P(i)) && (∃ n : Num, P(int_of_num(n))) == (∃ i : Int, int_of_num(0) <= i && P(i))"),
    t1426,
  )
  let relation_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1427 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1428 = @equal.top_sweep_conv(x1427)
      fn(x1429 : @kernel.Term) -> @kernel.Thm raise { s1428(x1429) }
    },
    @lib.map(
      @equal.gsym,
      @list.List([
        thm_store.get("INT_OF_NUM_EQ"),
        thm_store.get("INT_OF_NUM_LE"),
        thm_store.get("INT_OF_NUM_LT"),
        thm_store.get("INT_OF_NUM_GE"),
        thm_store.get("INT_OF_NUM_GT"),
        thm_store.get("INT_OF_NUM_SUC"),
        thm_store.get("INT_OF_NUM_ADD"),
        thm_store.get("INT_OF_NUM_MUL"),
        thm_store.get("INT_OF_NUM_POW"),
      ]),
    )
    .prepend(thm_store.get("NUM_LCM"))
    .prepend(thm_store.get("NUM_GCD"))
    .prepend(thm_store.get("num_coprime"))
    .prepend(thm_store.get("num_congruent"))
    .prepend(thm_store.get("num_divides")),
  )
  let quantifier_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1430 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1431 = @equal.depth_conv(x1430)
      fn(x1432 : @kernel.Term) -> @kernel.Thm raise { s1431(x1432) }
    },
    @list.List([pth_relativize]),
  )
  let t1441 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1440 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM")]))
  let t1439 = @tactics.conv_tac(@equal.thenc(relation_conv, quantifier_conv))
  let t1433 = @tactics.conv_tac(antisym_conv)
  number_tac_c.set(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(
                  @tactics.orelse_tac(
                    @tactics.orelse_tac(@tactics.conj_tac, @tactics.gen_tac),
                    @tactics.eq_tac,
                  ),
                ),
                t1433,
              ),
              fn(
                x1438 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                  x1434 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                  let (_, w) = x1434
                  @tactics.map_every(
                    fn(
                      x1436 : @kernel.Term,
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
                      let v = x1436
                      @tactics.spec_tac(v, v)
                    },
                    @kernel.frees(w),
                  )
                })(x1438)(x1438)
              },
            ),
            t1439,
          ),
          t1440,
        ),
        t1441,
      ),
      integer_tac,
    ),
  )
}

///|
let number_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("NUMBER_TAC")

///|
/// `NUMBER_TAC`
pub fn number_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  number_tac_c.get()(x)
}

///|
/// `NUMBER_RULE`
pub fn number_rule(x1442 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x1442
  @tactics.prove(tm, number_tac)
}

///|
/// COPRIME_LMOD
fn step_528() -> Unit raise {
  let t1443 = number_rule(
    @term_syntax.parse_term("op_eq_eq((a : Num), (b : Num), num_mod((n : Num))) && num_coprime((a, n)) → num_coprime((b, n))"),
  )
  let t1444 = @meson.meson_tac(
    @list.List([
      thm_store.get("CONG_LMOD"),
      number_rule(@term_syntax.parse_term("op_eq_eq((x : Num), x, num_mod((n : Num)))")),
      t1443,
    ]),
  )
  thm_store.set("COPRIME_LMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ n : Num, num_coprime((MOD(a, n), n)) == num_coprime((a, n))"),
      t1444,
    ),
  )
}

///|
/// COPRIME_RMOD
fn step_529() -> Unit raise {
  let t1445 = @simp.rewrite_tac(@list.List([thm_store.get("COPRIME_LMOD")]))
  let t1446 = @tactics.then_tac(
    @simp.once_rewrite_tac(
      @list.List([
        number_rule(@term_syntax.parse_term("num_coprime(((a : Num), (b : Num))) == num_coprime((b, a))")),
      ]),
    ),
    t1445,
  )
  thm_store.set("COPRIME_RMOD",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ n : Num, num_coprime((n, MOD(a, n))) == num_coprime((n, a))"),
      t1446,
    ),
  )
}

///|
/// INT_CONG_NUM_EXISTS
fn step_530() -> Unit raise {
  let t1472 = @tactics.conv_tac(integer_rule)
  let t1471 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ABS")]))
  let t1470 = @simp.rewrite_tac(
    @list.List([
      integer_rule(
        @term_syntax.parse_term("op_eq_eq((x : Int) + (a : Int), x, mod((n : Int))) == divides(n, a)"),
      ),
    ]),
  )
  let t1473 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.disch_then(fn(
            x1467 : @kernel.Thm,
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
            let s1468 = @tactics.subst1_tac(x1467)
            fn(
              x1469 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              s1468(x1469)
            }
          }),
          t1470,
        ),
        t1471,
      ),
      @class.cond_cases_tac,
    ),
    t1472,
  )
  let t1466 = @tactics.match_mp_tac(thm_store.get("INT_LE_LMUL"))
  let t1465 = @simp.rewrite_tac(@list.List([thm_store.get("INT_ABS_MUL")]))
  let t1464 = @tactics.match_mp_tac(
    int_arith(@term_syntax.parse_term("abs((x : Int)) * int_of_num(1) <= (y : Int) → int_of_num(0) <= x + y")),
  )
  let t1463 = @simp.asm_rewrite_tac(@list.List([]))
  let t1462 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Int) == int_of_num(0)"))
  let t1474 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.pop_assum(fn(
                    x1459 : @kernel.Thm,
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
                    let s1460 = @tactics.mp_tac(x1459)
                    fn(
                      x1461 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                      s1460(x1461)
                    }
                  }),
                  t1462,
                ),
                t1463,
              ),
              @list.List([asm_arith_tac, @tactics.all_tac]),
            ),
            t1464,
          ),
          t1465,
        ),
        t1466,
      ),
      asm_int_arith_tac,
    ),
    t1473,
  ])
  let t1452 = @drule.part_match(
    fn(x1451 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x1451))
    },
    thm_store.get("INT_OF_NUM_OF_INT"),
  )
  let t1447 = @tactics.exists_tac(
    @term_syntax.parse_term("num_of_int((x : Int) + abs(x * (y : Int)))"),
  )
  let t1475 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1447),
        fn(
          x1458 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
            x1457 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
              x1455 : @kernel.Term,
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
                x1454 : @kernel.Term,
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
                  x1453 : @kernel.Term,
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
                    x1448 : @kernel.Thm,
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
                    let s1449 = @tactics.mp_tac(x1448)
                    fn(
                      x1450 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
                      s1449(x1450)
                    }
                  })(t1452(x1453))
                })(@equal.lhand(x1454))
              })(@kernel.rator(x1455))
            })(
              (fn(
                x1456 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
              ) -> @kernel.Term {
                x1456.1
              })(x1457),
            )
          })(x1458)(x1458)
        },
      ),
      @tactics.ants_tac,
    ),
    t1474,
  )
  thm_store.set("INT_CONG_NUM_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Int, ∀ y : Int, (y == int_of_num(0) → int_of_num(0) <= x) → (∃ n : Num, op_eq_eq(int_of_num(n), x, mod(y)))"),
      t1475,
    ),
  )
}

///|
/// GCD
fn step_531() -> Unit raise {
  thm_store.set("GCD",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Num, ∀ b : Num, (divides(gcd((a, b)), a) && divides(gcd((a, b)), b)) && (∀ e : Num, divides(e, a) && divides(e, b) → divides(e, gcd((a, b))))"),
      number_tac,
    ),
  )
}

///|
/// coprime
fn step_532() -> Unit raise {
  let t1483 = @simp.rewrite_tac(@list.List([thm_store.get("GCD")]))
  let t1479 = @term_syntax.parse_term("num_gcd(((a : Num), (b : Num)))")
  let t1482 = @tactics.disch_then(fn(
    x1481 : @kernel.Thm,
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
      x1476 : @kernel.Thm,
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
      let s1477 = @tactics.mp_tac(x1476)
      fn(
        x1478 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1477(x1478)
      }
    })(((x1480 : @kernel.Thm) => @bool.spec(t1479, x1480))(x1481))
  })
  let t1484 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.eq_tac,
          @list.List([@tactics.conv_tac(number_rule), @tactics.all_tac]),
        ),
        t1482,
      ),
      t1483,
    ),
    number_tac,
  )
  thm_store.set("coprime",
    @tactics.prove(
      @term_syntax.parse_term("coprime(((a : Num), (b : Num))) == (∀ d : Num, divides(d, a) && divides(d, b) → d == 1)"),
      t1484,
    ),
  )
}

///|
/// prime
fn step_533() -> Unit raise {
  thm_store.set("prime",
    @pair.new_definition(
      @term_syntax.parse_term("(prime : (Num) -> Bool)((p : Num)) == (!(p == 1) && (∀ x : Num, divides(x, p) → x == 1 || x == p))"),
    ),
  )
}

///|
/// ONE_OR_PRIME
fn step_534() -> Unit raise {
  let t1486 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIVIDES_ONE")]))
  let t1485 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t1487 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.rewrite_tac(@list.List([thm_store.get("prime")])),
      ),
      t1485,
    ),
    t1486,
  )
  thm_store.set("ONE_OR_PRIME",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, (p == 1 || prime(p)) == (∀ n : Num, divides(n, p) → n == 1 || n == p)"),
      t1487,
    ),
  )
}

///|
/// ONE_OR_PRIME_DIVIDES_OR_COPRIME
fn step_535() -> Unit raise {
  let t1503 = @tactics.conv_tac(number_rule)
  let t1502 = @tactics.pop_assum(fn(
    x1499 : @kernel.Thm,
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
    let s1500 = @tactics.mp_tac(x1499)
    fn(
      x1501 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1500(x1501)
    }
  })
  let t1498 = @tactics.match_mp_tac(@theorems.thm("MONO_OR"))
  let t1494 = @term_syntax.parse_term("(n : Num)")
  let t1497 = @tactics.first_x_assum(fn(
    x1496 : @kernel.Thm,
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
      x1491 : @kernel.Thm,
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
      let s1492 = @tactics.mp_tac(x1491)
      fn(
        x1493 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1492(x1493)
      }
    })(((x1495 : @kernel.Thm) => @bool.spec(t1494, x1495))(x1496))
  })
  let t1490 = @simp.once_rewrite_tac(@list.List([@theorems.thm("DISJ_SYM")]))
  let t1489 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1504 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @simp.rewrite_tac(@list.List([thm_store.get("ONE_OR_PRIME")])),
                  t1489,
                ),
                @tactics.disch_tac,
              ),
              t1490,
            ),
            t1497,
          ),
          t1498,
        ),
        @tactics.conj_tac,
      ),
      t1502,
    ),
    t1503,
  )
  let t1505 = @meson.asm_meson_tac(@list.List([thm_store.get("prime"), thm_store.get("coprime")]))
  let t1488 = @tactics.conv_tac(number_rule)
  let t1506 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.asm_rewrite_tac(@list.List([])),
          @tactics.gen_tac,
        ),
        @tactics.disj1_tac,
      ),
      t1488,
    ),
    t1505,
    t1504,
  ])
  let t1507 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
      @tactics.strip_tac,
    ),
    t1506,
  )
  thm_store.set("ONE_OR_PRIME_DIVIDES_OR_COPRIME",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, (p == 1 || prime(p)) == (∀ n : Num, divides(p, n) || coprime((p, n)))"),
      t1507,
    ),
  )
}

///|
/// PRIME_COPRIME_EQ_NONDIVISIBLE
fn step_536() -> Unit raise {
  let t1532 = @tactics.conv_tac(number_rule)
  let t1531 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t1530 = @tactics.pop_assum(fn(
    x1527 : @kernel.Thm,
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
    let s1528 = @tactics.mp_tac(x1527)
    fn(
      x1529 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1528(x1529)
    }
  })
  let t1526 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) → q || p → p == !q")),
  )
  let t1525 = @simp.simp_tac(
    @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) || !p"))]),
  )
  let t1524 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1523 = @tactics.disch_then(fn(
    x1520 : @kernel.Thm,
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
    let s1521 = @tactics.subst1_tac(x1520)
    fn(
      x1522 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
      s1521(x1522)
    }
  })
  let t1519 = @simp.asm_rewrite_tac(@list.List([]))
  let t1533 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.mp_tac(
                        @bool.spec(
                          @term_syntax.parse_term("(p : Num)"),
                          thm_store.get("ONE_OR_PRIME_DIVIDES_OR_COPRIME"),
                        ),
                      ),
                      t1519,
                    ),
                    t1523,
                  ),
                  @tactics.eq_tac,
                ),
                t1524,
              ),
              t1525,
            ),
            @tactics.gen_tac,
          ),
          t1526,
        ),
        t1530,
      ),
      t1531,
    ),
    t1532,
  )
  let t1518 = @tactics.conv_tac(number_rule)
  let t1517 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("(p : Bool) && (q : Bool) → p == !q → false")),
  )
  let t1513 = @term_syntax.parse_term("1")
  let t1516 = @tactics.disch_then(fn(
    x1515 : @kernel.Thm,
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
      x1510 : @kernel.Thm,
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
      let s1511 = @tactics.mp_tac(x1510)
      fn(
        x1512 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1511(x1512)
      }
    })(((x1514 : @kernel.Thm) => @bool.spec(t1513, x1514))(x1515))
  })
  let t1534 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("prime")])), t1516),
        t1517,
      ),
      t1518,
    ),
    t1533,
  ])
  let t1509 = @simp.asm_rewrite_tac(@list.List([]))
  let t1508 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t1535 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)")), t1508),
      t1509,
    ),
    t1534,
  )
  thm_store.set("PRIME_COPRIME_EQ_NONDIVISIBLE",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, prime(p) == (∀ n : Num, num_coprime((p, n)) == !num_divides(p, n))"),
      t1535,
    ),
  )
}

///|
/// ZERO_ONE_OR_PRIME_DIVPROD
fn step_537() -> Unit raise {
  let t1539 = @meson.asm_meson_tac(
    @list.List([
      thm_store.get("prime"),
      thm_store.get("coprime"),
      number_rule(
        @term_syntax.parse_term("∀ d : Num, ∀ a : Num, ∀ b : Num, divides(d, a * b) && coprime((d, a)) → divides(d, b)"),
      ),
    ]),
  )
  let t1538 = @list.List([@tactics.all_tac, @tactics.conv_tac(number_rule)])
  let t1537 = @simp.asm_rewrite_tac(
    @list.List([
      number_rule(@term_syntax.parse_term("num_divides(0, (n : Num)) == (n == 0)")),
      @arith.thm("MULT_EQ_0"),
    ]),
  )
  let t1536 = @simp.asm_rewrite_tac(
    @list.List([number_rule(@term_syntax.parse_term("num_divides(1, (n : Num))"))]),
  )
  let t1540 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1536),
          t1537,
        ),
        @tactics.eq_tac,
      ),
      t1538,
    ),
    t1539,
  )
  thm_store.set("ZERO_ONE_OR_PRIME_DIVPROD",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, ∀ a : Num, ∀ b : Num, p == 0 || p == 1 || prime(p) → divides(p, a * b) == (divides(p, a) || divides(p, b))"),
      t1540,
    ),
  )
}

///|
/// ZERO_ONE_OR_PRIME
fn step_538() -> Unit raise {
  let t1576 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("MULT_CLAUSES"),
      arith_rule(@term_syntax.parse_term("((n : Num) <= 1) == (n == 0 || n == 1)")),
    ]),
  )
  let t1575 = @simp.rewrite_tac(
    @list.List([@arith.thm("LE_MULT_LCANCEL"), @arith.thm("LE_MULT_RCANCEL")]),
  )
  let t1573 = arith_rule(@term_syntax.parse_term("((a : Num) * (b : Num) <= b) == (a * b <= 1 * b)"))
  let t1574 = @simp.once_rewrite_tac(
    @list.List([
      arith_rule(@term_syntax.parse_term("((a : Num) * (b : Num) <= a) == (a * b <= a * 1)")),
      t1573,
    ]),
  )
  let t1570 = @drule.match_mp(thm_store.get("DIVIDES_LE_STRONG"))
  let t1572 = @tactics.first_x_assum(fn(
    x1571 : @kernel.Thm,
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
      x1567 : @kernel.Thm,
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
      let s1568 = @tactics.mp_tac(x1567)
      fn(
        x1569 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1568(x1569)
      }
    })(t1570(x1571))
  })
  let t1566 = @simp.rewrite_tac(
    @list.List([number_rule(@term_syntax.parse_term("num_divides((n : Num), n)"))]),
  )
  let t1565 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(
      @list.List([
        @arith.thm("MULT_EQ_0"),
        @arith.thm("MULT_EQ_1"),
        @class.thm("DE_MORGAN_THM"),
      ]),
    ),
  )
  let t1564 = @tactics.first_x_assum(fn(
    x1563 : @kernel.Thm,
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
      x1560 : @kernel.Thm,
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
      let s1561 = @tactics.subst_all_tac(x1560)
      fn(
        x1562 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1561(x1562)
      }
    })(@equal.sym(x1563))
  })
  let t1555 = @term_syntax.parse_term("(b : Num)")
  let t1556 = @list.List([@term_syntax.parse_term("(a : Num)"), t1555])
  let t1559 = @tactics.first_x_assum(fn(
    x1558 : @kernel.Thm,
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
      x1552 : @kernel.Thm,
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
      let s1553 = @tactics.mp_tac(x1552)
      fn(
        x1554 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1553(x1554)
      }
    })(((x1557 : @kernel.Thm) => @bool.specl(t1556, x1557))(x1558))
  })
  let t1551 = @tactics.disch_then(fn(
    x1550 : @kernel.Thm,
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
      x1547 : @kernel.Thm,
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
      let s1548 = @tactics.assume_tac(x1547)
      fn(
        x1549 : (@list.List[(String, @kernel.Thm)], @kernel.Term),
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
        s1548(x1549)
      }
    })(@equal.sym(x1550))
  })
  let t1545 = @term_syntax.parse_term("(b : Num)")
  let t1546 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(a : Num)"), t1545]),
  )
  let t1544 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("prime"), thm_store.get("divides"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1543 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1542 = @simp.rewrite_tac(
    @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) || (q : Bool)) == (!p → q)"))]),
  )
  let t1541 = @simp.simp_tac(@list.List([thm_store.get("ZERO_ONE_OR_PRIME_DIVPROD")]))
  let t1577 = @tactics.then_tac(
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
                                    @tactics.gen_tac, @tactics.eq_tac,
                                  ),
                                  t1541,
                                ),
                                @tactics.disch_tac,
                              ),
                              t1542,
                            ),
                            t1543,
                          ),
                          t1544,
                        ),
                        t1546,
                      ),
                      t1551,
                    ),
                    t1559,
                  ),
                  t1564,
                ),
                t1565,
              ),
              t1566,
            ),
            @tactics.strip_tac,
          ),
          t1572,
        ),
        t1574,
      ),
      t1575,
    ),
    t1576,
  )
  thm_store.set("ZERO_ONE_OR_PRIME",
    @tactics.prove(
      @term_syntax.parse_term("∀ p : Num, (p == 0 || p == 1 || prime(p)) == (∀ a : Num, ∀ b : Num, divides(p, a * b) → divides(p, a) || divides(p, b))"),
      t1577,
    ),
  )
}

///|
/// int.ml:2634
fn step_539() -> Unit raise {
  @preterm.make_overloadable("zpow", @term_syntax.parse_type("(A, Int) -> A"))
}

///|
/// int.ml:2635
fn step_540() -> Unit {
  @printer.parse_as_infix("zpow", (24L, "left"))
}

///|
/// int.ml:2636
fn step_541() -> Unit raise {
  @preterm.overload_interface(
    "zpow",
    @term_syntax.parse_term("(real_zpow : (Real, Int) -> Real)"),
  )
}

///|
/// real_zpow
fn step_542() -> Unit raise {
  thm_store.set("real_zpow",
    @pair.new_definition(
      @term_syntax.parse_term("(real_zpow : (Real, Int) -> Real)((z : Real), (i : Int)) == (if int_of_num(0) <= i { pow(z, num_of_int(i)) } else { inv(pow(z, num_of_int(-i))) })"),
    ),
  )
}

///|
/// REAL_POW_ZPOW
fn step_543() -> Unit raise {
  let t1578 = @simp.rewrite_tac(
    @list.List([thm_store.get("real_zpow"), thm_store.get("INT_POS"), thm_store.get("NUM_OF_INT_OF_NUM")]),
  )
  thm_store.set("REAL_POW_ZPOW",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, pow(x, n) == zpow(x, int_of_num(n))"), t1578),
  )
}

///|
/// REAL_ZPOW_NUM
fn step_544() -> Unit raise {
  let t1579 = @simp.rewrite_tac(
    @list.List([thm_store.get("real_zpow"), thm_store.get("INT_POS"), thm_store.get("NUM_OF_INT_OF_NUM")]),
  )
  thm_store.set("REAL_ZPOW_NUM",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, zpow(x, int_of_num(n)) == pow(x, n)"), t1579),
  )
}

///|
/// REAL_ZPOW_0
fn step_545() -> Unit raise {
  let t1580 = @simp.rewrite_tac(
    @list.List([thm_store.get("REAL_ZPOW_NUM"), @realax.thm("real_pow")]),
  )
  thm_store.set("REAL_ZPOW_0",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, zpow(x, int_of_num(0)) == real_of_num(1)"), t1580),
  )
}

///|
/// REAL_ZPOW_1
fn step_546() -> Unit raise {
  let t1581 = @simp.rewrite_tac(
    @list.List([thm_store.get("REAL_ZPOW_NUM"), @real.thm("REAL_POW_1")]),
  )
  thm_store.set("REAL_ZPOW_1",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, zpow(x, int_of_num(1)) == x"), t1581),
  )
}

///|
/// REAL_ZPOW_2
fn step_547() -> Unit raise {
  let t1582 = @simp.rewrite_tac(
    @list.List([thm_store.get("REAL_ZPOW_NUM"), @realarith.thm("REAL_POW_2")]),
  )
  thm_store.set("REAL_ZPOW_2",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, zpow(x, int_of_num(2)) == x * x"), t1582),
  )
}

///|
/// REAL_ZPOW_ONE
fn step_548() -> Unit raise {
  let t1583 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("real_zpow"),
      @real.thm("REAL_POW_ONE"),
      @real.thm("REAL_INV_1"),
      @class.thm("COND_ID"),
    ]),
  )
  thm_store.set("REAL_ZPOW_ONE",
    @tactics.prove(@term_syntax.parse_term("∀ n : Int, zpow(real_of_num(1), n) == real_of_num(1)"), t1583),
  )
}

///|
/// REAL_ZPOW_NEG
fn step_549() -> Unit raise {
  let t1587 = @meson.meson_tac(@list.List([@real.thm("REAL_INV_INV")]))
  let t1586 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("real_zpow"),
      @class.thm("COND_SWAP"),
      thm_store.get("INT_NEG_NEG"),
      int_arith(
        @term_syntax.parse_term("!((n : Int) == int_of_num(0)) → (int_of_num(0) <= -n) == !(int_of_num(0) <= n)"),
      ),
    ]),
  )
  let t1585 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INT_NEG_0"), thm_store.get("REAL_ZPOW_0"), @real.thm("REAL_INV_1")]),
  )
  let t1584 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Int) == int_of_num(0)"))
  let t1588 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1584),
        t1585,
      ),
      t1586,
    ),
    t1587,
  )
  thm_store.set("REAL_ZPOW_NEG",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, zpow(x, -n) == inv(zpow(x, n))"),
      t1588,
    ),
  )
}

///|
/// REAL_ZPOW_MINUS1
fn step_550() -> Unit raise {
  let t1589 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_ZPOW_NEG"), thm_store.get("REAL_ZPOW_1")]))
  thm_store.set("REAL_ZPOW_MINUS1",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, zpow(x, -int_of_num(1)) == inv(x)"), t1589),
  )
}

///|
/// REAL_ZPOW_ZERO
fn step_551() -> Unit raise {
  let t1591 = @meson.meson_tac(
    @list.List([@realax.thm("REAL_INV_0"), @real.thm("REAL_INV_1")]),
  )
  let t1590 = @simp.rewrite_tac(
    @list.List([@real.thm("REAL_POW_ZERO"), thm_store.get("INT_NEG_EQ_0"), thm_store.get("INT_OF_NUM_EQ")]),
  )
  let t1592 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([thm_store.get("FORALL_INT_CASES"), thm_store.get("REAL_ZPOW_NEG"), thm_store.get("REAL_ZPOW_NUM")]),
      ),
      t1590,
    ),
    t1591,
  )
  thm_store.set("REAL_ZPOW_ZERO",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Int, zpow(real_of_num(0), n) == (if n == int_of_num(0) { real_of_num(1) } else { real_of_num(0) })"),
      t1592,
    ),
  )
}

///|
/// REAL_ZPOW_POW
fn step_552() -> Unit raise {
  let t1593 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_ZPOW_NEG"), thm_store.get("REAL_ZPOW_NUM")]))
  thm_store.set("REAL_ZPOW_POW",
    @tactics.prove(
      @term_syntax.parse_term("(∀ x : Real, ∀ n : Num, zpow(x, int_of_num(n)) == pow(x, n)) && (∀ x : Real, ∀ n : Num, zpow(x, -int_of_num(n)) == inv(pow(x, n)))"),
      t1593,
    ),
  )
}

///|
/// REAL_INV_ZPOW
fn step_553() -> Unit raise {
  let t1594 = @simp.rewrite_tac(
    @list.List([@real.thm("REAL_INV_POW"), @real.thm("REAL_INV_INV")]),
  )
  let t1595 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("FORALL_INT_CASES"), thm_store.get("REAL_ZPOW_POW")])),
    t1594,
  )
  thm_store.set("REAL_INV_ZPOW",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, inv(zpow(x, n)) == zpow(inv(x), n)"),
      t1595,
    ),
  )
}

///|
/// REAL_ZPOW_INV
fn step_554() -> Unit raise {
  let t1596 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_INV_ZPOW")]))
  thm_store.set("REAL_ZPOW_INV",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, zpow(inv(x), n) == inv(zpow(x, n))"),
      t1596,
    ),
  )
}

///|
/// REAL_ZPOW_ZPOW
fn step_555() -> Unit raise {
  let t1598 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW")]))
  let t1597 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("REAL_ZPOW_POW"),
      @real.thm("REAL_INV_POW"),
      thm_store.get("INT_OF_NUM_MUL"),
      @real.thm("REAL_INV_INV"),
    ]),
  )
  let t1599 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          thm_store.get("FORALL_INT_CASES"),
          thm_store.get("INT_MUL_LNEG"),
          thm_store.get("INT_MUL_RNEG"),
          thm_store.get("INT_NEG_NEG"),
        ]),
      ),
      t1597,
    ),
    t1598,
  )
  thm_store.set("REAL_ZPOW_ZPOW",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ m : Int, ∀ n : Int, zpow(zpow(x, m), n) == zpow(x, m * n)"),
      t1599,
    ),
  )
}

///|
/// REAL_ZPOW_MUL
fn step_556() -> Unit raise {
  let t1600 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("FORALL_INT_CASES"),
      thm_store.get("REAL_ZPOW_POW"),
      @real.thm("REAL_POW_MUL"),
      @real.thm("REAL_INV_MUL"),
    ]),
  )
  thm_store.set("REAL_ZPOW_MUL",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ n : Int, zpow(x * y, n) == zpow(x, n) * zpow(y, n)"),
      t1600,
    ),
  )
}

///|
/// REAL_ZPOW_DIV
fn step_557() -> Unit raise {
  let t1601 = @simp.rewrite_tac(
    @list.List([@realax.thm("real_div"), thm_store.get("REAL_INV_ZPOW"), thm_store.get("REAL_ZPOW_MUL")]),
  )
  thm_store.set("REAL_ZPOW_DIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ n : Int, zpow(x / y, n) == zpow(x, n) / zpow(y, n)"),
      t1601,
    ),
  )
}

///|
/// REAL_ZPOW_ADD
fn step_558() -> Unit raise {
  let t1630 = @simp.asm_simp_tac(
    @list.List([
      @realax.thm("REAL_MUL_LINV"),
      @real.thm("REAL_POW_EQ_0"),
      @realax.thm("REAL_MUL_LID"),
    ]),
  )
  let t1629 = @simp.rewrite_tac(
    @list.List([@real.thm("REAL_POW_ADD"), thm_store.get("REAL_ZPOW_NUM"), @realax.thm("REAL_MUL_ASSOC")]),
  )
  let t1627 = arith_rule(@term_syntax.parse_term("-(n : Int) + (n + (m : Int)) == m"))
  let t1628 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("INT_OF_NUM_ADD")), t1627]))
  let t1626 = @simp.rewrite_tac(
    @list.List([@arith.thm("LE_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1625 = @term_syntax.parse_term("(p : Num)")
  let t1631 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.map_every(
            @tactics.x_gen_tac,
            @list.List([@term_syntax.parse_term("(n : Num)"), t1625]),
          ),
          t1626,
        ),
        t1628,
      ),
      t1629,
    ),
    t1630,
  )
  let t1624 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t1623 = @simp.rewrite_tac(
    @list.List([int_arith(@term_syntax.parse_term("-(-(x : Int) + (y : Int)) == -y + x"))]),
  )
  let t1622 = @simp.rewrite_tac(
    @list.List([
      @real.thm("REAL_INV_MUL"),
      @real.thm("REAL_INV_INV"),
      @equal.gsym(thm_store.get("REAL_ZPOW_NEG")),
    ]),
  )
  let t1621 = @simp.gen_rewrite_tac(
    fn(
      x1618 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1619 = @equal.land_conv(x1618)
      fn(x1620 : @kernel.Term) -> @kernel.Thm raise { s1619(x1620) }
    },
    @list.List([@equal.gsym(@real.thm("REAL_EQ_INV2"))]),
  )
  let t1632 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1621),
          t1622,
        ),
        t1623,
      ),
      t1624,
    ),
    t1631,
  ])
  let t1617 = @tactics.match_mp_tac(@arith.thm("WLOG_LE"))
  let t1616 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1615 = @simp.gen_rewrite_tac(
    fn(
      x1614 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x1608 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1609 = @equal.land_conv(x1608)
        fn(x1610 : @kernel.Term) -> @kernel.Thm raise { s1609(x1610) }
      })(
        (fn(
          x1611 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1612 = @equal.once_depth_conv(x1611)
          fn(x1613 : @kernel.Term) -> @kernel.Thm raise { s1612(x1613) }
        })(x1614),
      )
    },
    @list.List([@realax.thm("REAL_MUL_SYM"), thm_store.get("INT_ADD_SYM")]),
  )
  let t1607 = @simp.gen_rewrite_tac(
    fn(
      x1604 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1605 = @equal.land_conv(x1604)
      fn(x1606 : @kernel.Term) -> @kernel.Thm raise { s1605(x1606) }
    },
    @list.List([@theorems.thm("SWAP_FORALL_THM")]),
  )
  let t1603 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t1602 = @simp.rewrite_tac(
    @list.List([thm_store.get("REAL_ZPOW_POW"), @real.thm("REAL_POW_ADD"), @real.thm("REAL_INV_MUL")]),
  )
  let t1633 = @tactics.thenl(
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
                        thm_store.get("FORALL_INT_CASES"),
                        @equal.gsym(thm_store.get("INT_NEG_ADD")),
                        thm_store.get("INT_OF_NUM_ADD"),
                      ]),
                    ),
                    t1602,
                  ),
                  t1603,
                ),
                t1607,
              ),
              t1615,
            ),
            t1616,
          ),
          @tactics.disch_tac,
        ),
        t1617,
      ),
      @tactics.conj_tac,
    ),
    t1632,
  )
  thm_store.set("REAL_ZPOW_ADD",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ m : Int, ∀ n : Int, !(x == real_of_num(0)) → zpow(x, m + n) == zpow(x, m) * zpow(x, n)"),
      t1633,
    ),
  )
}

///|
/// REAL_ZPOW_SUB
fn step_559() -> Unit raise {
  let t1634 = @simp.simp_tac(
    @list.List([
      thm_store.get("INT_SUB"),
      thm_store.get("REAL_ZPOW_ADD"),
      thm_store.get("REAL_ZPOW_NEG"),
      @realax.thm("real_div"),
    ]),
  )
  thm_store.set("REAL_ZPOW_SUB",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ m : Int, ∀ n : Int, !(x == real_of_num(0)) → zpow(x, m - n) == zpow(x, m) / zpow(x, n)"),
      t1634,
    ),
  )
}

///|
/// REAL_ZPOW_LE
fn step_560() -> Unit raise {
  let t1635 = @simp.simp_tac(
    @list.List([
      thm_store.get("FORALL_INT_CASES"),
      thm_store.get("REAL_ZPOW_POW"),
      @real.thm("REAL_LE_INV_EQ"),
      @real.thm("REAL_POW_LE"),
    ]),
  )
  thm_store.set("REAL_ZPOW_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, real_of_num(0) <= x → real_of_num(0) <= zpow(x, n)"),
      t1635,
    ),
  )
}

///|
/// REAL_ZPOW_LT
fn step_561() -> Unit raise {
  let t1636 = @simp.simp_tac(
    @list.List([
      thm_store.get("FORALL_INT_CASES"),
      thm_store.get("REAL_ZPOW_POW"),
      @real.thm("REAL_LT_INV_EQ"),
      @real.thm("REAL_POW_LT"),
    ]),
  )
  thm_store.set("REAL_ZPOW_LT",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Int, real_of_num(0) < x → real_of_num(0) < zpow(x, n)"), t1636),
  )
}

///|
/// REAL_ZPOW_EQ_0
fn step_562() -> Unit raise {
  let t1637 = @simp.rewrite_tac(
    @list.List([thm_store.get("INT_NEG_EQ_0"), @real.thm("REAL_POW_EQ_0"), thm_store.get("INT_OF_NUM_EQ")]),
  )
  let t1638 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("FORALL_INT_CASES"), thm_store.get("REAL_ZPOW_POW"), @real.thm("REAL_INV_EQ_0")]),
    ),
    t1637,
  )
  thm_store.set("REAL_ZPOW_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, (zpow(x, n) == real_of_num(0)) == (x == real_of_num(0) && !(n == int_of_num(0)))"),
      t1638,
    ),
  )
}

///|
/// REAL_ABS_ZPOW
fn step_563() -> Unit raise {
  let t1639 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("FORALL_INT_CASES"),
      thm_store.get("REAL_ZPOW_POW"),
      @real.thm("REAL_ABS_INV"),
      @real.thm("REAL_ABS_POW"),
    ]),
  )
  thm_store.set("REAL_ABS_ZPOW",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, abs(zpow(x, n)) == zpow(abs(x), n)"),
      t1639,
    ),
  )
}

///|
/// REAL_SGN_ZPOW
fn step_564() -> Unit raise {
  let t1641 = @simp.rewrite_tac(
    @list.List([@real.thm("REAL_SGN_INV"), @real.thm("REAL_INV_SGN")]),
  )
  let t1640 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SGN_POW"))]))
  let t1642 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("FORALL_INT_CASES"), thm_store.get("REAL_ZPOW_POW")])),
      t1640,
    ),
    t1641,
  )
  thm_store.set("REAL_SGN_ZPOW",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ n : Int, real_sgn(zpow(x, n)) == zpow(real_sgn(x), n)"),
      t1642,
    ),
  )
}

///|
/// int.ml:2765
fn step_565() -> Unit raise {
  @realax.prioritize_num(())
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
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
  step_287()
  step_288()
  step_289()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_295()
  step_296()
  step_297()
  step_298()
  step_299()
  step_300()
  step_301()
  step_302()
  step_303()
  step_304()
  step_305()
  step_306()
  step_307()
  step_308()
  step_309()
  step_310()
  step_311()
  step_312()
  step_313()
  step_314()
  step_315()
  step_316()
  step_317()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_324()
  step_325()
  step_326()
  step_327()
  step_328()
  step_329()
  step_330()
  step_331()
  step_332()
  step_333()
  step_334()
  step_335()
  step_336()
  step_337()
  step_338()
  step_339()
  step_340()
  step_341()
  step_342()
  step_343()
  step_344()
  step_345()
  step_346()
  step_347()
  step_348()
  step_349()
  step_350()
  step_351()
  step_352()
  step_353()
  step_354()
  step_355()
  step_356()
  step_357()
  step_358()
  step_359()
  step_360()
  step_361()
  step_362()
  step_363()
  step_364()
  step_365()
  step_366()
  step_367()
  step_368()
  step_369()
  step_370()
  step_371()
  step_372()
  step_373()
  step_374()
  step_375()
  step_376()
  step_377()
  step_378()
  step_379()
  step_380()
  step_381()
  step_382()
  step_383()
  step_384()
  step_385()
  step_386()
  step_387()
  step_388()
  step_389()
  step_390()
  step_391()
  step_392()
  step_393()
  step_394()
  step_395()
  step_396()
  step_397()
  step_398()
  step_399()
  step_400()
  step_401()
  step_402()
  step_403()
  step_404()
  step_405()
  step_406()
  step_407()
  step_408()
  step_409()
  step_410()
  step_411()
  step_412()
  step_413()
  step_414()
  step_415()
  step_416()
  step_417()
  step_418()
  step_419()
  step_420()
  step_421()
  step_422()
  step_423()
  step_424()
  step_425()
  step_426()
  step_427()
  step_428()
  step_429()
  step_430()
  step_431()
  step_432()
  step_433()
  step_434()
  step_435()
  step_436()
  step_437()
  step_438()
  step_439()
  step_440()
  step_441()
  step_442()
  step_443()
  step_444()
  step_445()
  step_446()
  step_447()
  step_448()
  step_449()
  step_450()
  step_451()
  step_452()
  step_453()
  step_454()
  step_455()
  step_456()
  step_457()
  step_458()
  step_459()
  step_460()
  step_461()
  step_462()
  step_463()
  step_464()
  step_465()
  step_466()
  step_467()
  step_468()
  step_469()
  step_470()
  step_471()
  step_472()
  step_473()
  step_474()
  step_475()
  step_476()
  step_477()
  step_478()
  step_479()
  step_480()
  step_481()
  step_482()
  step_483()
  step_484()
  step_485()
  step_486()
  step_487()
  step_488()
  step_489()
  step_490()
  step_491()
  step_492()
  step_493()
  step_494()
  step_495()
  step_496()
  step_497()
  step_498()
  step_499()
  step_500()
  step_501()
  step_502()
  step_503()
  step_504()
  step_505()
  step_506()
  step_507()
  step_508()
  step_509()
  step_510()
  step_511()
  step_512()
  step_513()
  step_514()
  step_515()
  step_516()
  step_517()
  step_518()
  step_519()
  step_520()
  step_521()
  step_522()
  step_523()
  step_524()
  step_525()
  step_526()
  step_527()
  step_528()
  step_529()
  step_530()
  step_531()
  step_532()
  step_533()
  step_534()
  step_535()
  step_536()
  step_537()
  step_538()
  step_539()
  step_540()
  step_541()
  step_542()
  step_543()
  step_544()
  step_545()
  step_546()
  step_547()
  step_548()
  step_549()
  step_550()
  step_551()
  step_552()
  step_553()
  step_554()
  step_555()
  step_556()
  step_557()
  step_558()
  step_559()
  step_560()
  step_561()
  step_562()
  step_563()
  step_564()
  step_565()
}
