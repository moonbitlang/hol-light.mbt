// Translated from upstream Autoformalization/sarkovskii.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Autoformalization/sarkovskii")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// periodic_point
fn step_1() -> Unit raise {
  thm_store.set("periodic_point", @pair.new_definition(@term_syntax.parse_term("(periodic_point : ((A) -> A, Num, A) -> Bool)((f : (A) -> A), (n : Num), (x : A)) == (ITER(n, f, x) == x)")))
}

///|
/// minimal_period
fn step_2() -> Unit raise {
  thm_store.set("minimal_period", @pair.new_definition(@term_syntax.parse_term("(minimal_period : ((A) -> A, Num, A) -> Bool)((f : (A) -> A), (n : Num), (x : A)) == (0 < n && periodic_point(f, n, x) && (∀ m : Num, 0 < m && m < n → !periodic_point(f, m, x)))")))
}

///|
/// has_period
fn step_3() -> Unit raise {
  thm_store.set("has_period", @pair.new_definition(@term_syntax.parse_term("(has_period : ((A) -> A, Num) -> Bool)((f : (A) -> A), (n : Num)) == (∃ x : A, minimal_period(f, n, x))")))
}

///|
/// PERIODIC_POINT_0
fn step_4() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @iter.thm("ITER")]))
  thm_store.set("PERIODIC_POINT_0", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ x : A, periodic_point(f, 0, x)"), t1))
}

///|
/// PERIODIC_POINT_MULTIPLE
fn step_5() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([@iter.thm("ITER_FIXPOINT"), @iter.thm("ITER_MUL")]))
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point")])), t2)
  thm_store.set("PERIODIC_POINT_MULTIPLE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ m : Num, periodic_point(f, n, x) → periodic_point(f, m * n, x)"), t3))
}

///|
/// PERIODIC_POINT_ITER_ADD
fn step_6() -> Unit raise {
  let t9 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @list.List([@int.arith_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@iter.thm("ITER_ADD"))])), t9)])
  let t8 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) + (m : Num) == m + n"), (x5 : @kernel.Thm) => @tactics.subst1_tac(x5))
  let t4 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point")])), t4), t8), t10)
  thm_store.set("PERIODIC_POINT_ITER_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ m : Num, periodic_point(f, n, x) → ITER(n + m, f, x) == ITER(m, f, x)"), t11))
}

///|
/// PERIODIC_POINT_ITERATE
fn step_7() -> Unit raise {
  let t14 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t13 = @tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITER_ADD"))
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @iter.thm("ITER_ADD")])), t12), t13), t14)
  thm_store.set("PERIODIC_POINT_ITERATE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ i : Num, periodic_point(f, n, x) → periodic_point(f, n, ITER(i, f, x))"), t15))
}

///|
/// PERIODIC_POINTS_IMAGE_INJ
fn step_8() -> Unit raise {
  let t73 = @simp.simp_tac(@list.List([]))
  let t72 = @meson.asm_meson_tac(@list.List([]))
  let t68 = @simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))
  let t70 = @tactics.use_then("periody", fn(x69 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t68(x69))
  })
  let t64 = @tactics.use_then("sum", fn(x62 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x62
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t61 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_ADD")]))
  let t71 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x60 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x54 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s55 = @equal.land_conv(x54)
      fn(x56 : @kernel.Term) -> @kernel.Thm raise {
        s55(x56)
      }
    })((fn(x57 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s58 = @equal.rand_conv(x57)
      fn(x59 : @kernel.Term) -> @kernel.Thm raise {
        s58(x59)
      }
    })(x60))
  }, @list.List([@equal.gsym(@iter.thm("ITER_1"))])), t61), t64), t70), @tactics.all_tac])
  let t53 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((n : Num) - 1, (f : (A) -> A), f((y : A))) == y"), (x50 : @kernel.Thm) => @tactics.label_tac("backy", x50))
  let t45 = @simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))
  let t47 = @tactics.use_then("periodx", fn(x46 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t45(x46))
  })
  let t41 = @tactics.use_then("sum", fn(x39 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x39
    @simp.rewrite_tac(@list.List([th]))
  })
  let t38 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_ADD")]))
  let t48 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x37 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x31 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s32 = @equal.land_conv(x31)
      fn(x33 : @kernel.Term) -> @kernel.Thm raise {
        s32(x33)
      }
    })((fn(x34 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s35 = @equal.rand_conv(x34)
      fn(x36 : @kernel.Term) -> @kernel.Thm raise {
        s35(x36)
      }
    })(x37))
  }, @list.List([@equal.gsym(@iter.thm("ITER_1"))])), t38), t41), t47), @tactics.all_tac])
  let t30 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((n : Num) - 1, (f : (A) -> A), f((x : A))) == x"), (x27 : @kernel.Thm) => @tactics.label_tac("backx", x27))
  let t25 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) - 1 + 1 == n"), (x22 : @kernel.Thm) => @tactics.label_tac("sum", x22))
  let t74 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then((x18 : @kernel.Thm) => @tactics.label_tac("sameimage", x18)), t25), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t30), t48), t53), t71), t72), t73])
  let t16 = @theorems.intro_tac("positive periodx periody")
  let t75 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t16), @tactics.eq_tac), t74)
  thm_store.set("PERIODIC_POINTS_IMAGE_INJ", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ y : A, 0 < n && periodic_point(f, n, x) && periodic_point(f, n, y) → (f(x) == f(y)) == (x == y)"), t75))
}

///|
/// PERIODIC_POINTS_ITER_INJ
fn step_9() -> Unit raise {
  let t107 = @simp.asm_rewrite_tac(@list.List([]))
  let t106 = @tactics.use_then("IH", @tactics.match_mp_tac)
  let t104 = @tactics.disch_then(fn(x102 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x102
    @simp.rewrite_tac(@list.List([th]))
  })
  let t98 = @tactics.use_then("periody", (x95 : @kernel.Thm) => @tactics.accept_tac(x95))
  let t99 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITERATE")), t98)
  let t94 = @tactics.use_then("periodx", (x91 : @kernel.Thm) => @tactics.accept_tac(x91))
  let t100 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITERATE")), t94)
  let t101 = @list.List([@tactics.use_then("positive", (x88 : @kernel.Thm) => @tactics.accept_tac(x88)), t100, t99])
  let t105 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t101), t104])
  let t84 = @term_syntax.parse_term("ITER((k : Num), (f : (A) -> A), (y : A))")
  let t85 = @term_syntax.parse_term("ITER((k : Num), (f : (A) -> A), (x : A))")
  let t86 = @term_syntax.parse_term("(n : Num)")
  let t87 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t86, t85, t84]), thm_store.get("PERIODIC_POINTS_IMAGE_INJ")))
  let t83 = @simp.rewrite_tac(@list.List([@iter.thm("ITER")]))
  let t82 = @theorems.intro_tac("positive periodx periody")
  let t80 = @term_syntax.parse_term("(y : A)")
  let t81 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t80]))
  let t108 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x77 : @kernel.Thm) => @tactics.label_tac("IH", x77)), t81), t82), t83), t87), @tactics.ants_tac), t105), t106), t107)
  let t109 = @list.List([@simp.simp_tac(@list.List([@iter.thm("ITER")])), t108])
  let t110 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t109)
  thm_store.set("PERIODIC_POINTS_ITER_INJ", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ k : Num, ∀ x : A, ∀ y : A, 0 < n && periodic_point(f, n, x) && periodic_point(f, n, y) → (ITER(k, f, x) == ITER(k, f, y)) == (x == y)"), t110))
}

///|
/// PERIODIC_POINT_ITER
fn step_10() -> Unit raise {
  let t111 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @iter.thm("ITER_MUL")]))
  thm_store.set("PERIODIC_POINT_ITER", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ k : Num, ∀ m : Num, ∀ x : A, periodic_point(ITER(k, f), m, x) == periodic_point(f, m * k, x)"), t111))
}

///|
/// PERIODIC_POINT_ITER_MOD
fn step_11() -> Unit raise {
  let t125 = @simp.asm_rewrite_tac(@list.List([]))
  let t126 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITER_ADD")), t125)
  let t127 = @list.List([@tactics.use_then("division", fn(x123 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x123
    @tactics.accept_tac(@equal.beta_rule(@equal.ap_term(@term_syntax.parse_term("(k : Num) => ITER(k, (f : (A) -> A), (x : A))"), th)))
  }), t126])
  let t121 = @term_syntax.parse_term("ITER(DIV((m : Num), (n : Num)) * n + MOD(m, n), (f : (A) -> A), (x : A))")
  let t122 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t121)
  let t119 = @simp.asm_rewrite_tac(@list.List([]))
  let t120 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_MULTIPLE")), t119), @tactics.all_tac])
  let t118 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((f : (A) -> A), DIV((m : Num), (n : Num)) * n, (x : A))"), (x115 : @kernel.Thm) => @tactics.assume_tac(x115))
  let t114 = @list.List([@int.asm_arith_tac, @theorems.intro_tac("division remainder")])
  let t112 = @term_syntax.parse_term("(n : Num)")
  let t113 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t112]), @arith.thm("DIVISION")))
  let t128 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t113), @tactics.ants_tac), t114), t118), t120), t122), @tactics.conj_tac), t127)
  thm_store.set("PERIODIC_POINT_ITER_MOD", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ m : Num, 0 < n && periodic_point(f, n, x) → ITER(m, f, x) == ITER(MOD(m, n), f, x)"), t128))
}

///|
/// PERIODIC_POINT_ITER_EQ
fn step_12() -> Unit raise {
  let t143 = @meson.asm_meson_tac(@list.List([]))
  let t142 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t144 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITER_ADD")), t142), t143])
  let t141 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((n : Num) + ((j : Num) - (i : Num)), (f : (A) -> A), (x : A)) == ITER(j - i, f, x)"), (x138 : @kernel.Thm) => @tactics.assume_tac(x138))
  let t137 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.disch_tac)])
  let t136 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) - (i : Num) + i == n && n - i + (j : Num) == n + (j - i)"), @tactics.strip_assume_tac)
  let t134 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_ADD")]))
  let t135 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t134])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((n : Num) - (i : Num), (f : (A) -> A), ITER(i, f, (x : A))) == ITER(n - i, f, ITER((j : Num), f, x))"), (x130 : @kernel.Thm) => @tactics.mp_tac(x130))
  let t129 = @tactics.repeat_tac(@tactics.strip_tac)
  let t145 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point")])), t129), t133), t135), t136), t137), t141), t144)
  thm_store.set("PERIODIC_POINT_ITER_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ i : Num, ∀ j : Num, periodic_point(f, n, x) && i <= j && j <= n && ITER(i, f, x) == ITER(j, f, x) → periodic_point(f, j - i, x)"), t145))
}

///|
/// MINIMAL_PERIOD_DIVISIBILITY
fn step_13() -> Unit raise {
  let t247 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t249 = @tactics.disch_then(fn(x248 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t247(x248))
  })
  let t243 = @simp.asm_rewrite_tac(@list.List([]))
  let t239 = @term_syntax.parse_term("(m : Num)")
  let t242 = @tactics.use_then("periods", fn(x241 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x240 : @kernel.Thm) => @bool.spec(t239, x240))(x241))
  })
  let t235 = @tactics.disch_then((x232 : @kernel.Thm) => @tactics.label_tac("mperiod", x232))
  let t230 = @theorems.intro_tac("mpositive mlt")
  let t250 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t230), t235), t242), t243), t249), @int.asm_arith_tac)
  let t229 = @simp.rewrite_tac(@list.List([@prime.thm("DIVIDES_REFL")]))
  let t226 = @term_syntax.parse_term("(n : Num)")
  let t251 = @tactics.then_tac(@tactics.use_then("periods", fn(x228 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x227 : @kernel.Thm) => @bool.spec(t226, x227))(x228))
  }), t229)
  let t252 = @list.List([@tactics.use_then("positive", (x220 : @kernel.Thm) => @tactics.accept_tac(x220)), t251, t250])
  let t219 = @tactics.repeat_tac(@tactics.conj_tac)
  let t253 = @tactics.thenl(@tactics.then_tac(@theorems.intro_tac("positive periods"), t219), t252)
  let t214 = @tactics.use_then("period", (x211 : @kernel.Thm) => @tactics.accept_tac(x211))
  let t210 = @tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_MULTIPLE"))
  let t209 = @simp.once_rewrite_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t208 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))((x205 : @kernel.Thm) => @tactics.subst1_tac(x205)))
  let t204 = @simp.rewrite_tac(@list.List([@int.thm("divides")]))
  let t203 = @tactics.use_then("divides", (x200 : @kernel.Thm) => @tactics.mp_tac(x200))
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x197 : @kernel.Thm) => @tactics.label_tac("divides", x197)), t203), t204), t208), t209), t210), t214)
  let t193 = @meson.asm_meson_tac(@list.List([]))
  let t190 = @term_syntax.parse_term("MOD((m : Num), (n : Num))")
  let t194 = @tactics.then_tac(@tactics.use_then("least", fn(x192 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x191 : @kernel.Thm) => @bool.spec(t190, x191))(x192))
  }), t193)
  let t195 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("MOD_LT_EQ_LT")]))])), t194])
  let t186 = @tactics.subgoal_then(@term_syntax.parse_term("0 < MOD((m : Num), (n : Num)) && MOD(m, n) < n"), (x183 : @kernel.Thm) => @tactics.label_tac("remainderbound", x183))
  let t181 = @simp.asm_rewrite_tac(@list.List([]))
  let t180 = @class.asm_cases_tac(@term_syntax.parse_term("MOD((m : Num), (n : Num)) == 0"))
  let t179 = @simp.rewrite_tac(@list.List([@int.thm("DIVIDES_MOD")]))
  let t175 = @simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))
  let t177 = @tactics.use_then("mperiod", fn(x176 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t175(x176))
  })
  let t171 = @tactics.use_then("iterate", fn(x169 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x169
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t168 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t166 = @tactics.disch_then((x163 : @kernel.Thm) => @tactics.label_tac("iterate", x163))
  let t167 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t166])
  let t159 = @term_syntax.parse_term("(m : Num)")
  let t160 = @term_syntax.parse_term("(x : A)")
  let t161 = @term_syntax.parse_term("(n : Num)")
  let t178 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t161, t160, t159]), thm_store.get("PERIODIC_POINT_ITER_MOD"))), @tactics.ants_tac), t167), t168), t171), t177), @tactics.all_tac])
  let t158 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((f : (A) -> A), MOD((m : Num), (n : Num)), (x : A))"), (x155 : @kernel.Thm) => @tactics.label_tac("remainder", x155))
  let t216 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then((x151 : @kernel.Thm) => @tactics.label_tac("mperiod", x151)), t158), t178), t179), t180), t181), t186), t195), t215])
  let t217 = @tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), @tactics.eq_tac), t216)
  let t218 = @list.List([@tactics.use_then("positive", (x147 : @kernel.Thm) => @tactics.accept_tac(x147)), t217])
  let t254 = @list.List([@tactics.thenl(@tactics.then_tac(@theorems.intro_tac("positive period least"), @tactics.conj_tac), t218), t253])
  let t146 = @simp.rewrite_tac(@list.List([thm_store.get("minimal_period")]))
  let t255 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t146), @tactics.eq_tac), t254)
  thm_store.set("MINIMAL_PERIOD_DIVISIBILITY", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, minimal_period(f, n, x) == (0 < n && (∀ m : Num, periodic_point(f, m, x) == divides(n, m)))"), t255))
}

///|
/// MINIMAL_PERIOD_POS
fn step_14() -> Unit raise {
  let t256 = @simp.simp_tac(@list.List([thm_store.get("minimal_period")]))
  thm_store.set("MINIMAL_PERIOD_POS", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, minimal_period(f, n, x) → 0 < n"), t256))
}

///|
/// HAS_PERIOD_POS
fn step_15() -> Unit raise {
  let t261 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t263 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : A)"))(fn(x262 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t261(x262))
  }))
  let t257 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t264 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t257), t263)
  thm_store.set("HAS_PERIOD_POS", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, has_period(f, n) → 0 < n"), t264))
}

///|
/// MINIMAL_PERIOD_PERIODIC
fn step_16() -> Unit raise {
  let t265 = @simp.simp_tac(@list.List([thm_store.get("minimal_period")]))
  thm_store.set("MINIMAL_PERIOD_PERIODIC", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, minimal_period(f, n, x) → periodic_point(f, n, x)"), t265))
}

///|
/// MINIMAL_PERIOD_DIVIDES
fn step_17() -> Unit raise {
  let t266 = @simp.simp_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY")]))
  thm_store.set("MINIMAL_PERIOD_DIVIDES", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ m : Num, minimal_period(f, n, x) → periodic_point(f, m, x) == divides(n, m)"), t266))
}

///|
/// MINIMAL_PERIOD_ITERATE
fn step_18() -> Unit raise {
  let t361 = @simp.asm_rewrite_tac(@list.List([]))
  let t357 = @term_syntax.parse_term("(m : Num)")
  let t358 = @term_syntax.parse_term("(x : A)")
  let t359 = @term_syntax.parse_term("(n : Num)")
  let t360 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t359, t358, t357]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t356 = @tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITERATE"))
  let t362 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x353 : @kernel.Thm) => @tactics.label_tac("divides", x353)), t356), t360), t361)
  let t351 = @simp.asm_rewrite_tac(@list.List([]))
  let t347 = @term_syntax.parse_term("(m : Num)")
  let t348 = @term_syntax.parse_term("(x : A)")
  let t349 = @term_syntax.parse_term("(n : Num)")
  let t350 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t349, t348, t347]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t343 = @tactics.use_then("sameiterate", (x340 : @kernel.Thm) => @tactics.accept_tac(x340))
  let t339 = @tactics.disch_then(@tactics.match_mp_tac)
  let t344 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x338 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x337 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic {
      (@tactics.mp_tac)((fn(x336 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
        x336.0
      })(x337))
    })(@bool.eq_imp_rule(x338))
  }), t339), t343)
  let t329 = @tactics.use_then("minimal", (x326 : @kernel.Thm) => @tactics.accept_tac(x326))
  let t330 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t329)
  let t325 = @tactics.use_then("minimal", (x322 : @kernel.Thm) => @tactics.accept_tac(x322))
  let t321 = @tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC"))
  let t331 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITERATE")), t321), t325)
  let t319 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t332 = @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x320 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t319(x320))
  }), @int.arith_tac), t331, t330])
  let t345 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t332), t344])
  let t311 = @term_syntax.parse_term("(x : A)")
  let t312 = @term_syntax.parse_term("ITER((m : Num), (f : (A) -> A), (x : A))")
  let t313 = @term_syntax.parse_term("(k : Num)")
  let t314 = @term_syntax.parse_term("(n : Num)")
  let t315 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t314, t313, t312, t311]), thm_store.get("PERIODIC_POINTS_ITER_INJ")))
  let t346 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point")])), t315), @tactics.ants_tac), t345), @tactics.all_tac])
  let t310 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((f : (A) -> A), (m : Num), (x : A))"), (x307 : @kernel.Thm) => @tactics.label_tac("period", x307))
  let t302 = @simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))
  let t304 = @tactics.use_then("perioditerate", fn(x303 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t302(x303))
  })
  let t305 = @list.List([@tactics.then_tac(@tactics.use_then("commute", fn(x297 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x297
    @simp.rewrite_tac(@list.List([th]))
  }), t304), @tactics.all_tac])
  let t296 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((k : Num), (f : (A) -> A), ITER((m : Num), f, (x : A))) == ITER(k, f, x)"), (x293 : @kernel.Thm) => @tactics.label_tac("sameiterate", x293))
  let t290 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) + (m : Num) == m + k"), (x287 : @kernel.Thm) => @tactics.subst1_tac(x287))
  let t291 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER_ADD")])), t290), @list.List([@int.arith_tac, @tactics.refl_tac])), @tactics.all_tac])
  let t286 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((k : Num), (f : (A) -> A), ITER((m : Num), f, (x : A))) == ITER(m, f, ITER(k, f, x))"), (x283 : @kernel.Thm) => @tactics.label_tac("commute", x283))
  let t363 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then((x279 : @kernel.Thm) => @tactics.label_tac("perioditerate", x279)), t286), t291), t296), t305), t310), t346), t350), t351), t362])
  let t364 = @tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), @tactics.eq_tac), t363)
  let t276 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t365 = @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x277 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t276(x277))
  }), @int.arith_tac), t364])
  let t272 = @simp.rewrite_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY")]))
  let t271 = @tactics.disch_then((x268 : @kernel.Thm) => @tactics.label_tac("minimal", x268))
  let t366 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t271), t272), @tactics.conj_tac), t365)
  thm_store.set("MINIMAL_PERIOD_ITERATE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ k : Num, minimal_period(f, n, x) → minimal_period(f, n, ITER(k, f, x))"), t366))
}

///|
/// MINIMAL_PERIOD_ITER_INJ_LE
fn step_19() -> Unit raise {
  let t388 = @kernel.assume_rule(@term_syntax.parse_term("divides((n : Num), (j : Num) - (i : Num))"))
  let t389 = @tactics.mp_tac(@drule.match_mp(@int.thm("DIVIDES_LE"))(t388))
  let t386 = @simp.asm_rewrite_tac(@list.List([]))
  let t383 = @term_syntax.parse_term("(j : Num) - (i : Num)")
  let t384 = @term_syntax.parse_term("(x : A)")
  let t385 = @term_syntax.parse_term("(n : Num)")
  let t387 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t385, t384, t383]), thm_store.get("MINIMAL_PERIOD_DIVIDES"))), t386), @tactics.all_tac])
  let t382 = @tactics.subgoal_then(@term_syntax.parse_term("divides((n : Num), (j : Num) - (i : Num))"), (x379 : @kernel.Thm) => @tactics.assume_tac(x379))
  let t376 = @simp.asm_rewrite_tac(@list.List([]))
  let t377 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t376), @int.asm_arith_tac])
  let t375 = @simp.asm_rewrite_tac(@list.List([]))
  let t371 = @term_syntax.parse_term("(j : Num)")
  let t372 = @term_syntax.parse_term("(i : Num)")
  let t373 = @term_syntax.parse_term("(x : A)")
  let t374 = @term_syntax.parse_term("(n : Num)")
  let t378 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t374, t373, t372, t371]), thm_store.get("PERIODIC_POINT_ITER_EQ"))), t375), @tactics.conj_tac), t377), @tactics.all_tac])
  let t370 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((f : (A) -> A), (j : Num) - (i : Num), (x : A))"), (x367 : @kernel.Thm) => @tactics.assume_tac(x367))
  let t390 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t370), t378), t382), t387), t389), @int.asm_arith_tac)
  thm_store.set("MINIMAL_PERIOD_ITER_INJ_LE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ i : Num, ∀ j : Num, minimal_period(f, n, x) && i <= j && j < n && ITER(i, f, x) == ITER(j, f, x) → i == j"), t390))
}

///|
/// MINIMAL_PERIOD_ITER_INJ
fn step_20() -> Unit raise {
  let t411 = @tactics.then_tac(@tactics.disch_then((x408 : @kernel.Thm) => @tactics.subst1_tac(x408)), @tactics.refl_tac)
  let t404 = @simp.simp_tac(@list.List([]))
  let t403 = @simp.asm_rewrite_tac(@list.List([]))
  let t399 = @term_syntax.parse_term("(i : Num)")
  let t400 = @term_syntax.parse_term("(j : Num)")
  let t401 = @term_syntax.parse_term("(x : A)")
  let t402 = @term_syntax.parse_term("(n : Num)")
  let t405 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t402, t401, t400, t399]), thm_store.get("MINIMAL_PERIOD_ITER_INJ_LE"))), t403), @int.asm_arith_tac), t404])
  let t406 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(j : Num) == (i : Num)"), (x396 : @kernel.Thm) => @tactics.mp_tac(x396)), t405)
  let t395 = @simp.asm_rewrite_tac(@list.List([]))
  let t391 = @term_syntax.parse_term("(j : Num)")
  let t392 = @term_syntax.parse_term("(i : Num)")
  let t393 = @term_syntax.parse_term("(x : A)")
  let t394 = @term_syntax.parse_term("(n : Num)")
  let t407 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t394, t393, t392, t391]), thm_store.get("MINIMAL_PERIOD_ITER_INJ_LE"))), t395), t406])
  let t412 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) <= (j : Num)"))), t407), t411])
  let t413 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @tactics.eq_tac), t412)
  thm_store.set("MINIMAL_PERIOD_ITER_INJ", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ i : Num, ∀ j : Num, minimal_period(f, n, x) && i < n && j < n → (ITER(i, f, x) == ITER(j, f, x)) == (i == j)"), t413))
}

///|
/// MINIMAL_PERIOD_UNIQUE
fn step_21() -> Unit raise {
  let t414 = @meson.meson_tac(@list.List([@int.thm("DIVIDES_ANTISYM")]))
  let t415 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY")])), t414)
  thm_store.set("MINIMAL_PERIOD_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ m : Num, ∀ n : Num, ∀ x : A, minimal_period(f, m, x) && minimal_period(f, n, x) → m == n"), t415))
}

///|
/// PERIODIC_POINT_IMP_MINIMAL_PERIOD
fn step_22() -> Unit raise {
  let t438 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("periodic_point")), @prime.thm("DIVIDES_ZERO")]))
  let t435 = @term_syntax.parse_term("(m : Num)")
  let t439 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x437 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x436 : @kernel.Thm) => @bool.spec(t435, x436))(x437))
  }), t438), @int.asm_arith_tac), @int.asm_arith_tac])
  let t440 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t439)
  let t431 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("periodic_point"))]))
  let t428 = @term_syntax.parse_term("(m : Num)")
  let t441 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x430 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x429 : @kernel.Thm) => @bool.spec(t428, x429))(x430))
  }), t431), t440])
  let t424 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY"), thm_store.get("periodic_point")]))
  let t423 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t420 = @term_syntax.parse_term("(n : Num)")
  let t422 = @tactics.disch_then((x421 : @kernel.Thm) => @tactics.x_choose_tac(t420, x421))
  let t419 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t416 = @term_syntax.parse_term("(x : A)")
  let t417 = @term_syntax.parse_term("(f : (A) -> A)")
  let t418 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(op_eq : (A, A) -> Bool)"), t417, t416]), @iter.thm("ORDER_EXISTENCE_ITER")))
  let t442 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t418), @tactics.ants_tac), t419), t422), t423), t424), @tactics.conj_tac), t441)
  thm_store.set("PERIODIC_POINT_IMP_MINIMAL_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ x : A, ∀ m : Num, 0 < m && periodic_point(f, m, x) → (∃ n : Num, divides(n, m) && minimal_period(f, n, x))"), t442))
}

///|
/// MINIMAL_PERIOD_ITER
fn step_23() -> Unit raise {
  let t471 = @simp.rewrite_tac(@list.List([@prime.thm("DIVIDES_LMUL_GCD"), @arith.thm("MULT_SYM")]))
  let t469 = @tactics.disch_then(fn(x464 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x464
    @simp.gen_rewrite_tac(fn(x466 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s467 = @equal.rand_conv(x466)
      fn(x468 : @kernel.Term) -> @kernel.Thm raise {
        s467(x468)
      }
    }, @list.List([th]))
  })
  let t470 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t469])
  let t461 = @term_syntax.parse_term("(m : Num)")
  let t462 = @term_syntax.parse_term("gcd(((n : Num), (k : Num)))")
  let t463 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t462, t461]), @int.thm("DIVIDES_DIV_DIVIDES")))
  let t460 = @simp.asm_rewrite_tac(@list.List([]))
  let t472 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t460), t463), @tactics.ants_tac), t470), t471)
  let t459 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t458 = @tactics.undisch_tac(@term_syntax.parse_term("DIV((n : Num), gcd((n, (k : Num)))) * gcd((n, k)) == n"))
  let t457 = @simp.asm_rewrite_tac(@list.List([]))
  let t473 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("DIV((n : Num), gcd((n, (k : Num)))) == 0")), t457), t458), t459), @int.asm_arith_tac), t472])
  let t456 = @list.List([@simp.asm_rewrite_tac(@list.List([@equal.gsym(@int.thm("DIVIDES_DIV_MULT"))])), @tactics.all_tac])
  let t455 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((n : Num), gcd((n, (k : Num)))) * gcd((n, k)) == n"), (x452 : @kernel.Thm) => @tactics.assume_tac(x452))
  let t451 = @list.List([@meson.meson_tac(@list.List([@prime.thm("DIVIDES_GCD"), @prime.thm("DIVIDES_REFL")])), @tactics.all_tac])
  let t450 = @tactics.subgoal_then(@term_syntax.parse_term("divides(gcd(((n : Num), (k : Num))), n)"), (x447 : @kernel.Thm) => @tactics.assume_tac(x447))
  let t444 = @simp.rewrite_rule(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY")]))
  let t446 = @tactics.first_x_assum(fn(x445 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(t444(x445))
  })
  let t443 = @simp.rewrite_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY"), thm_store.get("PERIODIC_POINT_ITER")]))
  let t474 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t443), t446), t450), t451), t455), t456), @tactics.conj_tac), t473)
  thm_store.set("MINIMAL_PERIOD_ITER", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ k : Num, minimal_period(f, n, x) → minimal_period(ITER(k, f), DIV(n, gcd((n, k))), x)"), t474))
}

///|
/// HAS_PERIOD_ITER
fn step_24() -> Unit raise {
  let t475 = @meson.meson_tac(@list.List([thm_store.get("MINIMAL_PERIOD_ITER")]))
  let t476 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_period")])), t475)
  thm_store.set("HAS_PERIOD_ITER", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ k : Num, has_period(f, n) → has_period(ITER(k, f), DIV(n, gcd((n, k))))"), t476))
}

///|
/// DIVIDES_NOT_SUB
fn step_25() -> Unit raise {
  let t500 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t502 = @tactics.use_then("difference", fn(x501 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t500(x501))
  })
  let t496 = @tactics.use_then("subtract", fn(x494 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x494
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th])))
  })
  let t493 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) - (m - (r : Num)) == r"), (x490 : @kernel.Thm) => @tactics.label_tac("subtract", x490))
  let t487 = @simp.asm_rewrite_tac(@list.List([]))
  let t488 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@prime.thm("DIVIDES_SUB")), t487), @tactics.all_tac])
  let t486 = @tactics.subgoal_then(@term_syntax.parse_term("divides((d : Num), (m : Num) - (m - (r : Num)))"), (x483 : @kernel.Thm) => @tactics.label_tac("difference", x483))
  let t481 = @tactics.disch_then((x478 : @kernel.Thm) => @tactics.label_tac("subdivides", x478))
  let t503 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t481), t486), t488), t493), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t496), t502), @int.asm_arith_tac)
  thm_store.set("DIVIDES_NOT_SUB", @tactics.prove(@term_syntax.parse_term("∀ d : Num, ∀ m : Num, ∀ r : Num, divides(d, m) && 0 < r && r < d && r <= m → !divides(d, m - r)"), t503))
}

///|
/// SUB_NOT_DIVIDES
fn step_26() -> Unit raise {
  let t512 = @simp.rewrite_tac(@list.List([@prime.thm("DIVIDES_REFL")]))
  let t513 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t512])
  let t509 = @term_syntax.parse_term("(r : Num)")
  let t510 = @term_syntax.parse_term("(m : Num)")
  let t511 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num) - (r : Num)"), t510, t509]), thm_store.get("DIVIDES_NOT_SUB")))
  let t508 = @tactics.disch_then((x505 : @kernel.Thm) => @tactics.label_tac("divides", x505))
  let t514 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t508), t511), @tactics.ants_tac), t513)
  thm_store.set("SUB_NOT_DIVIDES", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ r : Num, 0 < r && 2 * r < m → !divides(m - r, m)"), t514))
}

///|
/// MINIMAL_PERIOD_ORBIT_CARD
fn step_27() -> Unit raise {
  let t527 = @simp.rewrite_tac(@list.List([@sets.thm("CARD_NUMSEG_LT")]))
  let t525 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT")]))
  let t524 = @simp.asm_rewrite_tac(@list.List([]))
  let t519 = @term_syntax.parse_term("(j : Num)")
  let t520 = @term_syntax.parse_term("(i : Num)")
  let t521 = @term_syntax.parse_term("(x : A)")
  let t522 = @term_syntax.parse_term("(n : Num)")
  let t523 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t522, t521, t520, t519]), thm_store.get("MINIMAL_PERIOD_ITER_INJ")))
  let t518 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t517 = @term_syntax.parse_term("(j : Num)")
  let t526 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t517])), t518), @tactics.strip_tac), t523), t524), t525])
  let t528 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ")), @tactics.conj_tac), t526), t527])
  let t515 = @term_syntax.parse_term("CARD({(i : Num) | i < (n : Num)})")
  let t516 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t515)
  let t529 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t516), @tactics.conj_tac), t528)
  thm_store.set("MINIMAL_PERIOD_ORBIT_CARD", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, minimal_period(f, n, x) → CARD(IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n})) == n"), t529))
}

///|
/// MINIMAL_PERIOD_ORBIT_IMAGE
fn step_28() -> Unit raise {
  let t599 = @tactics.use_then("index", (x596 : @kernel.Thm) => @tactics.accept_tac(x596))
  let t600 = @list.List([@tactics.use_then("step", (x593 : @kernel.Thm) => @tactics.accept_tac(x593)), t599])
  let t592 = @tactics.exists_tac(@term_syntax.parse_term("MOD(SUC((i : Num)), (n : Num))"))
  let t590 = @tactics.use_then("reduce", (x587 : @kernel.Thm) => @tactics.accept_tac(x587))
  let t591 = @list.List([@tactics.then_tac(@simp.gen_rewrite_tac(fn(x584 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s585 = @equal.land_conv(x584)
    fn(x586 : @kernel.Term) -> @kernel.Thm raise {
      s585(x586)
    }
  }, @list.List([@equal.gsym(@bool.conjunct2(@iter.thm("ITER")))])), t590), @tactics.all_tac])
  let t583 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (A) -> A)(ITER((i : Num), f, (x : A))) == ITER(MOD(SUC(i), (n : Num)), f, x)"), (x580 : @kernel.Thm) => @tactics.label_tac("step", x580))
  let t578 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MOD_LT_EQ_LT")])), @int.asm_arith_tac), @tactics.all_tac])
  let t577 = @tactics.subgoal_then(@term_syntax.parse_term("MOD(SUC((i : Num)), (n : Num)) < n"), (x574 : @kernel.Thm) => @tactics.label_tac("index", x574))
  let t571 = @simp.asm_rewrite_tac(@list.List([]))
  let t572 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIODIC_POINT_ITER_MOD")), t571), @tactics.all_tac])
  let t570 = @tactics.subgoal_then(@term_syntax.parse_term("ITER(SUC((i : Num)), (f : (A) -> A), (x : A)) == ITER(MOD(SUC(i), (n : Num)), f, x)"), (x567 : @kernel.Thm) => @tactics.label_tac("reduce", x567))
  let t564 = @tactics.use_then("minimal", (x561 : @kernel.Thm) => @tactics.accept_tac(x561))
  let t565 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t564), @tactics.all_tac])
  let t560 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((f : (A) -> A), (n : Num), (x : A))"), (x557 : @kernel.Thm) => @tactics.assume_tac(x557))
  let t554 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t556 = @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x555 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t554(x555))
  }), @int.arith_tac), @tactics.all_tac])
  let t550 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (n : Num)"), (x547 : @kernel.Thm) => @tactics.assume_tac(x547))
  let t545 = @tactics.conjuncts_then2((x539 : @kernel.Thm) => @tactics.subst_all_tac(x539), (x542 : @kernel.Thm) => @tactics.assume_tac(x542))
  let t546 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(t545))
  let t538 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t537 = @tactics.disch_then(@tactics.conjuncts_then2((x531 : @kernel.Thm) => @tactics.label_tac("minimal", x531), (x534 : @kernel.Thm) => @tactics.mp_tac(x534)))
  let t601 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t537), t538), t546), t550), t556), t560), t565), t570), t572), t577), t578), t583), t591), t592), @tactics.conj_tac), t600)
  thm_store.set("MINIMAL_PERIOD_ORBIT_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ y : A, minimal_period(f, n, x) && IN(y, IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n})) → IN(f(y), IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n}))"), t601))
}

///|
/// MINIMAL_PERIOD_ORBIT_MINIMAL
fn step_29() -> Unit raise {
  let t623 = @tactics.use_then("minimal", (x620 : @kernel.Thm) => @tactics.accept_tac(x620))
  let t619 = @tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_ITERATE"))
  let t617 = @tactics.conjuncts_then2((x611 : @kernel.Thm) => @tactics.subst_all_tac(x611), (x614 : @kernel.Thm) => @tactics.assume_tac(x614))
  let t618 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(t617))
  let t610 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t609 = @tactics.disch_then(@tactics.conjuncts_then2((x603 : @kernel.Thm) => @tactics.label_tac("minimal", x603), (x606 : @kernel.Thm) => @tactics.mp_tac(x606)))
  let t624 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t609), t610), t618), t619), t623)
  thm_store.set("MINIMAL_PERIOD_ORBIT_MINIMAL", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ n : Num, ∀ x : A, ∀ y : A, minimal_period(f, n, x) && IN(y, IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n})) → minimal_period(f, n, y)"), t624))
}

///|
/// MINIMAL_PERIOD_ORDERED_ORBIT
fn step_30() -> Unit raise {
  let t662 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac)])
  let t661 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) - 1 + 1 == k"), (x658 : @kernel.Thm) => @tactics.subst1_tac(x658))
  let t657 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) - 1"))
  let t663 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac)), t657), t661), t662)
  let t656 = @simp.asm_rewrite_tac(@list.List([]))
  let t655 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) + 1"))
  let t664 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac)), t655), t656), @int.asm_arith_tac), t663])
  let t654 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t653 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]))
  let t665 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t653), t654), @tactics.eq_tac), t664)
  let t652 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t651 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t650 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t649 = @term_syntax.parse_term("(j : Num)")
  let t666 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t649])), @tactics.strip_tac), @tactics.beta_tac), t650), t651), t652), @int.asm_arith_tac), t665])
  let t648 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (g : (Num) -> Real)(i + 1)"))
  let t647 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Num) -> Real)"))(@tactics.strip_assume_tac))
  let t646 = @simp.asm_rewrite_tac(@list.List([]))
  let t641 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t642 = @list.List([@term_syntax.parse_term("(n : Num)"), t641])
  let t645 = @tactics.disch_then(fn(x644 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x643 : @kernel.Thm) => @bool.specl(t642, x643))(x644))
  })
  let t637 = @list.List([@meson.meson_tac(@list.List([@realax.thm("REAL_LE_TRANS"), @realax.thm("REAL_LE_ANTISYM")])), @tactics.all_tac])
  let t636 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("real_le"), @iterate.thm("TOPOLOGICAL_SORT")))
  let t632 = @simp.asm_rewrite_tac(@list.List([]))
  let t633 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_ORBIT_CARD")), t632)
  let t631 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT")]))
  let t634 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_IMAGE")), t631), t633])
  let t630 = @simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t635 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("s"), t630), @tactics.conj_tac), t634), @tactics.all_tac])
  let t629 = @tactics.subgoal_then(@term_syntax.parse_term("HAS_SIZE((s : (Real) -> Bool), (n : Num))"), (x626 : @kernel.Thm) => @tactics.assume_tac(x626))
  let t625 = @simp.abbrev_tac(@term_syntax.parse_term("(s : (Real) -> Bool) == IMAGE((i : Num) => ITER(i, (f : (Real) -> Real), (x : Real)), {(i : Num) | i < (n : Num)})"))
  let t667 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t625), t629), t635), t636), @tactics.ants_tac), t637), t645), t646), t647), t648), @tactics.conj_tac), t666)
  thm_store.set("MINIMAL_PERIOD_ORDERED_ORBIT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ x : Real, minimal_period(f, n, x) → (∃ z : (Num) -> Real, (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && IMAGE(z, {(i : Num) | i < n}) == IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n}))"), t667))
}

///|
/// FINITE_STRICTLY_INCREASING_INJ
fn step_31() -> Unit raise {
  let t690 = @tactics.then_tac(@tactics.disch_then((x687 : @kernel.Thm) => @tactics.subst1_tac(x687)), @tactics.refl_tac)
  let t681 = @term_syntax.parse_term("(i : Num)")
  let t682 = @list.List([@term_syntax.parse_term("(j : Num)"), t681])
  let t685 = @tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x684 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x683 : @kernel.Thm) => @bool.specl(t682, x683))(x684))
  }), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @calc_rat.asm_real_arith_tac]))
  let t677 = @simp.asm_rewrite_tac(@list.List([]))
  let t673 = @term_syntax.parse_term("(j : Num)")
  let t674 = @list.List([@term_syntax.parse_term("(i : Num)"), t673])
  let t686 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x676 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x675 : @kernel.Thm) => @bool.specl(t674, x675))(x676))
  }), t677), @calc_rat.asm_real_arith_tac), t685])
  let t669 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t668 = @simp.asm_rewrite_tac(@list.List([]))
  let t691 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))), t668), t669), t686), t690])
  let t692 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @tactics.eq_tac), t691)
  thm_store.set("FINITE_STRICTLY_INCREASING_INJ", @tactics.prove(@term_syntax.parse_term("∀ z : (Num) -> Real, ∀ n : Num, ∀ i : Num, ∀ j : Num, (∀ r : Num, ∀ s : Num, r < s && s < n → z(r) < z(s)) && i < n && j < n → (z(i) == z(j)) == (i == j)"), t692))
}

///|
/// MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION
fn step_32() -> Unit raise {
  let t742 = @simp.simp_tac(@list.List([]))
  let t743 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x741 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@class.select_rule(x741))
  }), @tactics.beta_tac), t742)
  let t737 = @simp.asm_rewrite_tac(@list.List([]))
  let t736 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num)"))
  let t735 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(@tactics.strip_assume_tac))
  let t734 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t733 = @tactics.use_then("enum", fn(x726 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x726
    let t731 = @simp.rewrite_rule(@list.List([@equal.gsym(th_1)]))
    @tactics.use_then("fzi", fn(x732 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(t731(x732))
    })
  })
  let t723 = @tactics.use_then("zi", (x720 : @kernel.Thm) => @tactics.accept_tac(x720))
  let t724 = @list.List([@tactics.use_then("minimal", (x717 : @kernel.Thm) => @tactics.accept_tac(x717)), t723])
  let t725 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_ORBIT_IMAGE")), @tactics.conj_tac), t724), @tactics.all_tac])
  let t716 = @tactics.subgoal_then(@term_syntax.parse_term("IN((f : (Real) -> Real)((z : (Num) -> Real)((i : Num))), IMAGE((k : Num) => ITER(k, f, (x : Real)), {(k : Num) | k < (n : Num)}))"), (x713 : @kernel.Thm) => @tactics.label_tac("fzi", x713))
  let t710 = @simp.asm_rewrite_tac(@list.List([]))
  let t709 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t708 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t711 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("enum", fn(x706 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x706
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  }), t708), t709), t710), @tactics.all_tac])
  let t744 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((z : (Num) -> Real)((i : Num)), IMAGE((k : Num) => ITER(k, (f : (Real) -> Real), (x : Real)), {(k : Num) | k < (n : Num)}))"), (x703 : @kernel.Thm) => @tactics.label_tac("zi", x703)), t711), t716), t725), t733), t734), t735), t736), t737), t743])
  let t701 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : Num, j < (n : Num) && (f : (Real) -> Real)((z : (Num) -> Real)((i : Num))) == z(j)"), (x698 : @kernel.Thm) => @tactics.mp_tac(x698))
  let t697 = @simp.expand_tac("p")
  let t696 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t695 = @tactics.exists_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t694 = @simp.abbrev_tac(@term_syntax.parse_term("(p : (Num) -> Num) == ((i : Num) => select((j : Num) => j < (n : Num) && (f : (Real) -> Real)((z : (Num) -> Real)(i)) == z(j)))"))
  let t693 = @theorems.intro_tac("minimal enum")
  let t745 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t693), t694), t695), t696), @tactics.disch_tac), t697), @tactics.beta_tac), t701), t744)
  thm_store.set("MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ x : Real, ∀ z : (Num) -> Real, minimal_period(f, n, x) && IMAGE(z, {(i : Num) | i < n}) == IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n}) → (∃ p : (Num) -> Num, ∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i)))"), t745))
}

///|
/// FINITE_ORBIT_TRANSITION_ITER
fn step_33() -> Unit raise {
  let t780 = @simp.asm_rewrite_tac(@list.List([]))
  let t781 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), @trivia.thm("o_THM")])), t780)
  let t782 = @list.List([@simp.asm_rewrite_tac(@list.List([@iter.thm("ITER"), @trivia.thm("o_THM")])), t781])
  let t779 = @theorems.intro_tac("nextbound step")
  let t778 = @list.List([@tactics.use_then("iterbound", (x775 : @kernel.Thm) => @tactics.accept_tac(x775)), @tactics.all_tac])
  let t771 = @term_syntax.parse_term("ITER((k : Num), (p : (Num) -> Num), (i : Num))")
  let t774 = @tactics.use_then("transition", fn(x773 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x772 : @kernel.Thm) => @bool.spec(t771, x772))(x773))
  })
  let t767 = @theorems.intro_tac("iterbound iterate")
  let t766 = @list.List([@tactics.use_then("ibound", (x763 : @kernel.Thm) => @tactics.accept_tac(x763)), @tactics.all_tac])
  let t759 = @term_syntax.parse_term("(i : Num)")
  let t762 = @tactics.first_x_assum(fn(x761 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x760 : @kernel.Thm) => @bool.spec(t759, x760))(x761))
  })
  let t755 = @tactics.disch_then((x752 : @kernel.Thm) => @tactics.label_tac("ibound", x752))
  let t783 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t755), t762), @tactics.ants_tac), t766), t767), t774), @tactics.ants_tac), t778), t779), @tactics.conj_tac), t782)
  let t784 = @list.List([@simp.simp_tac(@list.List([@iter.thm("ITER"), @trivia.thm("I_THM")])), t783])
  let t750 = @tactics.disch_then((x747 : @kernel.Thm) => @tactics.label_tac("transition", x747))
  let t785 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t750), @nums.induct_tac), t784)
  thm_store.set("FINITE_ORBIT_TRANSITION_ITER", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ z : (Num) -> A, ∀ p : (Num) -> Num, ∀ n : Num, (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) → (∀ k : Num, ∀ i : Num, i < n → ITER(k, p, i) < n && ITER(k, f, z(i)) == z(ITER(k, p, i)))"), t785))
}

///|
/// MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION_MINIMAL
fn step_34() -> Unit raise {
  let t869 = @meson.asm_meson_tac(@list.List([]))
  let t868 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t864 = @term_syntax.parse_term("(m : Num)")
  let t865 = @term_syntax.parse_term("(z : (Num) -> Real)((i : Num))")
  let t866 = @term_syntax.parse_term("(n : Num)")
  let t867 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t866, t865, t864]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t862 = @tactics.disch_then((x859 : @kernel.Thm) => @tactics.label_tac("zinj", x859))
  let t855 = @tactics.use_then("ibound", (x852 : @kernel.Thm) => @tactics.accept_tac(x852))
  let t856 = @tactics.use_then("iterbound", (x849 : @kernel.Thm) => @tactics.accept_tac(x849))
  let t857 = @list.List([@tactics.use_then("ordered", (x846 : @kernel.Thm) => @tactics.accept_tac(x846)), t856, t855])
  let t863 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t857), t862])
  let t842 = @term_syntax.parse_term("(i : Num)")
  let t843 = @term_syntax.parse_term("ITER((m : Num), (p : (Num) -> Num), (i : Num))")
  let t844 = @term_syntax.parse_term("(n : Num)")
  let t845 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : (Num) -> Real)"), t844, t843, t842]), thm_store.get("FINITE_STRICTLY_INCREASING_INJ")))
  let t840 = @theorems.intro_tac("iterbound iterate")
  let t841 = @list.List([@tactics.use_then("ibound", (x837 : @kernel.Thm) => @tactics.accept_tac(x837)), t840])
  let t831 = @term_syntax.parse_term("(i : Num)")
  let t832 = @list.List([@term_syntax.parse_term("(m : Num)"), t831])
  let t835 = @tactics.disch_then(fn(x834 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x833 : @kernel.Thm) => @bool.specl(t832, x833))(x834))
  })
  let t836 = @list.List([@tactics.use_then("transition", (x825 : @kernel.Thm) => @tactics.accept_tac(x825)), t835])
  let t821 = @term_syntax.parse_term("(n : Num)")
  let t822 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t823 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t824 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t823, t822, t821]), thm_store.get("FINITE_ORBIT_TRANSITION_ITER")))
  let t820 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t870 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t820), t824), @tactics.ants_tac), t836), @tactics.ants_tac), t841), t845), @tactics.ants_tac), t863), t867), t868), t869)
  let t818 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t871 = @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x819 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t818(x819))
  }), @int.arith_tac), t870])
  let t814 = @simp.rewrite_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY")]))
  let t812 = @simp.asm_rewrite_tac(@list.List([]))
  let t809 = @term_syntax.parse_term("(z : (Num) -> Real)((i : Num))")
  let t810 = @term_syntax.parse_term("(x : Real)")
  let t811 = @term_syntax.parse_term("(n : Num)")
  let t813 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t811, t810, t809]), thm_store.get("MINIMAL_PERIOD_ORBIT_MINIMAL"))), t812), @tactics.all_tac])
  let t808 = @tactics.subgoal_then(@term_syntax.parse_term("minimal_period((f : (Real) -> Real), (n : Num), (z : (Num) -> Real)((i : Num)))"), (x805 : @kernel.Thm) => @tactics.label_tac("pointminimal", x805))
  let t802 = @simp.asm_rewrite_tac(@list.List([]))
  let t801 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t800 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t803 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("enum", fn(x798 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x798
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  }), t800), t801), t802), @tactics.all_tac])
  let t797 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : (Num) -> Real)((i : Num)), IMAGE((k : Num) => ITER(k, (f : (Real) -> Real), (x : Real)), {(k : Num) | k < (n : Num)}))"), (x794 : @kernel.Thm) => @tactics.label_tac("zi", x794))
  let t792 = @tactics.disch_then((x789 : @kernel.Thm) => @tactics.label_tac("ibound", x789))
  let t787 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t786 = @theorems.intro_tac("minimal ordered enum transition")
  let t872 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t786), t787), t792), t797), t803), t808), t813), t814), @tactics.conj_tac), t871)
  thm_store.set("MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION_MINIMAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ x : Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, minimal_period(f, n, x) && (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && IMAGE(z, {(i : Num) | i < n}) == IMAGE((i : Num) => ITER(i, f, x), {(i : Num) | i < n}) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) → (∀ i : Num, i < n → minimal_period(p, n, i))"), t872))
}

///|
/// adjacent_interval_cover
fn step_35() -> Unit raise {
  thm_store.set("adjacent_interval_cover", @pair.new_definition(@term_syntax.parse_term("(adjacent_interval_cover : ((Num) -> Num, Num, Num) -> Bool)((p : (Num) -> Num), (i : Num), (j : Num)) == (p(i) <= j && j + 1 <= p(i + 1) || p(i + 1) <= j && j + 1 <= p(i))")))
}

///|
/// ADJACENT_INTERVAL_COVER_BOUND
fn step_36() -> Unit raise {
  let t873 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), @int.arith_tac)
  thm_store.set("ADJACENT_INTERVAL_COVER_BOUND", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ∀ i : Num, ∀ j : Num, p(i) < n && p(i + 1) < n && adjacent_interval_cover(p, i, j) → j + 1 < n"), t873))
}

///|
/// ADJACENT_INTERVAL_COVER_MINMAX
fn step_37() -> Unit raise {
  let t874 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover"), @arith.thm("MIN"), @arith.thm("MAX")]))
  let t875 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t874), @class.cond_cases_tac), @int.asm_arith_tac)
  thm_store.set("ADJACENT_INTERVAL_COVER_MINMAX", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ i : Num, ∀ j : Num, adjacent_interval_cover(p, i, j) == (MIN(p(i), p(i + 1)) <= j && j < MAX(p(i), p(i + 1)))"), t875))
}

///|
/// ADJACENT_INTERVAL_COVER_CONVEX
fn step_38() -> Unit raise {
  let t876 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ADJACENT_INTERVAL_COVER_MINMAX")])), @int.arith_tac)
  thm_store.set("ADJACENT_INTERVAL_COVER_CONVEX", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ i : Num, ∀ j : Num, ∀ k : Num, ∀ l : Num, adjacent_interval_cover(p, i, j) && adjacent_interval_cover(p, i, k) && j <= l && l <= k → adjacent_interval_cover(p, i, l)"), t876))
}

///|
/// ADJACENT_INTERVAL_COVER_BETWEEN
fn step_39() -> Unit raise {
  let t941 = @simp.asm_rewrite_tac(@list.List([]))
  let t934 = @term_syntax.parse_term("(j : Num)")
  let t935 = @term_syntax.parse_term("(a : Num)")
  let t936 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t937 = @list.List([@term_syntax.parse_term("(d : Num)"), t936, t935, t934])
  let t940 = @tactics.use_then("induction", fn(x939 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x938 : @kernel.Thm) => @bool.specl(t937, x938))(x939))
  })
  let t933 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))((x930 : @kernel.Thm) => @tactics.subst_all_tac(x930)))
  let t928 = @kernel.assume_rule(@term_syntax.parse_term("(a : Num) < (b : Num)"))
  let t929 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([@arith.thm("LT_EXISTS")]))(t928))
  let t927 = @tactics.repeat_tac(@tactics.gen_tac)
  let t920 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover"), @arith.thm("ADD_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("(a : Num) + SUC((d : Num)) + 1 == a + SUC(SUC(d))"))]))
  let t919 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")])))
  let t921 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Num) + SUC((d : Num))")), t919), t920), @int.asm_arith_tac)
  let t917 = @simp.asm_rewrite_tac(@list.List([]))
  let t916 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t918 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac)), t916), t917), @int.asm_arith_tac)])
  let t911 = @term_syntax.parse_term("(j : Num)")
  let t912 = @term_syntax.parse_term("(a : Num)")
  let t913 = @list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t912, t911])
  let t922 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("IH", fn(x915 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x914 : @kernel.Thm) => @bool.specl(t913, x914))(x915))
  }), @tactics.ants_tac), t918), t921])
  let t923 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + SUC((d : Num))) <= (j : Num)")), t922)
  let t904 = @simp.asm_rewrite_tac(@list.List([]))
  let t903 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t905 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac)), t903), t904), @int.asm_arith_tac)])
  let t898 = @term_syntax.parse_term("(j : Num)")
  let t899 = @term_syntax.parse_term("(a : Num)")
  let t900 = @list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t899, t898])
  let t906 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("IH", fn(x902 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x901 : @kernel.Thm) => @bool.specl(t900, x901))(x902))
  }), @tactics.ants_tac), t905)
  let t894 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover"), @arith.thm("ADD_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("(a : Num) + SUC((d : Num)) + 1 == a + SUC(SUC(d))"))]))
  let t893 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")])))
  let t907 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Num) + SUC((d : Num))")), t893), t894), @int.asm_arith_tac), t906])
  let t924 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + SUC((d : Num))) <= (j : Num)")), t907), t923])
  let t892 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t889 = @term_syntax.parse_term("(j : Num)")
  let t890 = @term_syntax.parse_term("(a : Num)")
  let t891 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t890, t889]))
  let t925 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x886 : @kernel.Thm) => @tactics.label_tac("IH", x886)), t891), t892), t924)
  let t884 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover"), @arith.thm("ADD_CLAUSES")]))
  let t883 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num)"))
  let t881 = @term_syntax.parse_term("(j : Num)")
  let t882 = @term_syntax.parse_term("(a : Num)")
  let t926 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t882, t881])), @tactics.disch_tac), t883), t884), @int.asm_arith_tac), t925])), @tactics.all_tac])
  let t942 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ d : Num, ∀ p : (Num) -> Num, ∀ a : Num, ∀ j : Num, p(a) <= j && j < p(a + SUC(d)) || p(a + SUC(d)) <= j && j < p(a) → (∃ i : Num, a <= i && i < a + SUC(d) && adjacent_interval_cover(p, i, j))"), (x878 : @kernel.Thm) => @tactics.label_tac("induction", x878)), t926), t927), @tactics.strip_tac), t929), t933), t940), t941)
  thm_store.set("ADJACENT_INTERVAL_COVER_BETWEEN", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ a : Num, ∀ b : Num, ∀ j : Num, a < b && (p(a) <= j && j < p(b) || p(b) <= j && j < p(a)) → (∃ i : Num, a <= i && i < b && adjacent_interval_cover(p, i, j))"), t942))
}

///|
/// ADJACENT_INTERVAL_COVER_RANGE
fn step_40() -> Unit raise {
  let t981 = @simp.asm_rewrite_tac(@list.List([]))
  let t980 = @tactics.exists_tac(@term_syntax.parse_term("(h : Num)"))
  let t978 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t977 = @simp.asm_rewrite_tac(@list.List([]))
  let t979 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.disj1_tac), t977), t978])
  let t973 = @term_syntax.parse_term("(l : Num)")
  let t974 = @term_syntax.parse_term("(b : Num)")
  let t975 = @term_syntax.parse_term("(a : Num) + 1")
  let t976 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t975, t974, t973]), thm_store.get("ADJACENT_INTERVAL_COVER_BETWEEN")))
  let t971 = @list.List([@tactics.then_tac(@tactics.first_x_assum((x968 : @kernel.Thm) => @tactics.subst_all_tac(x968)), @int.asm_arith_tac), @int.asm_arith_tac])
  let t967 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == (a : Num) + 1"))
  let t966 = @list.List([@tactics.then_tac(@tactics.first_x_assum((x963 : @kernel.Thm) => @tactics.subst_all_tac(x963)), @int.asm_arith_tac), @tactics.all_tac])
  let t972 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == (a : Num)")), t966), t967), t971), @tactics.all_tac])
  let t962 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 1 < (b : Num)"), (x959 : @kernel.Thm) => @tactics.assume_tac(x959))
  let t957 = @simp.asm_rewrite_tac(@list.List([]))
  let t956 = @simp.rewrite_tac(@list.List([thm_store.get("ADJACENT_INTERVAL_COVER_MINMAX"), @arith.thm("MIN"), @arith.thm("MAX")]))
  let t955 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("!adjacent_interval_cover((p : (Num) -> Num), (b : Num), (l : Num))")))
  let t958 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (b : Num), (k : Num))"))), t955), t956), @class.cond_cases_tac), t957), @int.asm_arith_tac), @tactics.all_tac])
  let t954 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Num) < (p : (Num) -> Num)((b : Num)) && l < p(b + 1)"), @tactics.strip_assume_tac)
  let t952 = @simp.asm_rewrite_tac(@list.List([]))
  let t951 = @simp.rewrite_tac(@list.List([thm_store.get("ADJACENT_INTERVAL_COVER_MINMAX"), @arith.thm("MIN"), @arith.thm("MAX")]))
  let t950 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("!adjacent_interval_cover((p : (Num) -> Num), (a : Num), (l : Num))")))
  let t953 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (a : Num), (j : Num))"))), t950), t951), @class.cond_cases_tac), t952), @int.asm_arith_tac), @tactics.all_tac])
  let t949 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) <= (l : Num) && p(a + 1) <= l"), @tactics.strip_assume_tac)
  let t947 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t948 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(b : Num)")), t947), @tactics.all_tac])
  let t946 = @class.asm_cases_tac(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (b : Num), (l : Num))"))
  let t944 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t945 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Num)")), t944), @tactics.all_tac])
  let t943 = @class.asm_cases_tac(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (a : Num), (l : Num))"))
  let t982 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t943), t945), t946), t948), t949), t953), t954), t958), t962), t972), t976), @tactics.ants_tac), t979), t980), t981), @int.asm_arith_tac)
  thm_store.set("ADJACENT_INTERVAL_COVER_RANGE", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ a : Num, ∀ b : Num, ∀ j : Num, ∀ k : Num, ∀ l : Num, a <= b && adjacent_interval_cover(p, a, j) && adjacent_interval_cover(p, b, k) && j <= l && l <= k → (∃ h : Num, a <= h && h <= b && adjacent_interval_cover(p, h, l))"), t982))
}

///|
/// ADJACENT_INTERVAL_COVER_RANGE_REVERSE
fn step_41() -> Unit raise {
  let t1021 = @simp.asm_rewrite_tac(@list.List([]))
  let t1020 = @tactics.exists_tac(@term_syntax.parse_term("(h : Num)"))
  let t1018 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t1017 = @simp.asm_rewrite_tac(@list.List([]))
  let t1019 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.disj2_tac), t1017), t1018])
  let t1013 = @term_syntax.parse_term("(l : Num)")
  let t1014 = @term_syntax.parse_term("(b : Num)")
  let t1015 = @term_syntax.parse_term("(a : Num) + 1")
  let t1016 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1015, t1014, t1013]), thm_store.get("ADJACENT_INTERVAL_COVER_BETWEEN")))
  let t1011 = @list.List([@tactics.then_tac(@tactics.first_x_assum((x1008 : @kernel.Thm) => @tactics.subst_all_tac(x1008)), @int.asm_arith_tac), @int.asm_arith_tac])
  let t1007 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == (a : Num) + 1"))
  let t1006 = @list.List([@tactics.then_tac(@tactics.first_x_assum((x1003 : @kernel.Thm) => @tactics.subst_all_tac(x1003)), @int.asm_arith_tac), @tactics.all_tac])
  let t1012 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == (a : Num)")), t1006), t1007), t1011), @tactics.all_tac])
  let t1002 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 1 < (b : Num)"), (x999 : @kernel.Thm) => @tactics.assume_tac(x999))
  let t997 = @simp.asm_rewrite_tac(@list.List([]))
  let t996 = @simp.rewrite_tac(@list.List([thm_store.get("ADJACENT_INTERVAL_COVER_MINMAX"), @arith.thm("MIN"), @arith.thm("MAX")]))
  let t995 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("!adjacent_interval_cover((p : (Num) -> Num), (b : Num), (l : Num))")))
  let t998 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (b : Num), (k : Num))"))), t995), t996), @class.cond_cases_tac), t997), @int.asm_arith_tac), @tactics.all_tac])
  let t994 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((b : Num)) <= (l : Num) && p(b + 1) <= l"), @tactics.strip_assume_tac)
  let t992 = @simp.asm_rewrite_tac(@list.List([]))
  let t991 = @simp.rewrite_tac(@list.List([thm_store.get("ADJACENT_INTERVAL_COVER_MINMAX"), @arith.thm("MIN"), @arith.thm("MAX")]))
  let t990 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("!adjacent_interval_cover((p : (Num) -> Num), (a : Num), (l : Num))")))
  let t993 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (a : Num), (j : Num))"))), t990), t991), @class.cond_cases_tac), t992), @int.asm_arith_tac), @tactics.all_tac])
  let t989 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Num) < (p : (Num) -> Num)((a : Num)) && l < p(a + 1)"), @tactics.strip_assume_tac)
  let t987 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t988 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(b : Num)")), t987), @tactics.all_tac])
  let t986 = @class.asm_cases_tac(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (b : Num), (l : Num))"))
  let t984 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t985 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Num)")), t984), @tactics.all_tac])
  let t983 = @class.asm_cases_tac(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (a : Num), (l : Num))"))
  let t1022 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t983), t985), t986), t988), t989), t993), t994), t998), t1002), t1012), t1016), @tactics.ants_tac), t1019), t1020), t1021), @int.asm_arith_tac)
  thm_store.set("ADJACENT_INTERVAL_COVER_RANGE_REVERSE", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ a : Num, ∀ b : Num, ∀ j : Num, ∀ k : Num, ∀ l : Num, a <= b && adjacent_interval_cover(p, a, j) && adjacent_interval_cover(p, b, k) && k <= l && l <= j → (∃ h : Num, a <= h && h <= b && adjacent_interval_cover(p, h, l))"), t1022))
}

///|
/// adjacent_interval_reachable
fn step_42() -> Unit raise {
  let t1023 = @term_syntax.parse_term("(adjacent_interval_reachable : ((Num) -> Num, Num, Num, Num) -> Bool)((p : (Num) -> Num), 0, (i : Num), (j : Num)) == (j == i) && (∀ k : Num, adjacent_interval_reachable(p, SUC(k), i, j) == (∃ h : Num, adjacent_interval_reachable(p, k, i, h) && adjacent_interval_cover(p, h, j)))")
  thm_store.set("adjacent_interval_reachable", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t1023))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_1
fn step_43() -> Unit raise {
  let t1024 = @meson.meson_tac(@list.List([]))
  let t1025 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ONE"), thm_store.get("adjacent_interval_reachable")])), t1024)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_1", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ i : Num, ∀ j : Num, adjacent_interval_reachable(p, 1, i, j) == adjacent_interval_cover(p, i, j)"), t1025))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_BOUND
fn step_44() -> Unit raise {
  let t1061 = @tactics.use_then("cover", (x1058 : @kernel.Thm) => @tactics.accept_tac(x1058))
  let t1057 = @simp.asm_rewrite_tac(@list.List([]))
  let t1054 = @term_syntax.parse_term("(h : Num) + 1")
  let t1062 = @tactics.then_tac(@tactics.use_then("transition", fn(x1056 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1055 : @kernel.Thm) => @bool.spec(t1054, x1055))(x1056))
  }), t1057)
  let t1051 = @term_syntax.parse_term("(h : Num)")
  let t1063 = @list.List([@tactics.then_tac(@tactics.use_then("transition", fn(x1053 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1052 : @kernel.Thm) => @bool.spec(t1051, x1052))(x1053))
  }), @int.asm_arith_tac), t1062, t1061])
  let t1050 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1046 = @term_syntax.parse_term("(j : Num)")
  let t1047 = @term_syntax.parse_term("(h : Num)")
  let t1048 = @term_syntax.parse_term("(n : Num)")
  let t1049 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1048, t1047, t1046]), thm_store.get("ADJACENT_INTERVAL_COVER_BOUND")))
  let t1044 = @simp.asm_rewrite_tac(@list.List([]))
  let t1040 = @term_syntax.parse_term("(h : Num)")
  let t1041 = @list.List([@term_syntax.parse_term("(i : Num)"), t1040])
  let t1045 = @list.List([@tactics.then_tac(@tactics.use_then("IH", fn(x1043 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1042 : @kernel.Thm) => @bool.specl(t1041, x1042))(x1043))
  }), t1044), @tactics.all_tac])
  let t1039 = @tactics.subgoal_then(@term_syntax.parse_term("(h : Num) + 1 < (n : Num)"), (x1036 : @kernel.Thm) => @tactics.assume_tac(x1036))
  let t1035 = @theorems.intro_tac("transition ibound @h. path cover")
  let t1034 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1032 = @term_syntax.parse_term("(j : Num)")
  let t1033 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1032]))
  let t1064 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x1029 : @kernel.Thm) => @tactics.label_tac("IH", x1029)), t1033), t1034), t1035), t1039), t1045), t1049), t1050), t1063)
  let t1027 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1026 = @term_syntax.parse_term("(j : Num)")
  let t1065 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1026])), t1027), @int.arith_tac), t1064])
  let t1066 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t1065)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_BOUND", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ∀ k : Num, ∀ i : Num, ∀ j : Num, (∀ r : Num, r < n → p(r) < n) && i + 1 < n && adjacent_interval_reachable(p, k, i, j) → j + 1 < n"), t1066))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_PREPEND
fn step_45() -> Unit raise {
  let t1096 = @simp.asm_rewrite_tac(@list.List([]))
  let t1095 = @tactics.exists_tac(@term_syntax.parse_term("(l : Num)"))
  let t1094 = @simp.once_rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1092 = @simp.asm_rewrite_tac(@list.List([]))
  let t1087 = @term_syntax.parse_term("(l : Num)")
  let t1088 = @term_syntax.parse_term("(h : Num)")
  let t1089 = @list.List([@term_syntax.parse_term("(i : Num)"), t1088, t1087])
  let t1093 = @list.List([@tactics.then_tac(@tactics.use_then("IH", fn(x1091 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1090 : @kernel.Thm) => @bool.specl(t1089, x1090))(x1091))
  }), t1092), @tactics.all_tac])
  let t1086 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_reachable((p : (Num) -> Num), SUC((k : Num)), (i : Num), (l : Num))"), (x1083 : @kernel.Thm) => @tactics.assume_tac(x1083))
  let t1082 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : Num)"))(@tactics.strip_assume_tac))
  let t1079 = @simp.rewrite_rule(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1081 = @tactics.use_then("path", fn(x1080 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1079(x1080))
  })
  let t1075 = @theorems.intro_tac("first path")
  let t1072 = @term_syntax.parse_term("(j : Num)")
  let t1073 = @term_syntax.parse_term("(h : Num)")
  let t1074 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1073, t1072]))
  let t1097 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x1069 : @kernel.Thm) => @tactics.label_tac("IH", x1069)), t1074), t1075), t1081), t1082), t1086), t1093), t1094), t1095), t1096)
  let t1067 = @meson.meson_tac(@list.List([]))
  let t1098 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")])), t1067), t1097])
  let t1099 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1098)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_PREPEND", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ k : Num, ∀ i : Num, ∀ h : Num, ∀ j : Num, adjacent_interval_cover(p, i, h) && adjacent_interval_reachable(p, k, h, j) → adjacent_interval_reachable(p, SUC(k), i, j)"), t1099))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_TRANS
fn step_46() -> Unit raise {
  let t1130 = @simp.asm_rewrite_tac(@list.List([]))
  let t1129 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t1128 = @simp.once_rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1127 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")]))
  let t1125 = @simp.asm_rewrite_tac(@list.List([]))
  let t1120 = @term_syntax.parse_term("(m : Num)")
  let t1121 = @term_syntax.parse_term("(j : Num)")
  let t1122 = @list.List([@term_syntax.parse_term("(i : Num)"), t1121, t1120])
  let t1126 = @list.List([@tactics.then_tac(@tactics.use_then("IH", fn(x1124 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1123 : @kernel.Thm) => @bool.specl(t1122, x1123))(x1124))
  }), t1125), @tactics.all_tac])
  let t1119 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_reachable((p : (Num) -> Num), (k : Num) + (l : Num), (i : Num), (m : Num))"), (x1116 : @kernel.Thm) => @tactics.assume_tac(x1116))
  let t1115 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(@tactics.strip_assume_tac))
  let t1112 = @simp.rewrite_rule(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1114 = @tactics.use_then("path", fn(x1113 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1112(x1113))
  })
  let t1108 = @theorems.intro_tac("first path")
  let t1105 = @term_syntax.parse_term("(h : Num)")
  let t1106 = @term_syntax.parse_term("(j : Num)")
  let t1107 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1106, t1105]))
  let t1131 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x1102 : @kernel.Thm) => @tactics.label_tac("IH", x1102)), t1107), t1108), t1114), t1115), t1119), t1126), t1127), t1128), t1129), t1130)
  let t1100 = @meson.meson_tac(@list.List([]))
  let t1132 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), thm_store.get("adjacent_interval_reachable")])), t1100), t1131])
  let t1133 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t1132)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_TRANS", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ k : Num, ∀ l : Num, ∀ i : Num, ∀ j : Num, ∀ h : Num, adjacent_interval_reachable(p, k, i, j) && adjacent_interval_reachable(p, l, j, h) → adjacent_interval_reachable(p, k + l, i, h)"), t1133))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_SELF
fn step_47() -> Unit raise {
  let t1139 = @simp.asm_rewrite_tac(@list.List([]))
  let t1134 = @term_syntax.parse_term("(j : Num)")
  let t1135 = @term_syntax.parse_term("(i : Num)")
  let t1136 = @term_syntax.parse_term("(i : Num)")
  let t1137 = @term_syntax.parse_term("(k : Num)")
  let t1138 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1137, t1136, t1135, t1134]), thm_store.get("ADJACENT_INTERVAL_REACHABLE_PREPEND")))
  let t1140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1138), t1139)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_SELF", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ k : Num, ∀ i : Num, ∀ j : Num, adjacent_interval_cover(p, i, i) && adjacent_interval_reachable(p, k, i, j) → adjacent_interval_reachable(p, SUC(k), i, j)"), t1140))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_CONVEX
fn step_48() -> Unit raise {
  let t1208 = @simp.asm_rewrite_tac(@list.List([]))
  let t1207 = @tactics.exists_tac(@term_syntax.parse_term("(h : Num)"))
  let t1206 = @simp.once_rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1204 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t1200 = @simp.asm_rewrite_tac(@list.List([]))
  let t1199 = @simp.asm_rewrite_tac(@list.List([]))
  let t1193 = @term_syntax.parse_term("(h : Num)")
  let t1194 = @term_syntax.parse_term("(a : Num)")
  let t1195 = @term_syntax.parse_term("(b : Num)")
  let t1196 = @list.List([@term_syntax.parse_term("(i : Num)"), t1195, t1194, t1193])
  let t1201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("IH", fn(x1198 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1197 : @kernel.Thm) => @bool.specl(t1196, x1197))(x1198))
  }), t1199), @int.asm_arith_tac), t1200])
  let t1192 = @tactics.exists_tac(@term_syntax.parse_term("(h : Num)"))
  let t1190 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t1191 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t1190])
  let t1185 = @term_syntax.parse_term("(m : Num)")
  let t1186 = @term_syntax.parse_term("(j : Num)")
  let t1187 = @term_syntax.parse_term("(l : Num)")
  let t1188 = @term_syntax.parse_term("(a : Num)")
  let t1189 = @term_syntax.parse_term("(b : Num)")
  let t1202 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1189, t1188, t1187, t1186, t1185]), thm_store.get("ADJACENT_INTERVAL_COVER_RANGE_REVERSE"))), @tactics.ants_tac), t1191), t1192), @tactics.conj_tac), t1201)
  let t1183 = @simp.asm_rewrite_tac(@list.List([]))
  let t1182 = @simp.asm_rewrite_tac(@list.List([]))
  let t1176 = @term_syntax.parse_term("(h : Num)")
  let t1177 = @term_syntax.parse_term("(b : Num)")
  let t1178 = @term_syntax.parse_term("(a : Num)")
  let t1179 = @list.List([@term_syntax.parse_term("(i : Num)"), t1178, t1177, t1176])
  let t1184 = @list.List([@tactics.then_tac(@tactics.use_then("IH", fn(x1181 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1180 : @kernel.Thm) => @bool.specl(t1179, x1180))(x1181))
  }), t1182), t1183])
  let t1175 = @tactics.exists_tac(@term_syntax.parse_term("(h : Num)"))
  let t1173 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t1174 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1173])
  let t1168 = @term_syntax.parse_term("(m : Num)")
  let t1169 = @term_syntax.parse_term("(l : Num)")
  let t1170 = @term_syntax.parse_term("(j : Num)")
  let t1171 = @term_syntax.parse_term("(b : Num)")
  let t1172 = @term_syntax.parse_term("(a : Num)")
  let t1203 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1172, t1171, t1170, t1169, t1168]), thm_store.get("ADJACENT_INTERVAL_COVER_RANGE"))), @tactics.ants_tac), t1174), t1175), @tactics.conj_tac), t1184), t1202])
  let t1205 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(a : Num) <= (b : Num)")), t1203), t1204])
  let t1167 = @tactics.subgoal_then(@term_syntax.parse_term("∃ h : Num, adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h) && adjacent_interval_cover(p, h, (m : Num))"), (x1164 : @kernel.Thm) => @tactics.mp_tac(x1164))
  let t1163 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Num)"))(@tactics.strip_assume_tac))
  let t1160 = @simp.rewrite_rule(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1162 = @tactics.use_then("pathl", fn(x1161 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1160(x1161))
  })
  let t1156 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(@tactics.strip_assume_tac))
  let t1153 = @simp.rewrite_rule(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1155 = @tactics.use_then("pathj", fn(x1154 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1153(x1154))
  })
  let t1149 = @theorems.intro_tac("pathj pathl jm ml")
  let t1145 = @term_syntax.parse_term("(m : Num)")
  let t1146 = @term_syntax.parse_term("(l : Num)")
  let t1147 = @term_syntax.parse_term("(j : Num)")
  let t1148 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1147, t1146, t1145]))
  let t1209 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x1142 : @kernel.Thm) => @tactics.label_tac("IH", x1142)), t1148), t1149), t1155), t1156), t1162), t1163), t1167), t1205), t1206), t1207), t1208)
  let t1210 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")])), @int.arith_tac), t1209])
  let t1211 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1210)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_CONVEX", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ k : Num, ∀ i : Num, ∀ j : Num, ∀ l : Num, ∀ m : Num, adjacent_interval_reachable(p, k, i, j) && adjacent_interval_reachable(p, k, i, l) && j <= m && m <= l → adjacent_interval_reachable(p, k, i, m)"), t1211))
}

///|
/// ADJACENT_INTERVAL_REACHABLE_PATH
fn step_49() -> Unit raise {
  let t1278 = @list.List([@int.arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t1275 = @term_syntax.parse_term("(k : Num)")
  let t1279 = @tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x1277 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1276 : @kernel.Thm) => @bool.spec(t1275, x1276))(x1277))
  }), @tactics.ants_tac), t1278)
  let t1271 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1270 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1269 = @simp.asm_rewrite_tac(@list.List([]))
  let t1268 = @tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)"))
  let t1264 = @term_syntax.parse_term("(q : (Num) -> Num)((k : Num))")
  let t1265 = @list.List([@term_syntax.parse_term("(i : Num)"), t1264])
  let t1280 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("IH", fn(x1267 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1263 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x1262 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic raise {
        @tactics.match_mp_tac((fn(x1261 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
          x1261.1
        })(x1262))
      })(@bool.eq_imp_rule(x1263))
    })(((x1266 : @kernel.Thm) => @bool.specl(t1265, x1266))(x1267))
  }), t1268), t1269), t1270), @tactics.disch_tac), t1271), @int.asm_arith_tac), t1279])
  let t1260 = @tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)((k : Num))"))
  let t1281 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Num)"))(@tactics.strip_assume_tac)), t1260), @tactics.conj_tac), t1280)
  let t1254 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL"), @equal.gsym(@arith.thm("ADD1"))]))])
  let t1255 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(r : Num) == (k : Num)"), (x1251 : @kernel.Thm) => @tactics.subst_all_tac(x1251)), t1254)
  let t1249 = @simp.asm_rewrite_tac(@list.List([]))
  let t1248 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1250 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1248), t1249)])
  let t1256 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num)) < SUC((k : Num))"), (x1245 : @kernel.Thm) => @tactics.assume_tac(x1245)), t1250), t1255])
  let t1244 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) < (k : Num)"))
  let t1257 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t1244), t1256)
  let t1258 = @simp.rewrite_tac(@list.List([@arith.thm("LT_REFL")]))
  let t1259 = @list.List([@simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((k : Num))"))])), t1258, t1257])
  let t1243 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1242 = @tactics.exists_tac(@term_syntax.parse_term("(r : Num) => if r < SUC((k : Num)) { (q : (Num) -> Num)(r) } else { (j : Num) }"))
  let t1241 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t1240 = @simp.asm_rewrite_tac(@list.List([]))
  let t1235 = @term_syntax.parse_term("(h : Num)")
  let t1236 = @list.List([@term_syntax.parse_term("(i : Num)"), t1235])
  let t1239 = @tactics.use_then("IH", fn(x1238 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1237 : @kernel.Thm) => @bool.specl(t1236, x1237))(x1238))
  })
  let t1282 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac)), t1239), t1240), t1241), t1242), t1243), t1259), t1281])
  let t1231 = @simp.once_rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")]))
  let t1229 = @term_syntax.parse_term("(j : Num)")
  let t1230 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1229]))
  let t1283 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x1226 : @kernel.Thm) => @tactics.label_tac("IH", x1226)), t1230), t1231), @tactics.eq_tac), t1282)
  let t1221 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(q : (Num) -> Num)(0) == (i : Num)")))
  let t1222 = @list.List([@tactics.accept_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("(q : (Num) -> Num)(0) == (j : Num)")))), t1221])
  let t1219 = @term_syntax.parse_term("(q : (Num) -> Num)(0)")
  let t1220 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t1219)
  let t1223 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Num)"))(@tactics.strip_assume_tac)), t1220), @tactics.conj_tac), t1222)
  let t1218 = @simp.rewrite_tac(@list.List([]))
  let t1217 = @tactics.exists_tac(@term_syntax.parse_term("(r : Num) => (i : Num)"))
  let t1224 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x1214 : @kernel.Thm) => @tactics.subst1_tac(x1214)), t1217), t1218), @int.arith_tac), t1223])
  let t1212 = @term_syntax.parse_term("(j : Num)")
  let t1213 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1212]))
  let t1284 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")])), t1213), @tactics.eq_tac), t1224), t1283])
  let t1285 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1284)
  thm_store.set("ADJACENT_INTERVAL_REACHABLE_PATH", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ k : Num, ∀ i : Num, ∀ j : Num, adjacent_interval_reachable(p, k, i, j) == (∃ q : (Num) -> Num, q(0) == i && q(k) == j && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))))"), t1285))
}

///|
/// ADJACENT_INTERVAL_PATH_BOUND
fn step_50() -> Unit raise {
  let t1303 = @tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), @int.asm_arith_tac)
  let t1302 = @simp.asm_rewrite_tac(@list.List([]))
  let t1299 = @term_syntax.parse_term("(q : (Num) -> Num)((r : Num)) + 1")
  let t1304 = @tactics.then_tac(@tactics.use_then("transition", fn(x1301 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1300 : @kernel.Thm) => @bool.spec(t1299, x1300))(x1301))
  }), t1302)
  let t1296 = @term_syntax.parse_term("(q : (Num) -> Num)((r : Num))")
  let t1305 = @list.List([@tactics.then_tac(@tactics.use_then("transition", fn(x1298 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1297 : @kernel.Thm) => @bool.spec(t1296, x1297))(x1298))
  }), @int.asm_arith_tac), t1304, t1303])
  let t1295 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1291 = @term_syntax.parse_term("(q : (Num) -> Num)(SUC((r : Num)))")
  let t1292 = @term_syntax.parse_term("(q : (Num) -> Num)((r : Num))")
  let t1293 = @term_syntax.parse_term("(n : Num)")
  let t1294 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1293, t1292, t1291]), thm_store.get("ADJACENT_INTERVAL_COVER_BOUND")))
  let t1290 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(r : Num) <= (k : Num) → (q : (Num) -> Num)(r) + 1 < (n : Num)"))), @int.asm_arith_tac), @tactics.all_tac])
  let t1306 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num)) + 1 < (n : Num)"), (x1287 : @kernel.Thm) => @tactics.assume_tac(x1287))), t1290), t1294), t1295), t1305)
  let t1307 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1306])
  let t1286 = @theorems.intro_tac("transition ibound initial path")
  let t1308 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1286), @nums.induct_tac), t1307)
  thm_store.set("ADJACENT_INTERVAL_PATH_BOUND", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ∀ k : Num, ∀ i : Num, ∀ q : (Num) -> Num, (∀ r : Num, r < n → p(r) < n) && i + 1 < n && q(0) == i && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))) → (∀ r : Num, r <= k → q(r) + 1 < n)"), t1308))
}

///|
/// FINITE_ASCENDING_CHAIN_STABILIZES
fn step_51() -> Unit raise {
  let t1331 = @tactics.exists_tac(@term_syntax.parse_term("SUC((k : Num))"))
  let t1332 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("maximal", @tactics.match_mp_tac), t1331), @tactics.refl_tac)
  let t1333 = @simp.asm_rewrite_tac(@list.List([]))
  let t1330 = @simp.asm_rewrite_tac(@list.List([]))
  let t1329 = @tactics.exists_tac(@term_syntax.parse_term("(u : (A) -> Bool)"))
  let t1334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t1329), t1330), t1333, t1332])
  let t1328 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1327 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET_LE"))
  let t1326 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t1325 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))
  let t1324 = @tactics.use_then("card", (x1321 : @kernel.Thm) => @tactics.subst_all_tac(x1321))
  let t1319 = @theorems.intro_tac("@m. (@k. card) maximal")
  let t1317 = @simp.asm_rewrite_tac(@list.List([]))
  let t1316 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET"))
  let t1315 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))((x1312 : @kernel.Thm) => @tactics.subst1_tac(x1312)))
  let t1311 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t1318 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("CARD((u : (A) -> Bool))")), t1311), t1315), t1316), t1317)
  let t1310 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1320 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("CARD((s : (Num, A) -> Bool)(0))")), t1310), @tactics.refl_tac), t1318])), t1319])
  let t1309 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(m : Num) => ∃ k : Num, m == CARD((s : (Num, A) -> Bool)(k))"), @arith.thm("num_MAX"))).0))
  let t1335 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1309), @tactics.ants_tac), t1320), t1324), t1325), t1326), t1327), t1328), t1334)
  thm_store.set("FINITE_ASCENDING_CHAIN_STABILIZES", @tactics.prove(@term_syntax.parse_term("∀ s : (Num, A) -> Bool, ∀ u : (A) -> Bool, FINITE(u) && (∀ k : Num, SUBSET(s(k), u)) && (∀ k : Num, SUBSET(s(k), s(SUC(k)))) → (∃ k : Num, s(SUC(k)) == s(k))"), t1335))
}

///|
/// FINITE_CYCLIC_CLOSED_INTERVAL
fn step_52() -> Unit raise {
  let t1471 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@iterate.thm("CARD_NUMSEG")])), @int.asm_arith_tac)
  let t1470 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t1472 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("CARD_SUBSET")), t1470), t1471])
  let t1469 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((m : Num) => ITER(m, (p : (Num) -> Num), (a : Num)), {(m : Num) | m < (n : Num)})) <= CARD(op_dot_dot(a, (b : Num)))"), (x1466 : @kernel.Thm) => @tactics.mp_tac(x1466))
  let t1464 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1460 = @term_syntax.parse_term("(a : Num)")
  let t1463 = @tactics.use_then("cycle", fn(x1462 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1461 : @kernel.Thm) => @bool.spec(t1460, x1461))(x1462))
  })
  let t1465 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_ORBIT_CARD")), t1463), @tactics.ants_tac), t1464), @tactics.all_tac])
  let t1456 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((m : Num) => ITER(m, (p : (Num) -> Num), (a : Num)), {(m : Num) | m < (n : Num)})) == n"), (x1453 : @kernel.Thm) => @tactics.assume_tac(x1453))
  let t1451 = @meson.asm_meson_tac(@list.List([]))
  let t1452 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t1451), @tactics.all_tac])
  let t1450 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((m : Num) => ITER(m, (p : (Num) -> Num), (a : Num)), {(m : Num) | m < (n : Num)}), op_dot_dot(a, (b : Num)))"), (x1447 : @kernel.Thm) => @tactics.assume_tac(x1447))
  let t1444 = @simp.asm_rewrite_tac(@list.List([]))
  let t1443 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@iterate.thm("IN_NUMSEG")])))
  let t1441 = @kernel.assume_rule(@term_syntax.parse_term("∀ r : Num, (a : Num) <= r && r <= (b : Num) → a <= (p : (Num) -> Num)(r) && p(r) <= b"))
  let t1442 = @tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("ITER((m : Num), (p : (Num) -> Num), (a : Num))"), t1441))
  let t1445 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), @iterate.thm("IN_NUMSEG")])), t1442), t1443), t1444)
  let t1446 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), @iterate.thm("IN_NUMSEG")])), @int.asm_arith_tac), t1445])), @tactics.all_tac])
  let t1440 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, IN(ITER(m, (p : (Num) -> Num), (a : Num)), op_dot_dot(a, (b : Num)))"), (x1437 : @kernel.Thm) => @tactics.label_tac("orbit_in_interval", x1437))
  let t1430 = @term_syntax.parse_term("(r : Num)")
  let t1433 = @tactics.then_tac(@tactics.use_then("edge_invariant", fn(x1432 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1431 : @kernel.Thm) => @bool.spec(t1430, x1431))(x1432))
  }), @int.asm_arith_tac)
  let t1424 = @simp.asm_rewrite_tac(@list.List([]))
  let t1423 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(b : Num) - 1 + 1 == b"))])))
  let t1425 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.strip_assume_tac), t1423), t1424)])
  let t1426 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(b : Num) - 1 + 1 == b"), (x1420 : @kernel.Thm) => @tactics.assume_tac(x1420)), t1425)])
  let t1416 = @term_syntax.parse_term("(b : Num) - 1")
  let t1419 = @tactics.use_then("edge_invariant", fn(x1418 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1417 : @kernel.Thm) => @bool.spec(t1416, x1417))(x1418))
  })
  let t1434 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x1410 : @kernel.Thm) => @tactics.subst_all_tac(x1410)), t1419), @tactics.ants_tac), t1426), t1433])
  let t1409 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == (b : Num)"))
  let t1435 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.strip_tac), t1409), t1434), @tactics.all_tac])
  let t1408 = @tactics.subgoal_then(@term_syntax.parse_term("∀ r : Num, (a : Num) <= r && r <= (b : Num) → a <= (p : (Num) -> Num)(r) && p(r) <= b"), (x1405 : @kernel.Thm) => @tactics.label_tac("invariant", x1405))
  let t1399 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1395 = @term_syntax.parse_term("(p : (Num) -> Num)((h : Num)) - 1")
  let t1396 = @list.List([@term_syntax.parse_term("(h : Num)"), t1395])
  let t1400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("closed", fn(x1398 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1397 : @kernel.Thm) => @bool.specl(t1396, x1397))(x1398))
  }), t1399), @int.asm_arith_tac), @int.asm_arith_tac])
  let t1394 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (p : (Num) -> Num)((h : Num)) - 1 && p(h) - 1 < (b : Num)"), @tactics.strip_assume_tac)
  let t1392 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1388 = @term_syntax.parse_term("(p : (Num) -> Num)((h : Num) + 1)")
  let t1389 = @list.List([@term_syntax.parse_term("(h : Num)"), t1388])
  let t1393 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("closed", fn(x1391 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1390 : @kernel.Thm) => @bool.specl(t1389, x1390))(x1391))
  }), t1392), @int.asm_arith_tac), @tactics.all_tac])
  let t1387 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (p : (Num) -> Num)((h : Num) + 1) && p(h + 1) < (b : Num)"), @tactics.strip_assume_tac)
  let t1401 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((h : Num) + 1) < p(h)"), (x1384 : @kernel.Thm) => @tactics.assume_tac(x1384)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1387), t1393), t1394), t1400)
  let t1382 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1378 = @term_syntax.parse_term("(p : (Num) -> Num)((h : Num) + 1) - 1")
  let t1379 = @list.List([@term_syntax.parse_term("(h : Num)"), t1378])
  let t1383 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("closed", fn(x1381 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1380 : @kernel.Thm) => @bool.specl(t1379, x1380))(x1381))
  }), t1382), @int.asm_arith_tac), @int.asm_arith_tac])
  let t1377 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (p : (Num) -> Num)((h : Num) + 1) - 1 && p(h + 1) - 1 < (b : Num)"), @tactics.strip_assume_tac)
  let t1375 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1371 = @term_syntax.parse_term("(p : (Num) -> Num)((h : Num))")
  let t1372 = @list.List([@term_syntax.parse_term("(h : Num)"), t1371])
  let t1376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("closed", fn(x1374 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1373 : @kernel.Thm) => @bool.specl(t1372, x1373))(x1374))
  }), t1375), @int.asm_arith_tac), @tactics.all_tac])
  let t1402 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (p : (Num) -> Num)((h : Num)) && p(h) < (b : Num)"), @tactics.strip_assume_tac), t1376), t1377), t1383), t1401])
  let t1370 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((h : Num)) < p(h + 1)"))
  let t1367 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac)
  let t1364 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1360 = @term_syntax.parse_term("(h : Num) + 1")
  let t1363 = @tactics.use_then("cycle", fn(x1362 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1361 : @kernel.Thm) => @bool.spec(t1360, x1361))(x1362))
  })
  let t1365 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t1363), @tactics.ants_tac), t1364)
  let t1356 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1352 = @term_syntax.parse_term("(h : Num)")
  let t1355 = @tactics.use_then("cycle", fn(x1354 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1353 : @kernel.Thm) => @bool.spec(t1352, x1353))(x1354))
  })
  let t1366 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t1355), @tactics.ants_tac), t1356), t1365])
  let t1368 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t1366), t1367])
  let t1346 = @term_syntax.parse_term("(h : Num) + 1")
  let t1347 = @term_syntax.parse_term("(h : Num)")
  let t1348 = @term_syntax.parse_term("(n : Num)")
  let t1369 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1348, t1347, t1346]), thm_store.get("PERIODIC_POINTS_IMAGE_INJ"))), @tactics.ants_tac), t1368), @tactics.all_tac])
  let t1345 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : (Num) -> Num)((h : Num)) == p(h + 1))"), (x1342 : @kernel.Thm) => @tactics.assume_tac(x1342))
  let t1403 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(h : Num)")), @tactics.strip_tac), t1345), t1369), t1370), t1402), @tactics.all_tac])
  let t1341 = @tactics.subgoal_then(@term_syntax.parse_term("∀ h : Num, (a : Num) <= h && h < (b : Num) → a <= (p : (Num) -> Num)(h) && p(h) <= b && a <= p(h + 1) && p(h + 1) <= b"), (x1338 : @kernel.Thm) => @tactics.label_tac("edge_invariant", x1338))
  let t1336 = @theorems.intro_tac("nontrivial bound cycle closed")
  let t1473 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1336), t1341), t1403), t1408), t1435), t1440), t1446), t1450), t1452), t1456), t1465), t1469), t1472)
  thm_store.set("FINITE_CYCLIC_CLOSED_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ∀ a : Num, ∀ b : Num, a < b && b < n && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) && (∀ i : Num, ∀ j : Num, a <= i && i < b && adjacent_interval_cover(p, i, j) → a <= j && j < b) → a == 0 && b + 1 == n"), t1473))
}

///|
/// FINITE_CYCLIC_REACHABLE_ALL
fn step_53() -> Unit raise {
  let t1691 = @simp.simp_tac(@list.List([]))
  let t1692 = @list.List([@tactics.then_tac(@tactics.use_then("range", fn(x1689 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1689
    @simp.rewrite_tac(@list.List([th]))
  }), @int.asm_arith_tac), t1691])
  let t1688 = @tactics.subgoal_then(@term_syntax.parse_term("(h : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h)"), (x1685 : @kernel.Thm) => @tactics.mp_tac(x1685))
  let t1684 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Num)"))
  let t1683 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))
  let t1676 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), (l : Num))")))
  let t1677 = @list.List([@tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(l : Num) + 1 < (n : Num)"))), t1676])
  let t1673 = @term_syntax.parse_term("(l : Num)")
  let t1678 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("range", fn(x1675 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1672 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x1671 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic raise {
        @tactics.match_mp_tac((fn(x1670 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
          x1670.0
        })(x1671))
      })(@bool.eq_imp_rule(x1672))
    })(((x1674 : @kernel.Thm) => @bool.spec(t1673, x1674))(x1675))
  }), @tactics.conj_tac), t1677), @int.asm_arith_tac])
  let t1669 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (l : Num) && l <= (b : Num)"), @tactics.strip_assume_tac)
  let t1667 = @simp.asm_rewrite_tac(@list.List([]))
  let t1663 = @term_syntax.parse_term("(l : Num)")
  let t1664 = @list.List([@term_syntax.parse_term("(h : Num)"), t1663])
  let t1668 = @list.List([@tactics.then_tac(@tactics.use_then("reachclosed", fn(x1666 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1665 : @kernel.Thm) => @bool.specl(t1664, x1665))(x1666))
  }), t1667), @tactics.all_tac])
  let t1662 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), l)"), @tactics.strip_assume_tac)
  let t1658 = @term_syntax.parse_term("(h : Num)")
  let t1661 = @list.List([@tactics.then_tac(@tactics.use_then("range", fn(x1660 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1657 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x1656 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic raise {
        @tactics.match_mp_tac((fn(x1655 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
          x1655.1
        })(x1656))
      })(@bool.eq_imp_rule(x1657))
    })(((x1659 : @kernel.Thm) => @bool.spec(t1658, x1659))(x1660))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t1654 = @tactics.subgoal_then(@term_syntax.parse_term("(h : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h)"), @tactics.strip_assume_tac)
  let t1653 = @term_syntax.parse_term("(l : Num)")
  let t1679 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h : Num)"), t1653])), @tactics.strip_tac), t1654), t1661), t1662), t1668), t1669), t1678)
  let t1680 = @tactics.use_then("cycle", (x1650 : @kernel.Thm) => @tactics.accept_tac(x1650))
  let t1681 = @list.List([@int.asm_arith_tac, @tactics.accept_tac(@bool.conjunct1(@kernel.assume_rule(@term_syntax.parse_term("(b : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), b)")))), t1680, t1679])
  let t1682 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t1681), @tactics.strip_tac])
  let t1646 = @term_syntax.parse_term("(b : Num) + 1")
  let t1647 = @term_syntax.parse_term("(a : Num)")
  let t1648 = @term_syntax.parse_term("(n : Num)")
  let t1649 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1648, t1647, t1646]), thm_store.get("FINITE_CYCLIC_CLOSED_INTERVAL")))
  let t1641 = @simp.asm_rewrite_tac(@list.List([]))
  let t1642 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((j : Num) == (i : Num))")), t1641)])
  let t1640 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (j : Num)"), (x1637 : @kernel.Thm) => @tactics.assume_tac(x1637))
  let t1636 = @simp.asm_rewrite_tac(@list.List([]))
  let t1643 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(a : Num) < (b : Num)")), t1636), t1640), t1642)
  let t1634 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), (j : Num))")))
  let t1635 = @list.List([@tactics.use_then("jbound", (x1631 : @kernel.Thm) => @tactics.accept_tac(x1631)), t1634])
  let t1628 = @term_syntax.parse_term("(j : Num)")
  let t1644 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("range", fn(x1630 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1627 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x1626 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic raise {
        @tactics.match_mp_tac((fn(x1625 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
          x1625.0
        })(x1626))
      })(@bool.eq_imp_rule(x1627))
    })(((x1629 : @kernel.Thm) => @bool.spec(t1628, x1629))(x1630))
  }), @tactics.conj_tac), t1635), t1643])
  let t1624 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (j : Num) && j <= (b : Num)"), @tactics.strip_assume_tac)
  let t1618 = @term_syntax.parse_term("(k : Num)")
  let t1621 = @tactics.use_then("loop", fn(x1620 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(((x1619 : @kernel.Thm) => @bool.spec(t1618, x1619))(x1620))
  })
  let t1622 = @list.List([@tactics.use_then("ibound", (x1612 : @kernel.Thm) => @tactics.accept_tac(x1612)), t1621])
  let t1609 = @term_syntax.parse_term("(i : Num)")
  let t1623 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("range", fn(x1611 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1608 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x1607 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic raise {
        @tactics.match_mp_tac((fn(x1606 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
          x1606.0
        })(x1607))
      })(@bool.eq_imp_rule(x1608))
    })(((x1610 : @kernel.Thm) => @bool.spec(t1609, x1610))(x1611))
  }), @tactics.conj_tac), t1622), @tactics.all_tac])
  let t1645 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (i : Num) && i <= (b : Num)"), @tactics.strip_assume_tac), t1623), t1624), t1644), @tactics.all_tac])
  let t1605 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) < (b : Num)"), (x1602 : @kernel.Thm) => @tactics.assume_tac(x1602))
  let t1596 = @simp.asm_rewrite_tac(@list.List([]))
  let t1591 = @term_syntax.parse_term("(h : Num)")
  let t1592 = @term_syntax.parse_term("(b : Num)")
  let t1593 = @term_syntax.parse_term("(a : Num)")
  let t1594 = @term_syntax.parse_term("(i : Num)")
  let t1595 = @term_syntax.parse_term("(k : Num)")
  let t1597 = @tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1595, t1594, t1593, t1592, t1591]), thm_store.get("ADJACENT_INTERVAL_REACHABLE_CONVEX"))), t1596)
  let t1598 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.conjunct1(@kernel.assume_rule(@term_syntax.parse_term("(b : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), b)")))), @int.asm_arith_tac), t1597])
  let t1599 = @tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.conj_tac), t1598)
  let t1588 = @simp.asm_rewrite_tac(@list.List([]))
  let t1589 = @tactics.then_tac(@tactics.use_then("maximal", @tactics.match_mp_tac), t1588)
  let t1585 = @simp.asm_rewrite_tac(@list.List([]))
  let t1586 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.undisch_tac(@term_syntax.parse_term("(h : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h)"))), t1585)
  let t1587 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1586])
  let t1581 = @term_syntax.parse_term("(h : Num)")
  let t1584 = @tactics.use_then("minimal", fn(x1583 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1582 : @kernel.Thm) => @bool.spec(t1581, x1582))(x1583))
  })
  let t1577 = @tactics.subgoal_then(@term_syntax.parse_term("(h : Num) < (a : Num)"), (x1574 : @kernel.Thm) => @tactics.assume_tac(x1574))
  let t1573 = @simp.asm_rewrite_tac(@list.List([]))
  let t1590 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(a : Num) <= (h : Num)")), t1573), t1577), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1584), @tactics.ants_tac), t1587), t1589])
  let t1600 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.conj_tac), t1590), t1599])
  let t1601 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(h : Num)")), @tactics.eq_tac), t1600), @tactics.all_tac])
  let t1572 = @tactics.subgoal_then(@term_syntax.parse_term("∀ h : Num, (h + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h)) == ((a : Num) <= h && h <= (b : Num))"), (x1569 : @kernel.Thm) => @tactics.label_tac("range", x1569))
  let t1566 = @theorems.intro_tac("@b. bmax maximal")
  let t1564 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Num)"))
  let t1565 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t1564), @tactics.strip_tac), @int.asm_arith_tac)
  let t1563 = @simp.asm_rewrite_tac(@list.List([]))
  let t1567 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num)")), t1563), t1565])), t1566])
  let t1562 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(h : Num) => h + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h)"), @arith.thm("num_MAX"))).0))
  let t1560 = @theorems.intro_tac("@a. amin minimal")
  let t1559 = @simp.asm_rewrite_tac(@list.List([]))
  let t1561 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num)")), t1559), t1560])
  let t1558 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(h : Num) => h + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h)"), @arith.thm("num_WOP"))).0))
  let t1556 = @simp.asm_rewrite_tac(@list.List([]))
  let t1552 = @term_syntax.parse_term("(j : Num)")
  let t1553 = @list.List([@term_syntax.parse_term("(i : Num)"), t1552])
  let t1557 = @list.List([@tactics.then_tac(@tactics.use_then("reachclosed", fn(x1555 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1554 : @kernel.Thm) => @bool.specl(t1553, x1554))(x1555))
  }), t1556), @tactics.all_tac])
  let t1551 = @tactics.subgoal_then(@term_syntax.parse_term("(j : Num) + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), j)"), @tactics.strip_assume_tac)
  let t1545 = @simp.simp_tac(@list.List([]))
  let t1546 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t1545)
  let t1542 = @simp.asm_rewrite_tac(@list.List([]))
  let t1541 = @tactics.exists_tac(@term_syntax.parse_term("(h : Num)"))
  let t1543 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")])), t1541), t1542)
  let t1544 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1543])
  let t1540 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1547 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("stable", fn(x1539 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1539))
  }), t1540), @tactics.conj_tac), t1544), t1546])
  let t1548 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((l : Num), {(q : Num) | q + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), q)})"), (x1533 : @kernel.Thm) => @tactics.mp_tac(x1533)), t1547)
  let t1549 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1548])
  let t1529 = @simp.asm_rewrite_tac(@list.List([]))
  let t1528 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1525 = @term_syntax.parse_term("(h : Num) + 1")
  let t1530 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1527 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1526 : @kernel.Thm) => @bool.spec(t1525, x1526))(x1527))
  }), @tactics.ants_tac), t1528)
  let t1521 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1518 = @term_syntax.parse_term("(h : Num)")
  let t1531 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1520 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1519 : @kernel.Thm) => @bool.spec(t1518, x1519))(x1520))
  }), @tactics.ants_tac), t1521), t1530, t1529])
  let t1514 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1511 = @term_syntax.parse_term("(l : Num)")
  let t1512 = @term_syntax.parse_term("(h : Num)")
  let t1513 = @term_syntax.parse_term("(n : Num)")
  let t1532 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1513, t1512, t1511]), thm_store.get("ADJACENT_INTERVAL_COVER_BOUND"))), t1514), t1531), @tactics.all_tac])
  let t1510 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Num) + 1 < (n : Num)"), (x1507 : @kernel.Thm) => @tactics.assume_tac(x1507))
  let t1506 = @term_syntax.parse_term("(l : Num)")
  let t1550 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(h : Num)"), t1506])), @tactics.strip_tac), t1510), t1532), @tactics.conj_tac), t1549), @tactics.all_tac])
  let t1505 = @tactics.subgoal_then(@term_syntax.parse_term("∀ h : Num, ∀ l : Num, h + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), (k : Num), (i : Num), h) && adjacent_interval_cover(p, h, l) → l + 1 < n && adjacent_interval_reachable(p, k, i, l)"), (x1502 : @kernel.Thm) => @tactics.label_tac("reachclosed", x1502))
  let t1499 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x1498 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x1495 : @kernel.Thm) => @tactics.label_tac("stable", x1495))(@equal.beta_rule(x1498))
  }))
  let t1490 = @simp.asm_rewrite_tac(@list.List([]))
  let t1489 = @tactics.match_mp_tac(thm_store.get("ADJACENT_INTERVAL_REACHABLE_SELF"))
  let t1488 = @simp.asm_rewrite_tac(@list.List([]))
  let t1487 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Num)"))
  let t1486 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1491 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t1486), t1487), @tactics.strip_tac), t1488), t1489), t1490)
  let t1485 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]))
  let t1492 = @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t1485), @int.arith_tac)
  let t1493 = @list.List([@simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")])), t1492, t1491])
  let t1500 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t1493), t1499])
  let t1483 = @term_syntax.parse_term("op_dot_dot(0, (n : Num))")
  let t1484 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => {(h : Num) | h + 1 < (n : Num) && adjacent_interval_reachable((p : (Num) -> Num), k, (i : Num), h)}"), t1483]), thm_store.get("FINITE_ASCENDING_CHAIN_STABILIZES")))
  let t1480 = @simp.asm_rewrite_tac(@list.List([]))
  let t1481 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ADJACENT_INTERVAL_REACHABLE_SELF")), t1480)
  let t1482 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_reachable")])), t1481])), @tactics.all_tac])
  let t1479 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, adjacent_interval_reachable((p : (Num) -> Num), m, (i : Num), i)"), (x1476 : @kernel.Thm) => @tactics.label_tac("loop", x1476))
  let t1474 = @theorems.intro_tac("cycle ibound jbound distinct self exit")
  let t1693 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1474), t1479), t1482), t1484), @tactics.ants_tac), t1500), t1505), t1550), t1551), t1557), t1558), @tactics.ants_tac), t1561), t1562), @tactics.ants_tac), t1567), t1572), t1601), t1605), t1645), t1649), @tactics.ants_tac), t1682), t1683), t1684), @tactics.disch_tac), t1688), t1692)
  thm_store.set("FINITE_CYCLIC_REACHABLE_ALL", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ∀ i : Num, ∀ j : Num, (∀ r : Num, r < n → p(r) < n && minimal_period(p, n, r)) && i + 1 < n && j + 1 < n && !(j == i) && adjacent_interval_cover(p, i, i) && adjacent_interval_cover(p, i, j) → (∃ k : Num, ∀ h : Num, h + 1 < n → adjacent_interval_reachable(p, k, i, h))"), t1693))
}

///|
/// FINITE_CYCLIC_SELFCOVER_EXIT
fn step_54() -> Unit raise {
  let t1771 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1772 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) + 1")), t1771), @int.asm_arith_tac)
  let t1770 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1773 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) - 1")), t1770), @int.asm_arith_tac), t1772])
  let t1774 = @tactics.thenl(@tactics.disch_then(@tactics.disj_cases_tac), t1773)
  let t1765 = @simp.asm_rewrite_tac(@list.List([]))
  let t1766 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 == SUC(SUC(0))")), @iter.thm("ITER"), @trivia.thm("o_THM")])), t1765), @int.arith_tac)
  let t1764 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac, @int.asm_arith_tac])
  let t1767 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t1764), t1766])
  let t1760 = @term_syntax.parse_term("2")
  let t1761 = @term_syntax.parse_term("0")
  let t1762 = @term_syntax.parse_term("(i : Num)")
  let t1763 = @term_syntax.parse_term("(n : Num)")
  let t1768 = @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1763, t1762, t1761, t1760]), thm_store.get("MINIMAL_PERIOD_ITER_INJ"))), @tactics.ants_tac), t1767)
  let t1769 = @list.List([@tactics.then_tac(@tactics.conj_tac, @int.asm_arith_tac), t1768])
  let t1759 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) == i && p(i) == i + 1"), @tactics.strip_assume_tac)
  let t1758 = @simp.asm_rewrite_tac(@list.List([]))
  let t1757 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) + 1 < (p : (Num) -> Num)(i)"))
  let t1756 = @simp.asm_rewrite_tac(@list.List([]))
  let t1775 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) < i")), t1756), t1757), t1758), t1759), t1769), t1774])
  let t1776 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) < i || i + 1 < p(i)"), (x1753 : @kernel.Thm) => @tactics.mp_tac(x1753)), t1775)
  let t1748 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1749 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) + 1")), t1748), @int.asm_arith_tac)
  let t1747 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1750 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) - 1")), t1747), @int.asm_arith_tac), t1749])
  let t1751 = @tactics.thenl(@tactics.disch_then(@tactics.disj_cases_tac), t1750)
  let t1743 = @simp.asm_rewrite_tac(@list.List([]))
  let t1744 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), @iter.thm("ITER_1")])), t1743), @int.arith_tac)
  let t1742 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac, @int.asm_arith_tac])
  let t1745 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t1742), t1744])
  let t1738 = @term_syntax.parse_term("1")
  let t1739 = @term_syntax.parse_term("0")
  let t1740 = @term_syntax.parse_term("(i : Num)")
  let t1741 = @term_syntax.parse_term("(n : Num)")
  let t1746 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1741, t1740, t1739, t1738]), thm_store.get("MINIMAL_PERIOD_ITER_INJ"))), @tactics.ants_tac), t1745)])
  let t1737 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) == i"), (x1734 : @kernel.Thm) => @tactics.assume_tac(x1734))
  let t1733 = @simp.asm_rewrite_tac(@list.List([]))
  let t1732 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) + 1 < (p : (Num) -> Num)(i + 1)"))
  let t1731 = @simp.asm_rewrite_tac(@list.List([]))
  let t1752 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) < i")), t1731), t1732), t1733), t1737), t1746), t1751])
  let t1777 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) < i || i + 1 < p(i + 1)"), (x1728 : @kernel.Thm) => @tactics.mp_tac(x1728)), t1752), t1776])
  let t1725 = @simp.rewrite_rule(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1727 = @tactics.use_then("self", fn(x1726 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.disj_cases_tac(t1725(x1726))
  })
  let t1719 = @simp.simp_tac(@list.List([]))
  let t1720 = @list.List([@tactics.use_then("ibound", (x1716 : @kernel.Thm) => @tactics.accept_tac(x1716)), t1719])
  let t1713 = @term_syntax.parse_term("(i : Num) + 1")
  let t1721 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1715 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1714 : @kernel.Thm) => @bool.spec(t1713, x1714))(x1715))
  }), @tactics.ants_tac), t1720)
  let t1709 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1706 = @term_syntax.parse_term("(i : Num)")
  let t1722 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1708 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1707 : @kernel.Thm) => @bool.spec(t1706, x1707))(x1708))
  }), @tactics.ants_tac), t1709)
  let t1702 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t1699 = @term_syntax.parse_term("(i : Num)")
  let t1723 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1701 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1700 : @kernel.Thm) => @bool.spec(t1699, x1700))(x1701))
  }), @tactics.ants_tac), t1702), t1722, t1721])
  let t1724 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t1723), @tactics.all_tac])
  let t1695 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) < (n : Num) && minimal_period(p, n, i) && p(i + 1) < n"), @tactics.strip_assume_tac)
  let t1694 = @theorems.intro_tac("nontrivial cycle ibound self")
  let t1778 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1694), t1695), t1724), t1727), t1777)
  thm_store.set("FINITE_CYCLIC_SELFCOVER_EXIT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ∀ i : Num, 2 < n && (∀ r : Num, r < n → p(r) < n && minimal_period(p, n, r)) && i + 1 < n && adjacent_interval_cover(p, i, i) → (∃ j : Num, j + 1 < n && !(j == i) && adjacent_interval_cover(p, i, j))"), t1778))
}

///|
/// FINITE_CYCLIC_CROSSING
fn step_55() -> Unit raise {
  let t1884 = @tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) < (p : (Num) -> Num)(i)"))), @int.arith_tac)
  let t1885 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) <= i"))), t1884]))
  let t1886 = @list.List([@tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)"))), t1885])
  let t1883 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t1879 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : (Num) -> Num)((i : Num) + 1) == i + 1)"))
  let t1880 = @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((p : (Num) -> Num)((i : Num) + 1) <= i)")), t1879), @int.arith_tac)
  let t1881 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)"))), t1880])), @int.arith_tac])
  let t1877 = @kernel.assume_rule(@term_syntax.parse_term("∀ j : Num, j < (n : Num) && j < (p : (Num) -> Num)(j) → j <= (i : Num)"))
  let t1878 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(i : Num) + 1"), t1877))
  let t1874 = @tactics.then_tac(@tactics.disch_then(fn(x1870 : @kernel.Thm) -> @tactics.Tactic {
    let ith_1 = x1870
    @tactics.disch_then(fn(x1872 : @kernel.Thm) -> @tactics.Tactic raise {
      let fth_1 = x1872
      @tactics.mp_tac(@simp.rewrite_rule(@list.List([@iter.thm("ITER"), @iter.thm("ITER_1"), fth_1]))(ith_1))
    })
  }), @int.arith_tac)
  let t1868 = @tactics.use_then("nontrivial", (x1865 : @kernel.Thm) => @tactics.accept_tac(x1865))
  let t1869 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.use_then("nontrivial", (x1862 : @kernel.Thm) => @tactics.mp_tac(x1862)), @int.arith_tac), t1868]))
  let t1875 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@simp.asm_rewrite_tac(@list.List([])), t1869])), t1874])
  let t1858 = @term_syntax.parse_term("1")
  let t1859 = @term_syntax.parse_term("0")
  let t1860 = @term_syntax.parse_term("(i : Num) + 1")
  let t1861 = @term_syntax.parse_term("(n : Num)")
  let t1876 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1861, t1860, t1859, t1858]), thm_store.get("MINIMAL_PERIOD_ITER_INJ"))), @tactics.ants_tac), t1875), @tactics.all_tac])
  let t1857 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : (Num) -> Num)((i : Num) + 1) == i + 1)"), (x1854 : @kernel.Thm) => @tactics.assume_tac(x1854))
  let t1853 = @simp.asm_rewrite_tac(@list.List([]))
  let t1882 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) <= i")), t1853), t1857), t1876), t1878), @tactics.ants_tac), t1881), @tactics.all_tac])
  let t1852 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) <= i"), (x1849 : @kernel.Thm) => @tactics.assume_tac(x1849))
  let t1847 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)")))
  let t1844 = @term_syntax.parse_term("(i : Num) + 1")
  let t1848 = @list.List([@tactics.then_tac(@tactics.use_then("cycle", fn(x1846 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1845 : @kernel.Thm) => @bool.spec(t1844, x1845))(x1846))
  }), t1847), @tactics.all_tac])
  let t1843 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) < (n : Num) && minimal_period(p, n, i + 1)"), @tactics.strip_assume_tac)
  let t1841 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) < (p : (Num) -> Num)(i)")))
  let t1839 = @tactics.disch_then(@tactics.conjuncts_then2((x1833 : @kernel.Thm) => @tactics.mp_tac(x1833), (x1836 : @kernel.Thm) => @tactics.assume_tac(x1836)))
  let t1840 = @list.List([@tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) < (n : Num)"))), t1839])
  let t1830 = @term_syntax.parse_term("(i : Num)")
  let t1842 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1832 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1831 : @kernel.Thm) => @bool.spec(t1830, x1831))(x1832))
  }), @tactics.ants_tac), t1840), t1841), @int.arith_tac), @tactics.all_tac])
  let t1826 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)"), (x1823 : @kernel.Thm) => @tactics.assume_tac(x1823))
  let t1821 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac))
  let t1818 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t1819 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), @tactics.beta_tac), t1818), @tactics.strip_tac), @int.asm_arith_tac)
  let t1815 = @tactics.then_tac(@tactics.disch_then(fn(x1811 : @kernel.Thm) -> @tactics.Tactic {
    let ith = x1811
    @tactics.disch_then(fn(x1813 : @kernel.Thm) -> @tactics.Tactic raise {
      let fth = x1813
      @tactics.mp_tac(@simp.rewrite_rule(@list.List([@iter.thm("ITER"), @iter.thm("ITER_1"), fth]))(ith))
    })
  }), @int.arith_tac)
  let t1809 = @tactics.use_then("nontrivial", (x1806 : @kernel.Thm) => @tactics.accept_tac(x1806))
  let t1810 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.use_then("nontrivial", (x1803 : @kernel.Thm) => @tactics.mp_tac(x1803)), @int.arith_tac), t1809]))
  let t1816 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@simp.asm_rewrite_tac(@list.List([])), t1810])), t1815])
  let t1798 = @term_syntax.parse_term("1")
  let t1799 = @term_syntax.parse_term("0")
  let t1800 = @term_syntax.parse_term("0")
  let t1801 = @term_syntax.parse_term("(n : Num)")
  let t1802 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1801, t1800, t1799, t1798]), thm_store.get("MINIMAL_PERIOD_ITER_INJ")))
  let t1817 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_NZ")])), t1802), @tactics.ants_tac), t1816)])
  let t1820 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), @tactics.conj_tac), t1817), t1819])
  let t1797 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1796 = @tactics.disch_then(fn(x1795 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1794 : (@kernel.Thm, @kernel.Thm)) -> @tactics.Tactic raise {
      (fn(x1792 : @kernel.Thm) -> @tactics.Tactic raise {
        (@tactics.mp_tac)(@equal.beta_rule(x1792))
      })((fn(x1793 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm {
        x1793.0
      })(x1794))
    })(@bool.eq_imp_rule(x1795))
  })
  let t1822 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(j : Num) => j < (n : Num) && j < (p : (Num) -> Num)(j)"), @arith.thm("num_MAX"))), t1796), t1797), @tactics.beta_tac), @tactics.conj_tac), t1820), t1821])
  let t1788 = @tactics.subgoal_then(@term_syntax.parse_term("∃ i : Num, (i < (n : Num) && i < (p : (Num) -> Num)(i)) && (∀ j : Num, j < n && j < p(j) → j <= i)"), (x1785 : @kernel.Thm) => @tactics.mp_tac(x1785))
  let t1781 = @term_syntax.parse_term("0")
  let t1784 = @list.List([@tactics.then_tac(@tactics.use_then("cycle", fn(x1783 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x1782 : @kernel.Thm) => @bool.spec(t1781, x1782))(x1783))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t1780 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(0) < (n : Num) && minimal_period(p, n, 0)"), @tactics.strip_assume_tac)
  let t1779 = @theorems.intro_tac("nontrivial cycle")
  let t1887 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1779), t1780), t1784), t1788), t1822), t1826), t1842), t1843), t1848), t1852), t1882), t1883), @tactics.conj_tac), t1886)
  thm_store.set("FINITE_CYCLIC_CROSSING", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, 1 < n && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) → (∃ i : Num, i + 1 < n && p(i + 1) <= i && i + 1 <= p(i))"), t1887))
}

///|
/// FINITE_ODD_CYCLIC_RETURN
fn step_56() -> Unit raise {
  let t2136 = @simp.asm_rewrite_tac(@list.List([]))
  let t2135 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_EVEN"))]))
  let t2134 = @tactics.use_then("odd", (x2131 : @kernel.Thm) => @tactics.mp_tac(x2131))
  let t2129 = @simp.asm_rewrite_tac(@list.List([]))
  let t2128 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) + 1"))
  let t2130 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXISTS")])), t2128), t2129), @tactics.all_tac])
  let t2127 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN((n : Num))"), (x2124 : @kernel.Thm) => @tactics.assume_tac(x2124))
  let t2123 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@iterate.thm("CARD_NUMSEG")]))), @int.asm_arith_tac), @tactics.all_tac])
  let t2122 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == 2 * ((i : Num) + 1)"), (x2119 : @kernel.Thm) => @tactics.assume_tac(x2119))
  let t2117 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t2116 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET"))
  let t2118 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("rightcard", fn(x2114 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x2114
    @simp.rewrite_tac(@list.List([@equal.gsym(th_3)]))
  }), t2116), t2117), @tactics.all_tac])
  let t2113 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(op_dot_dot((i : Num) + 1, (n : Num) - 1)) <= CARD(op_dot_dot(0, i))"), (x2110 : @kernel.Thm) => @tactics.assume_tac(x2110))
  let t2108 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t2107 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET"))
  let t2109 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("leftcard", fn(x2105 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x2105
    @simp.rewrite_tac(@list.List([@equal.gsym(th_2)]))
  }), t2107), t2108), @tactics.all_tac])
  let t2104 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(op_dot_dot(0, (i : Num))) <= CARD(op_dot_dot(i + 1, (n : Num) - 1))"), (x2101 : @kernel.Thm) => @tactics.assume_tac(x2101))
  let t2099 = @tactics.use_then("injective", @tactics.match_mp_tac)
  let t2098 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t2096 = @term_syntax.parse_term("(s : Num)")
  let t2097 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t2096]))
  let t2095 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t2100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ")), t2095), t2097), t2098), @tactics.strip_tac), t2099), @int.asm_arith_tac), @tactics.all_tac])
  let t2094 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((p : (Num) -> Num), op_dot_dot((i : Num) + 1, (n : Num) - 1))) == CARD(op_dot_dot(i + 1, n - 1))"), (x2091 : @kernel.Thm) => @tactics.label_tac("rightcard", x2091))
  let t2088 = @tactics.use_then("injective", @tactics.match_mp_tac)
  let t2087 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t2085 = @term_syntax.parse_term("(s : Num)")
  let t2086 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t2085]))
  let t2084 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t2089 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ")), t2084), t2086), t2087), @tactics.strip_tac), t2088), @int.asm_arith_tac), @tactics.all_tac])
  let t2083 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((p : (Num) -> Num), op_dot_dot(0, (i : Num)))) == CARD(op_dot_dot(0, i))"), (x2080 : @kernel.Thm) => @tactics.label_tac("leftcard", x2080))
  let t2074 = @term_syntax.parse_term("(r : Num)")
  let t2077 = @tactics.use_then("right", fn(x2076 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2075 : @kernel.Thm) => @bool.spec(t2074, x2075))(x2076))
  })
  let t2070 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2078 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), t2070), @tactics.strip_tac), t2077), @int.asm_arith_tac), @tactics.all_tac])
  let t2069 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((p : (Num) -> Num), op_dot_dot((i : Num) + 1, (n : Num) - 1)), op_dot_dot(0, i))"), (x2066 : @kernel.Thm) => @tactics.label_tac("rightimage", x2066))
  let t2061 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.simp_tac(@list.List([])), @int.arith_tac)])
  let t2058 = @term_syntax.parse_term("(r : Num)")
  let t2062 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x2060 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2059 : @kernel.Thm) => @bool.spec(t2058, x2059))(x2060))
  }), @tactics.ants_tac), t2061)
  let t2052 = @term_syntax.parse_term("(r : Num)")
  let t2063 = @list.List([@tactics.then_tac(@tactics.use_then("left", fn(x2054 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2053 : @kernel.Thm) => @bool.spec(t2052, x2053))(x2054))
  }), @int.asm_arith_tac), t2062])
  let t2048 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2064 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), t2048), @tactics.strip_tac), @tactics.conj_tac), t2063), @tactics.all_tac])
  let t2047 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((p : (Num) -> Num), op_dot_dot(0, (i : Num))), op_dot_dot(i + 1, (n : Num) - 1))"), (x2044 : @kernel.Thm) => @tactics.label_tac("leftimage", x2044))
  let t2040 = @simp.asm_rewrite_tac(@list.List([]))
  let t2035 = @tactics.disch_then(fn(x2033 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x2033
    @tactics.accept_tac(@bool.conjunct2(th_1))
  })
  let t2036 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2035])
  let t2029 = @term_syntax.parse_term("(s : Num)")
  let t2032 = @tactics.use_then("cycle", fn(x2031 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2030 : @kernel.Thm) => @bool.spec(t2029, x2030))(x2031))
  })
  let t2037 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t2032), @tactics.ants_tac), t2036)
  let t2024 = @tactics.disch_then(fn(x2022 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2022
    @tactics.accept_tac(@bool.conjunct2(th))
  })
  let t2025 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2024])
  let t2018 = @term_syntax.parse_term("(r : Num)")
  let t2021 = @tactics.use_then("cycle", fn(x2020 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2019 : @kernel.Thm) => @bool.spec(t2018, x2019))(x2020))
  })
  let t2038 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC")), t2021), @tactics.ants_tac), t2025)
  let t2039 = @list.List([@tactics.then_tac(@tactics.use_then("nontrivial", (x2012 : @kernel.Thm) => @tactics.mp_tac(x2012)), @int.arith_tac), t2038, t2037])
  let t2041 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t2039), t2040])
  let t2008 = @term_syntax.parse_term("(s : Num)")
  let t2009 = @term_syntax.parse_term("(r : Num)")
  let t2010 = @term_syntax.parse_term("(n : Num)")
  let t2011 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2010, t2009, t2008]), thm_store.get("PERIODIC_POINTS_IMAGE_INJ")))
  let t2007 = @term_syntax.parse_term("(s : Num)")
  let t2042 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t2007])), @tactics.strip_tac), t2011), @tactics.ants_tac), t2041), @tactics.all_tac])
  let t2006 = @tactics.subgoal_then(@term_syntax.parse_term("∀ r : Num, ∀ s : Num, r < (n : Num) && s < n && (p : (Num) -> Num)(r) == p(s) → r == s"), (x2003 : @kernel.Thm) => @tactics.label_tac("injective", x2003))
  let t1998 = @meson.asm_meson_tac(@list.List([]))
  let t1999 = @tactics.then_tac(@tactics.disch_then((x1995 : @kernel.Thm) => @tactics.assume_tac(x1995)), t1998)
  let t1994 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))]))])
  let t2000 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(h : Num)")), @tactics.conj_tac), t1994), t1999])
  let t1993 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : Num, j + 1 < (n : Num) && !(j == (i : Num)) && adjacent_interval_cover((p : (Num) -> Num), j, i)"), (x1990 : @kernel.Thm) => @tactics.mp_tac(x1990))
  let t1988 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t1987 = @tactics.then_tac(@tactics.disj1_tac, @int.asm_arith_tac)
  let t1985 = @meson.asm_meson_tac(@list.List([]))
  let t1986 = @list.List([@tactics.then_tac(@tactics.first_x_assum((x1982 : @kernel.Thm) => @tactics.subst_all_tac(x1982)), t1985), @int.asm_arith_tac])
  let t1989 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == (i : Num) + 1")), t1986), t1987])), t1988])
  let t1978 = @term_syntax.parse_term("(i : Num)")
  let t1979 = @term_syntax.parse_term("(r : Num)")
  let t1980 = @term_syntax.parse_term("(i : Num) + 1")
  let t1981 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1980, t1979, t1978]), thm_store.get("ADJACENT_INTERVAL_COVER_BETWEEN")))
  let t1977 = @simp.asm_rewrite_tac(@list.List([]))
  let t1976 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((r : Num)) <= (i : Num)"))
  let t2001 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.strip_tac), t1976), t1977), t1981), @tactics.ants_tac), t1989), t1993), t2000), @tactics.all_tac])
  let t1975 = @tactics.subgoal_then(@term_syntax.parse_term("∀ r : Num, (i : Num) + 1 <= r && r < (n : Num) → (p : (Num) -> Num)(r) <= i"), (x1972 : @kernel.Thm) => @tactics.label_tac("right", x1972))
  let t1967 = @meson.asm_meson_tac(@list.List([]))
  let t1968 = @tactics.then_tac(@tactics.disch_then((x1964 : @kernel.Thm) => @tactics.assume_tac(x1964)), t1967)
  let t1963 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))]))])
  let t1969 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(h : Num)")), @tactics.conj_tac), t1963), t1968])
  let t1962 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : Num, j + 1 < (n : Num) && !(j == (i : Num)) && adjacent_interval_cover((p : (Num) -> Num), j, i)"), (x1959 : @kernel.Thm) => @tactics.mp_tac(x1959))
  let t1957 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t1958 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.disj1_tac, @int.asm_arith_tac)])), t1957])
  let t1953 = @term_syntax.parse_term("(i : Num)")
  let t1954 = @term_syntax.parse_term("(i : Num)")
  let t1955 = @term_syntax.parse_term("(r : Num)")
  let t1956 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1955, t1954, t1953]), thm_store.get("ADJACENT_INTERVAL_COVER_BETWEEN")))
  let t1952 = @simp.asm_rewrite_tac(@list.List([]))
  let t1951 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (p : (Num) -> Num)((r : Num))"))
  let t1950 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), @tactics.all_tac])
  let t1949 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == (i : Num)"))
  let t1970 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t1949), t1950), t1951), t1952), t1956), @tactics.ants_tac), t1958), t1962), t1969), @tactics.all_tac])
  let t1948 = @tactics.subgoal_then(@term_syntax.parse_term("∀ r : Num, r <= (i : Num) → i < (p : (Num) -> Num)(r)"), (x1945 : @kernel.Thm) => @tactics.label_tac("left", x1945))
  let t1942 = @tactics.pop_assum((x1939 : @kernel.Thm) => @tactics.label_tac("noreturn", x1939))
  let t1937 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t1935 = @term_syntax.parse_term("(j : Num)")
  let t1936 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1935]))
  let t1943 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(@tactics.strip_assume_tac)), t1936), t1937), @int.asm_arith_tac), t1942])
  let t1931 = @class.asm_cases_tac(@term_syntax.parse_term("∃ j : Num, j + 1 < (n : Num) && !(j == (i : Num)) && adjacent_interval_cover((p : (Num) -> Num), j, i)"))
  let t1927 = @simp.simp_tac(@list.List([]))
  let t1928 = @tactics.then_tac(@tactics.disch_then(fn(x1926 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@bool.conjunct1(x1926))
  }), t1927)
  let t1929 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1928])
  let t1920 = @term_syntax.parse_term("(i : Num) + 1")
  let t1930 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1922 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1921 : @kernel.Thm) => @bool.spec(t1920, x1921))(x1922))
  }), @tactics.ants_tac), t1929), @tactics.all_tac])
  let t1916 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) < (n : Num)"), (x1913 : @kernel.Thm) => @tactics.assume_tac(x1913))
  let t1910 = @simp.simp_tac(@list.List([]))
  let t1911 = @list.List([@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)"))), @int.arith_tac), t1910])
  let t1907 = @term_syntax.parse_term("(i : Num)")
  let t1912 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("cycle", fn(x1909 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1908 : @kernel.Thm) => @bool.spec(t1907, x1908))(x1909))
  }), @tactics.ants_tac), t1911), @tactics.all_tac])
  let t1903 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) < (n : Num)"), (x1900 : @kernel.Thm) => @tactics.assume_tac(x1900))
  let t1898 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac))
  let t1897 = @tactics.use_then("cycle", (x1894 : @kernel.Thm) => @tactics.accept_tac(x1894))
  let t1899 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.use_then("nontrivial", (x1891 : @kernel.Thm) => @tactics.mp_tac(x1891)), @int.arith_tac), t1897])), t1898])
  let t1889 = @term_syntax.parse_term("(n : Num)")
  let t1890 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t1889]), thm_store.get("FINITE_CYCLIC_CROSSING")))
  let t1888 = @theorems.intro_tac("odd nontrivial cycle")
  let t2137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1888), t1890), @tactics.ants_tac), t1899), t1903), t1912), t1916), t1930), t1931), t1943), t1948), t1970), t1975), t2001), t2006), t2042), t2047), t2064), t2069), t2078), t2083), t2089), t2094), t2100), t2104), t2109), t2113), t2118), t2122), t2123), t2127), t2130), t2134), t2135), t2136)
  thm_store.set("FINITE_ODD_CYCLIC_RETURN", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ODD(n) && 2 < n && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) → (∃ i : Num, ∃ j : Num, i + 1 < n && j + 1 < n && !(j == i) && p(i + 1) <= i && i + 1 <= p(i) && adjacent_interval_cover(p, i, i) && adjacent_interval_cover(p, j, i))"), t2137))
}

///|
/// FINITE_ODD_CYCLIC_RETURN_CYCLE
fn step_57() -> Unit raise {
  let t2229 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL")]))])
  let t2230 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(r : Num) == (m : Num)"), (x2226 : @kernel.Thm) => @tactics.subst_all_tac(x2226)), t2229)
  let t2224 = @simp.asm_rewrite_tac(@list.List([]))
  let t2223 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2225 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2223), t2224)])
  let t2231 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num)) < SUC((m : Num))"), (x2220 : @kernel.Thm) => @tactics.assume_tac(x2220)), t2225), t2230])
  let t2219 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) < (m : Num)"))
  let t2232 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t2219), t2231)
  let t2217 = @int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))"))
  let t2218 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < SUC(m)")), t2217]))
  let t2233 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num)) - 1 == m"))])), t2218)
  let t2234 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))"))]))
  let t2235 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))"))]))
  let t2236 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))"))]))
  let t2237 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))")), @arith.thm("LT_REFL")]))
  let t2214 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL")]))])
  let t2215 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(r : Num) == SUC((m : Num))"), (x2211 : @kernel.Thm) => @tactics.subst_all_tac(x2211)), t2214)
  let t2210 = @tactics.use_then("qbound", @tactics.match_mp_tac)
  let t2216 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2210), @int.asm_arith_tac), t2215])
  let t2209 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) < SUC((m : Num))"))
  let t2238 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t2209), t2216), t2237, t2236, t2235, t2234, t2233, t2232])
  let t2208 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2207 = @tactics.exists_tac(@term_syntax.parse_term("(r : Num) => if r < SUC((m : Num)) { (q : (Num) -> Num)(r) } else { (i : Num) }"))
  let t2206 = @tactics.exists_tac(@term_syntax.parse_term("SUC((m : Num))"))
  let t2204 = @tactics.disch_then((x2201 : @kernel.Thm) => @tactics.label_tac("qbound", x2201))
  let t2196 = @simp.asm_rewrite_tac(@list.List([]))
  let t2197 = @simp.asm_rewrite_tac(@list.List([]))
  let t2198 = @simp.asm_rewrite_tac(@list.List([]))
  let t2194 = @simp.simp_tac(@list.List([]))
  let t2195 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2194])
  let t2190 = @term_syntax.parse_term("(r : Num)")
  let t2193 = @tactics.use_then("cycle", fn(x2192 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2191 : @kernel.Thm) => @bool.spec(t2190, x2191))(x2192))
  })
  let t2199 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t2193), @tactics.ants_tac), t2195), t2198, t2197, t2196])
  let t2205 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t2199), t2204])
  let t2182 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t2183 = @term_syntax.parse_term("(i : Num)")
  let t2184 = @term_syntax.parse_term("(m : Num)")
  let t2185 = @term_syntax.parse_term("(n : Num)")
  let t2186 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2185, t2184, t2183, t2182]), thm_store.get("ADJACENT_INTERVAL_PATH_BOUND")))
  let t2178 = @meson.asm_meson_tac(@list.List([]))
  let t2176 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(q : (Num) -> Num)(0) == (i : Num)")))
  let t2177 = @list.List([@tactics.accept_tac(@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("(q : (Num) -> Num)(0) == (j : Num)")))), t2176])
  let t2174 = @term_syntax.parse_term("(q : (Num) -> Num)(0)")
  let t2175 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t2174)
  let t2179 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(m : Num) == 0"))]))), t2175), @tactics.conj_tac), t2177), t2178])
  let t2180 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(j : Num) == (i : Num)"), (x2171 : @kernel.Thm) => @tactics.assume_tac(x2171)), t2179), @int.asm_arith_tac])
  let t2181 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0")), t2180), @tactics.all_tac])
  let t2170 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (m : Num)"), (x2167 : @kernel.Thm) => @tactics.assume_tac(x2167))
  let t2166 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t2165 = @simp.asm_rewrite_tac(@list.List([]))
  let t2161 = @term_syntax.parse_term("(j : Num)")
  let t2162 = @term_syntax.parse_term("(i : Num)")
  let t2163 = @term_syntax.parse_term("(m : Num)")
  let t2164 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2163, t2162, t2161]), thm_store.get("ADJACENT_INTERVAL_REACHABLE_PATH")))
  let t2159 = @simp.asm_rewrite_tac(@list.List([]))
  let t2160 = @list.List([@tactics.then_tac(@tactics.use_then("reachable", @tactics.match_mp_tac), t2159), @tactics.all_tac])
  let t2158 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_reachable((p : (Num) -> Num), (m : Num), (i : Num), (j : Num))"), (x2155 : @kernel.Thm) => @tactics.assume_tac(x2155))
  let t2153 = @theorems.intro_tac("@m. reachable")
  let t2154 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2153])
  let t2149 = @term_syntax.parse_term("(h : Num)")
  let t2150 = @term_syntax.parse_term("(i : Num)")
  let t2151 = @term_syntax.parse_term("(n : Num)")
  let t2152 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2151, t2150, t2149]), thm_store.get("FINITE_CYCLIC_REACHABLE_ALL")))
  let t2147 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : Num)"))(@tactics.strip_assume_tac))
  let t2148 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2147])
  let t2144 = @term_syntax.parse_term("(i : Num)")
  let t2145 = @term_syntax.parse_term("(n : Num)")
  let t2146 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2145, t2144]), thm_store.get("FINITE_CYCLIC_SELFCOVER_EXIT")))
  let t2141 = @tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(@tactics.strip_assume_tac)
  let t2142 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(t2141))
  let t2143 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2142])
  let t2139 = @term_syntax.parse_term("(n : Num)")
  let t2140 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2139]), thm_store.get("FINITE_ODD_CYCLIC_RETURN")))
  let t2138 = @theorems.intro_tac("odd nontrivial cycle")
  let t2239 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2138), t2140), @tactics.ants_tac), t2143), t2146), @tactics.ants_tac), t2148), t2152), @tactics.ants_tac), t2154), t2158), t2160), t2164), t2165), t2166), t2170), t2181), t2186), @tactics.ants_tac), t2205), t2206), t2207), t2208), t2238)
  thm_store.set("FINITE_ODD_CYCLIC_RETURN_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ODD(n) && 2 < n && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) → (∃ k : Num, ∃ q : (Num) -> Num, 1 < k && (∀ r : Num, r <= k → q(r) + 1 < n) && q(0) == q(k) && p(q(0) + 1) <= q(0) && q(0) + 1 <= p(q(0)) && adjacent_interval_cover(p, q(0), q(0)) && !(q(k - 1) == q(0)) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))))"), t2239))
}

///|
/// PATH_FIRST_RETURN_CYCLE
fn step_58() -> Unit raise {
  let t2352 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB2"), @arith.thm("LT_ADD_LCANCEL")]))
  let t2351 = @tactics.use_then("slt", (x2348 : @kernel.Thm) => @tactics.mp_tac(x2348))
  let t2347 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2346 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")]))
  let t2345 = @tactics.disch_then((x2342 : @kernel.Thm) => @tactics.label_tac("slt", x2342))
  let t2353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), t2345), @tactics.beta_tac), t2346), t2347), t2351), t2352)
  let t2340 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_0")]))
  let t2338 = @term_syntax.parse_term("(q : (Num) -> A)((r : Num))")
  let t2339 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t2338)
  let t2337 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) == p"))]))
  let t2336 = @tactics.use_then("last", (x2333 : @kernel.Thm) => @tactics.mp_tac(x2333))
  let t2332 = @tactics.disch_then((x2329 : @kernel.Thm) => @tactics.label_tac("repeat", x2329))
  let t2327 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("(r : Num) + SUC((d : Num)) - 1 == r + d"))])))
  let t2354 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB2"), @int.arith_rule(@term_syntax.parse_term("SUC((d : Num)) - 1 == d"))]))), t2327), t2332), t2336), t2337), t2339), t2340)
  let t2326 = @meson.asm_meson_tac(@list.List([]))
  let t2355 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@arith.thm("ADD_0")]))), t2326)
  let t2325 = @tactics.use_then("return", (x2322 : @kernel.Thm) => @tactics.accept_tac(x2322))
  let t2356 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@arith.thm("ADD_0"), @arith.thm("ADD_SUB2")]))), t2325)
  let t2321 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB2"), @arith.thm("LE_ADD_LCANCEL")]))
  let t2320 = @tactics.use_then("sbound", (x2317 : @kernel.Thm) => @tactics.mp_tac(x2317))
  let t2316 = @tactics.use_then("bound", @tactics.match_mp_tac)
  let t2315 = @tactics.disch_then((x2312 : @kernel.Thm) => @tactics.label_tac("sbound", x2312))
  let t2357 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), t2315), @tactics.beta_tac), t2316), t2320), t2321)
  let t2310 = @simp.asm_rewrite_tac(@list.List([]))
  let t2358 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB2"), @int.arith_rule(@term_syntax.parse_term("(1 < SUC((d : Num))) == !(d == 0)"))])), t2310), t2357, t2356, t2355, t2354, t2353])
  let t2309 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2308 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num) => (q : (Num) -> A)((r : Num) + s)"))
  let t2307 = @tactics.use_then("rpos", fn(x2305 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2305
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2304 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB2"), @arith.thm("LT_ADDR")]))
  let t2300 = @term_syntax.parse_term("(r : Num) + SUC((d : Num)) - r")
  let t2303 = @tactics.use_then("minimal", fn(x2302 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2301 : @kernel.Thm) => @bool.spec(t2300, x2301))(x2302))
  })
  let t2296 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_SUB2"), @int.arith_rule(@term_syntax.parse_term("(1 < SUC((d : Num))) == !(d == 0)"))])), @tactics.all_tac])
  let t2295 = @tactics.subgoal_then(@term_syntax.parse_term("1 < (r : Num) + SUC((d : Num)) - r"), (x2292 : @kernel.Thm) => @tactics.assume_tac(x2292))
  let t2290 = @simp.asm_rewrite_tac(@list.List([]))
  let t2288 = @term_syntax.parse_term("(q : (Num) -> A)(SUC((r : Num)))")
  let t2289 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t2288)
  let t2287 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) == p"))]))
  let t2286 = @tactics.use_then("last", (x2283 : @kernel.Thm) => @tactics.mp_tac(x2283))
  let t2282 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("(r : Num) + SUC(0) - 1 == r"))])))
  let t2291 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x2279 : @kernel.Thm) => @tactics.subst_all_tac(x2279)), t2282), t2286), t2287), t2289), t2290), @tactics.all_tac])
  let t2278 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : Num) == 0)"), (x2275 : @kernel.Thm) => @tactics.assume_tac(x2275))
  let t2274 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))((x2271 : @kernel.Thm) => @tactics.subst_all_tac(x2271)))
  let t2268 = @simp.rewrite_rule(@list.List([@arith.thm("LT_EXISTS")]))
  let t2270 = @tactics.use_then("rlt", fn(x2269 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2268(x2269))
  })
  let t2264 = @tactics.disch_then((x2261 : @kernel.Thm) => @tactics.label_tac("return", x2261))
  let t2259 = @theorems.intro_tac("rpos rlt")
  let t2258 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2257 = @simp.asm_rewrite_tac(@list.List([]))
  let t2255 = @term_syntax.parse_term("(q : (Num) -> A)")
  let t2256 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t2255]))
  let t2250 = @theorems.intro_tac("@k. (@q. length bound closed base last path) minimal")
  let t2249 = @simp.rewrite_tac(@list.List([]))
  let t2251 = @list.List([@tactics.then_tac(@tactics.remove_then("exists", (x2246 : @kernel.Thm) => @tactics.mp_tac(x2246)), t2249), t2250])
  let t2245 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(k : Num) => ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → (v : (A) -> Bool)(q(r))) && q(0) == q(k) && (w : (A) -> Bool)(q(0)) && !(q(k - 1) == q(0)) && (∀ r : Num, r < k → (e : (A, A) -> Bool)(q(r), q(SUC(r))))"), @arith.thm("num_WOP"))).0))
  let t2244 = @tactics.disch_then((x2241 : @kernel.Thm) => @tactics.label_tac("exists", x2241))
  let t2359 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2244), t2245), @tactics.ants_tac), t2251), t2256), t2257), t2258), t2259), t2264), t2270), t2274), t2278), t2291), t2295), t2296), t2303), t2304), t2307), t2308), t2309), t2358)
  thm_store.set("PATH_FIRST_RETURN_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ w : (A) -> Bool, (∃ k : Num, ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → v(q(r))) && q(0) == q(k) && w(q(0)) && !(q(k - 1) == q(0)) && (∀ r : Num, r < k → e(q(r), q(SUC(r))))) → (∃ k : Num, ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → v(q(r))) && q(0) == q(k) && w(q(0)) && (∀ r : Num, 0 < r && r < k → !(q(r) == q(0))) && (∀ r : Num, r < k → e(q(r), q(SUC(r)))))"), t2359))
}

///|
/// PATH_SIMPLE_CYCLE
fn step_59() -> Unit raise {
  let t2471 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2472 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2471), @int.asm_arith_tac)])
  let t2473 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) <= (r : Num)) && !(SUC(i) <= r)"), @tactics.strip_assume_tac), t2472)
  let t2469 = @simp.asm_rewrite_tac(@list.List([]))
  let t2466 = @term_syntax.parse_term("(s : Num)")
  let t2470 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("path", fn(x2468 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2467 : @kernel.Thm) => @bool.spec(t2466, x2467))(x2468))
  }), t2469)])
  let t2465 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num)) + ((s : Num) - r) == SUC(s)"), (x2462 : @kernel.Thm) => @tactics.subst1_tac(x2462))
  let t2461 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL"), @int.arith_rule(@term_syntax.parse_term("!(SUC((r : Num)) <= r)"))]))
  let t2474 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x2458 : @kernel.Thm) => @tactics.subst_all_tac(x2458)), t2461), t2465), t2470), t2473])
  let t2475 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (r : Num)")), t2474)
  let t2456 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2457 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2456), @int.asm_arith_tac)])
  let t2476 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) <= (r : Num) && SUC(i) <= r"), @tactics.strip_assume_tac), t2457), t2475])
  let t2455 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (r : Num)"))
  let t2477 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), t2455), t2476)
  let t2452 = @simp.asm_rewrite_tac(@list.List([]))
  let t2449 = @term_syntax.parse_term("(i : Num) + ((s : Num) - (r : Num))")
  let t2453 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("first", fn(x2451 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2450 : @kernel.Thm) => @bool.spec(t2449, x2450))(x2451))
  }), t2452), @int.asm_arith_tac)
  let t2448 = @simp.asm_rewrite_tac(@list.List([]))
  let t2445 = @term_syntax.parse_term("(i : Num)")
  let t2454 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("first", fn(x2447 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2446 : @kernel.Thm) => @bool.spec(t2445, x2446))(x2447))
  }), t2448), @int.asm_arith_tac), t2453])
  let t2444 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t2443 = @theorems.intro_tac("ipos ilt")
  let t2478 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t2443), @tactics.beta_tac), t2444), @class.cond_cases_tac), t2454)
  let t2442 = @tactics.use_then("base", (x2439 : @kernel.Thm) => @tactics.accept_tac(x2439))
  let t2479 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))), t2442)
  let t2438 = @tactics.use_then("closed", (x2435 : @kernel.Thm) => @tactics.accept_tac(x2435))
  let t2434 = @tactics.use_then("rs", fn(x2424 : @kernel.Thm) -> @tactics.Tactic {
    let rth = x2424
    @tactics.use_then("sk", fn(x2426 : @kernel.Thm) -> @tactics.Tactic raise {
      let sth = x2426
      let t2432 = @bool.conj(rth, sth)
      let t2431 = @int.arith_rule(@term_syntax.parse_term("∀ r : Num, ∀ s : Num, ∀ k : Num, r < s && s < k → s - r <= k"))
      let t2429 = @term_syntax.parse_term("(k : Num)")
      let t2430 = @term_syntax.parse_term("(s : Num)")
      let t2433 = @drule.match_mp(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num)"), t2430, t2429]), t2431))(t2432)
      let t2428 = @term_syntax.parse_term("(s : Num) - (r : Num)")
      let eth = @drule.match_mp(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num)"), t2428]), @arith.thm("SUB_ADD")))(t2433)
      @simp.rewrite_tac(@list.List([eth]))
    })
  })
  let t2423 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT"))]))
  let t2480 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))), t2423), t2434), t2438)
  let t2421 = @tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), @int.asm_arith_tac)
  let t2422 = @list.List([@tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), @int.asm_arith_tac), t2421])
  let t2481 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), @class.cond_cases_tac), t2422)
  let t2482 = @list.List([@tactics.use_then("newlength", (x2418 : @kernel.Thm) => @tactics.accept_tac(x2418)), t2481, t2480, t2479, t2478, t2477])
  let t2417 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2416 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i <= (r : Num) { (q : (Num) -> A)(i) } else { q(i + ((s : Num) - r)) }"))
  let t2415 = @tactics.use_then("shorter", fn(x2413 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2413
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2409 = @term_syntax.parse_term("(k : Num) - ((s : Num) - (r : Num))")
  let t2412 = @tactics.use_then("minimal", fn(x2411 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2410 : @kernel.Thm) => @bool.spec(t2409, x2410))(x2411))
  })
  let t2405 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x2400 : String) -> @tactics.Tactic {
    let s = x2400
    @tactics.use_then(s, (x2402 : @kernel.Thm) => @tactics.mp_tac(x2402))
  }, @list.List(["rs", "sk", "rpos"])), @int.arith_tac), @tactics.all_tac])
  let t2398 = @theorems.destruct_tac("after newlength shorter")
  let t2399 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Num) < (k : Num) - ((s : Num) - r) && 1 < k - (s - r) && k - (s - r) < k"), t2398)
  let t2395 = @meson.asm_meson_tac(@list.List([]))
  let t2396 = @list.List([@tactics.then_tac(@tactics.first_x_assum((x2392 : @kernel.Thm) => @tactics.subst_all_tac(x2392)), t2395), @int.asm_arith_tac])
  let t2397 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == 0")), t2396), @tactics.all_tac])
  let t2391 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (r : Num)"), (x2388 : @kernel.Thm) => @tactics.label_tac("rpos", x2388))
  let t2386 = @tactics.disch_then((x2383 : @kernel.Thm) => @tactics.label_tac("repeat", x2383))
  let t2381 = @theorems.intro_tac("rs sk")
  let t2379 = @term_syntax.parse_term("(s : Num)")
  let t2380 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t2379]))
  let t2378 = @simp.asm_rewrite_tac(@list.List([]))
  let t2376 = @term_syntax.parse_term("(q : (Num) -> A)")
  let t2377 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t2376]))
  let t2371 = @theorems.intro_tac("@k. (@q. length bound closed base first path) minimal")
  let t2370 = @simp.rewrite_tac(@list.List([]))
  let t2369 = @tactics.remove_then("exists", (x2366 : @kernel.Thm) => @tactics.mp_tac(x2366))
  let t2372 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PATH_FIRST_RETURN_CYCLE")), t2369), t2370), t2371])
  let t2365 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(k : Num) => ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → (v : (A) -> Bool)(q(r))) && q(0) == q(k) && (w : (A) -> Bool)(q(0)) && (∀ r : Num, 0 < r && r < k → !(q(r) == q(0))) && (∀ r : Num, r < k → (e : (A, A) -> Bool)(q(r), q(SUC(r))))"), @arith.thm("num_WOP"))).0))
  let t2364 = @tactics.disch_then((x2361 : @kernel.Thm) => @tactics.label_tac("exists", x2361))
  let t2483 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2364), t2365), @tactics.ants_tac), t2372), t2377), t2378), t2380), t2381), t2386), t2391), t2397), t2399), t2405), t2412), t2415), t2416), t2417), t2482)
  thm_store.set("PATH_SIMPLE_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ w : (A) -> Bool, (∃ k : Num, ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → v(q(r))) && q(0) == q(k) && w(q(0)) && !(q(k - 1) == q(0)) && (∀ r : Num, r < k → e(q(r), q(SUC(r))))) → (∃ k : Num, ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → v(q(r))) && q(0) == q(k) && w(q(0)) && (∀ r : Num, ∀ s : Num, r < s && s < k → !(q(r) == q(s))) && (∀ r : Num, r < k → e(q(r), q(SUC(r)))))"), t2483))
}

///|
/// PATH_SHORTEST_SIMPLE_CYCLE
fn step_60() -> Unit raise {
  let t2636 = @tactics.use_then("return", (x2633 : @kernel.Thm) => @tactics.accept_tac(x2633))
  let t2632 = @int.arith_rule(@term_syntax.parse_term("!(SUC((r : Num)) < SUC(r))"))
  let t2637 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) < SUC(r)")), t2632])), t2636)])
  let t2638 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (r : Num)"), (x2629 : @kernel.Thm) => @tactics.subst_all_tac(x2629)), t2637)
  let t2627 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2628 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2627), @int.asm_arith_tac)])
  let t2639 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) < SUC((r : Num)) && SUC(i) < SUC(r)"), @tactics.strip_assume_tac), t2628), t2638])
  let t2626 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (r : Num)"))
  let t2640 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), t2626), t2639)
  let t2625 = @tactics.use_then("distinct", @tactics.match_mp_tac)
  let t2624 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.beta_tac, @simp.asm_rewrite_tac(@list.List([])))])
  let t2623 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) < SUC((r : Num))"), (x2620 : @kernel.Thm) => @tactics.assume_tac(x2620))
  let t2619 = @term_syntax.parse_term("(j : Num)")
  let t2641 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2619])), @tactics.strip_tac), t2623), t2624), t2625), @int.asm_arith_tac)
  let t2618 = @tactics.use_then("base", (x2615 : @kernel.Thm) => @tactics.accept_tac(x2615))
  let t2642 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((r : Num))"))]))), t2618)
  let t2614 = @int.arith_rule(@term_syntax.parse_term("!(SUC((r : Num)) < SUC(r))"))
  let t2643 = @tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((r : Num))")), t2614])))
  let t2613 = @tactics.use_then("bound", @tactics.match_mp_tac)
  let t2644 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), @class.cond_cases_tac), t2613), @int.asm_arith_tac), t2643, t2642, t2641, t2640])
  let t2612 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2611 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i < SUC((r : Num)) { (q : (Num) -> A)(i) } else { q(0) }"))
  let t2610 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) == p"))]))
  let t2609 = @tactics.use_then("minimal", fn(x2604 : @kernel.Thm) -> @tactics.Tactic raise {
    let mth_1 = x2604
    let t2606 = @kernel.assume_rule(@term_syntax.parse_term("(r : Num) + 1 < (k : Num)"))
    let t2607 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("0 < (r : Num)")), t2606)
    let t2608 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("0 < (r : Num) && r + 1 < (k : Num) → SUC(r) < k")))(t2607)
    @tactics.mp_tac(@drule.match_mp(@bool.spec(@term_syntax.parse_term("SUC((r : Num))"), mth_1))(t2608))
  })
  let t2603 = @tactics.disch_then((x2600 : @kernel.Thm) => @tactics.label_tac("return", x2600))
  let t2645 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.strip_tac), t2603), t2609), t2610), t2611), t2612), t2644)
  let t2587 = @tactics.use_then("indexbound", fn(x2583 : @kernel.Thm) -> @tactics.Tactic raise {
    let ith = x2583
    let t2585 = @kernel.assume_rule(@term_syntax.parse_term("(i : Num) < (l : Num)"))
    let t2586 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(i : Num)"), ith))(t2585)
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("!((i : Num) <= (r : Num))"))]))(t2586))
  })
  let t2582 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2588 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2582), t2587)])
  let t2589 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) <= (r : Num)) && !(SUC(i) <= r)"), @tactics.strip_assume_tac), t2588)
  let t2581 = @tactics.use_then("chord", (x2578 : @kernel.Thm) => @tactics.accept_tac(x2578))
  let t2577 = @tactics.use_then("jump", fn(x2575 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2575
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2574 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL"), @int.arith_rule(@term_syntax.parse_term("!(SUC((r : Num)) <= r)"))]))
  let t2590 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x2571 : @kernel.Thm) => @tactics.subst_all_tac(x2571)), t2574), t2577), t2581), t2589])
  let t2591 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (r : Num)")), t2590)
  let t2569 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2570 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2569), @int.asm_arith_tac)])
  let t2592 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) <= (r : Num) && SUC(i) <= r"), @tactics.strip_assume_tac), t2570), t2591])
  let t2568 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (r : Num)"))
  let t2567 = @simp.expand_tac("h")
  let t2593 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t2567), @tactics.beta_tac), t2568), t2592)
  let t2564 = @simp.asm_rewrite_tac(@list.List([]))
  let t2561 = @term_syntax.parse_term("(j : Num)")
  let t2565 = @tactics.then_tac(@tactics.use_then("indexbound", fn(x2563 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2562 : @kernel.Thm) => @bool.spec(t2561, x2562))(x2563))
  }), t2564)
  let t2560 = @simp.asm_rewrite_tac(@list.List([]))
  let t2556 = @term_syntax.parse_term("(j : Num)")
  let t2557 = @list.List([@term_syntax.parse_term("(i : Num)"), t2556])
  let t2566 = @list.List([@tactics.then_tac(@tactics.use_then("indexorder", fn(x2559 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2558 : @kernel.Thm) => @bool.specl(t2557, x2558))(x2559))
  }), t2560), t2565])
  let t2555 = @tactics.use_then("distinct", @tactics.match_mp_tac)
  let t2554 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("COND_RAND"))]))
  let t2553 = @simp.expand_tac("h")
  let t2552 = @term_syntax.parse_term("(j : Num)")
  let t2594 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2552])), @tactics.strip_tac), t2553), @tactics.beta_tac), t2554), t2555), @tactics.conj_tac), t2566)
  let t2551 = @tactics.use_then("base", (x2548 : @kernel.Thm) => @tactics.accept_tac(x2548))
  let t2547 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t2595 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), @tactics.beta_tac), t2547), t2551)
  let t2545 = @tactics.use_then("closed", (x2542 : @kernel.Thm) => @tactics.accept_tac(x2542))
  let t2546 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2545)])
  let t2541 = @tactics.subgoal_then(@term_syntax.parse_term("0 <= (r : Num) && !((l : Num) <= r)"), @tactics.strip_assume_tac)
  let t2596 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), @tactics.beta_tac), t2541), t2546)
  let t2597 = @tactics.use_then("hbound", (x2538 : @kernel.Thm) => @tactics.accept_tac(x2538))
  let t2598 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2597, t2596, t2595, t2594, t2593])
  let t2537 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2536 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Num) -> A)"))
  let t2535 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) == p"))]))
  let t2534 = @tactics.use_then("minimal", fn(x2531 : @kernel.Thm) -> @tactics.Tactic raise {
    let mth = x2531
    let t2533 = @kernel.assume_rule(@term_syntax.parse_term("(l : Num) < (k : Num)"))
    @tactics.mp_tac(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(l : Num)"), mth))(t2533))
  })
  let t2526 = @simp.asm_rewrite_tac(@list.List([]))
  let t2525 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) <= (r : Num)"))
  let t2524 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) <= (r : Num)"))
  let t2523 = @term_syntax.parse_term("(j : Num)")
  let t2527 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2523])), @tactics.strip_tac), t2524), t2525), t2526), @int.asm_arith_tac)
  let t2528 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @class.cond_cases_tac), @int.asm_arith_tac)
  let t2522 = @tactics.use_then("bound", @tactics.match_mp_tac)
  let t2521 = @simp.expand_tac("h")
  let t2529 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t2521), @tactics.beta_tac), @class.cond_cases_tac), t2522), @int.asm_arith_tac), t2528, t2527])
  let t2530 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t2529), @tactics.all_tac])
  let t2519 = @theorems.destruct_tac("hbound indexbound indexorder")
  let t2520 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ i : Num, i <= (l : Num) → (v : (A) -> Bool)((h : (Num) -> A)(i))) && (∀ i : Num, i < l → (if i <= (r : Num) { i } else { i + (d : Num) }) < (k : Num)) && (∀ i : Num, ∀ j : Num, i < j && j < l → (if i <= r { i } else { i + d }) < (if j <= r { j } else { j + d }))"), t2519)
  let t2518 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Num) -> A) == ((i : Num) => if i <= (r : Num) { (q : (Num) -> A)(i) } else { q(i + (d : Num)) })"))
  let t2517 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num)) + (d : Num) == (s : Num)"), (x2514 : @kernel.Thm) => @tactics.label_tac("jump", x2514))
  let t2512 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), @int.asm_arith_tac), @tactics.all_tac])
  let t2511 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (d : Num) && d <= (k : Num) && 1 < (l : Num) && l < k && l + d == k"), @tactics.strip_assume_tac)
  let t2510 = @simp.abbrev_tac(@term_syntax.parse_term("(l : Num) == (k : Num) - (d : Num)"))
  let t2509 = @simp.abbrev_tac(@term_syntax.parse_term("(d : Num) == (s : Num) - SUC((r : Num))"))
  let t2508 = @tactics.disch_then((x2505 : @kernel.Thm) => @tactics.label_tac("chord", x2505))
  let t2503 = @term_syntax.parse_term("(s : Num)")
  let t2646 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t2503])), @tactics.strip_tac), t2508), t2509), t2510), t2511), t2512), t2517), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2518), t2520), t2530), t2534), t2535), t2536), t2537), t2598), t2645])
  let t2502 = @simp.asm_rewrite_tac(@list.List([]))
  let t2500 = @term_syntax.parse_term("(q : (Num) -> A)")
  let t2501 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t2500]))
  let t2495 = @theorems.intro_tac("@k. (@q. length bound closed base distinct path) minimal")
  let t2494 = @simp.rewrite_tac(@list.List([]))
  let t2493 = @tactics.remove_then("exists", (x2490 : @kernel.Thm) => @tactics.mp_tac(x2490))
  let t2496 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PATH_SIMPLE_CYCLE")), t2493), t2494), t2495])
  let t2489 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(k : Num) => ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → (v : (A) -> Bool)(q(r))) && q(0) == q(k) && (w : (A) -> Bool)(q(0)) && (∀ r : Num, ∀ s : Num, r < s && s < k → !(q(r) == q(s))) && (∀ r : Num, r < k → (e : (A, A) -> Bool)(q(r), q(SUC(r))))"), @arith.thm("num_WOP"))).0))
  let t2488 = @tactics.disch_then((x2485 : @kernel.Thm) => @tactics.label_tac("exists", x2485))
  let t2647 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2488), t2489), @tactics.ants_tac), t2496), t2501), t2502), @tactics.conj_tac), t2646)
  thm_store.set("PATH_SHORTEST_SIMPLE_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ w : (A) -> Bool, (∃ k : Num, ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → v(q(r))) && q(0) == q(k) && w(q(0)) && !(q(k - 1) == q(0)) && (∀ r : Num, r < k → e(q(r), q(SUC(r))))) → (∃ k : Num, ∃ q : (Num) -> A, 1 < k && (∀ r : Num, r <= k → v(q(r))) && q(0) == q(k) && w(q(0)) && (∀ r : Num, ∀ s : Num, r < s && s < k → !(q(r) == q(s))) && (∀ r : Num, ∀ s : Num, r + 1 < s && s < k → !e(q(r), q(s))) && (∀ r : Num, 0 < r && r + 1 < k → !e(q(r), q(0))) && (∀ r : Num, r < k → e(q(r), q(SUC(r)))))"), t2647))
}

///|
/// PATH_SIMPLE_CYCLE_WAIT
fn step_61() -> Unit raise {
  let t2757 = @tactics.use_then("closed", fn(x2755 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x2755
    @simp.rewrite_tac(@list.List([th_2, @equal.gsym(@arith.thm("ONE"))]))
  })
  let t2758 = @list.List([@tactics.then_tac(@tactics.use_then("length", (x2752 : @kernel.Thm) => @tactics.mp_tac(x2752)), @int.arith_tac), t2757])
  let t2748 = @term_syntax.parse_term("0")
  let t2751 = @tactics.use_then("path", fn(x2750 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2749 : @kernel.Thm) => @bool.spec(t2748, x2749))(x2750))
  })
  let t2744 = @int.arith_rule(@term_syntax.parse_term("!(SUC((k : Num)) == k)"))
  let t2759 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL"), @int.arith_rule(@term_syntax.parse_term("!(SUC((k : Num)) < k)")), t2744])), t2751), @tactics.ants_tac), t2758)])
  let t2760 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (k : Num)"), (x2741 : @kernel.Thm) => @tactics.subst_all_tac(x2741)), t2759)
  let t2739 = @tactics.use_then("base", (x2736 : @kernel.Thm) => @tactics.accept_tac(x2736))
  let t2735 = @tactics.use_then("closed", fn(x2733 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x2733
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t2740 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL")])), t2735), t2739)])
  let t2761 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUC((i : Num)) == (k : Num)"), (x2730 : @kernel.Thm) => @tactics.assume_tac(x2730)), t2740), t2760])
  let t2762 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (k : Num)")), t2761)
  let t2728 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2729 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2728), @int.asm_arith_tac)])
  let t2763 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) < (k : Num)"), (x2725 : @kernel.Thm) => @tactics.assume_tac(x2725)), t2729), t2762])
  let t2724 = @class.asm_cases_tac(@term_syntax.parse_term("SUC((i : Num)) < (k : Num)"))
  let t2764 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), t2724), t2763)
  let t2720 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@arith.thm("ONE")]))])
  let t2716 = @term_syntax.parse_term("(k : Num)")
  let t2719 = @tactics.use_then("taildistinct", fn(x2718 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2717 : @kernel.Thm) => @bool.spec(t2716, x2717))(x2718))
  })
  let t2721 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2719), @tactics.ants_tac), t2720)])
  let t2722 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (k : Num)"), (x2710 : @kernel.Thm) => @tactics.subst_all_tac(x2710)), t2721)
  let t2709 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@arith.thm("ONE")]))])
  let t2706 = @term_syntax.parse_term("SUC((i : Num))")
  let t2723 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("taildistinct", fn(x2708 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2707 : @kernel.Thm) => @bool.spec(t2706, x2707))(x2708))
  }), @tactics.ants_tac), t2709), t2722])
  let t2702 = @simp.asm_rewrite_tac(@list.List([]))
  let t2701 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (k : Num)"))
  let t2700 = @simp.asm_rewrite_tac(@list.List([]))
  let t2699 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (k : Num)"), (x2696 : @kernel.Thm) => @tactics.assume_tac(x2696))
  let t2695 = @theorems.intro_tac("ipos ilt")
  let t2765 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t2695), @tactics.beta_tac), t2699), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2700), t2701), t2702), t2723)
  let t2693 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ONE"))]))
  let t2692 = @int.arith_rule(@term_syntax.parse_term("!((k : Num) + 1 == k)"))
  let t2694 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((k : Num) + 1 < k)")), t2692])), t2693)])
  let t2766 = @tactics.thenl(@tactics.then_tac(@tactics.beta_tac, @tactics.subgoal_then(@term_syntax.parse_term("0 < (k : Num)"), (x2689 : @kernel.Thm) => @tactics.assume_tac(x2689))), t2694)
  let t2687 = @tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @tactics.use_then("bound", @tactics.match_mp_tac)), @int.asm_arith_tac)
  let t2688 = @list.List([@tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), @int.asm_arith_tac), t2687])
  let t2686 = @simp.asm_rewrite_tac(@list.List([]))
  let t2685 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (k : Num)"))
  let t2767 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), t2685), t2686), t2688), t2766, t2765, t2764])
  let t2684 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2683 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i < (k : Num) { (q : (Num) -> A)(SUC(i)) } else { if i == k { q(0) } else { q(1) } }"))
  let t2679 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_LE")]))
  let t2680 = @tactics.then_tac(@tactics.disch_then((x2676 : @kernel.Thm) => @tactics.label_tac("same", x2676)), t2679)
  let t2674 = @tactics.use_then("different", (x2671 : @kernel.Thm) => @tactics.accept_tac(x2671))
  let t2670 = @tactics.use_then("closed", fn(x2668 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2668
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t2681 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x2665 : @kernel.Thm) => @tactics.subst_all_tac(x2665)), t2670), t2674), t2680])
  let t2664 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == (k : Num)"))
  let t2682 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)")), @tactics.strip_tac), t2664), t2681), @tactics.all_tac])
  let t2663 = @tactics.subgoal_then(@term_syntax.parse_term("∀ j : Num, 1 < j && j <= (k : Num) → !((q : (Num) -> A)(j) == q(1))"), (x2660 : @kernel.Thm) => @tactics.label_tac("taildistinct", x2660))
  let t2654 = @term_syntax.parse_term("1")
  let t2655 = @list.List([@term_syntax.parse_term("0"), t2654])
  let t2658 = @list.List([@tactics.then_tac(@tactics.use_then("distinct", fn(x2657 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2656 : @kernel.Thm) => @bool.specl(t2655, x2656))(x2657))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t2653 = @tactics.subgoal_then(@term_syntax.parse_term("!((q : (Num) -> A)(0) == q(1))"), (x2650 : @kernel.Thm) => @tactics.label_tac("different", x2650))
  let t2648 = @theorems.intro_tac("length bound closed base distinct path")
  let t2768 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2648), t2653), t2658), t2663), t2682), t2683), t2684), t2767)
  thm_store.set("PATH_SIMPLE_CYCLE_WAIT", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ k : Num, ∀ q : (Num) -> A, 1 < k && (∀ i : Num, i <= k → v(q(i))) && q(0) == q(k) && e(q(0), q(0)) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, i < k → e(q(i), q(SUC(i)))) → (∃ r : (Num) -> A, (∀ i : Num, i <= k + 1 → v(r(i))) && r(0) == r(k + 1) && (∀ i : Num, 0 < i && i < k + 1 → !(r(i) == r(0))) && (∀ i : Num, i < k + 1 → e(r(i), r(SUC(i)))))"), t2768))
}

///|
/// PATH_SIMPLE_CYCLE_WAITS
fn step_62() -> Unit raise {
  let t2869 = @term_syntax.parse_term("0")
  let t2872 = @tactics.use_then("path", fn(x2871 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2870 : @kernel.Thm) => @bool.spec(t2869, x2870))(x2871))
  })
  let t2873 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("closed", fn(x2867 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x2867
    @simp.rewrite_tac(@list.List([@equal.gsym(th_4), @arith.thm("ONE")]))
  }), t2872), @int.asm_arith_tac)
  let t2866 = @tactics.use_then("base", (x2863 : @kernel.Thm) => @tactics.accept_tac(x2863))
  let t2874 = @list.List([@tactics.then_tac(@tactics.use_then("closed", fn(x2861 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x2861
    @simp.rewrite_tac(@list.List([@equal.gsym(th_3)]))
  }), t2866), t2873])
  let t2860 = @simp.asm_rewrite_tac(@list.List([]))
  let t2859 = @class.asm_cases_tac(@term_syntax.parse_term("SUC((i : Num)) < (k : Num) + (t : Num)"))
  let t2875 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2859), t2860), t2874)])
  let t2876 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) < (k : Num) + (t : Num) && !(i < k) && !(SUC(i) < k)"), @tactics.strip_assume_tac), t2875)
  let t2856 = @tactics.use_then("base", (x2853 : @kernel.Thm) => @tactics.accept_tac(x2853))
  let t2852 = @tactics.use_then("closed", fn(x2850 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x2850
    @simp.rewrite_tac(@list.List([@equal.gsym(th_2)]))
  })
  let t2857 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL")])), t2852), t2856)])
  let t2858 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(k : Num) < k + (t : Num)"), (x2847 : @kernel.Thm) => @tactics.assume_tac(x2847)), t2857)])
  let t2877 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUC((i : Num)) == (k : Num)"), (x2844 : @kernel.Thm) => @tactics.assume_tac(x2844)), t2858), t2876])
  let t2878 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (k : Num)")), t2877)
  let t2842 = @tactics.use_then("path", @tactics.match_mp_tac)
  let t2843 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2842), @int.asm_arith_tac)])
  let t2879 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) < (k : Num)"), (x2839 : @kernel.Thm) => @tactics.assume_tac(x2839)), t2843), t2878])
  let t2838 = @class.asm_cases_tac(@term_syntax.parse_term("SUC((i : Num)) < (k : Num)"))
  let t2880 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), t2838), t2879)
  let t2835 = @tactics.use_then("different", (x2832 : @kernel.Thm) => @tactics.accept_tac(x2832))
  let t2836 = @tactics.then_tac(@tactics.use_then("closed", fn(x2829 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x2829
    let t2831 = @int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1), t2831]))
  }), t2835)
  let t2828 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@arith.thm("ONE")]))])
  let t2825 = @term_syntax.parse_term("SUC((i : Num))")
  let t2837 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("taildistinct", fn(x2827 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2826 : @kernel.Thm) => @bool.spec(t2825, x2826))(x2827))
  }), @tactics.ants_tac), t2828), t2836])
  let t2821 = @simp.asm_rewrite_tac(@list.List([]))
  let t2820 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (k : Num)"))
  let t2819 = @simp.asm_rewrite_tac(@list.List([]))
  let t2818 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (k : Num)"), (x2815 : @kernel.Thm) => @tactics.assume_tac(x2815))
  let t2814 = @theorems.intro_tac("ipos ilt")
  let t2881 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t2814), @tactics.beta_tac), t2818), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2819), t2820), t2821), t2837)
  let t2813 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("LT_REFL"), @equal.gsym(@arith.thm("ONE"))])), @int.asm_arith_tac)])
  let t2882 = @tactics.thenl(@tactics.then_tac(@tactics.beta_tac, @tactics.subgoal_then(@term_syntax.parse_term("0 < (k : Num)"), (x2810 : @kernel.Thm) => @tactics.assume_tac(x2810))), t2813)
  let t2808 = @tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @tactics.use_then("bound", @tactics.match_mp_tac)), @int.asm_arith_tac)
  let t2809 = @list.List([@tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), @int.asm_arith_tac), t2808])
  let t2807 = @simp.asm_rewrite_tac(@list.List([]))
  let t2806 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (k : Num)"))
  let t2883 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.beta_tac), t2806), t2807), t2809), t2882, t2881, t2880])
  let t2805 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2804 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i < (k : Num) { (q : (Num) -> A)(SUC(i)) } else { if i < k + (t : Num) { q(0) } else { q(1) } }"))
  let t2800 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_LE")]))
  let t2801 = @tactics.then_tac(@tactics.disch_then((x2797 : @kernel.Thm) => @tactics.label_tac("same", x2797)), t2800)
  let t2795 = @tactics.use_then("different", (x2792 : @kernel.Thm) => @tactics.accept_tac(x2792))
  let t2791 = @tactics.use_then("closed", fn(x2789 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2789
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t2802 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x2786 : @kernel.Thm) => @tactics.subst_all_tac(x2786)), t2791), t2795), t2801])
  let t2785 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == (k : Num)"))
  let t2803 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)")), @tactics.strip_tac), t2785), t2802), @tactics.all_tac])
  let t2784 = @tactics.subgoal_then(@term_syntax.parse_term("∀ j : Num, 1 < j && j <= (k : Num) → !((q : (Num) -> A)(j) == q(1))"), (x2781 : @kernel.Thm) => @tactics.label_tac("taildistinct", x2781))
  let t2775 = @term_syntax.parse_term("1")
  let t2776 = @list.List([@term_syntax.parse_term("0"), t2775])
  let t2779 = @list.List([@tactics.then_tac(@tactics.use_then("distinct", fn(x2778 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x2777 : @kernel.Thm) => @bool.specl(t2776, x2777))(x2778))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t2774 = @tactics.subgoal_then(@term_syntax.parse_term("!((q : (Num) -> A)(0) == q(1))"), (x2771 : @kernel.Thm) => @tactics.label_tac("different", x2771))
  let t2769 = @theorems.intro_tac("length wait bound closed base distinct path")
  let t2884 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2769), t2774), t2779), t2784), t2803), t2804), t2805), t2883)
  thm_store.set("PATH_SIMPLE_CYCLE_WAITS", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ k : Num, ∀ q : (Num) -> A, ∀ t : Num, 1 < k && 0 < t && (∀ i : Num, i <= k → v(q(i))) && q(0) == q(k) && e(q(0), q(0)) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, i < k → e(q(i), q(SUC(i)))) → (∃ r : (Num) -> A, (∀ i : Num, i <= k + t → v(r(i))) && r(0) == r(k + t) && (∀ i : Num, 0 < i && i < k + t → !(r(i) == r(0))) && (∀ i : Num, i < k + t → e(r(i), r(SUC(i)))))"), t2884))
}

///|
/// FINITE_INDEX_ENUMERATION
fn step_63() -> Unit raise {
  let t2895 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_CASES")]))
  let t2893 = @term_syntax.parse_term("(j : Num)")
  let t2894 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2893]))
  let t2891 = @tactics.disch_then(fn(x2889 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2889
    @simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM")]))(th)]))
  })
  let t2888 = @simp.asm_rewrite_tac(@list.List([]))
  let t2892 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t2888), t2891])
  let t2886 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t2887 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(i : Num) | i < (k : Num)}"), t2886]), @sets.thm("SURJECTIVE_IFF_INJECTIVE")))
  let t2885 = @theorems.intro_tac("bound distinct")
  let t2896 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2885), t2887), @tactics.ants_tac), t2892), t2894), @tactics.strip_tac), t2895)
  thm_store.set("FINITE_INDEX_ENUMERATION", @tactics.prove(@term_syntax.parse_term("∀ q : (Num) -> Num, ∀ k : Num, (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) → (∀ x : Num, x < k → (∃ i : Num, i < k && q(i) == x))"), t2896))
}

///|
/// FINITE_PATH_NEXT_COVER
fn step_64() -> Unit raise {
  let t2910 = @meson.asm_meson_tac(@list.List([@arith.thm("NOT_LE"), @int.arith_rule(@term_syntax.parse_term("∀ r : Num, ∀ s : Num, r < s → s == r + 1 || r + 1 < s"))]))
  let t2907 = @theorems.intro_tac("@s. sbound same")
  let t2906 = @simp.asm_rewrite_tac(@list.List([]))
  let t2903 = @term_syntax.parse_term("(x : Num)")
  let t2908 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2905 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2904 : @kernel.Thm) => @bool.spec(t2903, x2904))(x2905))
  }), t2906), t2907)
  let t2909 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2908])
  let t2898 = @term_syntax.parse_term("(k : Num)")
  let t2899 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(q : (Num) -> Num)"), t2898]), thm_store.get("FINITE_INDEX_ENUMERATION")))
  let t2897 = @theorems.intro_tac("bound distinct chordless next xbound cover unseen")
  let t2911 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2897), t2899), @tactics.ants_tac), t2909), t2910)
  thm_store.set("FINITE_PATH_NEXT_COVER", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ r : Num, ∀ x : Num, (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && r + 1 < k && x < k && adjacent_interval_cover(p, q(r), x) && (∀ s : Num, s <= r → !(q(s) == x)) → x == q(r + 1)"), t2911))
}

///|
/// FINITE_PATH_NEXT_OUTSIDE
fn step_65() -> Unit raise {
  let t2916 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("∀ s : Num, ∀ r : Num, s <= r → s < r + 1"))]))
  let t2915 = @list.List([@int.asm_arith_tac, @theorems.intro_tac("@s. sle same")])
  let t2914 = @kernel.assume_rule(@term_syntax.parse_term("∀ x : Num, (a : Num) <= x && x <= (b : Num) → (∃ s : Num, s <= (r : Num) && (q : (Num) -> Num)(s) == x)"))
  let t2917 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num) + 1)"), t2914)), @tactics.ants_tac), t2915), t2916)
  let t2918 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2917])
  let t2919 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(b : Num) < (q : (Num) -> Num)((r : Num) + 1)")), t2918)
  let t2920 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t2919])
  let t2913 = @class.asm_cases_tac(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num) + 1) < (a : Num)"))
  let t2912 = @theorems.intro_tac("distinct next range full")
  let t2921 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2912), t2913), t2920)
  thm_store.set("FINITE_PATH_NEXT_OUTSIDE", @tactics.prove(@term_syntax.parse_term("∀ q : (Num) -> Num, ∀ k : Num, ∀ r : Num, ∀ a : Num, ∀ b : Num, (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && r + 1 < k && (∀ s : Num, s <= r → a <= q(s) && q(s) <= b) && (∀ x : Num, a <= x && x <= b → (∃ s : Num, s <= r && q(s) == x)) → q(r + 1) < a || b < q(r + 1)"), t2921))
}

///|
/// FINITE_PATH_ZIGZAG_DOWN
fn step_66() -> Unit raise {
  let t3068 = @simp.asm_rewrite_tac(@list.List([]))
  let t3067 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num)"))
  let t3066 = @list.List([@int.asm_arith_tac, @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Num)"))(@tactics.strip_assume_tac))])
  let t3063 = @term_syntax.parse_term("(x : Num)")
  let t3069 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("full", fn(x3065 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3064 : @kernel.Thm) => @bool.spec(t3063, x3064))(x3065))
  }), @tactics.ants_tac), t3066), t3067), t3068), @int.asm_arith_tac)
  let t3059 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3070 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(r : Num) + 1")), t3059), t3069])
  let t3058 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == (lo : Num) - 1"))
  let t3071 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), @tactics.strip_tac), t3058), t3070)
  let t3055 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac)])
  let t3056 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == (r : Num) + 1"), (x3052 : @kernel.Thm) => @tactics.subst_all_tac(x3052)), t3055)
  let t3050 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t3051 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3050])
  let t3047 = @term_syntax.parse_term("(s : Num)")
  let t3057 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("range", fn(x3049 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3048 : @kernel.Thm) => @bool.spec(t3047, x3048))(x3049))
  }), @tactics.ants_tac), t3051), @int.asm_arith_tac), t3056])
  let t3043 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Num) <= (r : Num)"))
  let t3072 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3043), t3057), t3071])
  let t3042 = @simp.asm_rewrite_tac(@list.List([]))
  let t3038 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t3039 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3038])
  let t3034 = @term_syntax.parse_term("(s : Num)")
  let t3037 = @tactics.use_then("range", fn(x3036 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3035 : @kernel.Thm) => @bool.spec(t3034, x3035))(x3036))
  })
  let t3040 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3037), @tactics.ants_tac), t3039), @int.asm_arith_tac)])
  let t3030 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3029 = @simp.asm_rewrite_tac(@list.List([]))
  let t3025 = @term_syntax.parse_term("(p : (Num) -> Num)((hi : Num) + 1)")
  let t3026 = @term_syntax.parse_term("(r : Num)")
  let t3027 = @term_syntax.parse_term("(k : Num)")
  let t3028 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3041 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3028, t3027, t3026, t3025]), thm_store.get("FINITE_PATH_NEXT_COVER"))), t3029), t3030), t3040), @tactics.all_tac])
  let t3024 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((hi : Num) + 1) == (q : (Num) -> Num)((r : Num) + 1)"), (x3021 : @kernel.Thm) => @tactics.label_tac("endpointvalue", x3021))
  let t3018 = @simp.asm_rewrite_tac(@list.List([]))
  let t3019 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3018), @int.asm_arith_tac), @tactics.all_tac])
  let t3017 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), p((hi : Num) + 1))"), (x3014 : @kernel.Thm) => @tactics.label_tac("coversendpoint", x3014))
  let t3009 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t3010 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3009])
  let t3005 = @term_syntax.parse_term("(s : Num)")
  let t3008 = @tactics.use_then("range", fn(x3007 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3006 : @kernel.Thm) => @bool.spec(t3005, x3006))(x3007))
  })
  let t3011 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3008), @tactics.ants_tac), t3010), @int.asm_arith_tac)])
  let t3001 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3000 = @simp.asm_rewrite_tac(@list.List([]))
  let t2996 = @term_syntax.parse_term("(lo : Num) - 1")
  let t2997 = @term_syntax.parse_term("(r : Num)")
  let t2998 = @term_syntax.parse_term("(k : Num)")
  let t2999 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3012 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t2999, t2998, t2997, t2996]), thm_store.get("FINITE_PATH_NEXT_COVER"))), t3000), t3001), t3011), @tactics.all_tac])
  let t2995 = @tactics.subgoal_then(@term_syntax.parse_term("(lo : Num) - 1 == (q : (Num) -> Num)((r : Num) + 1)"), (x2992 : @kernel.Thm) => @tactics.label_tac("nextvalue", x2992))
  let t2989 = @simp.asm_rewrite_tac(@list.List([]))
  let t2990 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t2989), @int.asm_arith_tac), @tactics.all_tac])
  let t2988 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), (lo : Num) - 1)"), (x2985 : @kernel.Thm) => @tactics.label_tac("coverspredecessor", x2985))
  let t2983 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (lo : Num)"), (x2980 : @kernel.Thm) => @tactics.label_tac("lopos", x2980))
  let t2977 = @simp.asm_rewrite_tac(@list.List([]))
  let t2976 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t2978 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), q(r + 1))"))), t2976), t2977), @int.asm_arith_tac), @tactics.all_tac])
  let t2975 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((hi : Num) + 1) <= (q : (Num) -> Num)((r : Num) + 1) && q(r + 1) + 1 <= (lo : Num)"), (x2972 : @kernel.Thm) => @tactics.label_tac("orientation", x2972))
  let t2969 = @simp.asm_rewrite_tac(@list.List([]))
  let t2968 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t2967 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), q(r + 1))")))
  let t2966 = @simp.asm_rewrite_tac(@list.List([]))
  let t2970 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("outside", @tactics.disj_cases_tac), t2966), t2967), t2968), t2969), @int.asm_arith_tac), @tactics.all_tac])
  let t2965 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num) + 1) < (lo : Num)"), (x2962 : @kernel.Thm) => @tactics.label_tac("nextbelow", x2962))
  let t2959 = @simp.asm_rewrite_tac(@list.List([]))
  let t2958 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t2960 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("!adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), (a : Num))"))), t2958), t2959), @int.asm_arith_tac), @tactics.all_tac])
  let t2957 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((hi : Num) + 1) <= (a : Num)"), (x2954 : @kernel.Thm) => @tactics.label_tac("otherbelow", x2954))
  let t2951 = @simp.asm_rewrite_tac(@list.List([]))
  let t2947 = @term_syntax.parse_term("(hi : Num)")
  let t2948 = @term_syntax.parse_term("(lo : Num)")
  let t2949 = @term_syntax.parse_term("(r : Num)")
  let t2950 = @term_syntax.parse_term("(k : Num)")
  let t2952 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(q : (Num) -> Num)"), t2950, t2949, t2948, t2947]), thm_store.get("FINITE_PATH_NEXT_OUTSIDE"))), t2951), @tactics.all_tac])
  let t2946 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num) + 1) < (lo : Num) || (hi : Num) < q(r + 1)"), (x2943 : @kernel.Thm) => @tactics.label_tac("outside", x2943))
  let t2940 = @tactics.use_then("next", (x2937 : @kernel.Thm) => @tactics.mp_tac(x2937))
  let t2936 = @tactics.use_then("last", fn(x2934 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2934
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2931 = @term_syntax.parse_term("(r : Num)")
  let t2941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", fn(x2933 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2932 : @kernel.Thm) => @bool.spec(t2931, x2932))(x2933))
  }), t2936), t2940), @int.arith_tac), @tactics.all_tac])
  let t2927 = @tactics.subgoal_then(@term_syntax.parse_term("(hi : Num) < (k : Num)"), (x2924 : @kernel.Thm) => @tactics.label_tac("hibound", x2924))
  let t2922 = @theorems.intro_tac(("bound distinct chordless next nobase cover last endpoint " + "alower aupper range full"))
  let t3073 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2922), t2927), t2941), t2946), t2952), t2957), t2960), t2965), t2970), t2975), t2978), t2983), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2988), t2990), t2995), t3012), t3017), t3019), t3024), t3041), t3042), @tactics.conj_tac), t3072)
  thm_store.set("FINITE_PATH_ZIGZAG_DOWN", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ r : Num, ∀ a : Num, ∀ lo : Num, ∀ hi : Num, (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && r + 1 < k && !adjacent_interval_cover(p, q(r), a) && adjacent_interval_cover(p, q(r), q(r + 1)) && q(r) == hi && p(hi) == lo && lo <= a && a <= hi && (∀ s : Num, s <= r → lo <= q(s) && q(s) <= hi) && (∀ x : Num, lo <= x && x <= hi → (∃ s : Num, s <= r && q(s) == x)) → 0 < lo && q(r + 1) == lo - 1 && p(hi + 1) == lo - 1 && (∀ s : Num, s <= r + 1 → lo - 1 <= q(s) && q(s) <= hi) && (∀ x : Num, lo - 1 <= x && x <= hi → (∃ s : Num, s <= r + 1 && q(s) == x))"), t3073))
}

///|
/// FINITE_PATH_ZIGZAG_UP
fn step_67() -> Unit raise {
  let t3254 = @simp.asm_rewrite_tac(@list.List([]))
  let t3253 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num)"))
  let t3252 = @list.List([@int.asm_arith_tac, @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Num)"))(@tactics.strip_assume_tac))])
  let t3249 = @term_syntax.parse_term("(x : Num)")
  let t3255 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("full", fn(x3251 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3250 : @kernel.Thm) => @bool.spec(t3249, x3250))(x3251))
  }), @tactics.ants_tac), t3252), t3253), t3254), @int.asm_arith_tac)
  let t3245 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3256 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(r : Num) + 1")), t3245), t3255])
  let t3244 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == (hi : Num) + 1"))
  let t3257 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), @tactics.strip_tac), t3244), t3256)
  let t3241 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac)])
  let t3242 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == (r : Num) + 1"), (x3238 : @kernel.Thm) => @tactics.subst_all_tac(x3238)), t3241)
  let t3236 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t3237 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3236])
  let t3233 = @term_syntax.parse_term("(s : Num)")
  let t3243 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("range", fn(x3235 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3234 : @kernel.Thm) => @bool.spec(t3233, x3234))(x3235))
  }), @tactics.ants_tac), t3237), @int.asm_arith_tac), t3242])
  let t3229 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Num) <= (r : Num)"))
  let t3258 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3229), t3243), t3257])
  let t3228 = @simp.asm_rewrite_tac(@list.List([]))
  let t3223 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t3224 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3223])
  let t3219 = @term_syntax.parse_term("(s : Num)")
  let t3222 = @tactics.use_then("range", fn(x3221 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3220 : @kernel.Thm) => @bool.spec(t3219, x3220))(x3221))
  })
  let t3225 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3222), @tactics.ants_tac), t3224), @int.asm_arith_tac)])
  let t3215 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3214 = @simp.asm_rewrite_tac(@list.List([]))
  let t3210 = @term_syntax.parse_term("(hi : Num) + 2")
  let t3211 = @term_syntax.parse_term("(r : Num)")
  let t3212 = @term_syntax.parse_term("(k : Num)")
  let t3213 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3226 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3213, t3212, t3211, t3210]), thm_store.get("FINITE_PATH_NEXT_COVER"))), t3214), t3215), t3225), @int.asm_arith_tac])
  let t3209 = @tactics.subgoal_then(@term_syntax.parse_term("(hi : Num) + 2 == (q : (Num) -> Num)((r : Num) + 1)"), (x3206 : @kernel.Thm) => @tactics.label_tac("gapvalue", x3206))
  let t3203 = @simp.asm_rewrite_tac(@list.List([]))
  let t3204 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3203), @int.asm_arith_tac), @tactics.all_tac])
  let t3202 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), (hi : Num) + 2)"), (x3199 : @kernel.Thm) => @tactics.label_tac("coversgap", x3199))
  let t3197 = @tactics.subgoal_then(@term_syntax.parse_term("(hi : Num) + 2 < (p : (Num) -> Num)((lo : Num))"), (x3194 : @kernel.Thm) => @tactics.label_tac("gap", x3194))
  let t3192 = @simp.asm_rewrite_tac(@list.List([]))
  let t3227 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((lo : Num)) == (hi : Num) + 2")), t3192), t3197), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3202), t3204), t3209), t3226), @tactics.all_tac])
  let t3191 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((lo : Num)) == (hi : Num) + 2"), (x3188 : @kernel.Thm) => @tactics.label_tac("endpointvalue", x3188))
  let t3185 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t3182 = @term_syntax.parse_term("(lo : Num)")
  let t3186 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("pbound", fn(x3184 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3183 : @kernel.Thm) => @bool.spec(t3182, x3183))(x3184))
  }), @tactics.ants_tac), t3185), @tactics.all_tac])
  let t3178 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((lo : Num)) <= (k : Num)"), (x3175 : @kernel.Thm) => @tactics.label_tac("otherbound", x3175))
  let t3170 = @tactics.disch_then(@tactics.strip_assume_tac)
  let t3171 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3170])
  let t3166 = @term_syntax.parse_term("(s : Num)")
  let t3169 = @tactics.use_then("range", fn(x3168 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3167 : @kernel.Thm) => @bool.spec(t3166, x3167))(x3168))
  })
  let t3172 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3169), @tactics.ants_tac), t3171), @int.asm_arith_tac)])
  let t3162 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3161 = @simp.asm_rewrite_tac(@list.List([]))
  let t3157 = @term_syntax.parse_term("(hi : Num) + 1")
  let t3158 = @term_syntax.parse_term("(r : Num)")
  let t3159 = @term_syntax.parse_term("(k : Num)")
  let t3160 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3173 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3160, t3159, t3158, t3157]), thm_store.get("FINITE_PATH_NEXT_COVER"))), t3161), t3162), t3172), @tactics.all_tac])
  let t3156 = @tactics.subgoal_then(@term_syntax.parse_term("(hi : Num) + 1 == (q : (Num) -> Num)((r : Num) + 1)"), (x3153 : @kernel.Thm) => @tactics.label_tac("nextvalue", x3153))
  let t3150 = @simp.asm_rewrite_tac(@list.List([]))
  let t3151 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3150), @int.asm_arith_tac), @tactics.all_tac])
  let t3149 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), (hi : Num) + 1)"), (x3146 : @kernel.Thm) => @tactics.label_tac("coverssuccessor", x3146))
  let t3143 = @simp.asm_rewrite_tac(@list.List([]))
  let t3142 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t3144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), q(r + 1))"))), t3142), t3143), @int.asm_arith_tac), @tactics.all_tac])
  let t3141 = @tactics.subgoal_then(@term_syntax.parse_term("(hi : Num) + 1 <= (q : (Num) -> Num)((r : Num) + 1) && q(r + 1) + 1 <= (p : (Num) -> Num)((lo : Num))"), (x3138 : @kernel.Thm) => @tactics.label_tac("orientation", x3138))
  let t3135 = @simp.asm_rewrite_tac(@list.List([]))
  let t3134 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t3133 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), q(r + 1))")))
  let t3132 = @simp.asm_rewrite_tac(@list.List([]))
  let t3136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("outside", @tactics.disj_cases_tac), t3132), t3133), t3134), t3135), @int.asm_arith_tac), @tactics.all_tac])
  let t3131 = @tactics.subgoal_then(@term_syntax.parse_term("(hi : Num) < (q : (Num) -> Num)((r : Num) + 1)"), (x3128 : @kernel.Thm) => @tactics.label_tac("nextabove", x3128))
  let t3125 = @simp.asm_rewrite_tac(@list.List([]))
  let t3124 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t3126 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("!adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)((r : Num)), (a : Num))"))), t3124), t3125), @int.asm_arith_tac), @tactics.all_tac])
  let t3123 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) < (p : (Num) -> Num)((lo : Num))"), (x3120 : @kernel.Thm) => @tactics.label_tac("otherabove", x3120))
  let t3117 = @simp.asm_rewrite_tac(@list.List([]))
  let t3113 = @term_syntax.parse_term("(hi : Num)")
  let t3114 = @term_syntax.parse_term("(lo : Num)")
  let t3115 = @term_syntax.parse_term("(r : Num)")
  let t3116 = @term_syntax.parse_term("(k : Num)")
  let t3118 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(q : (Num) -> Num)"), t3116, t3115, t3114, t3113]), thm_store.get("FINITE_PATH_NEXT_OUTSIDE"))), t3117), @tactics.all_tac])
  let t3112 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num) + 1) < (lo : Num) || (hi : Num) < q(r + 1)"), (x3109 : @kernel.Thm) => @tactics.label_tac("outside", x3109))
  let t3105 = @simp.simp_tac(@list.List([]))
  let t3106 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3105])
  let t3102 = @term_syntax.parse_term("(r : Num) + 1")
  let t3107 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("bound", fn(x3104 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3103 : @kernel.Thm) => @bool.spec(t3102, x3103))(x3104))
  }), @tactics.ants_tac), t3106), @tactics.all_tac])
  let t3098 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)((r : Num) + 1) < (k : Num)"), (x3095 : @kernel.Thm) => @tactics.label_tac("nextbound", x3095))
  let t3092 = @tactics.use_then("next", (x3089 : @kernel.Thm) => @tactics.mp_tac(x3089))
  let t3088 = @tactics.use_then("last", fn(x3086 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3086
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3083 = @term_syntax.parse_term("(r : Num)")
  let t3093 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", fn(x3085 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3084 : @kernel.Thm) => @bool.spec(t3083, x3084))(x3085))
  }), t3088), t3092), @int.arith_tac), @tactics.all_tac])
  let t3079 = @tactics.subgoal_then(@term_syntax.parse_term("(lo : Num) < (k : Num)"), (x3076 : @kernel.Thm) => @tactics.label_tac("lobound", x3076))
  let t3074 = @theorems.intro_tac(("pbound bound distinct chordless next nobase cover last " + "endpoint alower aupper range full"))
  let t3259 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3074), t3079), t3093), t3098), t3107), t3112), t3118), t3123), t3126), t3131), t3136), t3141), t3144), t3149), t3151), t3156), t3173), t3178), t3186), t3191), t3227), t3228), @tactics.conj_tac), t3258)
  thm_store.set("FINITE_PATH_ZIGZAG_UP", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ r : Num, ∀ a : Num, ∀ lo : Num, ∀ hi : Num, (∀ i : Num, i <= k → p(i) <= k) && (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && r + 1 < k && !adjacent_interval_cover(p, q(r), a) && adjacent_interval_cover(p, q(r), q(r + 1)) && q(r) == lo && p(lo + 1) == hi + 1 && lo <= a && a <= hi && (∀ s : Num, s <= r → lo <= q(s) && q(s) <= hi) && (∀ x : Num, lo <= x && x <= hi → (∃ s : Num, s <= r && q(s) == x)) → q(r + 1) == hi + 1 && p(lo) == hi + 2 && (∀ s : Num, s <= r + 1 → lo <= q(s) && q(s) <= hi + 1) && (∀ x : Num, lo <= x && x <= hi + 1 → (∃ s : Num, s <= r + 1 && q(s) == x))"), t3259))
}

///|
/// FINITE_PATH_ZIGZAG_LEFT_START
fn step_68() -> Unit raise {
  let t3489 = @simp.asm_rewrite_tac(@list.List([]))
  let t3490 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t3489), @int.asm_arith_tac)
  let t3488 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3491 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t3488), t3490])
  let t3487 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == (a : Num) - 1"))
  let t3492 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), @tactics.strip_tac), t3487), t3491)
  let t3484 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac)])
  let t3485 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 1"), (x3481 : @kernel.Thm) => @tactics.subst_all_tac(x3481)), t3484)
  let t3486 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t3485])
  let t3480 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Num) == 0"))
  let t3493 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3480), t3486), t3492])
  let t3479 = @simp.asm_rewrite_tac(@list.List([]))
  let t3475 = @tactics.disch_then(fn(x3473 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_7 = x3473
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")]))(th_7))
  })
  let t3467 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("base", fn(x3465 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_6 = x3465
    @simp.rewrite_tac(@list.List([th_6]))
  }), @int.asm_arith_tac)])
  let t3464 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 0"), (x3461 : @kernel.Thm) => @tactics.subst_all_tac(x3461))
  let t3468 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3464), t3467)
  let t3469 = @tactics.use_then("coversgap", (x3458 : @kernel.Thm) => @tactics.accept_tac(x3458))
  let t3470 = @tactics.use_then("chordless", (x3455 : @kernel.Thm) => @tactics.accept_tac(x3455))
  let t3471 = @tactics.use_then("distinct", (x3452 : @kernel.Thm) => @tactics.accept_tac(x3452))
  let t3472 = @list.List([@tactics.use_then("bound", (x3449 : @kernel.Thm) => @tactics.accept_tac(x3449)), t3471, t3470, @int.asm_arith_tac, @int.asm_arith_tac, t3469, t3468])
  let t3476 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3472), t3475])
  let t3445 = @term_syntax.parse_term("(a : Num) + 1")
  let t3446 = @term_syntax.parse_term("0")
  let t3447 = @term_syntax.parse_term("(k : Num)")
  let t3448 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3477 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3448, t3447, t3446, t3445]), thm_store.get("FINITE_PATH_NEXT_COVER"))), @tactics.ants_tac), t3476), @int.asm_arith_tac])
  let t3444 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 1 == (q : (Num) -> Num)(1)"), (x3441 : @kernel.Thm) => @tactics.label_tac("gapvalue", x3441))
  let t3438 = @simp.asm_rewrite_tac(@list.List([]))
  let t3439 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3438), @int.asm_arith_tac), @tactics.all_tac])
  let t3437 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), (a : Num) + 1)"), (x3434 : @kernel.Thm) => @tactics.label_tac("coversgap", x3434))
  let t3432 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 1 < (p : (Num) -> Num)(a)"), (x3429 : @kernel.Thm) => @tactics.label_tac("gap", x3429))
  let t3427 = @simp.asm_rewrite_tac(@list.List([]))
  let t3478 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) == a + 1")), t3427), t3432), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3437), t3439), t3444), t3477), @tactics.all_tac])
  let t3426 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) == a + 1"), (x3423 : @kernel.Thm) => @tactics.label_tac("uppervalue", x3423))
  let t3420 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t3417 = @term_syntax.parse_term("(a : Num)")
  let t3421 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("pbound", fn(x3419 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3418 : @kernel.Thm) => @bool.spec(t3417, x3418))(x3419))
  }), @tactics.ants_tac), t3420), @tactics.all_tac])
  let t3413 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) <= (k : Num)"), (x3410 : @kernel.Thm) => @tactics.label_tac("pabound", x3410))
  let t3406 = @tactics.disch_then(fn(x3404 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x3404
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")]))(th_5))
  })
  let t3398 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("base", fn(x3396 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x3396
    @simp.rewrite_tac(@list.List([th_4]))
  }), @int.asm_arith_tac)])
  let t3395 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 0"), (x3392 : @kernel.Thm) => @tactics.subst_all_tac(x3392))
  let t3399 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3395), t3398)
  let t3400 = @tactics.use_then("coverslower", (x3389 : @kernel.Thm) => @tactics.accept_tac(x3389))
  let t3401 = @tactics.use_then("chordless", (x3386 : @kernel.Thm) => @tactics.accept_tac(x3386))
  let t3402 = @tactics.use_then("distinct", (x3383 : @kernel.Thm) => @tactics.accept_tac(x3383))
  let t3403 = @list.List([@tactics.use_then("bound", (x3380 : @kernel.Thm) => @tactics.accept_tac(x3380)), t3402, t3401, @int.asm_arith_tac, @int.asm_arith_tac, t3400, t3399])
  let t3407 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3403), t3406])
  let t3376 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1)")
  let t3377 = @term_syntax.parse_term("0")
  let t3378 = @term_syntax.parse_term("(k : Num)")
  let t3379 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3408 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3379, t3378, t3377, t3376]), thm_store.get("FINITE_PATH_NEXT_COVER"))), @tactics.ants_tac), t3407), @tactics.all_tac])
  let t3375 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) == (q : (Num) -> Num)(1)"), (x3372 : @kernel.Thm) => @tactics.label_tac("lowervalue", x3372))
  let t3369 = @simp.asm_rewrite_tac(@list.List([]))
  let t3370 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3369), @int.asm_arith_tac), @tactics.all_tac])
  let t3368 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), p((a : Num) + 1))"), (x3365 : @kernel.Thm) => @tactics.label_tac("coverslower", x3365))
  let t3361 = @tactics.disch_then(fn(x3359 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x3359
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")]))(th_3))
  })
  let t3353 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("base", fn(x3351 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x3351
    @simp.rewrite_tac(@list.List([th_2]))
  }), @int.asm_arith_tac)])
  let t3350 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 0"), (x3347 : @kernel.Thm) => @tactics.subst_all_tac(x3347))
  let t3354 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3350), t3353)
  let t3355 = @tactics.use_then("coverspredecessor", (x3344 : @kernel.Thm) => @tactics.accept_tac(x3344))
  let t3356 = @tactics.use_then("chordless", (x3341 : @kernel.Thm) => @tactics.accept_tac(x3341))
  let t3357 = @tactics.use_then("distinct", (x3338 : @kernel.Thm) => @tactics.accept_tac(x3338))
  let t3358 = @list.List([@tactics.use_then("bound", (x3335 : @kernel.Thm) => @tactics.accept_tac(x3335)), t3357, t3356, @int.asm_arith_tac, @int.asm_arith_tac, t3355, t3354])
  let t3362 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3358), t3361])
  let t3331 = @term_syntax.parse_term("(a : Num) - 1")
  let t3332 = @term_syntax.parse_term("0")
  let t3333 = @term_syntax.parse_term("(k : Num)")
  let t3334 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3363 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3334, t3333, t3332, t3331]), thm_store.get("FINITE_PATH_NEXT_COVER"))), @tactics.ants_tac), t3362), @tactics.all_tac])
  let t3330 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) - 1 == (q : (Num) -> Num)(1)"), (x3327 : @kernel.Thm) => @tactics.label_tac("nextvalue", x3327))
  let t3324 = @simp.asm_rewrite_tac(@list.List([]))
  let t3325 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3324), @int.asm_arith_tac), @tactics.all_tac])
  let t3323 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), (a : Num) - 1)"), (x3320 : @kernel.Thm) => @tactics.label_tac("coverspredecessor", x3320))
  let t3318 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (a : Num)"), (x3315 : @kernel.Thm) => @tactics.label_tac("apos", x3315))
  let t3312 = @simp.asm_rewrite_tac(@list.List([]))
  let t3311 = @tactics.use_then("base", fn(x3309 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x3309
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t3308 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t3313 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), q(1))"))), t3308), t3311), t3312), @tactics.all_tac])
  let t3307 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) <= (q : (Num) -> Num)(1) && q(1) + 1 <= p(a)"), (x3304 : @kernel.Thm) => @tactics.label_tac("orientation", x3304))
  let t3300 = @kernel.assume_rule(@term_syntax.parse_term("(a : Num) + 1 <= (p : (Num) -> Num)(a)"))
  let t3301 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("(q : (Num) -> Num)(1) < (a : Num)")), t3300)
  let t3299 = @int.arith_rule(@term_syntax.parse_term("∀ pa : Num, ∀ pa1 : Num, ∀ q : Num, ∀ a : Num, q < a && a + 1 <= pa → !(pa <= q && q + 1 <= pa1)"))
  let t3296 = @term_syntax.parse_term("(a : Num)")
  let t3297 = @term_syntax.parse_term("(q : (Num) -> Num)(1)")
  let t3298 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1)")
  let t3302 = @tactics.assume_tac(@drule.match_mp(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)((a : Num))"), t3298, t3297, t3296]), t3299))(t3301))
  let t3294 = @tactics.use_then("nontrivial", (x3291 : @kernel.Thm) => @tactics.mp_tac(x3291))
  let t3288 = @term_syntax.parse_term("1")
  let t3295 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", fn(x3290 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3289 : @kernel.Thm) => @bool.spec(t3288, x3289))(x3290))
  }), t3294), @int.arith_tac), @tactics.all_tac])
  let t3284 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(1) < (k : Num)"), (x3281 : @kernel.Thm) => @tactics.label_tac("q1bound", x3281))
  let t3278 = @tactics.use_then("nontrivial", (x3275 : @kernel.Thm) => @tactics.mp_tac(x3275))
  let t3274 = @tactics.use_then("base", fn(x3272 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3272
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3269 = @term_syntax.parse_term("0")
  let t3279 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", fn(x3271 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3270 : @kernel.Thm) => @bool.spec(t3269, x3270))(x3271))
  }), t3274), t3278), @int.arith_tac), @tactics.all_tac])
  let t3265 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) < (k : Num)"), (x3262 : @kernel.Thm) => @tactics.label_tac("abound", x3262))
  let t3260 = @theorems.intro_tac(("pbound bound distinct chordless nontrivial base lower " + "upper left cover"))
  let t3494 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3260), t3265), t3279), t3284), t3295), t3302), t3307), t3313), t3318), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3323), t3325), t3330), t3363), t3368), t3370), t3375), t3408), t3413), t3421), t3426), t3478), t3479), @tactics.conj_tac), t3493)
  thm_store.set("FINITE_PATH_ZIGZAG_LEFT_START", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ a : Num, (∀ i : Num, i <= k → p(i) <= k) && (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && 1 < k && q(0) == a && p(a + 1) <= a && a + 1 <= p(a) && q(1) < a && adjacent_interval_cover(p, q(0), q(1)) → 0 < a && q(1) == a - 1 && p(a + 1) == a - 1 && p(a) == a + 1 && (∀ s : Num, s <= 1 → a - 1 <= q(s) && q(s) <= a) && (∀ x : Num, a - 1 <= x && x <= a → (∃ s : Num, s <= 1 && q(s) == x))"), t3494))
}

///|
/// FINITE_PATH_ZIGZAG_RIGHT_START
fn step_69() -> Unit raise {
  let t3739 = @simp.asm_rewrite_tac(@list.List([]))
  let t3740 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t3739), @int.asm_arith_tac)
  let t3738 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3741 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t3738), t3740])
  let t3737 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == (a : Num) + 1"))
  let t3742 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), @tactics.strip_tac), t3737), t3741)
  let t3734 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac)])
  let t3735 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 1"), (x3731 : @kernel.Thm) => @tactics.subst_all_tac(x3731)), t3734)
  let t3736 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t3735])
  let t3730 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Num) == 0"))
  let t3743 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3730), t3736), t3742])
  let t3729 = @simp.asm_rewrite_tac(@list.List([]))
  let t3725 = @tactics.disch_then(fn(x3723 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_10 = x3723
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")]))(th_10))
  })
  let t3717 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("base", fn(x3715 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_9 = x3715
    @simp.rewrite_tac(@list.List([th_9]))
  }), @int.asm_arith_tac)])
  let t3714 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 0"), (x3711 : @kernel.Thm) => @tactics.subst_all_tac(x3711))
  let t3718 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3714), t3717)
  let t3719 = @tactics.use_then("coversgap", (x3708 : @kernel.Thm) => @tactics.accept_tac(x3708))
  let t3720 = @tactics.use_then("chordless", (x3705 : @kernel.Thm) => @tactics.accept_tac(x3705))
  let t3721 = @tactics.use_then("distinct", (x3702 : @kernel.Thm) => @tactics.accept_tac(x3702))
  let t3722 = @list.List([@tactics.use_then("bound", (x3699 : @kernel.Thm) => @tactics.accept_tac(x3699)), t3721, t3720, @int.asm_arith_tac, @int.asm_arith_tac, t3719, t3718])
  let t3726 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3722), t3725])
  let t3695 = @term_syntax.parse_term("(a : Num) + 2")
  let t3696 = @term_syntax.parse_term("0")
  let t3697 = @term_syntax.parse_term("(k : Num)")
  let t3698 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3727 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3698, t3697, t3696, t3695]), thm_store.get("FINITE_PATH_NEXT_COVER"))), @tactics.ants_tac), t3726), @int.asm_arith_tac])
  let t3694 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 2 == (q : (Num) -> Num)(1)"), (x3691 : @kernel.Thm) => @tactics.label_tac("gapvalue", x3691))
  let t3688 = @tactics.use_then("lowervalue", fn(x3686 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_8 = x3686
    @simp.rewrite_tac(@list.List([th_8]))
  })
  let t3685 = @tactics.use_then("base", fn(x3683 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_7 = x3683
    @simp.rewrite_tac(@list.List([th_7]))
  })
  let t3689 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3685), @tactics.disj2_tac), t3688), @int.asm_arith_tac), @tactics.all_tac])
  let t3682 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), (a : Num) + 2)"), (x3679 : @kernel.Thm) => @tactics.label_tac("coversgap", x3679))
  let t3677 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 2 < (p : (Num) -> Num)(a)"), (x3674 : @kernel.Thm) => @tactics.label_tac("gap", x3674))
  let t3672 = @simp.asm_rewrite_tac(@list.List([]))
  let t3728 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) == a + 2")), t3672), t3677), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3682), t3689), t3694), t3727), @tactics.all_tac])
  let t3671 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) == a + 2"), (x3668 : @kernel.Thm) => @tactics.label_tac("uppervalue", x3668))
  let t3665 = @list.List([@int.asm_arith_tac, @simp.simp_tac(@list.List([]))])
  let t3662 = @term_syntax.parse_term("(a : Num)")
  let t3666 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("pbound", fn(x3664 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3663 : @kernel.Thm) => @bool.spec(t3662, x3663))(x3664))
  }), @tactics.ants_tac), t3665), @tactics.all_tac])
  let t3658 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num)) <= (k : Num)"), (x3655 : @kernel.Thm) => @tactics.label_tac("pabound", x3655))
  let t3650 = @tactics.disch_then(fn(x3648 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_6 = x3648
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")]))(th_6))
  })
  let t3642 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("base", fn(x3640 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x3640
    @simp.rewrite_tac(@list.List([th_5]))
  }), @int.asm_arith_tac)])
  let t3639 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 0"), (x3636 : @kernel.Thm) => @tactics.subst_all_tac(x3636))
  let t3643 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3639), t3642)
  let t3644 = @tactics.use_then("coversgap", (x3633 : @kernel.Thm) => @tactics.accept_tac(x3633))
  let t3645 = @tactics.use_then("chordless", (x3630 : @kernel.Thm) => @tactics.accept_tac(x3630))
  let t3646 = @tactics.use_then("distinct", (x3627 : @kernel.Thm) => @tactics.accept_tac(x3627))
  let t3647 = @list.List([@tactics.use_then("bound", (x3624 : @kernel.Thm) => @tactics.accept_tac(x3624)), t3646, t3645, @int.asm_arith_tac, @int.asm_arith_tac, t3644, t3643])
  let t3651 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3647), t3650])
  let t3620 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1)")
  let t3621 = @term_syntax.parse_term("0")
  let t3622 = @term_syntax.parse_term("(k : Num)")
  let t3623 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3652 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3623, t3622, t3621, t3620]), thm_store.get("FINITE_PATH_NEXT_COVER"))), @tactics.ants_tac), t3651), @int.asm_arith_tac])
  let t3619 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) == (q : (Num) -> Num)(1)"), (x3616 : @kernel.Thm) => @tactics.label_tac("gapvalue", x3616))
  let t3613 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3612 = @tactics.use_then("base", fn(x3610 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x3610
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t3614 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3612), @tactics.disj2_tac), t3613), @int.asm_arith_tac), @tactics.all_tac])
  let t3609 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), p((a : Num) + 1))"), (x3606 : @kernel.Thm) => @tactics.label_tac("coversgap", x3606))
  let t3604 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) < a"), (x3601 : @kernel.Thm) => @tactics.label_tac("gap", x3601))
  let t3599 = @simp.asm_rewrite_tac(@list.List([]))
  let t3653 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) == a")), t3599), t3604), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3609), t3614), t3619), t3652), @tactics.all_tac])
  let t3598 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) == a"), (x3595 : @kernel.Thm) => @tactics.label_tac("lowervalue", x3595))
  let t3591 = @tactics.disch_then(fn(x3589 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x3589
    @tactics.accept_tac(@simp.rewrite_rule(@list.List([@arith.thm("ADD_CLAUSES")]))(th_3))
  })
  let t3583 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("base", fn(x3581 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x3581
    @simp.rewrite_tac(@list.List([th_2]))
  }), @int.asm_arith_tac)])
  let t3580 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Num) == 0"), (x3577 : @kernel.Thm) => @tactics.subst_all_tac(x3577))
  let t3584 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), @tactics.disch_tac), t3580), t3583)
  let t3585 = @tactics.use_then("coverssuccessor", (x3574 : @kernel.Thm) => @tactics.accept_tac(x3574))
  let t3586 = @tactics.use_then("chordless", (x3571 : @kernel.Thm) => @tactics.accept_tac(x3571))
  let t3587 = @tactics.use_then("distinct", (x3568 : @kernel.Thm) => @tactics.accept_tac(x3568))
  let t3588 = @list.List([@tactics.use_then("bound", (x3565 : @kernel.Thm) => @tactics.accept_tac(x3565)), t3587, t3586, @int.asm_arith_tac, @int.asm_arith_tac, t3585, t3584])
  let t3592 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3588), t3591])
  let t3561 = @term_syntax.parse_term("(a : Num) + 1")
  let t3562 = @term_syntax.parse_term("0")
  let t3563 = @term_syntax.parse_term("(k : Num)")
  let t3564 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3593 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3564, t3563, t3562, t3561]), thm_store.get("FINITE_PATH_NEXT_COVER"))), @tactics.ants_tac), t3592), @tactics.all_tac])
  let t3560 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + 1 == (q : (Num) -> Num)(1)"), (x3557 : @kernel.Thm) => @tactics.label_tac("nextvalue", x3557))
  let t3554 = @simp.asm_rewrite_tac(@list.List([]))
  let t3555 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")])), t3554), @int.asm_arith_tac), @tactics.all_tac])
  let t3553 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), (a : Num) + 1)"), (x3550 : @kernel.Thm) => @tactics.label_tac("coverssuccessor", x3550))
  let t3547 = @simp.asm_rewrite_tac(@list.List([]))
  let t3546 = @tactics.use_then("base", fn(x3544 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x3544
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t3543 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t3548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(0), q(1))"))), t3543), t3546), t3547), @tactics.all_tac])
  let t3542 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) <= (q : (Num) -> Num)(1) && q(1) + 1 <= p(a)"), (x3539 : @kernel.Thm) => @tactics.label_tac("orientation", x3539))
  let t3535 = @kernel.assume_rule(@term_syntax.parse_term("(a : Num) < (q : (Num) -> Num)(1)"))
  let t3536 = @bool.conj(@kernel.assume_rule(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) <= a")), t3535)
  let t3534 = @int.arith_rule(@term_syntax.parse_term("∀ pa : Num, ∀ pa1 : Num, ∀ q : Num, ∀ a : Num, pa1 <= a && a < q → !(pa <= q && q + 1 <= pa1)"))
  let t3531 = @term_syntax.parse_term("(a : Num)")
  let t3532 = @term_syntax.parse_term("(q : (Num) -> Num)(1)")
  let t3533 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1)")
  let t3537 = @tactics.assume_tac(@drule.match_mp(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)((a : Num))"), t3533, t3532, t3531]), t3534))(t3536))
  let t3529 = @tactics.use_then("nontrivial", (x3526 : @kernel.Thm) => @tactics.mp_tac(x3526))
  let t3523 = @term_syntax.parse_term("1")
  let t3530 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", fn(x3525 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3524 : @kernel.Thm) => @bool.spec(t3523, x3524))(x3525))
  }), t3529), @int.arith_tac), @tactics.all_tac])
  let t3519 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(1) < (k : Num)"), (x3516 : @kernel.Thm) => @tactics.label_tac("q1bound", x3516))
  let t3513 = @tactics.use_then("nontrivial", (x3510 : @kernel.Thm) => @tactics.mp_tac(x3510))
  let t3509 = @tactics.use_then("base", fn(x3507 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3507
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3504 = @term_syntax.parse_term("0")
  let t3514 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", fn(x3506 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3505 : @kernel.Thm) => @bool.spec(t3504, x3505))(x3506))
  }), t3509), t3513), @int.arith_tac), @tactics.all_tac])
  let t3500 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) < (k : Num)"), (x3497 : @kernel.Thm) => @tactics.label_tac("abound", x3497))
  let t3495 = @theorems.intro_tac(("pbound bound distinct chordless nontrivial base lower " + "upper right cover"))
  let t3744 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3495), t3500), t3514), t3519), t3530), t3537), t3542), t3548), t3553), t3555), t3560), t3593), t3598), t3653), t3658), t3666), t3671), t3728), t3729), @tactics.conj_tac), t3743)
  thm_store.set("FINITE_PATH_ZIGZAG_RIGHT_START", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ a : Num, (∀ i : Num, i <= k → p(i) <= k) && (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && 1 < k && q(0) == a && p(a + 1) <= a && a + 1 <= p(a) && a < q(1) && adjacent_interval_cover(p, q(0), q(1)) → q(1) == a + 1 && p(a + 1) == a && p(a) == a + 2 && (∀ s : Num, s <= 1 → a <= q(s) && q(s) <= a + 1) && (∀ x : Num, a <= x && x <= a + 1 → (∃ s : Num, s <= 1 && q(s) == x))"), t3744))
}

///|
/// FINITE_PATH_ZIGZAG_LEFT
fn step_70() -> Unit raise {
  let t4043 = @tactics.use_then("qs", (x4040 : @kernel.Thm) => @tactics.accept_tac(x4040))
  let t4039 = @tactics.use_then("sle", (x4036 : @kernel.Thm) => @tactics.accept_tac(x4036))
  let t4044 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= 2 * (t : Num) + 2 + 1 → s <= 2 * SUC(t) + 1"))), t4039), t4043])
  let t4035 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num)"))
  let t4033 = @theorems.intro_tac("@s. sle qs")
  let t4031 = @tactics.use_then("xhigh", (x4028 : @kernel.Thm) => @tactics.accept_tac(x4028))
  let t4032 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) + SUC((t : Num)) → x <= a + (t + 1)"))), t4031)
  let t4027 = @tactics.use_then("xlow", (x4024 : @kernel.Thm) => @tactics.accept_tac(x4024))
  let t4034 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - SUC((t : Num)) - 1 <= (x : Num) → a - t - 1 - 1 <= x"))), t4027), t4032])), t4033])
  let t4020 = @term_syntax.parse_term("(x : Num)")
  let t4023 = @tactics.use_then("finalfull", fn(x4022 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4021 : @kernel.Thm) => @bool.spec(t4020, x4021))(x4022))
  })
  let t4016 = @theorems.intro_tac("xlow xhigh")
  let t4045 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), t4016), t4023), @tactics.ants_tac), t4034), t4035), @tactics.conj_tac), t4044)
  let t4013 = @tactics.use_then("shigh", (x4010 : @kernel.Thm) => @tactics.accept_tac(x4010))
  let t4014 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) + ((t : Num) + 1) → x <= a + SUC(t)"))), t4013)
  let t4009 = @tactics.use_then("slow", (x4006 : @kernel.Thm) => @tactics.accept_tac(x4006))
  let t4015 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 - 1 <= (x : Num) → a - SUC(t) - 1 <= x"))), t4009), t4014])
  let t4004 = @theorems.intro_tac("slow shigh")
  let t4003 = @tactics.use_then("sle", (x4000 : @kernel.Thm) => @tactics.accept_tac(x4000))
  let t4005 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= 2 * SUC((t : Num)) + 1 → s <= 2 * t + 2 + 1"))), t4003), t4004])
  let t3996 = @term_syntax.parse_term("(s : Num)")
  let t3999 = @tactics.use_then("finalrange", fn(x3998 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3997 : @kernel.Thm) => @bool.spec(t3996, x3997))(x3998))
  })
  let t3992 = @tactics.disch_then((x3989 : @kernel.Thm) => @tactics.label_tac("sle", x3989))
  let t4046 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), t3992), t3999), @tactics.ants_tac), t4005), @tactics.conj_tac), t4015)
  let t3985 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 - 1 == a - SUC(t) - 1")))
  let t3986 = @tactics.then_tac(@tactics.use_then("phighnext", fn(x3983 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_8 = x3983
    @simp.rewrite_tac(@list.List([th_8]))
  }), t3985)
  let t3987 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + (SUC((t : Num)) + 1) == a + (t + 1) + 1")))), t3986])
  let t3982 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + ((t : Num) + 1) + 1)")
  let t4047 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3982), @tactics.conj_tac), t3987)
  let t3979 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + (t : Num) + 2 == a + (SUC(t) + 1)")))
  let t3980 = @tactics.then_tac(@tactics.use_then("pnext", fn(x3977 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_7 = x3977
    @simp.rewrite_tac(@list.List([th_7]))
  }), t3979)
  let t3981 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - SUC((t : Num)) == a - t - 1")))), t3980])
  let t3976 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) - (t : Num) - 1)")
  let t4048 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3976), @tactics.conj_tac), t3981)
  let t3973 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 - 1 == a - SUC(t) - 1")))
  let t3974 = @tactics.then_tac(@tactics.use_then("qoddnext", fn(x3971 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_6 = x3971
    @simp.rewrite_tac(@list.List([th_6]))
  }), t3973)
  let t3975 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("2 * SUC((t : Num)) + 1 == 2 * t + 2 + 1")))), t3974])
  let t3970 = @term_syntax.parse_term("(q : (Num) -> Num)(2 * (t : Num) + 2 + 1)")
  let t4049 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3970), @tactics.conj_tac), t3975)
  let t3967 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + (t : Num) + 1 == a + SUC(t)")))
  let t3968 = @tactics.then_tac(@tactics.use_then("qnext", fn(x3965 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x3965
    @simp.rewrite_tac(@list.List([th_5]))
  }), t3967)
  let t3969 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("2 * SUC((t : Num)) == 2 * t + 1 + 1")))), t3968])
  let t3964 = @term_syntax.parse_term("(q : (Num) -> Num)(2 * (t : Num) + 1 + 1)")
  let t4050 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3964), @tactics.conj_tac), t3969)
  let t3963 = @tactics.use_then("lopos", (x3960 : @kernel.Thm) => @tactics.accept_tac(x3960))
  let t4051 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (a : Num) - (t : Num) - 1 → SUC(t) < a"))), t3963), t4050, t4049, t4048, t4047, t4046, t4045])
  let t3959 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3957 = @theorems.intro_tac("lopos qoddnext phighnext finalrange finalfull")
  let t3943 = @tactics.use_then("qs", (x3940 : @kernel.Thm) => @tactics.accept_tac(x3940))
  let t3939 = @tactics.use_then("sle", (x3936 : @kernel.Thm) => @tactics.accept_tac(x3936))
  let t3944 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= 2 * (t : Num) + 1 + 1 → s <= 2 * t + 2"))), t3939), t3943])
  let t3935 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num)"))
  let t3933 = @theorems.intro_tac("@s. sle qs")
  let t3931 = @tactics.use_then("xhigh", (x3928 : @kernel.Thm) => @tactics.accept_tac(x3928))
  let t3932 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) + ((t : Num) + 1) → x <= a + t + 1"))), t3931)
  let t3934 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("xlow", (x3925 : @kernel.Thm) => @tactics.accept_tac(x3925)), t3932])), t3933])
  let t3921 = @term_syntax.parse_term("(x : Num)")
  let t3924 = @tactics.use_then("nextfull", fn(x3923 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3922 : @kernel.Thm) => @bool.spec(t3921, x3922))(x3923))
  })
  let t3917 = @theorems.intro_tac("xlow xhigh")
  let t3945 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), t3917), t3924), @tactics.ants_tac), t3934), t3935), @tactics.conj_tac), t3944)
  let t3914 = @tactics.use_then("shigh", (x3911 : @kernel.Thm) => @tactics.accept_tac(x3911))
  let t3915 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) + (t : Num) + 1 → x <= a + (t + 1)"))), t3914)
  let t3916 = @list.List([@tactics.use_then("slow", (x3908 : @kernel.Thm) => @tactics.accept_tac(x3908)), t3915])
  let t3906 = @theorems.intro_tac("slow shigh")
  let t3907 = @list.List([@tactics.then_tac(@tactics.use_then("sle", (x3903 : @kernel.Thm) => @tactics.mp_tac(x3903)), @int.arith_tac), t3906])
  let t3899 = @term_syntax.parse_term("(s : Num)")
  let t3902 = @tactics.use_then("nextrange", fn(x3901 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3900 : @kernel.Thm) => @bool.spec(t3899, x3900))(x3901))
  })
  let t3895 = @tactics.disch_then((x3892 : @kernel.Thm) => @tactics.label_tac("sle", x3892))
  let t3946 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), t3895), t3902), @tactics.ants_tac), t3907), @tactics.conj_tac), t3916)
  let t3947 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= a + ((t : Num) + 1)")))
  let t3948 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 <= a")))
  let t3949 = @tactics.use_then("phigh", (x3888 : @kernel.Thm) => @tactics.accept_tac(x3888))
  let t3886 = @tactics.then_tac(@tactics.use_then("qnext", fn(x3884 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x3884
    @simp.rewrite_tac(@list.List([th_4]))
  }), @int.arith_tac)
  let t3887 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @int.arith_tac), t3886])
  let t3883 = @term_syntax.parse_term("(q : (Num) -> Num)(2 * (t : Num) + 1 + 1)")
  let t3950 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3883), @tactics.conj_tac), t3887)
  let t3882 = @tactics.use_then("target", (x3879 : @kernel.Thm) => @tactics.mp_tac(x3879))
  let t3951 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), t3882), @int.arith_tac)
  let t3878 = @tactics.use_then("target", (x3875 : @kernel.Thm) => @tactics.mp_tac(x3875))
  let t3874 = @tactics.use_then("nobase", @tactics.match_mp_tac)
  let t3952 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("base", fn(x3872 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x3872
    @simp.rewrite_tac(@list.List([@equal.gsym(th_3)]))
  }), t3874), t3878), @int.arith_tac)
  let t3953 = @tactics.then_tac(@tactics.use_then("target", (x3869 : @kernel.Thm) => @tactics.mp_tac(x3869)), @int.arith_tac)
  let t3954 = @tactics.use_then("chordless", (x3866 : @kernel.Thm) => @tactics.accept_tac(x3866))
  let t3955 = @tactics.use_then("distinct", (x3863 : @kernel.Thm) => @tactics.accept_tac(x3863))
  let t3956 = @list.List([@tactics.use_then("bound", (x3860 : @kernel.Thm) => @tactics.accept_tac(x3860)), t3955, t3954, t3953, t3952, t3951, t3950, t3949, t3948, t3947, t3946, t3945])
  let t3958 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3956), t3957])
  let t3853 = @term_syntax.parse_term("(a : Num) + ((t : Num) + 1)")
  let t3854 = @term_syntax.parse_term("(a : Num) - (t : Num) - 1")
  let t3855 = @term_syntax.parse_term("(a : Num)")
  let t3856 = @term_syntax.parse_term("2 * (t : Num) + 2")
  let t3857 = @term_syntax.parse_term("(k : Num)")
  let t3858 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3859 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3858, t3857, t3856, t3855, t3854, t3853]), thm_store.get("FINITE_PATH_ZIGZAG_DOWN")))
  let t3851 = @theorems.intro_tac("qnext pnext nextrange nextfull")
  let t3838 = @tactics.use_then("full", (x3835 : @kernel.Thm) => @tactics.accept_tac(x3835))
  let t3839 = @tactics.use_then("range", (x3832 : @kernel.Thm) => @tactics.accept_tac(x3832))
  let t3840 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= a + (t : Num)")))
  let t3841 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 <= a")))
  let t3830 = @tactics.then_tac(@tactics.use_then("plow", fn(x3828 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x3828
    @simp.rewrite_tac(@list.List([th_2]))
  }), @int.arith_tac)
  let t3831 = @list.List([@tactics.then_tac(@tactics.use_then("tlt", (x3825 : @kernel.Thm) => @tactics.mp_tac(x3825)), @int.arith_tac), t3830])
  let t3842 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 + 1 == a - t"), (x3822 : @kernel.Thm) => @tactics.subst1_tac(x3822)), t3831)
  let t3843 = @tactics.use_then("qodd", (x3819 : @kernel.Thm) => @tactics.accept_tac(x3819))
  let t3818 = @tactics.use_then("target", (x3815 : @kernel.Thm) => @tactics.mp_tac(x3815))
  let t3844 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), t3818), @int.arith_tac)
  let t3814 = @tactics.use_then("target", (x3811 : @kernel.Thm) => @tactics.mp_tac(x3811))
  let t3810 = @tactics.use_then("nobase", @tactics.match_mp_tac)
  let t3845 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("base", fn(x3808 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x3808
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  }), t3810), t3814), @int.arith_tac)
  let t3846 = @tactics.then_tac(@tactics.use_then("target", (x3805 : @kernel.Thm) => @tactics.mp_tac(x3805)), @int.arith_tac)
  let t3847 = @tactics.use_then("chordless", (x3802 : @kernel.Thm) => @tactics.accept_tac(x3802))
  let t3848 = @tactics.use_then("distinct", (x3799 : @kernel.Thm) => @tactics.accept_tac(x3799))
  let t3849 = @tactics.use_then("bound", (x3796 : @kernel.Thm) => @tactics.accept_tac(x3796))
  let t3850 = @list.List([@tactics.use_then("pbound", (x3793 : @kernel.Thm) => @tactics.accept_tac(x3793)), t3849, t3848, t3847, t3846, t3845, t3844, t3843, t3842, t3841, t3840, t3839, t3838])
  let t3852 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3850), t3851])
  let t3786 = @term_syntax.parse_term("(a : Num) + (t : Num)")
  let t3787 = @term_syntax.parse_term("(a : Num) - (t : Num) - 1")
  let t3788 = @term_syntax.parse_term("(a : Num)")
  let t3789 = @term_syntax.parse_term("2 * (t : Num) + 1")
  let t3790 = @term_syntax.parse_term("(k : Num)")
  let t3791 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t3792 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3791, t3790, t3789, t3788, t3787, t3786]), thm_store.get("FINITE_PATH_ZIGZAG_UP")))
  let t3784 = @theorems.intro_tac("tlt qeven qodd plow phigh range full")
  let t3785 = @list.List([@tactics.then_tac(@tactics.use_then("target", (x3781 : @kernel.Thm) => @tactics.mp_tac(x3781)), @int.arith_tac), t3784])
  let t3780 = @tactics.use_then("induction", (x3777 : @kernel.Thm) => @tactics.mp_tac(x3777))
  let t3776 = @tactics.disch_then((x3773 : @kernel.Thm) => @tactics.label_tac("target", x3773))
  let t4052 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x3769 : @kernel.Thm) => @tactics.label_tac("induction", x3769)), t3776), t3780), @tactics.ants_tac), t3785), t3792), @tactics.ants_tac), t3852), t3859), @tactics.ants_tac), t3958), t3959), t4051)
  let t3766 = @tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES"), @arith.thm("SUB_0")])))
  let t3764 = @tactics.disch_then(fn(x3760 : @kernel.Thm) -> @tactics.Tactic {
    let th = x3760
    @tactics.use_then("base", fn(x3762 : @kernel.Thm) -> @tactics.Tactic raise {
      let eth = x3762
      @tactics.accept_tac(@simp.rewrite_rule(@list.List([eth, @arith.thm("ADD_CLAUSES")]))(th))
    })
  })
  let t3759 = @tactics.use_then("nontrivial", (x3756 : @kernel.Thm) => @tactics.accept_tac(x3756))
  let t3765 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (k : Num) → 0 < k"))), t3759), t3764])
  let t3752 = @term_syntax.parse_term("0")
  let t3755 = @tactics.use_then("path", fn(x3754 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3753 : @kernel.Thm) => @bool.spec(t3752, x3753))(x3754))
  })
  let t3767 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3755), @tactics.ants_tac), t3765), t3766])
  let t3746 = @term_syntax.parse_term("(a : Num)")
  let t3747 = @term_syntax.parse_term("(k : Num)")
  let t3748 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t4053 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t3748, t3747, t3746]), thm_store.get("FINITE_PATH_ZIGZAG_LEFT_START")))), @tactics.ants_tac), t3767), t4052])
  let t3745 = @theorems.intro_tac(("pbound bound distinct chordless nobase path nontrivial " + "base lower upper left"))
  let t4054 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3745), @nums.induct_tac), t4053)
  thm_store.set("FINITE_PATH_ZIGZAG_LEFT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ a : Num, (∀ i : Num, i <= k → p(i) <= k) && (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && (∀ r : Num, 0 < r && r + 1 < k → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(r + 1))) && 1 < k && q(0) == a && p(a + 1) <= a && a + 1 <= p(a) && q(1) < a → (∀ t : Num, 2 * t + 1 < k → t < a && q(2 * t) == a + t && q(2 * t + 1) == a - t - 1 && p(a - t) == a + (t + 1) && p(a + (t + 1)) == a - t - 1 && (∀ s : Num, s <= 2 * t + 1 → a - t - 1 <= q(s) && q(s) <= a + t) && (∀ x : Num, a - t - 1 <= x && x <= a + t → (∃ s : Num, s <= 2 * t + 1 && q(s) == x)))"), t4054))
}

///|
/// FINITE_PATH_ZIGZAG_RIGHT
fn step_71() -> Unit raise {
  let t4344 = @tactics.use_then("qs", (x4341 : @kernel.Thm) => @tactics.accept_tac(x4341))
  let t4340 = @tactics.use_then("sle", (x4337 : @kernel.Thm) => @tactics.accept_tac(x4337))
  let t4345 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= 2 * (t : Num) + 2 + 1 → s <= 2 * SUC(t) + 1"))), t4340), t4344])
  let t4336 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num)"))
  let t4334 = @theorems.intro_tac("@s. sle qs")
  let t4332 = @tactics.use_then("xhigh", (x4329 : @kernel.Thm) => @tactics.accept_tac(x4329))
  let t4333 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) + (SUC((t : Num)) + 1) → x <= a + (t + 1) + 1"))), t4332)
  let t4328 = @tactics.use_then("xlow", (x4325 : @kernel.Thm) => @tactics.accept_tac(x4325))
  let t4335 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - SUC((t : Num)) <= (x : Num) → a - t - 1 <= x"))), t4328), t4333])), t4334])
  let t4321 = @term_syntax.parse_term("(x : Num)")
  let t4324 = @tactics.use_then("finalfull", fn(x4323 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4322 : @kernel.Thm) => @bool.spec(t4321, x4322))(x4323))
  })
  let t4317 = @theorems.intro_tac("xlow xhigh")
  let t4346 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), t4317), t4324), @tactics.ants_tac), t4335), t4336), @tactics.conj_tac), t4345)
  let t4314 = @tactics.use_then("shigh", (x4311 : @kernel.Thm) => @tactics.accept_tac(x4311))
  let t4315 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) + ((t : Num) + 1) + 1 → x <= a + (SUC(t) + 1)"))), t4314)
  let t4310 = @tactics.use_then("slow", (x4307 : @kernel.Thm) => @tactics.accept_tac(x4307))
  let t4316 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 <= (x : Num) → a - SUC(t) <= x"))), t4310), t4315])
  let t4305 = @theorems.intro_tac("slow shigh")
  let t4304 = @tactics.use_then("sle", (x4301 : @kernel.Thm) => @tactics.accept_tac(x4301))
  let t4306 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= 2 * SUC((t : Num)) + 1 → s <= 2 * t + 2 + 1"))), t4304), t4305])
  let t4297 = @term_syntax.parse_term("(s : Num)")
  let t4300 = @tactics.use_then("finalrange", fn(x4299 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4298 : @kernel.Thm) => @bool.spec(t4297, x4298))(x4299))
  })
  let t4293 = @tactics.disch_then((x4290 : @kernel.Thm) => @tactics.label_tac("sle", x4290))
  let t4347 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), t4293), t4300), @tactics.ants_tac), t4306), @tactics.conj_tac), t4316)
  let t4286 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 == a - SUC(t)")))
  let t4287 = @tactics.then_tac(@tactics.use_then("phighnext", fn(x4284 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_8 = x4284
    @simp.rewrite_tac(@list.List([th_8]))
  }), t4286)
  let t4288 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + (SUC((t : Num)) + 1) == a + (t + 1) + 1")))), t4287])
  let t4283 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + ((t : Num) + 1) + 1)")
  let t4348 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t4283), @tactics.conj_tac), t4288)
  let t4280 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + ((t : Num) + 1) + 2 == a + (SUC(t) + 2)")))
  let t4281 = @tactics.then_tac(@tactics.use_then("plownext", fn(x4278 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_7 = x4278
    @simp.rewrite_tac(@list.List([th_7]))
  }), t4280)
  let t4282 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - SUC((t : Num)) == a - t - 1")))), t4281])
  let t4277 = @term_syntax.parse_term("(p : (Num) -> Num)((a : Num) - (t : Num) - 1)")
  let t4349 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t4277), @tactics.conj_tac), t4282)
  let t4274 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + ((t : Num) + 1) + 1 == a + (SUC(t) + 1)")))
  let t4275 = @tactics.then_tac(@tactics.use_then("qoddnext", fn(x4272 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_6 = x4272
    @simp.rewrite_tac(@list.List([th_6]))
  }), t4274)
  let t4276 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("2 * SUC((t : Num)) + 1 == 2 * t + 2 + 1")))), t4275])
  let t4271 = @term_syntax.parse_term("(q : (Num) -> Num)(2 * (t : Num) + 2 + 1)")
  let t4350 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t4271), @tactics.conj_tac), t4276)
  let t4268 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 == a - SUC(t)")))
  let t4269 = @tactics.then_tac(@tactics.use_then("qnext", fn(x4266 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x4266
    @simp.rewrite_tac(@list.List([th_5]))
  }), t4268)
  let t4270 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("2 * SUC((t : Num)) == 2 * t + 1 + 1")))), t4269])
  let t4265 = @term_syntax.parse_term("(q : (Num) -> Num)(2 * (t : Num) + 1 + 1)")
  let t4351 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t4265), @tactics.conj_tac), t4270)
  let t4264 = @tactics.use_then("lopos", (x4261 : @kernel.Thm) => @tactics.accept_tac(x4261))
  let t4352 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (a : Num) - (t : Num) → SUC(t) <= a"))), t4264), t4351, t4350, t4349, t4348, t4347, t4346])
  let t4260 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4258 = @theorems.intro_tac("qoddnext plownext finalrange finalfull")
  let t4243 = @tactics.use_then("qs", (x4240 : @kernel.Thm) => @tactics.accept_tac(x4240))
  let t4239 = @tactics.use_then("sle", (x4236 : @kernel.Thm) => @tactics.accept_tac(x4236))
  let t4244 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= 2 * (t : Num) + 1 + 1 → s <= 2 * t + 2"))), t4239), t4243])
  let t4235 = @tactics.exists_tac(@term_syntax.parse_term("(s : Num)"))
  let t4233 = @theorems.intro_tac("@s. sle qs")
  let t4234 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t4233])
  let t4229 = @term_syntax.parse_term("(x : Num)")
  let t4232 = @tactics.use_then("nextfull", fn(x4231 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4230 : @kernel.Thm) => @bool.spec(t4229, x4230))(x4231))
  })
  let t4245 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), @tactics.strip_tac), t4232), @tactics.ants_tac), t4234), t4235), @tactics.conj_tac), t4244)
  let t4224 = @tactics.use_then("shigh", (x4221 : @kernel.Thm) => @tactics.accept_tac(x4221))
  let t4225 = @list.List([@tactics.use_then("slow", (x4218 : @kernel.Thm) => @tactics.accept_tac(x4218)), t4224])
  let t4216 = @theorems.intro_tac("slow shigh")
  let t4217 = @list.List([@tactics.then_tac(@tactics.use_then("sle", (x4213 : @kernel.Thm) => @tactics.mp_tac(x4213)), @int.arith_tac), t4216])
  let t4209 = @term_syntax.parse_term("(s : Num)")
  let t4212 = @tactics.use_then("nextrange", fn(x4211 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4210 : @kernel.Thm) => @bool.spec(t4209, x4210))(x4211))
  })
  let t4205 = @tactics.disch_then((x4202 : @kernel.Thm) => @tactics.label_tac("sle", x4202))
  let t4246 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)")), t4205), t4212), @tactics.ants_tac), t4217), @tactics.conj_tac), t4225)
  let t4247 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= a + ((t : Num) + 1)")))
  let t4248 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 <= a")))
  let t4199 = @tactics.then_tac(@tactics.use_then("plow", fn(x4197 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x4197
    @simp.rewrite_tac(@list.List([th_4]))
  }), @int.arith_tac)
  let t4196 = @tactics.use_then("lopos", (x4193 : @kernel.Thm) => @tactics.accept_tac(x4193))
  let t4200 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (a : Num) - (t : Num) → a - t - 1 + 1 == a - t"))), t4196), t4199])
  let t4249 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(a : Num) - (t : Num) - 1 + 1 == a - t"), (x4190 : @kernel.Thm) => @tactics.subst1_tac(x4190)), t4200)
  let t4188 = @tactics.then_tac(@tactics.use_then("qnext", fn(x4186 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x4186
    @simp.rewrite_tac(@list.List([th_3]))
  }), @int.arith_tac)
  let t4189 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @int.arith_tac), t4188])
  let t4185 = @term_syntax.parse_term("(q : (Num) -> Num)(2 * (t : Num) + 1 + 1)")
  let t4250 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t4185), @tactics.conj_tac), t4189)
  let t4184 = @tactics.use_then("target", (x4181 : @kernel.Thm) => @tactics.mp_tac(x4181))
  let t4251 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), t4184), @int.arith_tac)
  let t4180 = @tactics.use_then("target", (x4177 : @kernel.Thm) => @tactics.mp_tac(x4177))
  let t4176 = @tactics.use_then("nobase", @tactics.match_mp_tac)
  let t4252 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("base", fn(x4174 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x4174
    @simp.rewrite_tac(@list.List([@equal.gsym(th_2)]))
  }), t4176), t4180), @int.arith_tac)
  let t4253 = @tactics.then_tac(@tactics.use_then("target", (x4171 : @kernel.Thm) => @tactics.mp_tac(x4171)), @int.arith_tac)
  let t4254 = @tactics.use_then("chordless", (x4168 : @kernel.Thm) => @tactics.accept_tac(x4168))
  let t4255 = @tactics.use_then("distinct", (x4165 : @kernel.Thm) => @tactics.accept_tac(x4165))
  let t4256 = @tactics.use_then("bound", (x4162 : @kernel.Thm) => @tactics.accept_tac(x4162))
  let t4257 = @list.List([@tactics.use_then("pbound", (x4159 : @kernel.Thm) => @tactics.accept_tac(x4159)), t4256, t4255, t4254, t4253, t4252, t4251, t4250, t4249, t4248, t4247, t4246, t4245])
  let t4259 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4257), t4258])
  let t4152 = @term_syntax.parse_term("(a : Num) + ((t : Num) + 1)")
  let t4153 = @term_syntax.parse_term("(a : Num) - (t : Num) - 1")
  let t4154 = @term_syntax.parse_term("(a : Num)")
  let t4155 = @term_syntax.parse_term("2 * (t : Num) + 2")
  let t4156 = @term_syntax.parse_term("(k : Num)")
  let t4157 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t4158 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t4157, t4156, t4155, t4154, t4153, t4152]), thm_store.get("FINITE_PATH_ZIGZAG_UP")))
  let t4150 = @theorems.intro_tac("lopos qnext phighnext nextrange nextfull")
  let t4138 = @tactics.use_then("full", (x4135 : @kernel.Thm) => @tactics.accept_tac(x4135))
  let t4139 = @tactics.use_then("range", (x4132 : @kernel.Thm) => @tactics.accept_tac(x4132))
  let t4140 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= a + ((t : Num) + 1)")))
  let t4141 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - (t : Num) <= a")))
  let t4142 = @tactics.use_then("phigh", (x4129 : @kernel.Thm) => @tactics.accept_tac(x4129))
  let t4143 = @tactics.use_then("qodd", (x4126 : @kernel.Thm) => @tactics.accept_tac(x4126))
  let t4125 = @tactics.use_then("target", (x4122 : @kernel.Thm) => @tactics.mp_tac(x4122))
  let t4144 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), t4125), @int.arith_tac)
  let t4121 = @tactics.use_then("target", (x4118 : @kernel.Thm) => @tactics.mp_tac(x4118))
  let t4117 = @tactics.use_then("nobase", @tactics.match_mp_tac)
  let t4145 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("base", fn(x4115 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x4115
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  }), t4117), t4121), @int.arith_tac)
  let t4146 = @tactics.then_tac(@tactics.use_then("target", (x4112 : @kernel.Thm) => @tactics.mp_tac(x4112)), @int.arith_tac)
  let t4147 = @tactics.use_then("chordless", (x4109 : @kernel.Thm) => @tactics.accept_tac(x4109))
  let t4148 = @tactics.use_then("distinct", (x4106 : @kernel.Thm) => @tactics.accept_tac(x4106))
  let t4149 = @list.List([@tactics.use_then("bound", (x4103 : @kernel.Thm) => @tactics.accept_tac(x4103)), t4148, t4147, t4146, t4145, t4144, t4143, t4142, t4141, t4140, t4139, t4138])
  let t4151 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4149), t4150])
  let t4096 = @term_syntax.parse_term("(a : Num) + ((t : Num) + 1)")
  let t4097 = @term_syntax.parse_term("(a : Num) - (t : Num)")
  let t4098 = @term_syntax.parse_term("(a : Num)")
  let t4099 = @term_syntax.parse_term("2 * (t : Num) + 1")
  let t4100 = @term_syntax.parse_term("(k : Num)")
  let t4101 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t4102 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t4101, t4100, t4099, t4098, t4097, t4096]), thm_store.get("FINITE_PATH_ZIGZAG_DOWN")))
  let t4094 = @theorems.intro_tac("tle qeven qodd plow phigh range full")
  let t4095 = @list.List([@tactics.then_tac(@tactics.use_then("target", (x4091 : @kernel.Thm) => @tactics.mp_tac(x4091)), @int.arith_tac), t4094])
  let t4090 = @tactics.use_then("induction", (x4087 : @kernel.Thm) => @tactics.mp_tac(x4087))
  let t4086 = @tactics.disch_then((x4083 : @kernel.Thm) => @tactics.label_tac("target", x4083))
  let t4353 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x4079 : @kernel.Thm) => @tactics.label_tac("induction", x4079)), t4086), t4090), @tactics.ants_tac), t4095), t4102), @tactics.ants_tac), t4151), t4158), @tactics.ants_tac), t4259), t4260), t4352)
  let t4076 = @tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES"), @arith.thm("SUB_0"), @arith.thm("LE_0")])))
  let t4074 = @tactics.disch_then(fn(x4070 : @kernel.Thm) -> @tactics.Tactic {
    let th = x4070
    @tactics.use_then("base", fn(x4072 : @kernel.Thm) -> @tactics.Tactic raise {
      let eth = x4072
      @tactics.accept_tac(@simp.rewrite_rule(@list.List([eth, @arith.thm("ADD_CLAUSES")]))(th))
    })
  })
  let t4069 = @tactics.use_then("nontrivial", (x4066 : @kernel.Thm) => @tactics.accept_tac(x4066))
  let t4075 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (k : Num) → 0 < k"))), t4069), t4074])
  let t4062 = @term_syntax.parse_term("0")
  let t4065 = @tactics.use_then("path", fn(x4064 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4063 : @kernel.Thm) => @bool.spec(t4062, x4063))(x4064))
  })
  let t4077 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4065), @tactics.ants_tac), t4075), t4076])
  let t4056 = @term_syntax.parse_term("(a : Num)")
  let t4057 = @term_syntax.parse_term("(k : Num)")
  let t4058 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t4354 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t4058, t4057, t4056]), thm_store.get("FINITE_PATH_ZIGZAG_RIGHT_START")))), @tactics.ants_tac), t4077), t4353])
  let t4055 = @theorems.intro_tac(("pbound bound distinct chordless nobase path nontrivial " + "base lower upper right"))
  let t4355 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4055), @nums.induct_tac), t4354)
  thm_store.set("FINITE_PATH_ZIGZAG_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ k : Num, ∀ a : Num, (∀ i : Num, i <= k → p(i) <= k) && (∀ i : Num, i < k → q(i) < k) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < k → !adjacent_interval_cover(p, q(i), q(j))) && (∀ r : Num, 0 < r && r + 1 < k → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(r + 1))) && 1 < k && q(0) == a && p(a + 1) <= a && a + 1 <= p(a) && a < q(1) → (∀ t : Num, 2 * t + 1 < k → t <= a && q(2 * t) == a - t && q(2 * t + 1) == a + (t + 1) && p(a - t) == a + (t + 2) && p(a + (t + 1)) == a - t && (∀ s : Num, s <= 2 * t + 1 → a - t <= q(s) && q(s) <= a + (t + 1)) && (∀ x : Num, a - t <= x && x <= a + (t + 1) → (∃ s : Num, s <= 2 * t + 1 && q(s) == x)))"), t4355))
}

///|
/// FINITE_PATH_ZIGZAG_LEFT_TERMINAL
fn step_72() -> Unit raise {
  let t4586 = @tactics.use_then("rlt", (x4583 : @kernel.Thm) => @tactics.mp_tac(x4583))
  let t4587 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("pone", fn(x4581 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_13 = x4581
    @simp.rewrite_tac(@list.List([th_13]))
  }), t4586), @int.arith_tac)
  let t4588 = @list.List([@tactics.then_tac(@tactics.use_then("pzero", (x4578 : @kernel.Thm) => @tactics.mp_tac(x4578)), @int.arith_tac), t4587])
  let t4577 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover"), @arith.thm("ADD_CLAUSES")]))
  let t4576 = @tactics.use_then("center", fn(x4574 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_12 = x4574
    @simp.rewrite_tac(@list.List([th_12]))
  })
  let t4573 = @tactics.use_then("qreven", fn(x4571 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_11 = x4571
    @simp.rewrite_tac(@list.List([th_11]))
  })
  let t4570 = @tactics.use_then("terminal", fn(x4568 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_10 = x4568
    @simp.rewrite_tac(@list.List([th_10]))
  })
  let t4566 = @theorems.intro_tac("_ qreven _ _ _ _ _")
  let t4565 = @tactics.use_then("rlt", (x4562 : @kernel.Thm) => @tactics.accept_tac(x4562))
  let t4567 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(r : Num) < (m : Num) → 2 * r + 1 < 2 * m"))), t4565), t4566])
  let t4558 = @term_syntax.parse_term("(r : Num)")
  let t4561 = @tactics.use_then("zigzag", fn(x4560 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4559 : @kernel.Thm) => @bool.spec(t4558, x4559))(x4560))
  })
  let t4554 = @tactics.disch_then((x4551 : @kernel.Thm) => @tactics.label_tac("rlt", x4551))
  let t4589 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), t4554), t4561), @tactics.ants_tac), t4567), t4570), t4573), t4576), t4577), @tactics.disj1_tac), @tactics.conj_tac), t4588)
  let t4590 = @tactics.use_then("pone", (x4547 : @kernel.Thm) => @tactics.accept_tac(x4547))
  let t4591 = @tactics.use_then("terminal", (x4544 : @kernel.Thm) => @tactics.accept_tac(x4544))
  let t4592 = @list.List([@tactics.use_then("center", (x4541 : @kernel.Thm) => @tactics.accept_tac(x4541)), t4591, t4590, t4589])
  let t4540 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4538 = @tactics.use_then("positive", (x4535 : @kernel.Thm) => @tactics.mp_tac(x4535))
  let t4534 = @tactics.disch_then((x4531 : @kernel.Thm) => @tactics.label_tac("orientation", x4531))
  let t4529 = @tactics.use_then("pone", fn(x4527 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_9 = x4527
    @simp.rewrite_tac(@list.List([th_9]))
  })
  let t4526 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover"), @arith.thm("ADD_CLAUSES")]))
  let t4539 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("lastedge", (x4523 : @kernel.Thm) => @tactics.mp_tac(x4523)), t4526), t4529), t4534), t4538), @int.asm_arith_tac), @tactics.all_tac])
  let t4522 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(0) <= (m : Num)"), (x4519 : @kernel.Thm) => @tactics.label_tac("pzero", x4519))
  let t4515 = @tactics.use_then("rawedge", fn(x4503 : @kernel.Thm) -> @tactics.Tactic {
    let th_8 = x4503
    @tactics.use_then("lastindex", fn(x4505 : @kernel.Thm) -> @tactics.Tactic {
      let ith = x4505
      @tactics.use_then("terminal", fn(x4507 : @kernel.Thm) -> @tactics.Tactic {
        let qth = x4507
        @tactics.use_then("closed", fn(x4509 : @kernel.Thm) -> @tactics.Tactic {
          let cth = x4509
          @tactics.use_then("base", fn(x4511 : @kernel.Thm) -> @tactics.Tactic {
            let bth = x4511
            @tactics.use_then("center", fn(x4513 : @kernel.Thm) -> @tactics.Tactic raise {
              let ath = x4513
              @tactics.accept_tac(@simp.rewrite_rule(@list.List([ith, qth, cth, bth, ath]))(th_8))
            })
          })
        })
      })
    })
  })
  let t4502 = @tactics.use_then("positive", (x4499 : @kernel.Thm) => @tactics.accept_tac(x4499))
  let t4498 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * m - 1 < 2 * m")))
  let t4516 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), t4498), t4502), t4515])
  let t4517 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(2 * (m : Num) - 1), q(2 * m - 1 + 1))"), (x4495 : @kernel.Thm) => @tactics.label_tac("rawedge", x4495)), t4516), @tactics.all_tac])
  let t4493 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), 0, (m : Num))"), (x4490 : @kernel.Thm) => @tactics.label_tac("lastedge", x4490))
  let t4488 = @list.List([@tactics.then_tac(@tactics.use_then("positive", (x4485 : @kernel.Thm) => @tactics.mp_tac(x4485)), @int.arith_tac), @tactics.all_tac])
  let t4484 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (m : Num) - 1 + 1 == 2 * m"), (x4481 : @kernel.Thm) => @tactics.label_tac("lastindex", x4481))
  let t4476 = @tactics.use_then("prhs", (x4473 : @kernel.Thm) => @tactics.accept_tac(x4473))
  let t4472 = @tactics.use_then("plow", fn(x4470 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_7 = x4470
    @simp.rewrite_tac(@list.List([th_7]))
  })
  let t4477 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("parg", fn(x4468 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_6 = x4468
    @simp.rewrite_tac(@list.List([th_6]))
  }), t4472), t4476)
  let t4467 = @tactics.use_then("positive", (x4464 : @kernel.Thm) => @tactics.accept_tac(x4464))
  let t4463 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → m + (m - 1 + 1) == 2 * m")))
  let t4478 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("center", fn(x4461 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x4461
    @simp.rewrite_tac(@list.List([th_5]))
  }), t4463), t4467), t4477])
  let t4460 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + ((m : Num) - 1 + 1) == 2 * m"), (x4457 : @kernel.Thm) => @tactics.label_tac("prhs", x4457))
  let t4454 = @tactics.use_then("positive", (x4451 : @kernel.Thm) => @tactics.accept_tac(x4451))
  let t4450 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 1 == m - (m - 1)")))
  let t4455 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.use_then("center", fn(x4448 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x4448
    @simp.rewrite_tac(@list.List([th_4]))
  })), t4450), t4454), @tactics.all_tac])
  let t4479 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(1) == p((a : Num) - ((m : Num) - 1))"), (x4445 : @kernel.Thm) => @tactics.label_tac("parg", x4445)), t4455), t4460), t4478), @tactics.all_tac])
  let t4443 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(1) == 2 * (m : Num)"), (x4440 : @kernel.Thm) => @tactics.label_tac("pone", x4440))
  let t4435 = @tactics.use_then("positive", (x4432 : @kernel.Thm) => @tactics.accept_tac(x4432))
  let t4431 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → m - (m - 1) - 1 == 0")))
  let t4430 = @tactics.use_then("center", fn(x4428 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x4428
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t4436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("qodd", fn(x4426 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x4426
    @simp.rewrite_tac(@list.List([th_2]))
  }), t4430), t4431), t4435)
  let t4425 = @tactics.use_then("positive", (x4422 : @kernel.Thm) => @tactics.accept_tac(x4422))
  let t4437 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * m - 1 == 2 * (m - 1) + 1"))), t4425), t4436])
  let t4438 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("2 * (m : Num) - 1 == 2 * (m - 1) + 1"), fn(x4420 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x4420
    @simp.rewrite_tac(@list.List([th_1]))
  }), t4437), @tactics.all_tac])
  let t4419 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(2 * (m : Num) - 1) == 0"), (x4416 : @kernel.Thm) => @tactics.label_tac("terminal", x4416))
  let t4413 = @simp.asm_rewrite_tac(@list.List([]))
  let t4414 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(m : Num) - 1 < (a : Num) && a + (m - 1) < 2 * m → a == m"))), t4413), @tactics.all_tac])
  let t4412 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) == (m : Num)"), (x4409 : @kernel.Thm) => @tactics.label_tac("center", x4409))
  let t4406 = @tactics.use_then("qeven", fn(x4404 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4404
    @simp.rewrite_tac(@list.List([th]))
  })
  let t4407 = @list.List([@tactics.then_tac(@tactics.use_then("qevenbound", (x4401 : @kernel.Thm) => @tactics.mp_tac(x4401)), t4406), @tactics.all_tac])
  let t4400 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + ((m : Num) - 1) < 2 * m"), (x4397 : @kernel.Thm) => @tactics.label_tac("abound", x4397))
  let t4394 = @tactics.use_then("positive", (x4391 : @kernel.Thm) => @tactics.accept_tac(x4391))
  let t4390 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * (m - 1) < 2 * m")))
  let t4395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), t4390), t4394), @tactics.all_tac])
  let t4389 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(2 * ((m : Num) - 1)) < 2 * m"), (x4386 : @kernel.Thm) => @tactics.label_tac("qevenbound", x4386))
  let t4383 = @theorems.intro_tac("leftbound qeven qodd plow phigh range full")
  let t4382 = @tactics.use_then("positive", (x4379 : @kernel.Thm) => @tactics.accept_tac(x4379))
  let t4384 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * (m - 1) + 1 < 2 * m"))), t4382), t4383])
  let t4375 = @term_syntax.parse_term("(m : Num) - 1")
  let t4378 = @tactics.use_then("zigzag", fn(x4377 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4376 : @kernel.Thm) => @bool.spec(t4375, x4376))(x4377))
  })
  let t4370 = @tactics.disch_then((x4367 : @kernel.Thm) => @tactics.label_tac("zigzag", x4367))
  let t4365 = @tactics.use_then("positive", (x4362 : @kernel.Thm) => @tactics.accept_tac(x4362))
  let t4361 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 1 < 2 * m")))
  let t4371 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4361), t4365), t4370])
  let t4357 = @term_syntax.parse_term("(a : Num)")
  let t4358 = @term_syntax.parse_term("2 * (m : Num)")
  let t4359 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t4360 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t4359, t4358, t4357]), thm_store.get("FINITE_PATH_ZIGZAG_LEFT")))
  let t4356 = @theorems.intro_tac(("pbound bound distinct chordless nobase path positive base " + "closed lower upper left"))
  let t4593 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4356), t4360), @tactics.ants_tac), t4371), t4378), @tactics.ants_tac), t4384), t4389), t4395), t4400), t4407), t4412), t4414), t4419), t4438), t4443), t4479), t4484), t4488), t4493), t4517), t4522), t4539), t4540), t4592)
  thm_store.set("FINITE_PATH_ZIGZAG_LEFT_TERMINAL", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ m : Num, ∀ a : Num, (∀ i : Num, i <= 2 * m → p(i) <= 2 * m) && (∀ i : Num, i < 2 * m → q(i) < 2 * m) && (∀ i : Num, ∀ j : Num, i < j && j < 2 * m → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < 2 * m → !adjacent_interval_cover(p, q(i), q(j))) && (∀ r : Num, 0 < r && r + 1 < 2 * m → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < 2 * m → adjacent_interval_cover(p, q(r), q(r + 1))) && 0 < m && q(0) == a && q(2 * m) == q(0) && p(a + 1) <= a && a + 1 <= p(a) && q(1) < a → a == m && q(2 * m - 1) == 0 && p(1) == 2 * m && (∀ r : Num, r < m → adjacent_interval_cover(p, q(2 * m - 1), q(2 * r)))"), t4593))
}

///|
/// FINITE_PATH_ZIGZAG_RIGHT_TERMINAL
fn step_73() -> Unit raise {
  let t4838 = @tactics.use_then("positive", (x4835 : @kernel.Thm) => @tactics.mp_tac(x4835))
  let t4839 = @list.List([@int.arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.use_then("ptop", (x4832 : @kernel.Thm) => @tactics.mp_tac(x4832)), t4838), @int.arith_tac)])
  let t4831 = @tactics.use_then("pterminal", fn(x4829 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_13 = x4829
    @simp.rewrite_tac(@list.List([th_13]))
  })
  let t4828 = @tactics.use_then("lastindex", fn(x4826 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_12 = x4826
    @simp.rewrite_tac(@list.List([th_12]))
  })
  let t4825 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t4824 = @tactics.use_then("center", fn(x4822 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_11 = x4822
    @simp.rewrite_tac(@list.List([th_11]))
  })
  let t4821 = @tactics.use_then("qreven", fn(x4819 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_10 = x4819
    @simp.rewrite_tac(@list.List([th_10]))
  })
  let t4818 = @tactics.use_then("terminal", fn(x4816 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_9 = x4816
    @simp.rewrite_tac(@list.List([th_9]))
  })
  let t4814 = @theorems.intro_tac("_ qreven _ _ _ _ _")
  let t4813 = @tactics.use_then("rlt", (x4810 : @kernel.Thm) => @tactics.accept_tac(x4810))
  let t4815 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(r : Num) < (m : Num) → 2 * r + 1 < 2 * m"))), t4813), t4814])
  let t4806 = @term_syntax.parse_term("(r : Num)")
  let t4809 = @tactics.use_then("zigzag", fn(x4808 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4807 : @kernel.Thm) => @bool.spec(t4806, x4807))(x4808))
  })
  let t4802 = @tactics.disch_then((x4799 : @kernel.Thm) => @tactics.label_tac("rlt", x4799))
  let t4840 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), t4802), t4809), @tactics.ants_tac), t4815), t4818), t4821), t4824), t4825), t4828), t4831), @tactics.disj1_tac), @tactics.conj_tac), t4839)
  let t4841 = @tactics.use_then("pterminal", (x4795 : @kernel.Thm) => @tactics.accept_tac(x4795))
  let t4842 = @tactics.use_then("terminal", (x4792 : @kernel.Thm) => @tactics.accept_tac(x4792))
  let t4843 = @list.List([@tactics.use_then("center", (x4789 : @kernel.Thm) => @tactics.accept_tac(x4789)), t4842, t4841, t4840])
  let t4788 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4786 = @tactics.use_then("positive", (x4783 : @kernel.Thm) => @tactics.mp_tac(x4783))
  let t4782 = @tactics.disch_then((x4779 : @kernel.Thm) => @tactics.label_tac("orientation", x4779))
  let t4777 = @tactics.use_then("pterminal", fn(x4775 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_8 = x4775
    @simp.rewrite_tac(@list.List([th_8]))
  })
  let t4774 = @tactics.use_then("lastindex", fn(x4772 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_7 = x4772
    @simp.rewrite_tac(@list.List([th_7]))
  })
  let t4771 = @simp.rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t4787 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("lastedge", (x4768 : @kernel.Thm) => @tactics.mp_tac(x4768)), t4771), t4774), t4777), t4782), t4786), @int.asm_arith_tac), @tactics.all_tac])
  let t4767 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (p : (Num) -> Num)(2 * m)"), (x4764 : @kernel.Thm) => @tactics.label_tac("ptop", x4764))
  let t4760 = @tactics.use_then("rawedge", fn(x4748 : @kernel.Thm) -> @tactics.Tactic {
    let th_6 = x4748
    @tactics.use_then("lastindex", fn(x4750 : @kernel.Thm) -> @tactics.Tactic {
      let ith = x4750
      @tactics.use_then("terminal", fn(x4752 : @kernel.Thm) -> @tactics.Tactic {
        let qth = x4752
        @tactics.use_then("closed", fn(x4754 : @kernel.Thm) -> @tactics.Tactic {
          let cth = x4754
          @tactics.use_then("base", fn(x4756 : @kernel.Thm) -> @tactics.Tactic {
            let bth = x4756
            @tactics.use_then("center", fn(x4758 : @kernel.Thm) -> @tactics.Tactic raise {
              let ath = x4758
              @tactics.accept_tac(@simp.rewrite_rule(@list.List([ith, qth, cth, bth, ath]))(th_6))
            })
          })
        })
      })
    })
  })
  let t4747 = @tactics.use_then("positive", (x4744 : @kernel.Thm) => @tactics.accept_tac(x4744))
  let t4743 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * m - 1 < 2 * m")))
  let t4761 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), t4743), t4747), t4760])
  let t4762 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(2 * (m : Num) - 1), q(2 * m - 1 + 1))"), (x4740 : @kernel.Thm) => @tactics.label_tac("rawedge", x4740)), t4761), @tactics.all_tac])
  let t4738 = @tactics.subgoal_then(@term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num), 2 * (m : Num) - 1, m - 1)"), (x4735 : @kernel.Thm) => @tactics.label_tac("lastedge", x4735))
  let t4733 = @list.List([@tactics.then_tac(@tactics.use_then("positive", (x4730 : @kernel.Thm) => @tactics.mp_tac(x4730)), @int.arith_tac), @tactics.all_tac])
  let t4729 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (m : Num) - 1 + 1 == 2 * m"), (x4726 : @kernel.Thm) => @tactics.label_tac("lastindex", x4726))
  let t4721 = @tactics.use_then("prhs", (x4718 : @kernel.Thm) => @tactics.accept_tac(x4718))
  let t4717 = @tactics.use_then("phigh", fn(x4715 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x4715
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t4722 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("parg", fn(x4713 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x4713
    @simp.rewrite_tac(@list.List([th_4]))
  }), t4717), t4721)
  let t4723 = @list.List([@tactics.then_tac(@tactics.use_then("center", (x4710 : @kernel.Thm) => @tactics.mp_tac(x4710)), @int.arith_tac), t4722])
  let t4709 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) - ((m : Num) - 1) == 0"), (x4706 : @kernel.Thm) => @tactics.label_tac("prhs", x4706))
  let t4704 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.map_every(fn(x4699 : String) -> @tactics.Tactic {
    let s = x4699
    @tactics.use_then(s, (x4701 : @kernel.Thm) => @tactics.mp_tac(x4701))
  }, @list.List(["center", "positive"]))), @int.arith_tac), @tactics.all_tac])
  let t4724 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(2 * (m : Num) - 1) == p((a : Num) + (m - 1 + 1))"), (x4696 : @kernel.Thm) => @tactics.label_tac("parg", x4696)), t4704), t4709), t4723), @tactics.all_tac])
  let t4694 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(2 * (m : Num) - 1) == 0"), (x4691 : @kernel.Thm) => @tactics.label_tac("pterminal", x4691))
  let t4686 = @tactics.use_then("qrhs", (x4683 : @kernel.Thm) => @tactics.accept_tac(x4683))
  let t4682 = @tactics.use_then("qodd", fn(x4680 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x4680
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t4687 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("qarg", fn(x4678 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x4678
    @simp.rewrite_tac(@list.List([th_2]))
  }), t4682), t4686)
  let t4677 = @tactics.use_then("positive", (x4674 : @kernel.Thm) => @tactics.mp_tac(x4674))
  let t4688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("center", fn(x4672 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x4672
    @simp.rewrite_tac(@list.List([th_1]))
  }), t4677), @int.arith_tac), t4687])
  let t4671 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + ((m : Num) - 1 + 1) == 2 * m - 1"), (x4668 : @kernel.Thm) => @tactics.label_tac("qrhs", x4668))
  let t4665 = @tactics.use_then("positive", (x4662 : @kernel.Thm) => @tactics.accept_tac(x4662))
  let t4666 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * m - 1 == 2 * (m - 1) + 1")))), t4665), @tactics.all_tac])
  let t4689 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(2 * (m : Num) - 1) == q(2 * (m - 1) + 1)"), (x4659 : @kernel.Thm) => @tactics.label_tac("qarg", x4659)), t4666), t4671), t4688), @tactics.all_tac])
  let t4657 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(2 * (m : Num) - 1) == 2 * m - 1"), (x4654 : @kernel.Thm) => @tactics.label_tac("terminal", x4654))
  let t4651 = @simp.asm_rewrite_tac(@list.List([]))
  let t4652 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(m : Num) - 1 <= (a : Num) && a + (m - 1 + 1) < 2 * m → a == m - 1"))), t4651), @tactics.all_tac])
  let t4650 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) == (m : Num) - 1"), (x4647 : @kernel.Thm) => @tactics.label_tac("center", x4647))
  let t4644 = @tactics.use_then("qodd", fn(x4642 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4642
    @simp.rewrite_tac(@list.List([th]))
  })
  let t4645 = @list.List([@tactics.then_tac(@tactics.use_then("qoddbound", (x4639 : @kernel.Thm) => @tactics.mp_tac(x4639)), t4644), @tactics.all_tac])
  let t4638 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) + ((m : Num) - 1 + 1) < 2 * m"), (x4635 : @kernel.Thm) => @tactics.label_tac("abound", x4635))
  let t4632 = @tactics.use_then("positive", (x4629 : @kernel.Thm) => @tactics.accept_tac(x4629))
  let t4628 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * (m - 1) + 1 < 2 * m")))
  let t4633 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), t4628), t4632), @tactics.all_tac])
  let t4627 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(2 * ((m : Num) - 1) + 1) < 2 * m"), (x4624 : @kernel.Thm) => @tactics.label_tac("qoddbound", x4624))
  let t4621 = @theorems.intro_tac("leftbound qeven qodd plow phigh range full")
  let t4620 = @tactics.use_then("positive", (x4617 : @kernel.Thm) => @tactics.accept_tac(x4617))
  let t4622 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 * (m - 1) + 1 < 2 * m"))), t4620), t4621])
  let t4613 = @term_syntax.parse_term("(m : Num) - 1")
  let t4616 = @tactics.use_then("zigzag", fn(x4615 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4614 : @kernel.Thm) => @bool.spec(t4613, x4614))(x4615))
  })
  let t4608 = @tactics.disch_then((x4605 : @kernel.Thm) => @tactics.label_tac("zigzag", x4605))
  let t4603 = @tactics.use_then("positive", (x4600 : @kernel.Thm) => @tactics.accept_tac(x4600))
  let t4599 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 1 < 2 * m")))
  let t4609 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4599), t4603), t4608])
  let t4595 = @term_syntax.parse_term("(a : Num)")
  let t4596 = @term_syntax.parse_term("2 * (m : Num)")
  let t4597 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t4598 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t4597, t4596, t4595]), thm_store.get("FINITE_PATH_ZIGZAG_RIGHT")))
  let t4594 = @theorems.intro_tac(("pbound bound distinct chordless nobase path positive base " + "closed lower upper right"))
  let t4844 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4594), t4598), @tactics.ants_tac), t4609), t4616), @tactics.ants_tac), t4622), t4627), t4633), t4638), t4645), t4650), t4652), t4657), t4689), t4694), t4724), t4729), t4733), t4738), t4762), t4767), t4787), t4788), t4843)
  thm_store.set("FINITE_PATH_ZIGZAG_RIGHT_TERMINAL", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ q : (Num) -> Num, ∀ m : Num, ∀ a : Num, (∀ i : Num, i <= 2 * m → p(i) <= 2 * m) && (∀ i : Num, i < 2 * m → q(i) < 2 * m) && (∀ i : Num, ∀ j : Num, i < j && j < 2 * m → !(q(i) == q(j))) && (∀ i : Num, ∀ j : Num, i + 1 < j && j < 2 * m → !adjacent_interval_cover(p, q(i), q(j))) && (∀ r : Num, 0 < r && r + 1 < 2 * m → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < 2 * m → adjacent_interval_cover(p, q(r), q(r + 1))) && 0 < m && q(0) == a && q(2 * m) == q(0) && p(a + 1) <= a && a + 1 <= p(a) && a < q(1) → a == m - 1 && q(2 * m - 1) == 2 * m - 1 && p(2 * m - 1) == 0 && (∀ r : Num, r < m → adjacent_interval_cover(p, q(2 * m - 1), q(2 * r)))"), t4844))
}

///|
/// PATH_TERMINAL_TAIL_CYCLE
fn step_74() -> Unit raise {
  let t4886 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("path", @tactics.match_mp_tac), @int.asm_arith_tac)])
  let t4885 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Num) + ((i : Num) + 1 - 1) == r + (i - 1) + 1"), (x4882 : @kernel.Thm) => @tactics.subst1_tac(x4882))
  let t4887 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((i : Num) + 1 == 0)"))])), t4885), t4886)
  let t4881 = @tactics.use_then("terminal", (x4878 : @kernel.Thm) => @tactics.accept_tac(x4878))
  let t4876 = @int.arith_rule(@term_syntax.parse_term("(r : Num) + (1 - 1) == r"))
  let t4877 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("!(1 == 0)")), t4876]))
  let t4888 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x4873 : @kernel.Thm) => @tactics.subst_all_tac(x4873)), t4877), t4881), t4887])
  let t4872 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 0"))
  let t4871 = @tactics.disch_then((x4868 : @kernel.Thm) => @tactics.label_tac("ilt", x4868))
  let t4889 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t4871), @tactics.beta_tac), t4872), t4888)
  let t4865 = @tactics.use_then("distinct", @tactics.match_mp_tac)
  let t4866 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.asm_rewrite_tac(@list.List([]))), t4865), @int.asm_arith_tac)])
  let t4864 = @tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) == 0)"), (x4861 : @kernel.Thm) => @tactics.assume_tac(x4861))
  let t4860 = @theorems.intro_tac("ipos ilt")
  let t4890 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t4860), t4864), t4866)
  let t4859 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.ap_term_tac), @int.asm_arith_tac)])
  let t4858 = @tactics.subgoal_then(@term_syntax.parse_term("!((k : Num) - (r : Num) == 0)"), (x4855 : @kernel.Thm) => @tactics.assume_tac(x4855))
  let t4891 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([]))), t4858), t4859)
  let t4853 = @tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), @int.asm_arith_tac)
  let t4854 = @list.List([@tactics.then_tac(@tactics.use_then("bound", @tactics.match_mp_tac), @int.asm_arith_tac), t4853])
  let t4852 = @tactics.disch_then((x4849 : @kernel.Thm) => @tactics.label_tac("ile", x4849))
  let t4892 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t4852), @tactics.beta_tac), @class.cond_cases_tac), t4854), t4891, t4890, t4889])
  let t4847 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4846 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i == 0 { (q : (Num) -> A)((k : Num) - 1) } else { q((r : Num) + (i - 1)) }"))
  let t4845 = @theorems.intro_tac("positive rlt bound distinct terminal path")
  let t4893 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4845), t4846), t4847), t4892)
  thm_store.set("PATH_TERMINAL_TAIL_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ q : (Num) -> A, ∀ k : Num, ∀ r : Num, 0 < k && r < k && (∀ i : Num, i < k → v(q(i))) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) && e(q(k - 1), q(r)) && (∀ i : Num, i < k → e(q(i), q(i + 1))) → (∃ u : (Num) -> A, (∀ i : Num, i <= k - r → v(u(i))) && u(0) == u(k - r) && (∀ i : Num, 0 < i && i < k - r → !(u(i) == u(0))) && (∀ i : Num, i < k - r → e(u(i), u(i + 1))))"), t4893))
}

///|
/// FINITE_PATH_TERMINAL_EVEN_CYCLES
fn step_75() -> Unit raise {
  let t4940 = @simp.asm_rewrite_tac(@list.List([]))
  let t4939 = @tactics.use_then("length", fn(x4937 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4937
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th])))
  })
  let t4936 = @tactics.exists_tac(@term_syntax.parse_term("(u : (Num) -> A)"))
  let t4934 = @tactics.use_then("sle", (x4931 : @kernel.Thm) => @tactics.accept_tac(x4931))
  let t4935 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= (m : Num) → 2 * m - 2 * (m - s) == 2 * s"))), t4934), @tactics.all_tac])
  let t4930 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (m : Num) - 2 * (m - (s : Num)) == 2 * s"), (x4927 : @kernel.Thm) => @tactics.label_tac("length", x4927))
  let t4924 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Num) -> A)"))(@tactics.strip_assume_tac))
  let t4918 = @tactics.use_then("path", (x4915 : @kernel.Thm) => @tactics.accept_tac(x4915))
  let t4914 = @simp.asm_rewrite_tac(@list.List([]))
  let t4913 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (s : Num) && s <= (m : Num) → m - s < m")))
  let t4919 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("terminal", @tactics.match_mp_tac), t4913), t4914)
  let t4920 = @tactics.use_then("distinct", (x4910 : @kernel.Thm) => @tactics.accept_tac(x4910))
  let t4921 = @tactics.use_then("bound", (x4907 : @kernel.Thm) => @tactics.accept_tac(x4907))
  let t4906 = @simp.asm_rewrite_tac(@list.List([]))
  let t4922 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (s : Num) && s <= (m : Num) → 2 * (m - s) < 2 * m"))), t4906)
  let t4905 = @tactics.use_then("positive", (x4902 : @kernel.Thm) => @tactics.accept_tac(x4902))
  let t4923 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 0 < 2 * m"))), t4905), t4922, t4921, t4920, t4919, t4918])
  let t4925 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4923), t4924])
  let t4897 = @term_syntax.parse_term("2 * ((m : Num) - (s : Num))")
  let t4898 = @term_syntax.parse_term("2 * (m : Num)")
  let t4899 = @term_syntax.parse_term("(q : (Num) -> A)")
  let t4900 = @term_syntax.parse_term("(e : (A, A) -> Bool)")
  let t4901 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : (A) -> Bool)"), t4900, t4899, t4898, t4897]), thm_store.get("PATH_TERMINAL_TAIL_CYCLE"))))
  let t4896 = @theorems.intro_tac("spos sle")
  let t4895 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t4894 = @theorems.intro_tac("positive bound distinct path terminal")
  let t4941 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4894), t4895), t4896), t4901), @tactics.ants_tac), t4925), t4930), t4935), t4936), t4939), t4940)
  thm_store.set("FINITE_PATH_TERMINAL_EVEN_CYCLES", @tactics.prove(@term_syntax.parse_term("∀ v : (A) -> Bool, ∀ e : (A, A) -> Bool, ∀ q : (Num) -> A, ∀ m : Num, 0 < m && (∀ i : Num, i < 2 * m → v(q(i))) && (∀ i : Num, ∀ j : Num, i < j && j < 2 * m → !(q(i) == q(j))) && (∀ i : Num, i < 2 * m → e(q(i), q(i + 1))) && (∀ r : Num, r < m → e(q(2 * m - 1), q(2 * r))) → (∀ s : Num, 0 < s && s <= m → (∃ u : (Num) -> A, (∀ i : Num, i <= 2 * s → v(u(i))) && u(0) == u(2 * s) && (∀ i : Num, 0 < i && i < 2 * s → !(u(i) == u(0))) && (∀ i : Num, i < 2 * s → e(u(i), u(i + 1)))))"), t4941))
}

///|
/// FINITE_INJECTIVE_INDEX_BOUND
fn step_76() -> Unit raise {
  let t4995 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT"), @sets.thm("CARD_NUMSEG_LT")]))
  let t4993 = @term_syntax.parse_term("{(j : Num) | j < (n : Num)}")
  let t4994 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE((q : (Num) -> Num), {(i : Num) | i < (k : Num)})"), t4993]), @sets.thm("CARD_SUBSET")))
  let t4991 = @tactics.use_then("bound", (x4988 : @kernel.Thm) => @tactics.accept_tac(x4988))
  let t4992 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t4991), @tactics.all_tac])
  let t4987 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((q : (Num) -> Num), {(i : Num) | i < (k : Num)}), {(j : Num) | j < (n : Num)})"), (x4984 : @kernel.Thm) => @tactics.label_tac("subset", x4984))
  let t4980 = @simp.rewrite_tac(@list.List([@sets.thm("CARD_NUMSEG_LT")]))
  let t4978 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LT")]))
  let t4974 = @meson.asm_meson_tac(@list.List([]))
  let t4970 = @term_syntax.parse_term("(i : Num)")
  let t4971 = @list.List([@term_syntax.parse_term("(j : Num)"), t4970])
  let t4975 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.use_then("distinct", fn(x4973 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4972 : @kernel.Thm) => @bool.specl(t4971, x4972))(x4973))
  }), t4974)])
  let t4976 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(j : Num) < (i : Num)"), (x4964 : @kernel.Thm) => @tactics.label_tac("ji", x4964)), t4975)
  let t4962 = @meson.asm_meson_tac(@list.List([]))
  let t4958 = @term_syntax.parse_term("(j : Num)")
  let t4959 = @list.List([@term_syntax.parse_term("(i : Num)"), t4958])
  let t4977 = @list.List([@tactics.then_tac(@tactics.use_then("distinct", fn(x4961 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4960 : @kernel.Thm) => @bool.specl(t4959, x4960))(x4961))
  }), t4962), t4976])
  let t4954 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t4953 = @simp.asm_rewrite_tac(@list.List([]))
  let t4952 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t4951 = @theorems.intro_tac("ibound jbound same")
  let t4949 = @term_syntax.parse_term("(j : Num)")
  let t4950 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t4949]))
  let t4979 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t4950), t4951), t4952), t4953), t4954), t4977), t4978])
  let t4981 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ")), @tactics.conj_tac), t4979), t4980])
  let t4948 = @term_syntax.parse_term("CARD({(i : Num) | i < (k : Num)})")
  let t4982 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t4948), @tactics.conj_tac), t4981), @tactics.all_tac])
  let t4947 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((q : (Num) -> Num), {(i : Num) | i < (k : Num)})) == k"), (x4944 : @kernel.Thm) => @tactics.label_tac("imagecard", x4944))
  let t4942 = @theorems.intro_tac("bound distinct")
  let t4996 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4942), t4947), t4982), t4987), t4992), t4994), t4995)
  thm_store.set("FINITE_INJECTIVE_INDEX_BOUND", @tactics.prove(@term_syntax.parse_term("∀ q : (Num) -> Num, ∀ k : Num, ∀ n : Num, (∀ i : Num, i < k → q(i) < n) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) → k <= n"), t4996))
}

///|
/// FINITE_SIMPLE_CYCLE_LENGTH
fn step_77() -> Unit raise {
  let t5011 = @tactics.use_then("distinct", (x5008 : @kernel.Thm) => @tactics.accept_tac(x5008))
  let t5004 = @term_syntax.parse_term("(i : Num)")
  let t5007 = @tactics.use_then("bound", fn(x5006 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5005 : @kernel.Thm) => @bool.spec(t5004, x5005))(x5006))
  })
  let t5012 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5007), @int.asm_arith_tac), t5011])), @int.asm_arith_tac])
  let t4998 = @term_syntax.parse_term("(n : Num) - 1")
  let t4999 = @term_syntax.parse_term("(k : Num)")
  let t5000 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(q : (Num) -> Num)"), t4999, t4998]), thm_store.get("FINITE_INJECTIVE_INDEX_BOUND")))
  let t4997 = @theorems.intro_tac("positive bound distinct")
  let t5013 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4997), t5000), @tactics.ants_tac), t5012)
  thm_store.set("FINITE_SIMPLE_CYCLE_LENGTH", @tactics.prove(@term_syntax.parse_term("∀ q : (Num) -> Num, ∀ k : Num, ∀ n : Num, 0 < k && (∀ i : Num, i < k → q(i) + 1 < n) && (∀ i : Num, ∀ j : Num, i < j && j < k → !(q(i) == q(j))) → k < n"), t5013))
}

///|
/// FINITE_ODD_CYCLIC_SHORTEST_CYCLE
fn step_78() -> Unit raise {
  let t5062 = @meson.asm_meson_tac(@list.List([]))
  let t5061 = @simp.asm_rewrite_tac(@list.List([]))
  let t5059 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t5060 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t5059]))
  let t5055 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t5054 = @tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)((k : Num)) == (a : Num)"), (x5051 : @kernel.Thm) => @tactics.label_tac("basevalue", x5051))
  let t5047 = @simp.asm_rewrite_tac(@list.List([]))
  let t5046 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t5048 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5046), @int.asm_arith_tac), t5047])
  let t5045 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5043 = @term_syntax.parse_term("(n : Num)")
  let t5044 = @term_syntax.parse_term("(k : Num)")
  let t5049 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(q : (Num) -> Num)"), t5044, t5043]), thm_store.get("FINITE_SIMPLE_CYCLE_LENGTH"))), t5045), t5048), @tactics.all_tac])
  let t5042 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) < (n : Num)"), (x5039 : @kernel.Thm) => @tactics.label_tac("short", x5039))
  let t5035 = @tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Num)"))(@tactics.strip_assume_tac)
  let t5036 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(t5035))
  let t5034 = @meson.asm_meson_tac(@list.List([]))
  let t5033 = @simp.asm_rewrite_tac(@list.List([]))
  let t5032 = @term_syntax.parse_term("(u : (Num) -> Num)")
  let t5037 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(l : Num)"), t5032])), t5033), t5034), t5036])
  let t5026 = @term_syntax.parse_term("(i : Num) => i == (a : Num)")
  let t5027 = @term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num))")
  let t5028 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i + 1 < (n : Num)"), t5027, t5026]), thm_store.get("PATH_SHORTEST_SIMPLE_CYCLE"))))
  let t5025 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t5024 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((a : Num) + 1) <= a && a + 1 <= p(a) && adjacent_interval_cover(p, a, a)"), (x5021 : @kernel.Thm) => @tactics.label_tac("originalbase", x5021))
  let t5019 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Num) == (u : (Num) -> Num)(0)"))
  let t5016 = @tactics.x_choose_then(@term_syntax.parse_term("(u : (Num) -> Num)"))(@tactics.strip_assume_tac)
  let t5017 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : Num)"))(t5016))
  let t5018 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t5017])
  let t5014 = @term_syntax.parse_term("(n : Num)")
  let t5015 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t5014]), thm_store.get("FINITE_ODD_CYCLIC_RETURN_CYCLE")))
  let t5063 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5015), @tactics.ants_tac), t5018), t5019), t5024), t5025), t5028), @tactics.ants_tac), t5037), t5042), t5049), t5054), t5055), t5060), t5061), t5062)
  thm_store.set("FINITE_ODD_CYCLIC_SHORTEST_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, ODD(n) && 2 < n && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) → (∃ k : Num, ∃ q : (Num) -> Num, 1 < k && k < n && (∀ r : Num, r <= k → q(r) + 1 < n) && q(0) == q(k) && p(q(0) + 1) <= q(0) && q(0) + 1 <= p(q(0)) && adjacent_interval_cover(p, q(0), q(0)) && (∀ r : Num, ∀ s : Num, r < s && s < k → !(q(r) == q(s))) && (∀ r : Num, ∀ s : Num, r + 1 < s && s < k → !adjacent_interval_cover(p, q(r), q(s))) && (∀ r : Num, 0 < r && r + 1 < k → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))))"), t5063))
}

///|
/// REAL_COMPACT_LEVELSET
fn step_79() -> Unit raise {
  let t5075 = @simp.asm_rewrite_tac(@list.List([]))
  let t5074 = @tactics.match_mp_tac(@metric.thm("REAL_COMPACT_IMP_CLOSED"))
  let t5076 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_CLOSED"))])), t5074), t5075)
  let t5073 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_CONTINUOUS_ON"))]))
  let t5077 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t5073), t5076])
  let t5078 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_PREIMAGE_CONSTANT")), @tactics.conj_tac), t5077)
  let t5072 = @meson.meson_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t5079 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @trivia.thm("o_THM")])), t5072), t5078])
  let t5071 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(lift, {(x : Real) | IN(x, (s : (Real) -> Bool)) && (f : (Real) -> Real)(x) == (y : Real)}) == {(x : Cart[Real, Unit]) | IN(x, IMAGE(lift, s)) && o(lift, o(f, drop), x) == lift(y)}"), (x5068 : @kernel.Thm) => @tactics.subst1_tac(x5068))
  let t5080 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CLOSED")])), t5071), t5079)
  let t5067 = @sets.set_tac(@list.List([]))
  let t5066 = @simp.asm_simp_tac(@list.List([@metric.thm("REAL_COMPACT_IMP_BOUNDED")]))
  let t5065 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Real) -> Bool)"))
  let t5081 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_BOUNDED_SUBSET")), t5065), t5066), t5067), t5080])
  let t5064 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_COMPACT_EQ_BOUNDED_CLOSED")]))
  let t5082 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5064), @tactics.conj_tac), t5081)
  thm_store.set("REAL_COMPACT_LEVELSET", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ y : Real, real_compact(s) && real_continuous_on(f, s) → real_compact({(x : Real) | IN(x, s) && f(x) == y})"), t5082))
}

///|
/// REAL_INTERVAL_ENDPOINTS_COVER
fn step_80() -> Unit raise {
  let t5102 = @simp.asm_rewrite_tac(@list.List([]))
  let t5101 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5100 = @simp.asm_rewrite_tac(@list.List([]))
  let t5099 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5098 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t5095 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5092 = @term_syntax.parse_term("(y : Real)")
  let t5093 = @term_syntax.parse_term("(b : Real)")
  let t5094 = @term_syntax.parse_term("(a : Real)")
  let t5096 = @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5094, t5093, t5092]), @realanalysis.thm("REAL_IVT_DECREASING"))), @tactics.ants_tac), t5095)
  let t5091 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5088 = @term_syntax.parse_term("(y : Real)")
  let t5089 = @term_syntax.parse_term("(b : Real)")
  let t5090 = @term_syntax.parse_term("(a : Real)")
  let t5097 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5090, t5089, t5088]), @realanalysis.thm("REAL_IVT_INCREASING"))), @tactics.ants_tac), t5091), t5096])
  let t5087 = @tactics.use_then("ends", @tactics.disj_cases_tac)
  let t5086 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @sets.thm("IN_IMAGE")]))
  let t5085 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t5084 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t5083 = @theorems.intro_tac("ab cd continuous ends")
  let t5103 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5083), t5084), t5085), t5086), @tactics.disch_tac), t5087), t5097), t5098), t5099), t5100), t5101), t5102)
  thm_store.set("REAL_INTERVAL_ENDPOINTS_COVER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ d : Real, a <= b && c <= d && real_continuous_on(f, real_interval([(a, b)])) && (f(a) <= c && d <= f(b) || f(b) <= c && d <= f(a)) → SUBSET(real_interval([(c, d)]), IMAGE(f, real_interval([(a, b)])))"), t5103))
}

///|
/// REAL_INTERVAL_ADJACENT_INTERSECTION
fn step_81() -> Unit raise {
  let t5122 = @list.List([@tactics.then_tac(@tactics.use_then("ordered", @tactics.match_mp_tac), @int.asm_arith_tac), @calc_rat.asm_real_arith_tac])
  let t5123 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(z : (Num) -> Real)((j : Num) + 1) < z((i : Num))"), (x5119 : @kernel.Thm) => @tactics.assume_tac(x5119)), t5122)
  let t5118 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(j : Num) + 1 == (i : Num)"))]))), @calc_rat.asm_real_arith_tac)
  let t5124 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@simp.asm_rewrite_tac(@list.List([])), t5118])), t5123])
  let t5117 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) + 1 == (i : Num)"))
  let t5125 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disj2_tac, @tactics.subgoal_then(@term_syntax.parse_term("(j : Num) < (i : Num)"), (x5114 : @kernel.Thm) => @tactics.assume_tac(x5114))), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5117), t5124)
  let t5111 = @list.List([@tactics.then_tac(@tactics.use_then("ordered", @tactics.match_mp_tac), @int.asm_arith_tac), @calc_rat.asm_real_arith_tac])
  let t5112 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(z : (Num) -> Real)((i : Num) + 1) < z((j : Num))"), (x5108 : @kernel.Thm) => @tactics.assume_tac(x5108)), t5111)
  let t5107 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 == (j : Num)"))]))), @calc_rat.asm_real_arith_tac)
  let t5113 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@simp.asm_rewrite_tac(@list.List([])), t5107])), t5112])
  let t5126 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disj1_tac, @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) + 1 == (j : Num)"))), t5113), t5125])
  let t5106 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < (j : Num)"))
  let t5105 = @theorems.intro_tac("ordered ibound jbound distinct left right")
  let t5104 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5127 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5104), t5105), t5106), t5126)
  thm_store.set("REAL_INTERVAL_ADJACENT_INTERSECTION", @tactics.prove(@term_syntax.parse_term("∀ z : (Num) -> Real, ∀ n : Num, ∀ i : Num, ∀ j : Num, ∀ x : Real, (∀ r : Num, ∀ s : Num, r < s && s < n → z(r) < z(s)) && i + 1 < n && j + 1 < n && !(i == j) && IN(x, real_interval([(z(i), z(i + 1))])) && IN(x, real_interval([(z(j), z(j + 1))])) → i + 1 == j && x == z(j) || j + 1 == i && x == z(i)"), t5127))
}

///|
/// REAL_INTERVAL_ORDERED_COVER
fn step_82() -> Unit raise {
  let t5172 = @term_syntax.parse_term("(p : (Num) -> Num)((i : Num))")
  let t5173 = @list.List([@term_syntax.parse_term("(j : Num) + 1"), t5172])
  let t5176 = @tactics.then_tac(@tactics.use_then("monotone", fn(x5175 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5174 : @kernel.Thm) => @bool.specl(t5173, x5174))(x5175))
  }), @int.asm_arith_tac)
  let t5168 = @term_syntax.parse_term("(j : Num)")
  let t5169 = @list.List([@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1)"), t5168])
  let t5177 = @list.List([@tactics.then_tac(@tactics.use_then("monotone", fn(x5171 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5170 : @kernel.Thm) => @bool.specl(t5169, x5170))(x5171))
  }), @int.asm_arith_tac), t5176])
  let t5178 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.conj_tac), t5177)
  let t5162 = @term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1)")
  let t5163 = @list.List([@term_syntax.parse_term("(j : Num) + 1"), t5162])
  let t5166 = @tactics.then_tac(@tactics.use_then("monotone", fn(x5165 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5164 : @kernel.Thm) => @bool.specl(t5163, x5164))(x5165))
  }), @int.asm_arith_tac)
  let t5158 = @term_syntax.parse_term("(j : Num)")
  let t5159 = @list.List([@term_syntax.parse_term("(p : (Num) -> Num)((i : Num))"), t5158])
  let t5167 = @list.List([@tactics.then_tac(@tactics.use_then("monotone", fn(x5161 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5160 : @kernel.Thm) => @bool.specl(t5159, x5160))(x5161))
  }), @int.asm_arith_tac), t5166])
  let t5179 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.conj_tac), t5167), t5178])
  let t5156 = @simp.rewrite_rule(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t5180 = @tactics.thenl(@tactics.use_then("straddles", fn(x5157 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.disj_cases_tac(t5156(x5157))
  }), t5179)
  let t5155 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t5154 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t5181 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t5154), t5155)
  let t5150 = @term_syntax.parse_term("(j : Num) + 1")
  let t5151 = @list.List([@term_syntax.parse_term("(j : Num)"), t5150])
  let t5182 = @tactics.then_tac(@tactics.use_then("monotone", fn(x5153 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5152 : @kernel.Thm) => @bool.specl(t5151, x5152))(x5153))
  }), @int.asm_arith_tac)
  let t5146 = @term_syntax.parse_term("(i : Num) + 1")
  let t5147 = @list.List([@term_syntax.parse_term("(i : Num)"), t5146])
  let t5183 = @list.List([@tactics.then_tac(@tactics.use_then("monotone", fn(x5149 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5148 : @kernel.Thm) => @bool.specl(t5147, x5148))(x5149))
  }), @int.asm_arith_tac), t5182, t5181, t5180])
  let t5145 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5144 = @tactics.match_mp_tac(thm_store.get("REAL_INTERVAL_ENDPOINTS_COVER"))
  let t5138 = @term_syntax.parse_term("(s : Num)")
  let t5139 = @list.List([@term_syntax.parse_term("(r : Num)"), t5138])
  let t5142 = @tactics.use_then("ordered", fn(x5141 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5140 : @kernel.Thm) => @bool.specl(t5139, x5140))(x5141))
  })
  let t5137 = @tactics.match_mp_tac(@realarith.thm("REAL_LT_IMP_LE"))
  let t5136 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t5135 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == (s : Num)"))
  let t5134 = @term_syntax.parse_term("(s : Num)")
  let t5143 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(r : Num)"), t5134])), @tactics.strip_tac), t5135), t5136), t5137), t5142), @int.asm_arith_tac), @tactics.all_tac])
  let t5133 = @tactics.subgoal_then(@term_syntax.parse_term("∀ r : Num, ∀ s : Num, r <= s && s < (n : Num) → (z : (Num) -> Real)(r) <= z(s)"), (x5130 : @kernel.Thm) => @tactics.label_tac("monotone", x5130))
  let t5128 = @theorems.intro_tac(("continuous ordered ibound jbound pibound psibound " + "fi fsi straddles"))
  let t5184 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5128), t5133), t5143), t5144), t5145), t5183)
  thm_store.set("REAL_INTERVAL_ORDERED_COVER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, ∀ n : Num, ∀ i : Num, ∀ j : Num, real_continuous_on(f, UNIV) && (∀ r : Num, ∀ s : Num, r < s && s < n → z(r) < z(s)) && i + 1 < n && j + 1 < n && p(i) < n && p(i + 1) < n && f(z(i)) == z(p(i)) && f(z(i + 1)) == z(p(i + 1)) && adjacent_interval_cover(p, i, j) → SUBSET(real_interval([(z(j), z(j + 1))]), IMAGE(f, real_interval([(z(i), z(i + 1))])))"), t5184))
}

///|
/// REAL_INTERVAL_CYCLIC_SELFCOVER
fn step_83() -> Unit raise {
  let t5224 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t5219 = @term_syntax.parse_term("(i : Num)")
  let t5220 = @term_syntax.parse_term("(i : Num)")
  let t5221 = @term_syntax.parse_term("(n : Num)")
  let t5222 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t5223 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t5225 = @tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5223, t5222, t5221, t5220, t5219]), thm_store.get("REAL_INTERVAL_ORDERED_COVER"))), t5224)
  let t5226 = @list.List([@tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)"))), t5225])
  let t5218 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t5216 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)")))
  let t5213 = @term_syntax.parse_term("(i : Num) + 1")
  let t5217 = @list.List([@tactics.then_tac(@tactics.use_then("cycle", fn(x5215 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5214 : @kernel.Thm) => @bool.spec(t5213, x5214))(x5215))
  }), t5216), @tactics.all_tac])
  let t5212 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num) + 1) < (n : Num) && minimal_period(p, n, i + 1) && (f : (Real) -> Real)((z : (Num) -> Real)(i + 1)) == z(p(i + 1))"), @tactics.strip_assume_tac)
  let t5210 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("(i : Num) + 1 < (n : Num)")))
  let t5207 = @term_syntax.parse_term("(i : Num)")
  let t5211 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cycle", fn(x5209 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5208 : @kernel.Thm) => @bool.spec(t5207, x5208))(x5209))
  }), t5210), @int.arith_tac), @tactics.all_tac])
  let t5206 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) < (n : Num) && minimal_period(p, n, i) && (f : (Real) -> Real)((z : (Num) -> Real)(i)) == z(p(i))"), @tactics.strip_assume_tac)
  let t5204 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(@tactics.strip_assume_tac))
  let t5201 = @tactics.disch_then(fn(x5198 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5198
    let t5200 = @bool.conjunct1(@bool.conjunct2(th))
    @tactics.accept_tac(@bool.conj(@bool.conjunct1(th), t5200))
  })
  let t5202 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t5201])
  let t5194 = @term_syntax.parse_term("(i : Num)")
  let t5197 = @tactics.use_then("cycle", fn(x5196 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5195 : @kernel.Thm) => @bool.spec(t5194, x5195))(x5196))
  })
  let t5203 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5197), @tactics.ants_tac), t5202)
  let t5205 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("nontrivial", (x5188 : @kernel.Thm) => @tactics.accept_tac(x5188)), t5203])), t5204])
  let t5186 = @term_syntax.parse_term("(n : Num)")
  let t5187 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t5186]), thm_store.get("FINITE_CYCLIC_CROSSING")))
  let t5185 = @theorems.intro_tac("continuous nontrivial ordered cycle")
  let t5227 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5185), t5187), @tactics.ants_tac), t5205), t5206), t5211), t5212), t5217), t5218), @tactics.conj_tac), t5226)
  thm_store.set("REAL_INTERVAL_CYCLIC_SELFCOVER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, ∀ n : Num, real_continuous_on(f, UNIV) && 1 < n && (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i) && f(z(i)) == z(p(i))) → (∃ i : Num, i + 1 < n && SUBSET(real_interval([(z(i), z(i + 1))]), IMAGE(f, real_interval([(z(i), z(i + 1))]))))"), t5227))
}

///|
/// REAL_INTERVAL_ENDPOINTS_SUBINTERVAL
fn step_84() -> Unit raise {
  let t5354 = @simp.asm_rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5353 = @tactics.exists_tac(@term_syntax.parse_term("(v : Real)"))
  let t5355 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")])), t5353), t5354), @calc_rat.asm_real_arith_tac)
  let t5352 = @simp.asm_rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5351 = @tactics.exists_tac(@term_syntax.parse_term("(u : Real)"))
  let t5356 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")])), t5351), t5352), @calc_rat.asm_real_arith_tac)
  let t5350 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5349 = @simp.asm_rewrite_tac(@list.List([]))
  let t5348 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((u : Real), (y : Real))])"))
  let t5347 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET"))
  let t5346 = @simp.asm_rewrite_tac(@list.List([@misc.thm("IS_REALINTERVAL_INTERVAL")]))
  let t5357 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("IS_REALINTERVAL_CONTINUOUS_IMAGE")), t5346), t5347), t5348), t5349), t5350), @calc_rat.asm_real_arith_tac), t5356, t5355])
  let t5345 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5358 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@misc.thm("IS_REALINTERVAL_CONTAINS_INTERVAL")), t5345), t5357)
  let t5344 = @simp.asm_rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5340 = @term_syntax.parse_term("(z : Real)")
  let t5343 = @tactics.use_then("bounds", fn(x5342 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5341 : @kernel.Thm) => @bool.spec(t5340, x5341))(x5342))
  })
  let t5339 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)"))
  let t5359 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @misc.thm("IN_REAL_INTERVAL")])), t5339), @tactics.strip_tac), t5343), t5344), t5358])
  let t5338 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t5334 = @tactics.subgoal_then(@term_syntax.parse_term("(z : Real) == (v : Real)"), (x5331 : @kernel.Thm) => @tactics.subst_all_tac(x5331))
  let t5330 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5329 = @tactics.use_then("vmin", fn(x5322 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5322
    let t5327 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(w : Real)"), th_1))
    @tactics.use_then("wupper", fn(x5328 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(t5327(x5328))
    })
  })
  let t5321 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")]))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5320 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) <= (w : Real) && w <= (y : Real)) && (f : (Real) -> Real)(w) == (d : Real)"), (x5317 : @kernel.Thm) => @tactics.label_tac("wupper", x5317))
  let t5315 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(w : Real)"))(@tactics.strip_assume_tac))
  let t5312 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5311 = @simp.asm_rewrite_tac(@list.List([]))
  let t5310 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((u : Real), (y : Real))])"))
  let t5313 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t5310), t5311), t5312), @calc_rat.asm_real_arith_tac), @calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac])
  let t5314 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5313), @tactics.all_tac])
  let t5306 = @term_syntax.parse_term("(d : Real)")
  let t5307 = @term_syntax.parse_term("(z : Real)")
  let t5308 = @term_syntax.parse_term("(u : Real)")
  let t5309 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5308, t5307, t5306]), @realanalysis.thm("REAL_IVT_INCREASING")))
  let t5305 = @simp.asm_rewrite_tac(@list.List([]))
  let t5335 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(f : (Real) -> Real)((z : Real)) <= (d : Real)")), t5305), t5309), @tactics.ants_tac), t5314), t5315), t5320), t5321), t5329), @tactics.disch_tac), t5330), t5334), @calc_rat.asm_real_arith_tac)
  let t5304 = @tactics.subgoal_then(@term_syntax.parse_term("(z : Real) == (u : Real)"), (x5301 : @kernel.Thm) => @tactics.subst_all_tac(x5301))
  let t5300 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5299 = @tactics.use_then("umax", fn(x5292 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5292
    let t5297 = @drule.match_mp(@bool.spec(@term_syntax.parse_term("(w : Real)"), th))
    @tactics.use_then("wlower", fn(x5298 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(t5297(x5298))
    })
  })
  let t5291 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")]))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5290 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) <= (w : Real) && w <= (y : Real)) && (f : (Real) -> Real)(w) == (c : Real)"), (x5287 : @kernel.Thm) => @tactics.label_tac("wlower", x5287))
  let t5285 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(w : Real)"))(@tactics.strip_assume_tac))
  let t5282 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5281 = @simp.asm_rewrite_tac(@list.List([]))
  let t5280 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((u : Real), (y : Real))])"))
  let t5283 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t5280), t5281), t5282), @calc_rat.asm_real_arith_tac), @calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac])
  let t5284 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5283), @tactics.all_tac])
  let t5276 = @term_syntax.parse_term("(c : Real)")
  let t5277 = @term_syntax.parse_term("(v : Real)")
  let t5278 = @term_syntax.parse_term("(z : Real)")
  let t5279 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5278, t5277, t5276]), @realanalysis.thm("REAL_IVT_INCREASING")))
  let t5275 = @simp.asm_rewrite_tac(@list.List([]))
  let t5336 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(c : Real) <= (f : (Real) -> Real)((z : Real))")), t5275), t5279), @tactics.ants_tac), t5284), t5285), t5290), t5291), t5299), @tactics.disch_tac), t5300), t5304), @calc_rat.asm_real_arith_tac), t5335])
  let t5274 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5337 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)")), t5274), @tactics.strip_tac), @tactics.conj_tac), t5336), @tactics.all_tac])
  let t5273 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, IN(z, real_interval([((u : Real), (v : Real))])) → (c : Real) <= (f : (Real) -> Real)(z) && f(z) <= (d : Real)"), (x5270 : @kernel.Thm) => @tactics.label_tac("bounds", x5270))
  let t5268 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5267 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")])))
  let t5265 = @term_syntax.parse_term("(v : Real)")
  let t5266 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(u : Real)"), t5265]))
  let t5261 = @theorems.intro_tac("@v. vlevel vmin")
  let t5259 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")])))
  let t5258 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5257 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t5256 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t5260 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5256), t5257), t5258), t5259), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5255 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{(z : Real) | IN(z, real_interval([((u : Real), (y : Real))])) && (f : (Real) -> Real)(z) == (d : Real)}"), @metric.thm("REAL_COMPACT_ATTAINS_INF")))
  let t5253 = @simp.asm_rewrite_tac(@list.List([@metric.thm("REAL_COMPACT_INTERVAL")]))
  let t5254 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REAL_COMPACT_LEVELSET")), t5253), @tactics.all_tac])
  let t5252 = @tactics.subgoal_then(@term_syntax.parse_term("real_compact({(z : Real) | IN(z, real_interval([((u : Real), (y : Real))])) && (f : (Real) -> Real)(z) == (d : Real)})"), (x5249 : @kernel.Thm) => @tactics.assume_tac(x5249))
  let t5247 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")])))
  let t5246 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5245 = @simp.asm_rewrite_tac(@list.List([]))
  let t5244 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((x : Real), (y : Real))])"))
  let t5248 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t5244), t5245), t5246), t5247), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5243 = @tactics.subgoal_then(@term_syntax.parse_term("real_continuous_on((f : (Real) -> Real), real_interval([((u : Real), (y : Real))]))"), (x5240 : @kernel.Thm) => @tactics.assume_tac(x5240))
  let t5239 = @theorems.intro_tac("@u. ulevel umax")
  let t5237 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5236 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5235 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t5238 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5235), t5236), t5237), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5234 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{(z : Real) | IN(z, real_interval([((x : Real), (y : Real))])) && (f : (Real) -> Real)(z) == (c : Real)}"), @metric.thm("REAL_COMPACT_ATTAINS_SUP")))
  let t5232 = @simp.asm_rewrite_tac(@list.List([@metric.thm("REAL_COMPACT_INTERVAL")]))
  let t5233 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REAL_COMPACT_LEVELSET")), t5232), @tactics.all_tac])
  let t5231 = @tactics.subgoal_then(@term_syntax.parse_term("real_compact({(z : Real) | IN(z, real_interval([((x : Real), (y : Real))])) && (f : (Real) -> Real)(z) == (c : Real)})"), (x5228 : @kernel.Thm) => @tactics.assume_tac(x5228))
  let t5360 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5231), t5233), t5234), @tactics.ants_tac), t5238), t5239), t5243), t5248), t5252), t5254), t5255), @tactics.ants_tac), t5260), t5261), t5266), t5267), t5268), @list.List([@calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5273), t5337), t5338), @tactics.conj_tac), t5359)
  thm_store.set("REAL_INTERVAL_ENDPOINTS_SUBINTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ x : Real, ∀ y : Real, ∀ c : Real, ∀ d : Real, x < y && c < d && real_continuous_on(f, real_interval([(x, y)])) && f(x) == c && f(y) == d → (∃ u : Real, ∃ v : Real, x <= u && u <= v && v <= y && IMAGE(f, real_interval([(u, v)])) == real_interval([(c, d)]))"), t5360))
}

///|
/// REAL_INTERVAL_COVER_SUBINTERVAL
fn step_85() -> Unit raise {
  let t5476 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o")), @trivia.thm("o_DEF"), @calc_int.thm("REAL_NEG_NEG"), @sets.thm("IMAGE_ID"), @class.thm("ETA_AX")]))
  let t5472 = @term_syntax.parse_term("IMAGE((z : Real) => -z)")
  let t5475 = @tactics.use_then("negimage", fn(x5474 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5473 : @kernel.Thm) => @equal.ap_term(t5472, x5473))(x5474))
  })
  let t5465 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG")]))
  let t5466 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("-(z : Real)"))), t5465), @calc_rat.asm_real_arith_tac)
  let t5467 = @list.List([@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(w : Real)"))(@tactics.strip_assume_tac)), @calc_rat.asm_real_arith_tac), t5466])
  let t5464 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)"))
  let t5468 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @misc.thm("IN_REAL_INTERVAL")])), t5464), @tactics.eq_tac), t5467), @tactics.all_tac])
  let t5463 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((z : Real) => -z, real_interval([(-(d : Real), -(c : Real))])) == real_interval([(c, d)])"), (x5460 : @kernel.Thm) => @tactics.assume_tac(x5460))
  let t5458 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5459 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")])), t5458), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5457 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5455 = @term_syntax.parse_term("(v : Real)")
  let t5456 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(u : Real)"), t5455]))
  let t5451 = @theorems.intro_tac("@u v. uv uy vy negimage")
  let t5449 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5448 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5447 = @simp.asm_rewrite_tac(@list.List([]))
  let t5446 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((a : Real), (b : Real))])"))
  let t5445 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET"))
  let t5444 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_NEG"))
  let t5450 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_NEG2")])), t5444), t5445), t5446), t5447), t5448), t5449), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5439 = @term_syntax.parse_term("-(c : Real)")
  let t5440 = @term_syntax.parse_term("-(d : Real)")
  let t5441 = @term_syntax.parse_term("(x : Real)")
  let t5442 = @term_syntax.parse_term("(y : Real)")
  let t5443 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Real) => -(f : (Real) -> Real)(z)"), t5442, t5441, t5440, t5439]), thm_store.get("REAL_INTERVAL_ENDPOINTS_SUBINTERVAL")))
  let t5438 = @tactics.subgoal_then(@term_syntax.parse_term("(y : Real) < (x : Real)"), (x5435 : @kernel.Thm) => @tactics.assume_tac(x5435))
  let t5432 = @simp.asm_rewrite_tac(@list.List([]))
  let t5431 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5433 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")])), t5431), @calc_rat.asm_real_arith_tac), t5432])
  let t5430 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5428 = @term_syntax.parse_term("(v : Real)")
  let t5429 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(u : Real)"), t5428]))
  let t5423 = @tactics.x_choose_then(@term_syntax.parse_term("(v : Real)"))(@tactics.strip_assume_tac)
  let t5424 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Real)"))(t5423))
  let t5421 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5420 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t5419 = @simp.asm_rewrite_tac(@list.List([]))
  let t5418 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((a : Real), (b : Real))])"))
  let t5417 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET"))
  let t5422 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5417), t5418), t5419), t5420), t5421), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5413 = @term_syntax.parse_term("(d : Real)")
  let t5414 = @term_syntax.parse_term("(c : Real)")
  let t5415 = @term_syntax.parse_term("(y : Real)")
  let t5416 = @term_syntax.parse_term("(x : Real)")
  let t5434 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5416, t5415, t5414, t5413]), thm_store.get("REAL_INTERVAL_ENDPOINTS_SUBINTERVAL"))), @tactics.ants_tac), t5422), t5424), t5429), t5430), t5433), @tactics.all_tac])
  let t5412 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) < (y : Real)"))
  let t5411 = @list.List([@tactics.then_tac(@tactics.disch_then((x5408 : @kernel.Thm) => @tactics.subst_all_tac(x5408)), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5407 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == (y : Real))"), (x5404 : @kernel.Thm) => @tactics.assume_tac(x5404))
  let t5402 = @tactics.x_choose_then(@term_syntax.parse_term("(y : Real)"))(@tactics.strip_assume_tac)
  let t5403 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac), t5402))
  let t5400 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t5399 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5397 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t5401 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.use_then("cover", fn(x5398 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5397(x5398))
  })), t5399), @calc_rat.asm_real_arith_tac), t5400])
  let t5396 = @tactics.subgoal_then(@term_syntax.parse_term("IN((c : Real), IMAGE((f : (Real) -> Real), real_interval([((a : Real), (b : Real))]))) && IN((d : Real), IMAGE(f, real_interval([(a, b)])))"), (x5393 : @kernel.Thm) => @tactics.mp_tac(x5393))
  let t5392 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Real) < (d : Real)"), (x5389 : @kernel.Thm) => @tactics.assume_tac(x5389))
  let t5387 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL"), @misc.thm("REAL_INTERVAL_SING"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("SING_SUBSET")]))
  let t5385 = @term_syntax.parse_term("(x : Real)")
  let t5386 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t5385]))
  let t5381 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t5379 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t5380 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.real_arith_tac), t5379])
  let t5375 = @term_syntax.parse_term("(d : Real)")
  let t5378 = @tactics.disch_then(fn(x5377 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5376 : @kernel.Thm) => @bool.spec(t5375, x5376))(x5377))
  })
  let t5369 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t5371 = @tactics.use_then("cover", fn(x5370 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5369(x5370))
  })
  let t5388 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x5363 : @kernel.Thm) => @tactics.subst_all_tac(x5363)), t5371), t5378), @tactics.ants_tac), t5380), t5381), t5386), t5387), @tactics.all_tac])
  let t5362 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) == (d : Real)"))
  let t5361 = @theorems.intro_tac("ab cd continuous cover")
  let t5477 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5361), t5362), t5388), t5392), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5396), t5401), t5403), t5407), t5411), t5412), t5434), t5438), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5443), @tactics.ants_tac), t5450), t5451), t5456), t5457), t5459), t5463), t5468), t5475), t5476)
  thm_store.set("REAL_INTERVAL_COVER_SUBINTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ d : Real, a <= b && c <= d && real_continuous_on(f, real_interval([(a, b)])) && SUBSET(real_interval([(c, d)]), IMAGE(f, real_interval([(a, b)]))) → (∃ u : Real, ∃ v : Real, u <= v && SUBSET(real_interval([(u, v)]), real_interval([(a, b)])) && IMAGE(f, real_interval([(u, v)])) == real_interval([(c, d)]))"), t5477))
}

///|
/// REAL_CONTINUOUS_ON_FIXPOINT
fn step_86() -> Unit raise {
  let t5510 = @simp.asm_rewrite_tac(@list.List([]))
  let t5509 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real)"))
  let t5508 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Real)"))(@tactics.strip_assume_tac))
  let t5507 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t5506 = @simp.asm_rewrite_tac(@list.List([]))
  let t5505 = @tactics.disch_then(fn(x5502 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5502
    let t5504 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))(th)
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(0)"), t5504))
  })
  let t5497 = @simp.asm_rewrite_tac(@list.List([]))
  let t5496 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t5498 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")])), t5496), t5497)
  let t5495 = @simp.asm_rewrite_tac(@list.List([]))
  let t5494 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5499 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")])), t5494), t5495)
  let t5500 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t5499, t5498])
  let t5501 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5500), @tactics.all_tac])
  let t5491 = @term_syntax.parse_term("(f : (Real) -> Real)((y : Real)) - y")
  let t5492 = @term_syntax.parse_term("(f : (Real) -> Real)((x : Real)) - x")
  let t5493 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE((z : Real) => (f : (Real) -> Real)(z) - z, (s : (Real) -> Bool))"), t5492, t5491]), @misc.thm("IS_REALINTERVAL_CONTAINS_INTERVAL")))
  let t5490 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5489 = @tactics.subgoal_then(@term_syntax.parse_term("IN(real_of_num(0), real_interval([((f : (Real) -> Real)((x : Real)) - x, f((y : Real)) - y)]))"), (x5486 : @kernel.Thm) => @tactics.assume_tac(x5486))
  let t5484 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t5483 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUB"))
  let t5482 = @simp.asm_rewrite_tac(@list.List([]))
  let t5485 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("IS_REALINTERVAL_CONTINUOUS_IMAGE")), t5482), t5483), t5484), @tactics.all_tac])
  let t5481 = @tactics.subgoal_then(@term_syntax.parse_term("is_realinterval(IMAGE((z : Real) => (f : (Real) -> Real)(z) - z, (s : (Real) -> Bool)))"), (x5478 : @kernel.Thm) => @tactics.assume_tac(x5478))
  let t5511 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5481), t5485), t5489), t5490), t5493), @tactics.ants_tac), t5501), t5505), t5506), t5507), t5508), t5509), t5510), @calc_rat.asm_real_arith_tac)
  thm_store.set("REAL_CONTINUOUS_ON_FIXPOINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, is_realinterval(s) && real_continuous_on(f, s) && (∃ x : Real, IN(x, s) && f(x) <= x) && (∃ y : Real, IN(y, s) && y <= f(y)) → (∃ x : Real, IN(x, s) && f(x) == x)"), t5511))
}

///|
/// REAL_INTERVAL_COVER_FIXPOINT
fn step_87() -> Unit raise {
  let t5550 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5549 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5548 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5547 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t5546 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t5545 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5541 = @term_syntax.parse_term("(b : Real)")
  let t5544 = @tactics.disch_then(fn(x5543 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5542 : @kernel.Thm) => @bool.spec(t5541, x5542))(x5543))
  })
  let t5536 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t5551 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cover", fn(x5537 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5536(x5537))
  }), t5544), @tactics.ants_tac), t5545), t5546), t5547), t5548), t5549), t5550), @calc_rat.asm_real_arith_tac)
  let t5532 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t5531 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t5530 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5529 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t5528 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t5527 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5523 = @term_syntax.parse_term("(a : Real)")
  let t5526 = @tactics.disch_then(fn(x5525 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5524 : @kernel.Thm) => @bool.spec(t5523, x5524))(x5525))
  })
  let t5518 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t5552 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cover", fn(x5519 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5518(x5519))
  }), t5526), @tactics.ants_tac), t5527), t5528), t5529), t5530), t5531), t5532), @calc_rat.asm_real_arith_tac), t5551])
  let t5514 = @simp.asm_rewrite_tac(@list.List([@misc.thm("IS_REALINTERVAL_INTERVAL")]))
  let t5513 = @tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_ON_FIXPOINT"))
  let t5512 = @theorems.intro_tac("endpoints continuous cover")
  let t5553 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5512), t5513), t5514), @tactics.conj_tac), t5552)
  thm_store.set("REAL_INTERVAL_COVER_FIXPOINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : Real, ∀ b : Real, a <= b && real_continuous_on(f, real_interval([(a, b)])) && SUBSET(real_interval([(a, b)]), IMAGE(f, real_interval([(a, b)]))) → (∃ x : Real, IN(x, real_interval([(a, b)])) && f(x) == x)"), t5553))
}

///|
/// REAL_CONTINUOUS_ON_ITER
fn step_88() -> Unit raise {
  let t5567 = @simp.asm_rewrite_tac(@list.List([]))
  let t5564 = @term_syntax.parse_term("IMAGE((f : (Real) -> Real), (s : (Real) -> Bool))")
  let t5568 = @tactics.then_tac(@tactics.use_then("IH", fn(x5566 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5565 : @kernel.Thm) => @bool.spec(t5564, x5565))(x5566))
  }), t5567)
  let t5563 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t5562 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t5569 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t5562), t5563), t5568])
  let t5561 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t5560 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_ALT_POINTLESS")]))
  let t5559 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5570 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x5556 : @kernel.Thm) => @tactics.label_tac("IH", x5556)), t5559), t5560), t5561), @tactics.conj_tac), t5569)
  let t5554 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @trivia.thm("I_DEF"), @realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t5571 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5554), t5570])
  let t5572 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t5571)
  thm_store.set("REAL_CONTINUOUS_ON_ITER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ s : (Real) -> Bool, real_continuous_on(f, UNIV) → real_continuous_on(ITER(n, f), s)"), t5572))
}

///|
/// REAL_INTERVAL_COVER_CHAIN
fn step_89() -> Unit raise {
  let t5672 = @term_syntax.parse_term("(j : Num)")
  let t5675 = @tactics.use_then("tail_itinerary", fn(x5674 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5673 : @kernel.Thm) => @bool.spec(t5672, x5673))(x5674))
  })
  let t5671 = @simp.asm_rewrite_tac(@list.List([]))
  let t5670 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_ALT_POINTLESS"), @sets.thm("IMAGE_o")]))
  let t5669 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))((x5666 : @kernel.Thm) => @tactics.subst_all_tac(x5666)))
  let t5665 = @simp.asm_rewrite_tac(@list.List([]))
  let t5676 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(i : Num)"), @nums.thm("num_CASES"))), t5665), t5669), t5670), t5671), t5675), @int.asm_arith_tac)
  let t5677 = @list.List([@simp.asm_rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @trivia.thm("I_DEF"), @sets.thm("IMAGE_ID")])), t5676])
  let t5664 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 0"))
  let t5678 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5664), t5677)
  let t5663 = @simp.asm_rewrite_tac(@list.List([]))
  let t5679 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER_ALT_POINTLESS"), @sets.thm("IMAGE_o")])), t5663)
  let t5680 = @simp.asm_rewrite_tac(@list.List([]))
  let t5681 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t5680, t5679, t5678])
  let t5662 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5660 = @term_syntax.parse_term("(q : Real)")
  let t5661 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(p : Real)"), t5660]))
  let t5656 = @theorems.intro_tac("@p q. pq firstinitial first_exact")
  let t5648 = @simp.simp_tac(@list.List([@arith.thm("ONE")]))
  let t5647 = @tactics.disch_then(fn(x5644 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5644
    let t5646 = @int.arith_rule(@term_syntax.parse_term("0 < SUC((n : Num))"))
    @tactics.mp_tac(@drule.match_mp(th)(t5646))
  })
  let t5641 = @term_syntax.parse_term("0")
  let t5649 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("covers", fn(x5643 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5642 : @kernel.Thm) => @bool.spec(t5641, x5642))(x5643))
  }), t5647), t5648)
  let t5650 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.thm("ONE")])), t5649])
  let t5637 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((a : (Num) -> Real)(1), (b : (Num) -> Real)(1))])"))
  let t5651 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("SUBSET_TRANS")), t5637), @tactics.conj_tac), t5650)
  let t5636 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t5635 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t5652 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t5635), t5636)
  let t5653 = @simp.asm_rewrite_tac(@list.List([]))
  let t5632 = @term_syntax.parse_term("0")
  let t5654 = @list.List([@tactics.then_tac(@tactics.use_then("endpoints", fn(x5634 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5633 : @kernel.Thm) => @bool.spec(t5632, x5633))(x5634))
  }), @int.arith_tac), t5653, t5652, t5651])
  let t5655 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5654), @tactics.all_tac])
  let t5627 = @term_syntax.parse_term("(v : Real)")
  let t5628 = @term_syntax.parse_term("(u : Real)")
  let t5629 = @term_syntax.parse_term("(b : (Num) -> Real)(0)")
  let t5630 = @term_syntax.parse_term("(a : (Num) -> Real)(0)")
  let t5631 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5630, t5629, t5628, t5627]), thm_store.get("REAL_INTERVAL_COVER_SUBINTERVAL")))
  let t5626 = @theorems.intro_tac("@u v. uv tailinitial tail_exact tail_itinerary")
  let t5625 = @tactics.disch_then(fn(x5624 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@equal.beta_rule(x5624))
  })
  let t5614 = @term_syntax.parse_term("SUC((i : Num))")
  let t5617 = @tactics.use_then("covers", fn(x5616 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5615 : @kernel.Thm) => @bool.spec(t5614, x5615))(x5616))
  })
  let t5618 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5617), @int.asm_arith_tac)
  let t5610 = @term_syntax.parse_term("SUC((i : Num))")
  let t5613 = @tactics.use_then("endpoints", fn(x5612 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5611 : @kernel.Thm) => @bool.spec(t5610, x5611))(x5612))
  })
  let t5619 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5613), @int.asm_arith_tac), t5618])
  let t5620 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t5619), @tactics.all_tac])
  let t5605 = @term_syntax.parse_term("(i : Num) => (b : (Num) -> Real)(SUC(i))")
  let t5606 = @list.List([@term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(SUC(i))"), t5605])
  let t5609 = @tactics.use_then("IH", fn(x5608 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5607 : @kernel.Thm) => @bool.specl(t5606, x5607))(x5608))
  })
  let t5599 = @theorems.intro_tac("continuous endpoints covers")
  let t5597 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t5598 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t5597]))
  let t5600 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x5594 : @kernel.Thm) => @tactics.label_tac("IH", x5594)), t5598), t5599)
  let t5588 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @trivia.thm("I_DEF"), @sets.thm("IMAGE_ID"), @sets.thm("SUBSET_REFL")]))])
  let t5587 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == 0"), (x5584 : @kernel.Thm) => @tactics.subst_all_tac(x5584))
  let t5589 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5587), t5588)
  let t5590 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_POINTLESS"), @trivia.thm("I_DEF"), @sets.thm("IMAGE_ID")]))
  let t5591 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t5581 = @term_syntax.parse_term("0")
  let t5592 = @list.List([@tactics.then_tac(@tactics.use_then("endpoints", fn(x5583 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5582 : @kernel.Thm) => @bool.spec(t5581, x5582))(x5583))
  }), @int.arith_tac), t5591, t5590, t5589])
  let t5580 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5578 = @term_syntax.parse_term("(b : (Num) -> Real)(0)")
  let t5579 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(a : (Num) -> Real)(0)"), t5578]))
  let t5574 = @theorems.intro_tac("continuous endpoints covers")
  let t5573 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t5601 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t5573])), t5574), t5579), t5580), t5592), t5600])
  let t5682 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t5601), t5609), @tactics.ants_tac), t5620), t5625), t5626), t5631), @tactics.ants_tac), t5655), t5656), t5661), t5662), t5681)
  thm_store.set("REAL_INTERVAL_COVER_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ a : (Num) -> Real, ∀ b : (Num) -> Real, real_continuous_on(f, UNIV) && (∀ i : Num, i <= n → a(i) <= b(i)) && (∀ i : Num, i < n → SUBSET(real_interval([(a(SUC(i)), b(SUC(i)))]), IMAGE(f, real_interval([(a(i), b(i))])))) → (∃ u : Real, ∃ v : Real, u <= v && SUBSET(real_interval([(u, v)]), real_interval([(a(0), b(0))])) && IMAGE(ITER(n, f), real_interval([(u, v)])) == real_interval([(a(n), b(n))]) && (∀ i : Num, i <= n → SUBSET(IMAGE(ITER(i, f), real_interval([(u, v)])), real_interval([(a(i), b(i))]))))"), t5682))
}

///|
/// REAL_INTERVAL_COVER_CYCLE
fn step_90() -> Unit raise {
  let t5727 = @simp.asm_rewrite_tac(@list.List([]))
  let t5726 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5725 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t5722 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t5724 = @tactics.first_x_assum(fn(x5723 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5722(x5723))
  })
  let t5720 = @simp.asm_rewrite_tac(@list.List([]))
  let t5717 = @term_syntax.parse_term("(i : Num)")
  let t5721 = @list.List([@tactics.then_tac(@tactics.use_then("itinerary", fn(x5719 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5718 : @kernel.Thm) => @bool.spec(t5717, x5718))(x5719))
  }), t5720), @tactics.all_tac])
  let t5716 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE(ITER((i : Num), (f : (Real) -> Real)), real_interval([((u : Real), (v : Real))])), real_interval([((a : (Num) -> Real)(i), (b : (Num) -> Real)(i))]))"), (x5713 : @kernel.Thm) => @tactics.assume_tac(x5713))
  let t5728 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5716), t5721), t5724), t5725), t5726), t5727)
  let t5729 = @simp.asm_rewrite_tac(@list.List([]))
  let t5712 = @simp.asm_rewrite_tac(@list.List([]))
  let t5710 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")]))
  let t5730 = @list.List([@tactics.then_tac(@tactics.use_then("initial", fn(x5711 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5710(x5711))
  }), t5712), t5729, t5728])
  let t5709 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5708 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5707 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t5705 = @simp.asm_rewrite_tac(@list.List([]))
  let t5704 = @tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_ON_ITER"))
  let t5706 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5704), t5705), @tactics.all_tac])
  let t5701 = @term_syntax.parse_term("(v : Real)")
  let t5702 = @term_syntax.parse_term("(u : Real)")
  let t5703 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ITER((n : Num), (f : (Real) -> Real))"), t5702, t5701]), thm_store.get("REAL_INTERVAL_COVER_FIXPOINT")))
  let t5699 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t5698 = @tactics.use_then("exact", fn(x5696 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5696
    @simp.rewrite_tac(@list.List([th]))
  })
  let t5695 = @simp.asm_rewrite_tac(@list.List([]))
  let t5694 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([((a : (Num) -> Real)(0), (b : (Num) -> Real)(0))])"))
  let t5700 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("SUBSET_TRANS")), t5694), t5695), t5698), t5699), @tactics.all_tac])
  let t5693 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(real_interval([((u : Real), (v : Real))]), IMAGE(ITER((n : Num), (f : (Real) -> Real)), real_interval([(u, v)])))"), (x5690 : @kernel.Thm) => @tactics.assume_tac(x5690))
  let t5689 = @theorems.intro_tac("@u v. uv initial exact itinerary")
  let t5688 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t5684 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t5685 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t5686 = @term_syntax.parse_term("(n : Num)")
  let t5687 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5686, t5685, t5684]), thm_store.get("REAL_INTERVAL_COVER_CHAIN")))
  let t5683 = @theorems.intro_tac("continuous endpoints covers closeda closedb")
  let t5731 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5683), t5687), @tactics.ants_tac), t5688), t5689), t5693), t5700), t5703), @tactics.ants_tac), t5706), t5707), t5708), t5709), t5730)
  thm_store.set("REAL_INTERVAL_COVER_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ a : (Num) -> Real, ∀ b : (Num) -> Real, real_continuous_on(f, UNIV) && (∀ i : Num, i <= n → a(i) <= b(i)) && (∀ i : Num, i < n → SUBSET(real_interval([(a(SUC(i)), b(SUC(i)))]), IMAGE(f, real_interval([(a(i), b(i))])))) && a(n) == a(0) && b(n) == b(0) → (∃ x : Real, IN(x, real_interval([(a(0), b(0))])) && ITER(n, f, x) == x && (∀ i : Num, i <= n → IN(ITER(i, f, x), real_interval([(a(i), b(i))]))))"), t5731))
}

///|
/// REAL_INTERVAL_COVER_CYCLE_MINIMAL_PERIOD_GEN
fn step_91() -> Unit raise {
  let t5822 = @simp.asm_rewrite_tac(@list.List([]))
  let t5821 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t5819 = @meson.asm_meson_tac(@list.List([]))
  let t5816 = @tactics.use_then("return", (x5813 : @kernel.Thm) => @tactics.accept_tac(x5813))
  let t5817 = @list.List([@int.asm_arith_tac, @int.asm_arith_tac, @tactics.use_then("initial", (x5810 : @kernel.Thm) => @tactics.accept_tac(x5810)), t5816])
  let t5818 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5817), @tactics.all_tac])
  let t5809 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (d : Num) && d < (n : Num) && IN((x : Real), real_interval([((a : (Num) -> Real)(0), (b : (Num) -> Real)(0))])) && IN(x, real_interval([(a(d), b(d))]))"), (x5806 : @kernel.Thm) => @tactics.label_tac("earlyconditions", x5806))
  let t5804 = @list.List([@tactics.use_then("periodd", fn(x5797 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5797
    let t5802 = @simp.rewrite_rule(@list.List([th]))
    @tactics.use_then("visit", fn(x5803 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.accept_tac)(t5802(x5803))
    })
  }), @tactics.all_tac])
  let t5796 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Real), real_interval([((a : (Num) -> Real)((d : Num)), (b : (Num) -> Real)(d))]))"), (x5793 : @kernel.Thm) => @tactics.label_tac("return", x5793))
  let t5790 = @simp.asm_rewrite_tac(@list.List([]))
  let t5787 = @term_syntax.parse_term("(d : Num)")
  let t5791 = @list.List([@tactics.then_tac(@tactics.use_then("itinerary", fn(x5789 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x5788 : @kernel.Thm) => @bool.spec(t5787, x5788))(x5789))
  }), t5790), @tactics.all_tac])
  let t5786 = @tactics.subgoal_then(@term_syntax.parse_term("IN(ITER((d : Num), (f : (Real) -> Real), (x : Real)), real_interval([((a : (Num) -> Real)(d), (b : (Num) -> Real)(d))]))"), (x5783 : @kernel.Thm) => @tactics.label_tac("visit", x5783))
  let t5781 = @tactics.disch_then((x5778 : @kernel.Thm) => @tactics.label_tac("periodd", x5778))
  let t5774 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_PERIODIC"))
  let t5772 = @simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))
  let t5776 = @tactics.use_then("minimal", fn(x5775 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5773 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(t5772(x5773))
    })(t5774(x5775))
  })
  let t5766 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t5768 = @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x5767 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5766(x5767))
  }), @int.arith_tac), @tactics.all_tac])
  let t5762 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (d : Num)"), (x5759 : @kernel.Thm) => @tactics.assume_tac(x5759))
  let t5758 = @simp.asm_rewrite_tac(@list.List([]))
  let t5820 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == (n : Num)")), t5758), t5762), t5768), t5776), t5781), t5786), t5791), t5796), t5804), t5809), t5818), t5819), @tactics.all_tac])
  let t5757 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) == (n : Num)"), (x5754 : @kernel.Thm) => @tactics.subst_all_tac(x5754))
  let t5751 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t5753 = @list.List([@tactics.then_tac(@tactics.use_then("divides", fn(x5752 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5751(x5752))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t5747 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) <= (n : Num)"), (x5744 : @kernel.Thm) => @tactics.assume_tac(x5744))
  let t5743 = @theorems.intro_tac("@d. divides minimal")
  let t5742 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t5739 = @term_syntax.parse_term("(n : Num)")
  let t5740 = @term_syntax.parse_term("(x : Real)")
  let t5741 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5740, t5739]), thm_store.get("PERIODIC_POINT_IMP_MINIMAL_PERIOD")))
  let t5738 = @theorems.intro_tac("@x. initial periodn itinerary")
  let t5737 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t5733 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t5734 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t5735 = @term_syntax.parse_term("(n : Num)")
  let t5736 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5735, t5734, t5733]), thm_store.get("REAL_INTERVAL_COVER_CYCLE")))
  let t5732 = @theorems.intro_tac("continuous positive endpoints covers closeda closedb separated")
  let t5823 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5732), t5736), @tactics.ants_tac), t5737), t5738), t5741), t5742), t5743), t5747), t5753), t5757), t5820), t5821), t5822)
  thm_store.set("REAL_INTERVAL_COVER_CYCLE_MINIMAL_PERIOD_GEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ a : (Num) -> Real, ∀ b : (Num) -> Real, real_continuous_on(f, UNIV) && 0 < n && (∀ i : Num, i <= n → a(i) <= b(i)) && (∀ i : Num, i < n → SUBSET(real_interval([(a(SUC(i)), b(SUC(i)))]), IMAGE(f, real_interval([(a(i), b(i))])))) && a(n) == a(0) && b(n) == b(0) && (∀ i : Num, ∀ x : Real, 0 < i && i < n && IN(x, real_interval([(a(0), b(0))])) && IN(x, real_interval([(a(i), b(i))])) → !(ITER(i, f, x) == x)) → (∃ x : Real, minimal_period(f, n, x) && (∀ i : Num, i <= n → IN(ITER(i, f, x), real_interval([(a(i), b(i))]))))"), t5823))
}

///|
/// REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE
fn step_92() -> Unit raise {
  let t6001 = @tactics.use_then("minimal", (x5998 : @kernel.Thm) => @tactics.accept_tac(x5998))
  let t5997 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t6002 = @tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("@x. minimal itinerary"), t5997), t6001)
  let t5987 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t5989 = @tactics.disch_then(fn(x5988 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5987(x5988))
  })
  let t5983 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t5979 = @term_syntax.parse_term("(i : Num)")
  let t5980 = @term_syntax.parse_term("(x : Real)")
  let t5981 = @term_syntax.parse_term("(n : Num)")
  let t5982 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5981, t5980, t5979]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t5978 = @tactics.disch_then((x5975 : @kernel.Thm) => @tactics.label_tac("earlyreturn", x5975))
  let t5972 = @tactics.use_then("hbound", (x5969 : @kernel.Thm) => @tactics.accept_tac(x5969))
  let t5968 = @tactics.use_then("oldminimal", @tactics.match_mp_tac)
  let t5973 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("endpoint", fn(x5966 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x5966
    @simp.rewrite_tac(@list.List([th_2]))
  }), t5968), t5972), @tactics.all_tac])
  let t5965 = @tactics.subgoal_then(@term_syntax.parse_term("minimal_period((f : (Real) -> Real), (n : Num), (x : Real))"), (x5962 : @kernel.Thm) => @tactics.label_tac("oldperiod", x5962))
  let t5954 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(x : Real) == (z : (Num) -> Real)((q : (Num) -> Num)(0))")))
  let t5951 = @term_syntax.parse_term("0")
  let t5955 = @list.List([@tactics.then_tac(@tactics.use_then("bound", fn(x5953 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5952 : @kernel.Thm) => @bool.spec(t5951, x5952))(x5953))
  }), @int.asm_arith_tac), t5954])
  let t5956 = @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)(0)")), @tactics.conj_tac), t5955)
  let t5946 = @tactics.accept_tac(@kernel.assume_rule(@term_syntax.parse_term("(x : Real) == (z : (Num) -> Real)((q : (Num) -> Num)((i : Num)))")))
  let t5943 = @term_syntax.parse_term("(i : Num)")
  let t5947 = @list.List([@tactics.then_tac(@tactics.use_then("bound", fn(x5945 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5944 : @kernel.Thm) => @bool.spec(t5943, x5944))(x5945))
  }), @int.asm_arith_tac), t5946])
  let t5957 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)((i : Num))")), @tactics.conj_tac), t5947), t5956])
  let t5958 = @tactics.thenl(@tactics.disch_then(@tactics.disj_cases_then(@tactics.strip_assume_tac)), t5957)
  let t5934 = @tactics.use_then("right", (x5931 : @kernel.Thm) => @tactics.accept_tac(x5931))
  let t5935 = @tactics.use_then("left", (x5928 : @kernel.Thm) => @tactics.accept_tac(x5928))
  let t5927 = @meson.asm_meson_tac(@list.List([]))
  let t5936 = @tactics.then_tac(@tactics.disch_then((x5924 : @kernel.Thm) => @tactics.label_tac("same", x5924)), t5927)
  let t5920 = @term_syntax.parse_term("(i : Num)")
  let t5937 = @tactics.then_tac(@tactics.use_then("bound", fn(x5922 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5921 : @kernel.Thm) => @bool.spec(t5920, x5921))(x5922))
  }), @int.asm_arith_tac)
  let t5914 = @term_syntax.parse_term("0")
  let t5938 = @tactics.then_tac(@tactics.use_then("bound", fn(x5916 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5915 : @kernel.Thm) => @bool.spec(t5914, x5915))(x5916))
  }), @int.asm_arith_tac)
  let t5939 = @list.List([@tactics.use_then("ordered", (x5908 : @kernel.Thm) => @tactics.accept_tac(x5908)), t5938, t5937, t5936, t5935, t5934])
  let t5959 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5939), t5958])
  let t5904 = @term_syntax.parse_term("(x : Real)")
  let t5905 = @term_syntax.parse_term("(q : (Num) -> Num)((i : Num))")
  let t5906 = @term_syntax.parse_term("(q : (Num) -> Num)(0)")
  let t5907 = @term_syntax.parse_term("(n : Num)")
  let t5960 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : (Num) -> Real)"), t5907, t5906, t5905, t5904]), thm_store.get("REAL_INTERVAL_ADJACENT_INTERSECTION"))), @tactics.ants_tac), t5959), @tactics.all_tac])
  let t5902 = @theorems.destruct_tac("@h. hbound endpoint")
  let t5903 = @tactics.subgoal_then(@term_syntax.parse_term("∃ h : Num, h < (n : Num) && (x : Real) == (z : (Num) -> Real)(h)"), t5902)
  let t5901 = @theorems.intro_tac("ipos ik left right")
  let t5900 = @term_syntax.parse_term("(x : Real)")
  let t5990 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t5900])), t5901), t5903), t5960), t5965), t5973), t5978), t5982), t5983), t5989), @int.asm_arith_tac)
  let t5991 = @tactics.use_then("closed", fn(x5898 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5898
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t5992 = @tactics.use_then("closed", fn(x5896 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5896
    @simp.rewrite_tac(@list.List([th]))
  })
  let t5886 = @simp.asm_rewrite_tac(@list.List([]))
  let t5887 = @tactics.then_tac(@tactics.use_then("covers", @tactics.match_mp_tac), t5886)
  let t5888 = @simp.asm_rewrite_tac(@list.List([]))
  let t5889 = @simp.asm_rewrite_tac(@list.List([]))
  let t5890 = @simp.asm_rewrite_tac(@list.List([]))
  let t5891 = @simp.asm_rewrite_tac(@list.List([]))
  let t5883 = @term_syntax.parse_term("SUC((i : Num))")
  let t5892 = @tactics.then_tac(@tactics.use_then("bound", fn(x5885 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5884 : @kernel.Thm) => @bool.spec(t5883, x5884))(x5885))
  }), @int.asm_arith_tac)
  let t5877 = @term_syntax.parse_term("(i : Num)")
  let t5893 = @tactics.then_tac(@tactics.use_then("bound", fn(x5879 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5878 : @kernel.Thm) => @bool.spec(t5877, x5878))(x5879))
  }), @int.asm_arith_tac)
  let t5894 = @tactics.use_then("ordered", (x5871 : @kernel.Thm) => @tactics.accept_tac(x5871))
  let t5895 = @list.List([@tactics.use_then("continuous", (x5868 : @kernel.Thm) => @tactics.accept_tac(x5868)), t5894, t5893, t5892, t5891, t5890, t5889, t5888, t5887])
  let t5867 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5861 = @term_syntax.parse_term("(q : (Num) -> Num)(SUC((i : Num)))")
  let t5862 = @term_syntax.parse_term("(q : (Num) -> Num)((i : Num))")
  let t5863 = @term_syntax.parse_term("(n : Num)")
  let t5864 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t5865 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t5866 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5865, t5864, t5863, t5862, t5861]), thm_store.get("REAL_INTERVAL_ORDERED_COVER")))
  let t5855 = @term_syntax.parse_term("(i : Num)")
  let t5858 = @tactics.use_then("bound", fn(x5857 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5856 : @kernel.Thm) => @bool.spec(t5855, x5856))(x5857))
  })
  let t5859 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("transition", @tactics.match_mp_tac), t5858), @int.asm_arith_tac)
  let t5848 = @term_syntax.parse_term("(i : Num)")
  let t5851 = @tactics.use_then("bound", fn(x5850 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5849 : @kernel.Thm) => @bool.spec(t5848, x5849))(x5850))
  })
  let t5860 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("transition", @tactics.match_mp_tac), t5851), @int.asm_arith_tac), t5859])), @tactics.all_tac])
  let t5844 = @tactics.subgoal_then(@term_syntax.parse_term("((p : (Num) -> Num)((q : (Num) -> Num)((i : Num))) < (n : Num) && (f : (Real) -> Real)((z : (Num) -> Real)(q(i))) == z(p(q(i)))) && p(q(i) + 1) < n && f(z(q(i) + 1)) == z(p(q(i) + 1))"), @tactics.strip_assume_tac)
  let t5993 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5844), t5860), t5866), t5867), t5895)
  let t5840 = @term_syntax.parse_term("(i : Num)")
  let t5843 = @list.List([@int.arith_tac, @tactics.then_tac(@tactics.use_then("bound", fn(x5842 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5841 : @kernel.Thm) => @bool.spec(t5840, x5841))(x5842))
  }), @int.asm_arith_tac)])
  let t5836 = @tactics.use_then("ordered", @tactics.match_mp_tac)
  let t5835 = @tactics.match_mp_tac(@realarith.thm("REAL_LT_IMP_LE"))
  let t5994 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t5835), t5836), @tactics.conj_tac), t5843)
  let t5995 = @tactics.use_then("positive", (x5832 : @kernel.Thm) => @tactics.accept_tac(x5832))
  let t5996 = @list.List([@tactics.use_then("continuous", (x5829 : @kernel.Thm) => @tactics.accept_tac(x5829)), t5995, t5994, t5993, t5992, t5991, t5990])
  let t6003 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t5996), t6002])
  let t5825 = @term_syntax.parse_term("(i : Num) => (z : (Num) -> Real)((q : (Num) -> Num)(i) + 1)")
  let t5826 = @term_syntax.parse_term("(i : Num) => (z : (Num) -> Real)((q : (Num) -> Num)(i))")
  let t5827 = @term_syntax.parse_term("(k : Num)")
  let t5828 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t5827, t5826, t5825]), thm_store.get("REAL_INTERVAL_COVER_CYCLE_MINIMAL_PERIOD_GEN"))))
  let t5824 = @theorems.intro_tac(("continuous ordered transition oldminimal positive short " + "bound closed first covers"))
  let t6004 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5824), t5828), @tactics.ants_tac), t6003)
  thm_store.set("REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, ∀ n : Num, ∀ k : Num, ∀ q : (Num) -> Num, real_continuous_on(f, UNIV) && (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) && (∀ i : Num, i < n → minimal_period(f, n, z(i))) && 0 < k && k < n && (∀ r : Num, r <= k → q(r) + 1 < n) && q(0) == q(k) && (∀ r : Num, 0 < r && r < k → !(q(r) == q(0))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))) → (∃ x : Real, minimal_period(f, k, x))"), t6004))
}

///|
/// REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE_NONMULTIPLE
fn step_93() -> Unit raise {
  let t6229 = @tactics.use_then("minimal", (x6226 : @kernel.Thm) => @tactics.accept_tac(x6226))
  let t6225 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t6223 = @meson.asm_meson_tac(@list.List([]))
  let t6221 = @simp.asm_rewrite_tac(@list.List([]))
  let t6218 = @term_syntax.parse_term("(x : Real)")
  let t6219 = @term_syntax.parse_term("(n : Num)")
  let t6220 = @term_syntax.parse_term("(d : Num)")
  let t6222 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6220, t6219, t6218]), thm_store.get("MINIMAL_PERIOD_UNIQUE"))), t6221), @tactics.all_tac])
  let t6217 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) == (n : Num)"), (x6214 : @kernel.Thm) => @tactics.label_tac("deqn", x6214))
  let t6211 = @tactics.use_then("hbound", (x6208 : @kernel.Thm) => @tactics.accept_tac(x6208))
  let t6207 = @tactics.use_then("oldminimal", @tactics.match_mp_tac)
  let t6212 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("endpoint", fn(x6205 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x6205
    @simp.rewrite_tac(@list.List([th_3]))
  }), t6207), t6211), @tactics.all_tac])
  let t6204 = @tactics.subgoal_then(@term_syntax.parse_term("minimal_period((f : (Real) -> Real), (n : Num), (x : Real))"), (x6201 : @kernel.Thm) => @tactics.label_tac("oldperiod", x6201))
  let t6193 = @simp.asm_rewrite_tac(@list.List([]))
  let t6190 = @term_syntax.parse_term("0")
  let t6194 = @list.List([@tactics.then_tac(@tactics.use_then("bound", fn(x6192 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6191 : @kernel.Thm) => @bool.spec(t6190, x6191))(x6192))
  }), @int.asm_arith_tac), t6193])
  let t6195 = @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)(0)")), @tactics.conj_tac), t6194)
  let t6185 = @simp.asm_rewrite_tac(@list.List([]))
  let t6182 = @term_syntax.parse_term("(d : Num)")
  let t6186 = @list.List([@tactics.then_tac(@tactics.use_then("bound", fn(x6184 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6183 : @kernel.Thm) => @bool.spec(t6182, x6183))(x6184))
  }), @int.asm_arith_tac), t6185])
  let t6196 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(q : (Num) -> Num)((d : Num))")), @tactics.conj_tac), t6186), t6195])
  let t6197 = @tactics.thenl(@tactics.disch_then(@tactics.disj_cases_then(@tactics.strip_assume_tac)), t6196)
  let t6173 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")]))
  let t6174 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")]))
  let t6172 = @meson.asm_meson_tac(@list.List([]))
  let t6175 = @tactics.then_tac(@tactics.disch_then((x6169 : @kernel.Thm) => @tactics.label_tac("same", x6169)), t6172)
  let t6165 = @term_syntax.parse_term("(d : Num)")
  let t6176 = @tactics.then_tac(@tactics.use_then("bound", fn(x6167 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6166 : @kernel.Thm) => @bool.spec(t6165, x6166))(x6167))
  }), @int.asm_arith_tac)
  let t6159 = @term_syntax.parse_term("0")
  let t6177 = @tactics.then_tac(@tactics.use_then("bound", fn(x6161 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6160 : @kernel.Thm) => @bool.spec(t6159, x6160))(x6161))
  }), @int.asm_arith_tac)
  let t6178 = @list.List([@tactics.use_then("ordered", (x6153 : @kernel.Thm) => @tactics.accept_tac(x6153)), t6177, t6176, t6175, t6174, t6173])
  let t6198 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6178), t6197])
  let t6149 = @term_syntax.parse_term("(x : Real)")
  let t6150 = @term_syntax.parse_term("(q : (Num) -> Num)((d : Num))")
  let t6151 = @term_syntax.parse_term("(q : (Num) -> Num)(0)")
  let t6152 = @term_syntax.parse_term("(n : Num)")
  let t6199 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : (Num) -> Real)"), t6152, t6151, t6150, t6149]), thm_store.get("REAL_INTERVAL_ADJACENT_INTERSECTION"))), @tactics.ants_tac), t6198), @tactics.all_tac])
  let t6147 = @theorems.destruct_tac("@h. hbound endpoint")
  let t6148 = @tactics.subgoal_then(@term_syntax.parse_term("∃ h : Num, h < (n : Num) && (x : Real) == (z : (Num) -> Real)(h)"), t6147)
  let t6146 = @list.List([@tactics.use_then("periodd", fn(x6139 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x6139
    let t6144 = @simp.rewrite_rule(@list.List([th_2]))
    @tactics.use_then("visit", fn(x6145 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.accept_tac)(t6144(x6145))
    })
  }), @tactics.all_tac])
  let t6138 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Real), real_interval([((z : (Num) -> Real)((q : (Num) -> Num)((d : Num))), z(q(d) + 1))]))"), (x6135 : @kernel.Thm) => @tactics.label_tac("return", x6135))
  let t6130 = @term_syntax.parse_term("(d : Num)")
  let t6133 = @list.List([@tactics.then_tac(@tactics.use_then("itinerary", fn(x6132 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x6131 : @kernel.Thm) => @bool.spec(t6130, x6131))(x6132))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t6129 = @tactics.subgoal_then(@term_syntax.parse_term("IN(ITER((d : Num), (f : (Real) -> Real), (x : Real)), real_interval([((z : (Num) -> Real)((q : (Num) -> Num)(d)), z(q(d) + 1))]))"), (x6126 : @kernel.Thm) => @tactics.label_tac("visit", x6126))
  let t6122 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_PERIODIC"))
  let t6120 = @simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))
  let t6124 = @list.List([@tactics.use_then("minimal", fn(x6123 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x6121 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.accept_tac)(t6120(x6121))
    })(t6122(x6123))
  }), @tactics.all_tac])
  let t6116 = @tactics.subgoal_then(@term_syntax.parse_term("ITER((d : Num), (f : (Real) -> Real), (x : Real)) == x"), (x6113 : @kernel.Thm) => @tactics.label_tac("periodd", x6113))
  let t6109 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t6111 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x6110 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6109(x6110))
  }), @int.arith_tac), @int.asm_arith_tac])), @tactics.all_tac])
  let t6105 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (d : Num) && d < (k : Num)"), @tactics.strip_assume_tac)
  let t6104 = @simp.asm_rewrite_tac(@list.List([]))
  let t6224 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(d : Num) == (k : Num)")), t6104), t6105), t6111), t6116), t6124), t6129), t6133), t6138), t6146), t6148), t6199), t6204), t6212), t6217), t6222), t6223), @tactics.all_tac])
  let t6103 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) == (k : Num)"), (x6100 : @kernel.Thm) => @tactics.subst_all_tac(x6100))
  let t6097 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t6099 = @list.List([@tactics.then_tac(@tactics.use_then("divides", fn(x6098 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6097(x6098))
  }), @int.asm_arith_tac), @tactics.all_tac])
  let t6093 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) <= (k : Num)"), (x6090 : @kernel.Thm) => @tactics.assume_tac(x6090))
  let t6088 = @theorems.intro_tac("@d. divides minimal")
  let t6089 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")])), t6088])
  let t6085 = @term_syntax.parse_term("(k : Num)")
  let t6086 = @term_syntax.parse_term("(x : Real)")
  let t6087 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6086, t6085]), thm_store.get("PERIODIC_POINT_IMP_MINIMAL_PERIOD")))
  let t6083 = @theorems.intro_tac("@x. initial periodk itinerary")
  let t6078 = @tactics.use_then("closed", fn(x6076 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6076
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t6079 = @tactics.use_then("closed", fn(x6074 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6074
    @simp.rewrite_tac(@list.List([th]))
  })
  let t6064 = @simp.asm_rewrite_tac(@list.List([]))
  let t6065 = @tactics.then_tac(@tactics.use_then("covers", @tactics.match_mp_tac), t6064)
  let t6066 = @simp.asm_rewrite_tac(@list.List([]))
  let t6067 = @simp.asm_rewrite_tac(@list.List([]))
  let t6068 = @simp.asm_rewrite_tac(@list.List([]))
  let t6069 = @simp.asm_rewrite_tac(@list.List([]))
  let t6061 = @term_syntax.parse_term("SUC((i : Num))")
  let t6070 = @tactics.then_tac(@tactics.use_then("bound", fn(x6063 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6062 : @kernel.Thm) => @bool.spec(t6061, x6062))(x6063))
  }), @int.asm_arith_tac)
  let t6055 = @term_syntax.parse_term("(i : Num)")
  let t6071 = @tactics.then_tac(@tactics.use_then("bound", fn(x6057 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6056 : @kernel.Thm) => @bool.spec(t6055, x6056))(x6057))
  }), @int.asm_arith_tac)
  let t6072 = @tactics.use_then("ordered", (x6049 : @kernel.Thm) => @tactics.accept_tac(x6049))
  let t6073 = @list.List([@tactics.use_then("continuous", (x6046 : @kernel.Thm) => @tactics.accept_tac(x6046)), t6072, t6071, t6070, t6069, t6068, t6067, t6066, t6065])
  let t6045 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6039 = @term_syntax.parse_term("(q : (Num) -> Num)(SUC((i : Num)))")
  let t6040 = @term_syntax.parse_term("(q : (Num) -> Num)((i : Num))")
  let t6041 = @term_syntax.parse_term("(n : Num)")
  let t6042 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6043 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6044 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6043, t6042, t6041, t6040, t6039]), thm_store.get("REAL_INTERVAL_ORDERED_COVER")))
  let t6033 = @term_syntax.parse_term("(i : Num)")
  let t6036 = @tactics.use_then("bound", fn(x6035 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6034 : @kernel.Thm) => @bool.spec(t6033, x6034))(x6035))
  })
  let t6037 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("transition", @tactics.match_mp_tac), t6036), @int.asm_arith_tac)
  let t6026 = @term_syntax.parse_term("(i : Num)")
  let t6029 = @tactics.use_then("bound", fn(x6028 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6027 : @kernel.Thm) => @bool.spec(t6026, x6027))(x6028))
  })
  let t6038 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("transition", @tactics.match_mp_tac), t6029), @int.asm_arith_tac), t6037])), @tactics.all_tac])
  let t6022 = @tactics.subgoal_then(@term_syntax.parse_term("((p : (Num) -> Num)((q : (Num) -> Num)((i : Num))) < (n : Num) && (f : (Real) -> Real)((z : (Num) -> Real)(q(i))) == z(p(q(i)))) && p(q(i) + 1) < n && f(z(q(i) + 1)) == z(p(q(i) + 1))"), @tactics.strip_assume_tac)
  let t6080 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t6022), t6038), t6044), t6045), t6073)
  let t6018 = @term_syntax.parse_term("(i : Num)")
  let t6021 = @list.List([@int.arith_tac, @tactics.then_tac(@tactics.use_then("bound", fn(x6020 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6019 : @kernel.Thm) => @bool.spec(t6018, x6019))(x6020))
  }), @int.asm_arith_tac)])
  let t6014 = @tactics.use_then("ordered", @tactics.match_mp_tac)
  let t6013 = @tactics.match_mp_tac(@realarith.thm("REAL_LT_IMP_LE"))
  let t6081 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t6013), t6014), @tactics.conj_tac), t6021)
  let t6082 = @list.List([@tactics.use_then("continuous", (x6010 : @kernel.Thm) => @tactics.accept_tac(x6010)), t6081, t6080, t6079, t6078])
  let t6084 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6082), t6083])
  let t6006 = @term_syntax.parse_term("(i : Num) => (z : (Num) -> Real)((q : (Num) -> Num)(i) + 1)")
  let t6007 = @term_syntax.parse_term("(i : Num) => (z : (Num) -> Real)((q : (Num) -> Num)(i))")
  let t6008 = @term_syntax.parse_term("(k : Num)")
  let t6009 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6008, t6007, t6006]), thm_store.get("REAL_INTERVAL_COVER_CYCLE"))))
  let t6005 = @theorems.intro_tac(("continuous ordered transition oldminimal positive " + "nonmultiple bound closed first covers"))
  let t6230 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6005), t6009), @tactics.ants_tac), t6084), t6087), @tactics.ants_tac), t6089), t6093), t6099), t6103), t6224), t6225), t6229)
  thm_store.set("REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE_NONMULTIPLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, ∀ n : Num, ∀ k : Num, ∀ q : (Num) -> Num, real_continuous_on(f, UNIV) && (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) && (∀ i : Num, i < n → minimal_period(f, n, z(i))) && 0 < k && !divides(n, k) && (∀ r : Num, r <= k → q(r) + 1 < n) && q(0) == q(k) && (∀ r : Num, 0 < r && r < k → !(q(r) == q(0))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))) → (∃ x : Real, minimal_period(f, k, x))"), t6230))
}

///|
/// REAL_INTERVAL_ORDERED_SIMPLE_CYCLE
fn step_94() -> Unit raise {
  let t6281 = @tactics.use_then("covers", (x6278 : @kernel.Thm) => @tactics.accept_tac(x6278))
  let t6277 = @meson.asm_meson_tac(@list.List([]))
  let t6272 = @term_syntax.parse_term("(i : Num)")
  let t6273 = @list.List([@term_syntax.parse_term("0"), t6272])
  let t6276 = @tactics.use_then("distinct", fn(x6275 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6274 : @kernel.Thm) => @bool.specl(t6273, x6274))(x6275))
  })
  let t6268 = @tactics.disch_then((x6265 : @kernel.Thm) => @tactics.label_tac("same", x6265))
  let t6263 = @theorems.intro_tac("ipos ik")
  let t6282 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t6263), t6268), t6276), t6277)
  let t6283 = @tactics.use_then("closed", (x6260 : @kernel.Thm) => @tactics.accept_tac(x6260))
  let t6284 = @tactics.use_then("bound", (x6257 : @kernel.Thm) => @tactics.accept_tac(x6257))
  let t6285 = @tactics.use_then("short", (x6254 : @kernel.Thm) => @tactics.accept_tac(x6254))
  let t6286 = @tactics.use_then("positive", (x6251 : @kernel.Thm) => @tactics.accept_tac(x6251))
  let t6287 = @tactics.use_then("oldminimal", (x6248 : @kernel.Thm) => @tactics.accept_tac(x6248))
  let t6288 = @tactics.use_then("transition", (x6245 : @kernel.Thm) => @tactics.accept_tac(x6245))
  let t6289 = @tactics.use_then("ordered", (x6242 : @kernel.Thm) => @tactics.accept_tac(x6242))
  let t6290 = @list.List([@tactics.use_then("continuous", (x6239 : @kernel.Thm) => @tactics.accept_tac(x6239)), t6289, t6288, t6287, t6286, t6285, t6284, t6283, t6282, t6281])
  let t6238 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6232 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t6233 = @term_syntax.parse_term("(k : Num)")
  let t6234 = @term_syntax.parse_term("(n : Num)")
  let t6235 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6236 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6237 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6236, t6235, t6234, t6233, t6232]), thm_store.get("REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE")))
  let t6231 = @theorems.intro_tac(("continuous ordered transition oldminimal positive short " + "bound closed distinct covers"))
  let t6291 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6231), t6237), t6238), t6290)
  thm_store.set("REAL_INTERVAL_ORDERED_SIMPLE_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, ∀ n : Num, ∀ k : Num, ∀ q : (Num) -> Num, real_continuous_on(f, UNIV) && (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) && (∀ i : Num, i < n → minimal_period(f, n, z(i))) && 0 < k && k < n && (∀ r : Num, r <= k → q(r) + 1 < n) && q(0) == q(k) && (∀ r : Num, ∀ s : Num, r < s && s < k → !(q(r) == q(s))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))) → (∃ x : Real, minimal_period(f, k, x))"), t6291))
}

///|
/// REAL_INTERVAL_COVER_CYCLE_MINIMAL_PERIOD
fn step_95() -> Unit raise {
  let t6314 = @simp.asm_rewrite_tac(@list.List([]))
  let t6311 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("DISJOINT((s : (Real) -> Bool), (t : (Real) -> Bool)) → !(IN((x : Real), s) && IN(x, t))")))
  let t6313 = @tactics.use_then("apart", fn(x6312 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6311(x6312))
  })
  let t6306 = @simp.asm_rewrite_tac(@list.List([]))
  let t6303 = @term_syntax.parse_term("(i : Num)")
  let t6307 = @list.List([@tactics.then_tac(@tactics.use_then("separated", fn(x6305 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x6304 : @kernel.Thm) => @bool.spec(t6303, x6304))(x6305))
  }), t6306), @tactics.all_tac])
  let t6302 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(real_interval([((a : (Num) -> Real)(0), (b : (Num) -> Real)(0))]), real_interval([(a((i : Num)), b(i))]))"), (x6299 : @kernel.Thm) => @tactics.label_tac("apart", x6299))
  let t6297 = @theorems.intro_tac("ipos ilt left right")
  let t6295 = @term_syntax.parse_term("(x : Real)")
  let t6296 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t6295]))
  let t6294 = @simp.asm_rewrite_tac(@list.List([]))
  let t6293 = @tactics.match_mp_tac(thm_store.get("REAL_INTERVAL_COVER_CYCLE_MINIMAL_PERIOD_GEN"))
  let t6292 = @theorems.intro_tac(("continuous positive endpoints covers closedleft closedright " + "separated"))
  let t6315 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6292), t6293), t6294), t6296), t6297), t6302), t6307), t6313), t6314)
  thm_store.set("REAL_INTERVAL_COVER_CYCLE_MINIMAL_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ a : (Num) -> Real, ∀ b : (Num) -> Real, real_continuous_on(f, UNIV) && 0 < n && (∀ i : Num, i <= n → a(i) <= b(i)) && (∀ i : Num, i < n → SUBSET(real_interval([(a(SUC(i)), b(SUC(i)))]), IMAGE(f, real_interval([(a(i), b(i))])))) && a(n) == a(0) && b(n) == b(0) && (∀ i : Num, 0 < i && i < n → DISJOINT(real_interval([(a(0), b(0))]), real_interval([(a(i), b(i))]))) → (∃ x : Real, minimal_period(f, n, x) && (∀ i : Num, i <= n → IN(ITER(i, f, x), real_interval([(a(i), b(i))]))))"), t6315))
}

///|
/// ODD_PERIOD_ORDERED_SIMPLE_CYCLE
fn step_96() -> Unit raise {
  let t6388 = @simp.asm_rewrite_tac(@list.List([]))
  let t6384 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t6385 = @term_syntax.parse_term("(k : Num)")
  let t6386 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6387 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(z : (Num) -> Real)"), t6386, t6385, t6384]))
  let t6379 = @theorems.intro_tac(("@k q. length short pathbound closed lower upper self " + "distinct chordless nobase path"))
  let t6380 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6379])
  let t6377 = @term_syntax.parse_term("(n : Num)")
  let t6378 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t6377]), thm_store.get("FINITE_ODD_CYCLIC_SHORTEST_CYCLE")))
  let t6373 = @simp.asm_rewrite_tac(@list.List([]))
  let t6372 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t6371 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t6374 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("enum", fn(x6369 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6369
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  }), t6371), t6372), t6373)
  let t6375 = @list.List([@tactics.use_then("minimal", (x6366 : @kernel.Thm) => @tactics.accept_tac(x6366)), t6374])
  let t6362 = @term_syntax.parse_term("(z : (Num) -> Real)((i : Num))")
  let t6363 = @term_syntax.parse_term("(x : Real)")
  let t6364 = @term_syntax.parse_term("(n : Num)")
  let t6365 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6364, t6363, t6362]), thm_store.get("MINIMAL_PERIOD_ORBIT_MINIMAL")))
  let t6376 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t6365), @tactics.conj_tac), t6375), @tactics.all_tac])
  let t6361 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i < (n : Num) → minimal_period((f : (Real) -> Real), n, (z : (Num) -> Real)(i))"), (x6358 : @kernel.Thm) => @tactics.label_tac("oldminimal", x6358))
  let t6353 = @simp.asm_rewrite_tac(@list.List([]))
  let t6354 = @tactics.then_tac(@tactics.use_then("pminimal", @tactics.match_mp_tac), t6353)
  let t6351 = @simp.simp_tac(@list.List([]))
  let t6352 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6351])
  let t6348 = @term_syntax.parse_term("(i : Num)")
  let t6355 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("transition", fn(x6350 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6349 : @kernel.Thm) => @bool.spec(t6348, x6349))(x6350))
  }), @tactics.ants_tac), t6352), t6354])
  let t6356 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), @tactics.conj_tac), t6355), @tactics.all_tac])
  let t6344 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i < (n : Num) → (p : (Num) -> Num)(i) < n && minimal_period(p, n, i)"), (x6341 : @kernel.Thm) => @tactics.label_tac("cycle", x6341))
  let t6338 = @simp.asm_rewrite_tac(@list.List([]))
  let t6334 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6335 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6336 = @term_syntax.parse_term("(x : Real)")
  let t6337 = @term_syntax.parse_term("(n : Num)")
  let t6339 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6337, t6336, t6335, t6334]), thm_store.get("MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION_MINIMAL"))), t6338), @tactics.all_tac])
  let t6333 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i < (n : Num) → minimal_period((p : (Num) -> Num), n, i)"), (x6330 : @kernel.Thm) => @tactics.label_tac("pminimal", x6330))
  let t6327 = @theorems.intro_tac("@p. transition")
  let t6328 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6327])
  let t6323 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6324 = @term_syntax.parse_term("(x : Real)")
  let t6325 = @term_syntax.parse_term("(n : Num)")
  let t6326 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6325, t6324, t6323]), thm_store.get("MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION")))
  let t6322 = @theorems.intro_tac("@z. ordered enum")
  let t6320 = @kernel.assume_rule(@term_syntax.parse_term("minimal_period((f : (Real) -> Real), (n : Num), (x : Real))"))
  let t6318 = @term_syntax.parse_term("(x : Real)")
  let t6319 = @term_syntax.parse_term("(n : Num)")
  let t6321 = @tactics.mp_tac(@drule.match_mp(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6319, t6318]), thm_store.get("MINIMAL_PERIOD_ORDERED_ORBIT")))(t6320))
  let t6317 = @theorems.intro_tac("odd nontrivial @x. minimal")
  let t6316 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t6389 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6316), t6317), t6321), t6322), t6326), @tactics.ants_tac), t6328), t6333), t6339), t6344), t6356), t6361), t6376), t6378), @tactics.ants_tac), t6380), t6387), t6388)
  thm_store.set("ODD_PERIOD_ORDERED_SIMPLE_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ODD(n) && 2 < n && has_period(f, n) → (∃ z : (Num) -> Real, ∃ p : (Num) -> Num, ∃ k : Num, ∃ q : (Num) -> Num, (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) && (∀ i : Num, i < n → minimal_period(f, n, z(i))) && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) && 1 < k && k < n && (∀ r : Num, r <= k → q(r) + 1 < n) && q(0) == q(k) && p(q(0) + 1) <= q(0) && q(0) + 1 <= p(q(0)) && adjacent_interval_cover(p, q(0), q(0)) && (∀ r : Num, ∀ s : Num, r < s && s < k → !(q(r) == q(s))) && (∀ r : Num, ∀ s : Num, r + 1 < s && s < k → !adjacent_interval_cover(p, q(r), q(s))) && (∀ r : Num, 0 < r && r + 1 < k → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < k → adjacent_interval_cover(p, q(r), q(SUC(r)))))"), t6389))
}

///|
/// ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD
fn step_97() -> Unit raise {
  let t6443 = @tactics.use_then("minimal", (x6440 : @kernel.Thm) => @tactics.accept_tac(x6440))
  let t6439 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t6438 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t6436 = @theorems.intro_tac("@x. minimal")
  let t6427 = @simp.asm_rewrite_tac(@list.List([]))
  let t6428 = @simp.asm_rewrite_tac(@list.List([]))
  let t6429 = @simp.asm_rewrite_tac(@list.List([]))
  let t6430 = @simp.asm_rewrite_tac(@list.List([]))
  let t6431 = @tactics.use_then("nonmultiple", (x6424 : @kernel.Thm) => @tactics.accept_tac(x6424))
  let t6432 = @simp.asm_rewrite_tac(@list.List([]))
  let t6433 = @simp.asm_rewrite_tac(@list.List([]))
  let t6434 = @simp.asm_rewrite_tac(@list.List([]))
  let t6435 = @list.List([@tactics.use_then("continuous", (x6421 : @kernel.Thm) => @tactics.accept_tac(x6421)), t6434, t6433, t6432, @int.asm_arith_tac, t6431, t6430, t6429, t6428, t6427])
  let t6437 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6435), t6436])
  let t6415 = @term_syntax.parse_term("(r : (Num) -> Num)")
  let t6416 = @term_syntax.parse_term("(m : Num)")
  let t6417 = @term_syntax.parse_term("(n : Num)")
  let t6418 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6419 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6420 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6419, t6418, t6417, t6416, t6415]), thm_store.get("REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE_NONMULTIPLE")))
  let t6414 = @tactics.use_then("target", fn(x6412 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6412
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th])))
  })
  let t6411 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) + ((m : Num) - k) == m"), (x6408 : @kernel.Thm) => @tactics.label_tac("target", x6408))
  let t6405 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t6406 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t6405])
  let t6400 = @term_syntax.parse_term("(m : Num) - (k : Num)")
  let t6401 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t6402 = @term_syntax.parse_term("(k : Num)")
  let t6403 = @term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num))")
  let t6404 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i + 1 < (n : Num)"), t6403, t6402, t6401, t6400]), thm_store.get("PATH_SIMPLE_CYCLE_WAITS"))))
  let t6399 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) < (m : Num)"), (x6396 : @kernel.Thm) => @tactics.label_tac("klt", x6396))
  let t6393 = @theorems.intro_tac(("@z p k q. ordered transition oldminimal pcycle length short " + "pathbound closed lower upper self distinct chordless nobase path"))
  let t6394 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6393])
  let t6391 = @term_syntax.parse_term("(n : Num)")
  let t6392 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6391]), thm_store.get("ODD_PERIOD_ORDERED_SIMPLE_CYCLE")))
  let t6390 = @theorems.intro_tac("continuous odd nontrivial period larger nonmultiple")
  let t6444 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6390), t6392), @tactics.ants_tac), t6394), t6399), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t6404), @tactics.ants_tac), t6406), t6411), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t6414), t6420), @tactics.ants_tac), t6437), t6438), t6439), t6443)
  thm_store.set("ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ m : Num, real_continuous_on(f, UNIV) && ODD(n) && 2 < n && has_period(f, n) && n < m && !divides(n, m) → has_period(f, m)"), t6444))
}

///|
/// ODD_PERIOD_IMP_LARGER_PERIOD
fn step_98() -> Unit raise {
  let t6533 = @simp.asm_rewrite_tac(@list.List([]))
  let t6530 = @term_syntax.parse_term("(m : Num)")
  let t6531 = @term_syntax.parse_term("(m : Num) - 2")
  let t6532 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6531, t6530]), thm_store.get("ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD")))
  let t6528 = @simp.asm_rewrite_tac(@list.List([]))
  let t6526 = @term_syntax.parse_term("(m : Num) - 2")
  let t6527 = @term_syntax.parse_term("(n : Num)")
  let t6529 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6527, t6526]), thm_store.get("ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD"))), t6528), @int.asm_arith_tac), @tactics.all_tac])
  let t6525 = @tactics.subgoal_then(@term_syntax.parse_term("has_period((f : (Real) -> Real), (m : Num) - 2)"), (x6522 : @kernel.Thm) => @tactics.label_tac("nearperiod", x6522))
  let t6519 = @term_syntax.parse_term("2")
  let t6520 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t6519]), thm_store.get("SUB_NOT_DIVIDES"))), @int.asm_arith_tac), @tactics.all_tac])
  let t6518 = @tactics.subgoal_then(@term_syntax.parse_term("!divides((m : Num) - 2, m)"), (x6515 : @kernel.Thm) => @tactics.label_tac("newnonmultiple", x6515))
  let t6512 = @simp.asm_rewrite_tac(@list.List([]))
  let t6510 = @term_syntax.parse_term("2")
  let t6511 = @term_syntax.parse_term("(m : Num)")
  let t6513 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num)"), t6511, t6510]), thm_store.get("DIVIDES_NOT_SUB"))), t6512), @int.asm_arith_tac), @tactics.all_tac])
  let t6509 = @tactics.subgoal_then(@term_syntax.parse_term("!divides((n : Num), (m : Num) - 2)"), (x6506 : @kernel.Thm) => @tactics.label_tac("oldnonmultiple", x6506))
  let t6504 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("ODD_SUB"), @arith.thm("ODD")])), @int.asm_arith_tac), @tactics.all_tac])
  let t6503 = @tactics.subgoal_then(@term_syntax.parse_term("ODD((m : Num) - 2)"), (x6500 : @kernel.Thm) => @tactics.label_tac("nearodd", x6500))
  let t6498 = @list.List([@simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_EVEN"))])), @tactics.all_tac])
  let t6534 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("ODD((m : Num))"), (x6495 : @kernel.Thm) => @tactics.label_tac("modd", x6495)), t6498), t6503), t6504), t6509), t6513), t6518), t6520), t6525), t6529), t6532), t6533), @int.asm_arith_tac)
  let t6493 = @simp.asm_rewrite_tac(@list.List([]))
  let t6490 = @term_syntax.parse_term("(m : Num)")
  let t6491 = @term_syntax.parse_term("(m : Num) - 1")
  let t6492 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6491, t6490]), thm_store.get("ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD")))
  let t6488 = @simp.asm_rewrite_tac(@list.List([]))
  let t6486 = @term_syntax.parse_term("(m : Num) - 1")
  let t6487 = @term_syntax.parse_term("(n : Num)")
  let t6489 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6487, t6486]), thm_store.get("ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD"))), t6488), @int.asm_arith_tac), @tactics.all_tac])
  let t6485 = @tactics.subgoal_then(@term_syntax.parse_term("has_period((f : (Real) -> Real), (m : Num) - 1)"), (x6482 : @kernel.Thm) => @tactics.label_tac("nearperiod", x6482))
  let t6479 = @term_syntax.parse_term("1")
  let t6480 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t6479]), thm_store.get("SUB_NOT_DIVIDES"))), @int.asm_arith_tac), @tactics.all_tac])
  let t6478 = @tactics.subgoal_then(@term_syntax.parse_term("!divides((m : Num) - 1, m)"), (x6475 : @kernel.Thm) => @tactics.label_tac("newnonmultiple", x6475))
  let t6472 = @simp.asm_rewrite_tac(@list.List([]))
  let t6470 = @term_syntax.parse_term("1")
  let t6471 = @term_syntax.parse_term("(m : Num)")
  let t6473 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num)"), t6471, t6470]), thm_store.get("DIVIDES_NOT_SUB"))), t6472), @int.asm_arith_tac), @tactics.all_tac])
  let t6469 = @tactics.subgoal_then(@term_syntax.parse_term("!divides((n : Num), (m : Num) - 1)"), (x6466 : @kernel.Thm) => @tactics.label_tac("oldnonmultiple", x6466))
  let t6464 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("ODD_SUB"), @equal.gsym(@arith.thm("NOT_EVEN")), @arith.thm("ODD")])), @int.asm_arith_tac), @tactics.all_tac])
  let t6535 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("ODD((m : Num) - 1)"), (x6461 : @kernel.Thm) => @tactics.label_tac("nearodd", x6461)), t6464), t6469), t6473), t6478), t6480), t6485), t6489), t6492), t6493), @int.asm_arith_tac), t6534])
  let t6459 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((m : Num))"))
  let t6457 = @simp.asm_rewrite_tac(@list.List([]))
  let t6456 = @term_syntax.parse_term("(n : Num)")
  let t6458 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(m : Num)"), t6456]), @prime.thm("DIVIDES_CASES"))), t6457), @int.asm_arith_tac), @tactics.all_tac])
  let t6455 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (n : Num) <= (m : Num)"), (x6452 : @kernel.Thm) => @tactics.label_tac("double", x6452))
  let t6449 = @simp.asm_rewrite_tac(@list.List([]))
  let t6447 = @term_syntax.parse_term("(m : Num)")
  let t6448 = @term_syntax.parse_term("(n : Num)")
  let t6450 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6448, t6447]), thm_store.get("ODD_PERIOD_IMP_LARGER_NONMULTIPLE_PERIOD"))), t6449)])
  let t6446 = @class.asm_cases_tac(@term_syntax.parse_term("divides((n : Num), (m : Num))"))
  let t6445 = @theorems.intro_tac("continuous odd nontrivial period larger")
  let t6536 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6445), t6446), t6450), t6455), t6458), t6459), t6535)
  thm_store.set("ODD_PERIOD_IMP_LARGER_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ m : Num, real_continuous_on(f, UNIV) && ODD(n) && 2 < n && has_period(f, n) && n < m → has_period(f, m)"), t6536))
}

///|
/// LEAST_ODD_PERIOD_ORDERED_CYCLE
fn step_99() -> Unit raise {
  let t6665 = @simp.asm_rewrite_tac(@list.List([]))
  let t6662 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t6663 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6664 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(z : (Num) -> Real)"), t6663, t6662]))
  let t6658 = @tactics.use_then("klength", fn(x6656 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6656
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th])))
  })
  let t6653 = @tactics.disch_then(fn(x6649 : @kernel.Thm) -> @tactics.Tactic {
    let nth_1 = x6649
    @tactics.use_then("waitperiod", fn(x6651 : @kernel.Thm) -> @tactics.Tactic raise {
      let pth_1 = x6651
      @tactics.contr_tac(@bool.mp(@bool.not_elim(nth_1), pth_1))
    })
  })
  let t6647 = @tactics.use_then("waitshort", (x6644 : @kernel.Thm) => @tactics.accept_tac(x6644))
  let t6648 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.thm("ODD_ADD"), @calc_num.thm("ARITH")])), @int.asm_arith_tac, t6647])
  let t6654 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6648), t6653])
  let t6640 = @term_syntax.parse_term("(k : Num) + 1")
  let t6643 = @tactics.use_then("least", fn(x6642 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6641 : @kernel.Thm) => @bool.spec(t6640, x6641))(x6642))
  })
  let t6635 = @tactics.use_then("waitminimal", (x6632 : @kernel.Thm) => @tactics.accept_tac(x6632))
  let t6631 = @tactics.exists_tac(@term_syntax.parse_term("(w : Real)"))
  let t6636 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_period")])), t6631), t6635), @tactics.all_tac])
  let t6630 = @tactics.subgoal_then(@term_syntax.parse_term("has_period((f : (Real) -> Real), (k : Num) + 1)"), (x6627 : @kernel.Thm) => @tactics.label_tac("waitperiod", x6627))
  let t6624 = @theorems.intro_tac("@w. waitminimal")
  let t6615 = @simp.asm_rewrite_tac(@list.List([]))
  let t6616 = @simp.asm_rewrite_tac(@list.List([]))
  let t6617 = @simp.asm_rewrite_tac(@list.List([]))
  let t6618 = @simp.asm_rewrite_tac(@list.List([]))
  let t6619 = @tactics.use_then("waitshort", (x6612 : @kernel.Thm) => @tactics.accept_tac(x6612))
  let t6620 = @simp.asm_rewrite_tac(@list.List([]))
  let t6621 = @simp.asm_rewrite_tac(@list.List([]))
  let t6622 = @simp.asm_rewrite_tac(@list.List([]))
  let t6623 = @list.List([@tactics.use_then("continuous", (x6609 : @kernel.Thm) => @tactics.accept_tac(x6609)), t6622, t6621, t6620, @int.arith_tac, t6619, t6618, t6617, t6616, t6615])
  let t6625 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6623), t6624])
  let t6603 = @term_syntax.parse_term("(r : (Num) -> Num)")
  let t6604 = @term_syntax.parse_term("(k : Num) + 1")
  let t6605 = @term_syntax.parse_term("(n : Num)")
  let t6606 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6607 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6608 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6607, t6606, t6605, t6604, t6603]), thm_store.get("REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE")))
  let t6601 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t6602 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6601])
  let t6597 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t6598 = @term_syntax.parse_term("(k : Num)")
  let t6599 = @term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num))")
  let t6600 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i + 1 < (n : Num)"), t6599, t6598, t6597]), thm_store.get("PATH_SIMPLE_CYCLE_WAIT"))))
  let t6596 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) + 1 < (n : Num)"), (x6593 : @kernel.Thm) => @tactics.label_tac("waitshort", x6593))
  let t6591 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) + 1 == (n : Num)"))
  let t6588 = @tactics.disch_then(fn(x6584 : @kernel.Thm) -> @tactics.Tactic {
    let nth = x6584
    @tactics.use_then("kperiod", fn(x6586 : @kernel.Thm) -> @tactics.Tactic raise {
      let pth = x6586
      @tactics.contr_tac(@bool.mp(@bool.not_elim(nth), pth))
    })
  })
  let t6589 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6588])
  let t6581 = @term_syntax.parse_term("(k : Num)")
  let t6590 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("least", fn(x6583 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6582 : @kernel.Thm) => @bool.spec(t6581, x6582))(x6583))
  }), @tactics.ants_tac), t6589), @tactics.all_tac])
  let t6655 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("ODD((k : Num))")), t6590), t6591), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t6596), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t6600), @tactics.ants_tac), t6602), t6608), @tactics.ants_tac), t6625), t6630), t6636), t6643), @tactics.ants_tac), t6654), @tactics.all_tac])
  let t6577 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) == (n : Num) - 1"), (x6574 : @kernel.Thm) => @tactics.label_tac("klength", x6574))
  let t6571 = @tactics.use_then("kminimal", (x6568 : @kernel.Thm) => @tactics.accept_tac(x6568))
  let t6567 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t6572 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_period")])), t6567), t6571), @tactics.all_tac])
  let t6566 = @tactics.subgoal_then(@term_syntax.parse_term("has_period((f : (Real) -> Real), (k : Num))"), (x6563 : @kernel.Thm) => @tactics.label_tac("kperiod", x6563))
  let t6560 = @theorems.intro_tac("@y. kminimal")
  let t6551 = @simp.asm_rewrite_tac(@list.List([]))
  let t6552 = @simp.asm_rewrite_tac(@list.List([]))
  let t6553 = @simp.asm_rewrite_tac(@list.List([]))
  let t6554 = @simp.asm_rewrite_tac(@list.List([]))
  let t6555 = @simp.asm_rewrite_tac(@list.List([]))
  let t6556 = @simp.asm_rewrite_tac(@list.List([]))
  let t6557 = @simp.asm_rewrite_tac(@list.List([]))
  let t6558 = @simp.asm_rewrite_tac(@list.List([]))
  let t6559 = @list.List([@tactics.use_then("continuous", (x6548 : @kernel.Thm) => @tactics.accept_tac(x6548)), t6558, t6557, t6556, @int.asm_arith_tac, t6555, t6554, t6553, t6552, t6551])
  let t6561 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6559), t6560])
  let t6542 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t6543 = @term_syntax.parse_term("(k : Num)")
  let t6544 = @term_syntax.parse_term("(n : Num)")
  let t6545 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6546 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6547 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6546, t6545, t6544, t6543, t6542]), thm_store.get("REAL_INTERVAL_ORDERED_SIMPLE_CYCLE")))
  let t6540 = @theorems.intro_tac(("@z p k q. ordered transition oldminimal pcycle length short " + "pathbound closed lower upper self distinct chordless nobase path"))
  let t6541 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6540])
  let t6538 = @term_syntax.parse_term("(n : Num)")
  let t6539 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6538]), thm_store.get("ODD_PERIOD_ORDERED_SIMPLE_CYCLE")))
  let t6537 = @theorems.intro_tac("continuous odd nontrivial period least")
  let t6666 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6537), t6539), @tactics.ants_tac), t6541), t6547), @tactics.ants_tac), t6561), t6566), t6572), t6577), t6655), t6658), t6664), t6665)
  thm_store.set("LEAST_ODD_PERIOD_ORDERED_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, real_continuous_on(f, UNIV) && ODD(n) && 2 < n && has_period(f, n) && (∀ m : Num, ODD(m) && 1 < m && m < n → !has_period(f, m)) → (∃ z : (Num) -> Real, ∃ p : (Num) -> Num, ∃ q : (Num) -> Num, (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) && (∀ i : Num, i < n → minimal_period(f, n, z(i))) && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)) && (∀ r : Num, r <= n - 1 → q(r) + 1 < n) && q(0) == q(n - 1) && p(q(0) + 1) <= q(0) && q(0) + 1 <= p(q(0)) && adjacent_interval_cover(p, q(0), q(0)) && (∀ r : Num, ∀ s : Num, r < s && s < n - 1 → !(q(r) == q(s))) && (∀ r : Num, ∀ s : Num, r + 1 < s && s < n - 1 → !adjacent_interval_cover(p, q(r), q(s))) && (∀ r : Num, 0 < r && r + 1 < n - 1 → !adjacent_interval_cover(p, q(r), q(0))) && (∀ r : Num, r < n - 1 → adjacent_interval_cover(p, q(r), q(SUC(r)))))"), t6666))
}

///|
/// HAS_PERIOD_ORDERED_CYCLE
fn step_100() -> Unit raise {
  let t6738 = @tactics.use_then("ibound", (x6735 : @kernel.Thm) => @tactics.accept_tac(x6735))
  let t6739 = @tactics.then_tac(@tactics.use_then("pminimal", @tactics.match_mp_tac), t6738)
  let t6733 = @simp.simp_tac(@list.List([]))
  let t6734 = @list.List([@tactics.use_then("ibound", (x6730 : @kernel.Thm) => @tactics.accept_tac(x6730)), t6733])
  let t6727 = @term_syntax.parse_term("(i : Num)")
  let t6740 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.use_then("transition", fn(x6729 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6728 : @kernel.Thm) => @bool.spec(t6727, x6728))(x6729))
  }), @tactics.ants_tac), t6734), t6739])
  let t6723 = @tactics.disch_then((x6720 : @kernel.Thm) => @tactics.label_tac("ibound", x6720))
  let t6741 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t6723), @tactics.conj_tac), t6740)
  let t6718 = @simp.asm_rewrite_tac(@list.List([]))
  let t6717 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t6716 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t6715 = @tactics.use_then("orbit", fn(x6713 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6713
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t6712 = @simp.asm_rewrite_tac(@list.List([]))
  let t6708 = @term_syntax.parse_term("(z : (Num) -> Real)((i : Num))")
  let t6709 = @term_syntax.parse_term("(x : Real)")
  let t6710 = @term_syntax.parse_term("(n : Num)")
  let t6711 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6710, t6709, t6708]), thm_store.get("MINIMAL_PERIOD_ORBIT_MINIMAL")))
  let t6707 = @tactics.disch_then((x6704 : @kernel.Thm) => @tactics.label_tac("ibound", x6704))
  let t6742 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t6707), t6711), t6712), t6715), t6716), t6717), t6718)
  let t6743 = @tactics.use_then("transition", (x6700 : @kernel.Thm) => @tactics.accept_tac(x6700))
  let t6744 = @list.List([@tactics.use_then("ordered", (x6697 : @kernel.Thm) => @tactics.accept_tac(x6697)), t6743, t6742, t6741])
  let t6696 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6694 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6695 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(z : (Num) -> Real)"), t6694]))
  let t6690 = @tactics.disch_then((x6687 : @kernel.Thm) => @tactics.label_tac("pminimal", x6687))
  let t6685 = @simp.asm_rewrite_tac(@list.List([]))
  let t6680 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6681 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6682 = @term_syntax.parse_term("(x : Real)")
  let t6683 = @term_syntax.parse_term("(n : Num)")
  let t6684 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6683, t6682, t6681, t6680]), thm_store.get("MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION_MINIMAL")))
  let t6679 = @theorems.intro_tac("@p. transition")
  let t6678 = @simp.asm_rewrite_tac(@list.List([]))
  let t6674 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6675 = @term_syntax.parse_term("(x : Real)")
  let t6676 = @term_syntax.parse_term("(n : Num)")
  let t6677 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6676, t6675, t6674]), thm_store.get("MINIMAL_PERIOD_ORDERED_ORBIT_TRANSITION")))
  let t6673 = @theorems.intro_tac("@z. ordered orbit")
  let t6672 = @simp.asm_rewrite_tac(@list.List([]))
  let t6669 = @term_syntax.parse_term("(x : Real)")
  let t6670 = @term_syntax.parse_term("(n : Num)")
  let t6671 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6670, t6669]), thm_store.get("MINIMAL_PERIOD_ORDERED_ORBIT")))
  let t6668 = @theorems.intro_tac("@x. minimal")
  let t6667 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t6745 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6667), t6668), t6671), t6672), t6673), t6677), t6678), t6679), t6684), t6685), t6690), t6695), t6696), t6744)
  thm_store.set("HAS_PERIOD_ORDERED_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, has_period(f, n) → (∃ z : (Num) -> Real, ∃ p : (Num) -> Num, (∀ i : Num, ∀ j : Num, i < j && j < n → z(i) < z(j)) && (∀ i : Num, i < n → p(i) < n && f(z(i)) == z(p(i))) && (∀ i : Num, i < n → minimal_period(f, n, z(i))) && (∀ i : Num, i < n → p(i) < n && minimal_period(p, n, i)))"), t6745))
}

///|
/// FINITE_CYCLIC_4_TWO_CYCLE
fn step_101() -> Unit raise {
  let t6949 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6948 = @simp.asm_rewrite_tac(@list.List([]))
  let t6947 = @simp.asm_rewrite_tac(@list.List([thm_store.get("adjacent_interval_cover")]))
  let t6946 = @tactics.undisch_tac(@term_syntax.parse_term("(p : (Num) -> Num)(p(p(p(0)))) == 0"))
  let t6945 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : (Num) -> Num)(0) == 0)"))
  let t6944 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : (Num) -> Num)(p(0)) == 0)"))
  let t6943 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : (Num) -> Num)(p(p(0))) == 0)"))
  let t6942 = @tactics.use_then("p3cases", @tactics.repeat_tcl(@tactics.disj_cases_then)((x6939 : @kernel.Thm) => @tactics.assume_tac(x6939)))
  let t6938 = @tactics.use_then("p2cases", @tactics.repeat_tcl(@tactics.disj_cases_then)((x6935 : @kernel.Thm) => @tactics.assume_tac(x6935)))
  let t6934 = @tactics.use_then("p1cases", @tactics.repeat_tcl(@tactics.disj_cases_then)((x6931 : @kernel.Thm) => @tactics.assume_tac(x6931)))
  let t6930 = @tactics.use_then("p0cases", @tactics.repeat_tcl(@tactics.disj_cases_then)((x6927 : @kernel.Thm) => @tactics.assume_tac(x6927)))
  let t6925 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6922 = @term_syntax.parse_term("3")
  let t6926 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cycle", fn(x6924 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6923 : @kernel.Thm) => @bool.spec(t6922, x6923))(x6924))
  }), t6925), @int.arith_tac), @tactics.all_tac])
  let t6918 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(3) == 0 || p(3) == 1 || p(3) == 2 || p(3) == 3"), (x6915 : @kernel.Thm) => @tactics.label_tac("p3cases", x6915))
  let t6912 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6909 = @term_syntax.parse_term("2")
  let t6913 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cycle", fn(x6911 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6910 : @kernel.Thm) => @bool.spec(t6909, x6910))(x6911))
  }), t6912), @int.arith_tac), @tactics.all_tac])
  let t6905 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(2) == 0 || p(2) == 1 || p(2) == 2 || p(2) == 3"), (x6902 : @kernel.Thm) => @tactics.label_tac("p2cases", x6902))
  let t6899 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6896 = @term_syntax.parse_term("1")
  let t6900 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cycle", fn(x6898 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6897 : @kernel.Thm) => @bool.spec(t6896, x6897))(x6898))
  }), t6899), @int.arith_tac), @tactics.all_tac])
  let t6892 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(1) == 0 || p(1) == 1 || p(1) == 2 || p(1) == 3"), (x6889 : @kernel.Thm) => @tactics.label_tac("p1cases", x6889))
  let t6886 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6883 = @term_syntax.parse_term("0")
  let t6887 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cycle", fn(x6885 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6884 : @kernel.Thm) => @bool.spec(t6883, x6884))(x6885))
  }), t6886), @int.arith_tac), @tactics.all_tac])
  let t6879 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(0) == 0 || p(0) == 1 || p(0) == 2 || p(0) == 3"), (x6876 : @kernel.Thm) => @tactics.label_tac("p0cases", x6876))
  let t6871 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t6873 = @tactics.disch_then(fn(x6872 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6871(x6872))
  })
  let t6867 = @simp.asm_rewrite_tac(@list.List([]))
  let t6863 = @term_syntax.parse_term("3")
  let t6864 = @term_syntax.parse_term("0")
  let t6865 = @term_syntax.parse_term("4")
  let t6866 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t6865, t6864, t6863]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t6861 = @tactics.use_then("early", (x6858 : @kernel.Thm) => @tactics.accept_tac(x6858))
  let t6856 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t6857 = @calc_num.num_conv(@term_syntax.parse_term("2"))
  let t6862 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @calc_num.num_conv(@term_syntax.parse_term("3")), t6857, t6856, @iter.thm("ITER")])), t6861), @tactics.all_tac])
  let t6855 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((p : (Num) -> Num), 3, 0)"), (x6852 : @kernel.Thm) => @tactics.label_tac("earlyperiod", x6852))
  let t6874 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then((x6848 : @kernel.Thm) => @tactics.label_tac("early", x6848)), t6855), t6862), t6866), t6867), t6873), @int.arith_tac), @tactics.all_tac])
  let t6846 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : (Num) -> Num)(p(p(0))) == 0)"), (x6843 : @kernel.Thm) => @tactics.label_tac("not3", x6843))
  let t6838 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t6840 = @tactics.disch_then(fn(x6839 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6838(x6839))
  })
  let t6834 = @simp.asm_rewrite_tac(@list.List([]))
  let t6830 = @term_syntax.parse_term("2")
  let t6831 = @term_syntax.parse_term("0")
  let t6832 = @term_syntax.parse_term("4")
  let t6833 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t6832, t6831, t6830]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t6828 = @tactics.use_then("early", (x6825 : @kernel.Thm) => @tactics.accept_tac(x6825))
  let t6824 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t6829 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @calc_num.num_conv(@term_syntax.parse_term("2")), t6824, @iter.thm("ITER")])), t6828), @tactics.all_tac])
  let t6823 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((p : (Num) -> Num), 2, 0)"), (x6820 : @kernel.Thm) => @tactics.label_tac("earlyperiod", x6820))
  let t6841 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then((x6816 : @kernel.Thm) => @tactics.label_tac("early", x6816)), t6823), t6829), t6833), t6834), t6840), @int.arith_tac), @tactics.all_tac])
  let t6814 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : (Num) -> Num)(p(0)) == 0)"), (x6811 : @kernel.Thm) => @tactics.label_tac("not2", x6811))
  let t6806 = @drule.match_mp(@int.thm("DIVIDES_LE"))
  let t6808 = @tactics.disch_then(fn(x6807 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6806(x6807))
  })
  let t6802 = @simp.asm_rewrite_tac(@list.List([]))
  let t6798 = @term_syntax.parse_term("1")
  let t6799 = @term_syntax.parse_term("0")
  let t6800 = @term_syntax.parse_term("4")
  let t6801 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t6800, t6799, t6798]), thm_store.get("MINIMAL_PERIOD_DIVIDES")))
  let t6796 = @tactics.use_then("early", (x6793 : @kernel.Thm) => @tactics.accept_tac(x6793))
  let t6797 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @iter.thm("ITER_1")])), t6796), @tactics.all_tac])
  let t6792 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((p : (Num) -> Num), 1, 0)"), (x6789 : @kernel.Thm) => @tactics.label_tac("earlyperiod", x6789))
  let t6809 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then((x6785 : @kernel.Thm) => @tactics.label_tac("early", x6785)), t6792), t6797), t6801), t6802), t6808), @int.arith_tac), @tactics.all_tac])
  let t6783 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : (Num) -> Num)(0) == 0)"), (x6780 : @kernel.Thm) => @tactics.label_tac("not1", x6780))
  let t6774 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t6775 = @calc_num.num_conv(@term_syntax.parse_term("2"))
  let t6776 = @calc_num.num_conv(@term_syntax.parse_term("3"))
  let t6777 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @calc_num.num_conv(@term_syntax.parse_term("4")), t6776, t6775, t6774, @iter.thm("ITER")]))
  let t6772 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_PERIODIC"))
  let t6778 = @list.List([@tactics.then_tac(@tactics.use_then("minimal", fn(x6773 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6772(x6773))
  }), t6777), @tactics.all_tac])
  let t6768 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(p(p(p(0)))) == 0"), (x6765 : @kernel.Thm) => @tactics.label_tac("closed", x6765))
  let t6762 = @simp.simp_tac(@list.List([]))
  let t6761 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6758 = @term_syntax.parse_term("0")
  let t6763 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("cycle", fn(x6760 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6759 : @kernel.Thm) => @bool.spec(t6758, x6759))(x6760))
  }), t6761), t6762), @tactics.all_tac])
  let t6754 = @tactics.subgoal_then(@term_syntax.parse_term("minimal_period((p : (Num) -> Num), 4, 0)"), (x6751 : @kernel.Thm) => @tactics.label_tac("minimal", x6751))
  let t6950 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then((x6747 : @kernel.Thm) => @tactics.label_tac("cycle", x6747))), t6754), t6763), t6768), t6778), t6783), t6809), t6814), t6841), t6846), t6874), t6879), t6887), t6892), t6900), t6905), t6913), t6918), t6926), t6930), t6934), t6938), t6942), t6943), t6944), t6945), t6946), t6947), t6948), t6949), @int.asm_arith_tac)
  thm_store.set("FINITE_CYCLIC_4_TWO_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, (∀ i : Num, i < 4 → p(i) < 4 && minimal_period(p, 4, i)) → adjacent_interval_cover(p, 0, 1) && adjacent_interval_cover(p, 1, 0) || adjacent_interval_cover(p, 0, 2) && adjacent_interval_cover(p, 2, 0) || adjacent_interval_cover(p, 1, 2) && adjacent_interval_cover(p, 2, 1)"), t6950))
}

///|
/// REAL_INTERVAL_ORDERED_TWO_CYCLE
fn step_102() -> Unit raise {
  let t6962 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t6963 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")])), t6962])
  let t6961 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Num) == 0 || r == 1"), @tactics.disj_cases_tac)
  let t6964 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t6961), t6963)
  let t6960 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))])
  let t6959 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Num) == 0 && (s : Num) == 1"), @tactics.strip_assume_tac)
  let t6965 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t6959), t6960)
  let t6966 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t6958 = @simp.asm_rewrite_tac(@list.List([]))
  let t6957 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == 1"))
  let t6967 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.disch_tac), t6957), t6958)
  let t6968 = @simp.asm_rewrite_tac(@list.List([]))
  let t6969 = @simp.asm_rewrite_tac(@list.List([]))
  let t6970 = @simp.asm_rewrite_tac(@list.List([]))
  let t6971 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t6970, t6969, t6968, @int.arith_tac, @int.asm_arith_tac, t6967, t6966, t6965, t6964])
  let t6972 = @tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6971)
  let t6951 = @term_syntax.parse_term("(r : Num) => if r == 1 { (j : Num) } else { (i : Num) }")
  let t6952 = @term_syntax.parse_term("2")
  let t6953 = @term_syntax.parse_term("(n : Num)")
  let t6954 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6955 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t6956 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6955, t6954, t6953, t6952, t6951]), thm_store.get("REAL_INTERVAL_ORDERED_SIMPLE_CYCLE")))
  let t6973 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t6956), t6972)
  thm_store.set("REAL_INTERVAL_ORDERED_TWO_CYCLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ z : (Num) -> Real, ∀ p : (Num) -> Num, ∀ n : Num, ∀ i : Num, ∀ j : Num, real_continuous_on(f, UNIV) && (∀ r : Num, ∀ s : Num, r < s && s < n → z(r) < z(s)) && (∀ r : Num, r < n → p(r) < n && f(z(r)) == z(p(r))) && (∀ r : Num, r < n → minimal_period(f, n, z(r))) && i + 1 < n && j + 1 < n && !(i == j) && adjacent_interval_cover(p, i, j) && adjacent_interval_cover(p, j, i) → (∃ x : Real, minimal_period(f, 2, x))"), t6973))
}

///|
/// PERIOD_4_IMP_PERIOD_2
fn step_103() -> Unit raise {
  let t7002 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7001 = @simp.asm_rewrite_tac(@list.List([]))
  let t6996 = @term_syntax.parse_term("2")
  let t6997 = @term_syntax.parse_term("1")
  let t6998 = @term_syntax.parse_term("4")
  let t6999 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t7000 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t7003 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7000, t6999, t6998, t6997, t6996]), thm_store.get("REAL_INTERVAL_ORDERED_TWO_CYCLE"))), t7001), t7002)
  let t6995 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6994 = @simp.asm_rewrite_tac(@list.List([]))
  let t6989 = @term_syntax.parse_term("2")
  let t6990 = @term_syntax.parse_term("0")
  let t6991 = @term_syntax.parse_term("4")
  let t6992 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6993 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t7004 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6993, t6992, t6991, t6990, t6989]), thm_store.get("REAL_INTERVAL_ORDERED_TWO_CYCLE"))), t6994), t6995)
  let t6988 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6987 = @simp.asm_rewrite_tac(@list.List([]))
  let t6982 = @term_syntax.parse_term("1")
  let t6983 = @term_syntax.parse_term("0")
  let t6984 = @term_syntax.parse_term("4")
  let t6985 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t6986 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t7005 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6986, t6985, t6984, t6983, t6982]), thm_store.get("REAL_INTERVAL_ORDERED_TWO_CYCLE"))), t6987), t6988), t7004, t7003])
  let t6981 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t6980 = @tactics.disch_then(@tactics.disj_cases_then2(@tactics.strip_assume_tac, @tactics.disj_cases_then(@tactics.strip_assume_tac)))
  let t6979 = @simp.asm_rewrite_tac(@list.List([]))
  let t6978 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(p : (Num) -> Num)"), thm_store.get("FINITE_CYCLIC_4_TWO_CYCLE")))
  let t6977 = @theorems.intro_tac("@z p. ordered transition oldminimal pcycle")
  let t6976 = @simp.asm_rewrite_tac(@list.List([]))
  let t6974 = @term_syntax.parse_term("4")
  let t6975 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t6974]), thm_store.get("HAS_PERIOD_ORDERED_CYCLE")))
  let t7006 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @theorems.intro_tac("continuous period")), t6975), t6976), t6977), t6978), t6979), t6980), t6981), t7005)
  thm_store.set("PERIOD_4_IMP_PERIOD_2", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, real_continuous_on(f, UNIV) && has_period(f, 4) → has_period(f, 2)"), t7006))
}

///|
/// FINITE_REAL_CYCLE_DESCENT
fn step_104() -> Unit raise {
  let t7034 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))])
  let t7031 = @term_syntax.parse_term("(n : Num)")
  let t7035 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("chain", fn(x7033 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7032 : @kernel.Thm) => @bool.spec(t7031, x7032))(x7033))
  }), @tactics.ants_tac), t7034)
  let t7024 = @tactics.then_tac(@tactics.use_then("increasing", @tactics.match_mp_tac), @int.asm_arith_tac)
  let t7025 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.asm_arith_tac), t7024])
  let t7023 = @tactics.exists_tac(@term_syntax.parse_term("(x : (Num) -> Real)((k : Num))"))
  let t7026 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LT_TRANS")), t7023), @tactics.conj_tac), t7025)
  let t7022 = @tactics.use_then("increasing", @tactics.match_mp_tac)
  let t7027 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t7022), @int.asm_arith_tac), t7026])
  let t7021 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t7036 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@int.arith_tac, @tactics.thenl(@tactics.then_tac(@theorems.intro_tac("positive bound"), t7021), t7027)])), t7035])
  let t7020 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, 0 < k && k <= (n : Num) → (x : (Num) -> Real)(0) < x(k)"), (x7017 : @kernel.Thm) => @tactics.label_tac("chain", x7017))
  let t7014 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t7015 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t7014), @tactics.all_tac])
  let t7013 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i < (n : Num) → (x : (Num) -> Real)(i) < x(SUC(i))"), (x7010 : @kernel.Thm) => @tactics.label_tac("increasing", x7010))
  let t7008 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t7007 = @class.asm_cases_tac(@term_syntax.parse_term("∃ i : Num, i < (n : Num) && (x : (Num) -> Real)(SUC(i)) <= x(i)"))
  let t7037 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t7007), t7008), t7013), t7015), t7020), t7036)
  thm_store.set("FINITE_REAL_CYCLE_DESCENT", @tactics.prove(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ n : Num, 0 < n && x(n) == x(0) → (∃ i : Num, i < n && x(SUC(i)) <= x(i))"), t7037))
}

///|
/// HAS_PERIOD_IMP_PERIOD_1
fn step_105() -> Unit raise {
  let t7097 = @simp.asm_rewrite_tac(@list.List([]))
  let t7096 = @tactics.match_mp_tac(@iter.thm("ITER_FIXPOINT"))
  let t7095 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t7094 = @simp.rewrite_tac(@list.List([@prime.thm("DIVIDES_1")]))
  let t7093 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t7092 = @simp.rewrite_tac(@list.List([thm_store.get("MINIMAL_PERIOD_DIVISIBILITY"), @calc_num.thm("ARITH")]))
  let t7091 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real)"))
  let t7090 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t7088 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Real)"))(@tactics.strip_assume_tac))
  let t7084 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t7085 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t7086 = @tactics.use_then("continuous", (x7081 : @kernel.Thm) => @tactics.accept_tac(x7081))
  let t7087 = @list.List([@simp.rewrite_tac(@list.List([@misc.thm("IS_REALINTERVAL_UNIV")])), t7086, t7085, t7084])
  let t7089 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7087), t7088])
  let t7079 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t7080 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7079]), thm_store.get("REAL_CONTINUOUS_ON_FIXPOINT")))
  let t7076 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_LE_NEG2"), @iter.thm("ITER")]))
  let t7075 = @tactics.use_then("orbit", fn(x7073 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x7073
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))(th_1), @iter.thm("ITER")]))
  })
  let t7077 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("positive", (x7070 : @kernel.Thm) => @tactics.accept_tac(x7070)), t7075])), t7076])
  let t7069 = @term_syntax.parse_term("(n : Num)")
  let t7078 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => -ITER(i, (f : (Real) -> Real), (x : Real))"), t7069]), thm_store.get("FINITE_REAL_CYCLE_DESCENT"))), @tactics.ants_tac), t7077), @tactics.all_tac])
  let t7068 = @tactics.subgoal_then(@term_syntax.parse_term("∃ i : Num, i < (n : Num) && ITER(i, (f : (Real) -> Real), (x : Real)) <= f(ITER(i, f, x))"), (x7065 : @kernel.Thm) => @tactics.label_tac("above", x7065))
  let t7061 = @simp.rewrite_tac(@list.List([@iter.thm("ITER")]))
  let t7060 = @tactics.use_then("orbit", fn(x7058 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7058
    @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([thm_store.get("periodic_point")]))(th), @iter.thm("ITER")]))
  })
  let t7062 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("positive", (x7055 : @kernel.Thm) => @tactics.accept_tac(x7055)), t7060])), t7061])
  let t7054 = @term_syntax.parse_term("(n : Num)")
  let t7063 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => ITER(i, (f : (Real) -> Real), (x : Real))"), t7054]), thm_store.get("FINITE_REAL_CYCLE_DESCENT"))), @tactics.ants_tac), t7062), @tactics.all_tac])
  let t7053 = @tactics.subgoal_then(@term_syntax.parse_term("∃ i : Num, i < (n : Num) && (f : (Real) -> Real)(ITER(i, f, (x : Real))) <= ITER(i, f, x)"), (x7050 : @kernel.Thm) => @tactics.label_tac("below", x7050))
  let t7048 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("MINIMAL_PERIOD_POS"), thm_store.get("MINIMAL_PERIOD_PERIODIC")])), @tactics.all_tac])
  let t7046 = @theorems.destruct_tac("positive orbit")
  let t7047 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (n : Num) && periodic_point((f : (Real) -> Real), n, (x : Real))"), t7046)
  let t7045 = @theorems.intro_tac("@x. minimal")
  let t7042 = @simp.rewrite_rule(@list.List([thm_store.get("has_period")]))
  let t7044 = @tactics.use_then("period", fn(x7043 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t7042(x7043))
  })
  let t7038 = @theorems.intro_tac("continuous period")
  let t7098 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7038), t7044), t7045), t7047), t7048), t7053), t7063), t7068), t7078), t7080), @tactics.ants_tac), t7089), t7090), t7091), t7092), t7093), t7094), t7095), t7096), t7097)
  thm_store.set("HAS_PERIOD_IMP_PERIOD_1", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, real_continuous_on(f, UNIV) && has_period(f, n) → has_period(f, 1)"), t7098))
}

///|
/// LEAST_ODD_PERIOD_IMP_EVEN_PERIODS_INDEXED
fn step_106() -> Unit raise {
  let t7384 = @tactics.use_then("minimal", (x7381 : @kernel.Thm) => @tactics.accept_tac(x7381))
  let t7380 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t7379 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t7377 = @theorems.intro_tac("@x. minimal")
  let t7366 = @simp.asm_rewrite_tac(@list.List([]))
  let t7367 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD1")])), t7366)
  let t7368 = @simp.asm_rewrite_tac(@list.List([]))
  let t7369 = @simp.asm_rewrite_tac(@list.List([]))
  let t7370 = @simp.asm_rewrite_tac(@list.List([]))
  let t7365 = @tactics.use_then("sle", (x7362 : @kernel.Thm) => @tactics.accept_tac(x7362))
  let t7371 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s : Num) <= (m : Num) → 2 * s < 2 * m + 1"))), t7365)
  let t7361 = @tactics.use_then("spos", (x7358 : @kernel.Thm) => @tactics.accept_tac(x7358))
  let t7372 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (s : Num) → 0 < 2 * s"))), t7361)
  let t7373 = @tactics.use_then("oldminimal", (x7355 : @kernel.Thm) => @tactics.accept_tac(x7355))
  let t7374 = @tactics.use_then("transition", (x7352 : @kernel.Thm) => @tactics.accept_tac(x7352))
  let t7375 = @tactics.use_then("ordered", (x7349 : @kernel.Thm) => @tactics.accept_tac(x7349))
  let t7376 = @list.List([@tactics.use_then("continuous", (x7346 : @kernel.Thm) => @tactics.accept_tac(x7346)), t7375, t7374, t7373, t7372, t7371, t7370, t7369, t7368, t7367])
  let t7378 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7376), t7377])
  let t7340 = @term_syntax.parse_term("(u : (Num) -> Num)")
  let t7341 = @term_syntax.parse_term("2 * (s : Num)")
  let t7342 = @term_syntax.parse_term("2 * (m : Num) + 1")
  let t7343 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t7344 = @term_syntax.parse_term("(z : (Num) -> Real)")
  let t7345 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7344, t7343, t7342, t7341, t7340]), thm_store.get("REAL_INTERVAL_ORDERED_FIRST_RETURN_CYCLE")))
  let t7337 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (Num) -> Num)"))(@tactics.strip_assume_tac))
  let t7336 = @simp.asm_rewrite_tac(@list.List([]))
  let t7333 = @term_syntax.parse_term("(s : Num)")
  let t7338 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x7335 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7334 : @kernel.Thm) => @bool.spec(t7333, x7334))(x7335))
  }), t7336), t7337)
  let t7328 = @tactics.use_then("terminalcovers", (x7325 : @kernel.Thm) => @tactics.accept_tac(x7325))
  let t7324 = @tactics.use_then("path", (x7321 : @kernel.Thm) => @tactics.accept_tac(x7321))
  let t7329 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1"))])), t7324), t7328])
  let t7320 = @list.List([@tactics.use_then("distinct", (x7317 : @kernel.Thm) => @tactics.accept_tac(x7317)), @tactics.all_tac])
  let t7315 = @tactics.use_then("pathbound", fn(x7310 : @kernel.Thm) -> @tactics.Tactic {
    let bth = x7310
    @tactics.use_then("ilt", fn(x7312 : @kernel.Thm) -> @tactics.Tactic raise {
      let ith = x7312
      let t7314 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(i : Num) < 2 * (m : Num) → i <= 2 * m")))(ith)
      @tactics.accept_tac(@drule.match_mp(@bool.spec(@term_syntax.parse_term("(i : Num)"), bth))(t7314))
    })
  })
  let t7309 = @tactics.disch_then((x7306 : @kernel.Thm) => @tactics.label_tac("ilt", x7306))
  let t7316 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t7309), t7315), @tactics.all_tac])
  let t7339 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.use_then("positive", (x7302 : @kernel.Thm) => @tactics.accept_tac(x7302)), @tactics.all_tac])), @tactics.conj_tac), t7316), @tactics.conj_tac), t7320), @tactics.conj_tac), t7329), t7338])
  let t7298 = @term_syntax.parse_term("(m : Num)")
  let t7299 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t7300 = @term_syntax.parse_term("adjacent_interval_cover((p : (Num) -> Num))")
  let t7301 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => i + 1 < 2 * (m : Num) + 1"), t7300, t7299, t7298]), thm_store.get("FINITE_PATH_TERMINAL_EVEN_CYCLES"))))
  let t7297 = @theorems.intro_tac("spos sle")
  let t7296 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t7290 = @tactics.use_then("terminalcover", (x7287 : @kernel.Thm) => @tactics.accept_tac(x7287))
  let t7291 = @tactics.then_tac(@theorems.intro_tac("_ _ _ terminalcover"), t7290)
  let t7276 = @tactics.use_then("right", (x7273 : @kernel.Thm) => @tactics.accept_tac(x7273))
  let t7277 = @tactics.use_then("upper", (x7270 : @kernel.Thm) => @tactics.accept_tac(x7270))
  let t7278 = @tactics.use_then("lower", (x7267 : @kernel.Thm) => @tactics.accept_tac(x7267))
  let t7279 = @tactics.use_then("closed", fn(x7266 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(@equal.sym(x7266))
  })
  let t7280 = @tactics.use_then("positive", (x7260 : @kernel.Thm) => @tactics.accept_tac(x7260))
  let t7259 = @tactics.use_then("path", (x7256 : @kernel.Thm) => @tactics.accept_tac(x7256))
  let t7281 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1"))])), t7259)
  let t7282 = @tactics.use_then("nobase", (x7253 : @kernel.Thm) => @tactics.accept_tac(x7253))
  let t7283 = @tactics.use_then("chordless", (x7250 : @kernel.Thm) => @tactics.accept_tac(x7250))
  let t7284 = @tactics.use_then("distinct", (x7247 : @kernel.Thm) => @tactics.accept_tac(x7247))
  let t7285 = @tactics.use_then("qbound", (x7244 : @kernel.Thm) => @tactics.accept_tac(x7244))
  let t7286 = @list.List([@tactics.use_then("pbound", (x7241 : @kernel.Thm) => @tactics.accept_tac(x7241)), t7285, t7284, t7283, t7282, t7281, t7280, @tactics.refl_tac, t7279, t7278, t7277, t7276])
  let t7292 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7286), t7291])
  let t7237 = @term_syntax.parse_term("(q : (Num) -> Num)(0)")
  let t7238 = @term_syntax.parse_term("(m : Num)")
  let t7239 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t7240 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t7239, t7238, t7237]), thm_store.get("FINITE_PATH_ZIGZAG_RIGHT_TERMINAL")))
  let t7236 = @list.List([@tactics.then_tac(@tactics.use_then("firstdifferent", (x7233 : @kernel.Thm) => @tactics.mp_tac(x7233)), @int.asm_arith_tac), @tactics.all_tac])
  let t7293 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(q : (Num) -> Num)(0) < q(1)"), (x7230 : @kernel.Thm) => @tactics.label_tac("right", x7230)), t7236), t7240), @tactics.ants_tac), t7292)
  let t7226 = @tactics.use_then("terminalcover", (x7223 : @kernel.Thm) => @tactics.accept_tac(x7223))
  let t7227 = @tactics.then_tac(@theorems.intro_tac("_ _ _ terminalcover"), t7226)
  let t7212 = @simp.asm_rewrite_tac(@list.List([]))
  let t7213 = @tactics.use_then("upper", (x7209 : @kernel.Thm) => @tactics.accept_tac(x7209))
  let t7214 = @tactics.use_then("lower", (x7206 : @kernel.Thm) => @tactics.accept_tac(x7206))
  let t7215 = @tactics.use_then("closed", fn(x7205 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(@equal.sym(x7205))
  })
  let t7216 = @tactics.use_then("positive", (x7199 : @kernel.Thm) => @tactics.accept_tac(x7199))
  let t7198 = @tactics.use_then("path", (x7195 : @kernel.Thm) => @tactics.accept_tac(x7195))
  let t7217 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1"))])), t7198)
  let t7218 = @tactics.use_then("nobase", (x7192 : @kernel.Thm) => @tactics.accept_tac(x7192))
  let t7219 = @tactics.use_then("chordless", (x7189 : @kernel.Thm) => @tactics.accept_tac(x7189))
  let t7220 = @tactics.use_then("distinct", (x7186 : @kernel.Thm) => @tactics.accept_tac(x7186))
  let t7221 = @tactics.use_then("qbound", (x7183 : @kernel.Thm) => @tactics.accept_tac(x7183))
  let t7222 = @list.List([@tactics.use_then("pbound", (x7180 : @kernel.Thm) => @tactics.accept_tac(x7180)), t7221, t7220, t7219, t7218, t7217, t7216, @tactics.refl_tac, t7215, t7214, t7213, t7212])
  let t7228 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7222), t7227])
  let t7177 = @term_syntax.parse_term("(q : (Num) -> Num)(0)")
  let t7178 = @term_syntax.parse_term("(m : Num)")
  let t7179 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t7294 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t7179, t7178, t7177]), thm_store.get("FINITE_PATH_ZIGZAG_LEFT_TERMINAL"))), @tactics.ants_tac), t7228), t7293])
  let t7295 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(q : (Num) -> Num)(1) < q(0)")), t7294), @tactics.all_tac])
  let t7176 = @tactics.subgoal_then(@term_syntax.parse_term("∀ r : Num, r < (m : Num) → adjacent_interval_cover((p : (Num) -> Num), (q : (Num) -> Num)(2 * m - 1), q(2 * r))"), (x7173 : @kernel.Thm) => @tactics.label_tac("terminalcovers", x7173))
  let t7170 = @tactics.use_then("positive", (x7167 : @kernel.Thm) => @tactics.mp_tac(x7167))
  let t7163 = @term_syntax.parse_term("1")
  let t7164 = @list.List([@term_syntax.parse_term("0"), t7163])
  let t7171 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("distinct", fn(x7166 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(((x7165 : @kernel.Thm) => @bool.specl(t7164, x7165))(x7166))
  }), t7170), @int.arith_tac), @tactics.all_tac])
  let t7162 = @tactics.subgoal_then(@term_syntax.parse_term("!((q : (Num) -> Num)(0) == q(1))"), (x7159 : @kernel.Thm) => @tactics.label_tac("firstdifferent", x7159))
  let t7153 = @term_syntax.parse_term("(i : Num)")
  let t7156 = @tactics.use_then("pathbound", fn(x7155 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7154 : @kernel.Thm) => @bool.spec(t7153, x7154))(x7155))
  })
  let t7157 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t7156), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @int.arith_tac])), @tactics.all_tac])
  let t7149 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i < 2 * (m : Num) → (q : (Num) -> Num)(i) < 2 * m"), (x7146 : @kernel.Thm) => @tactics.label_tac("qbound", x7146))
  let t7143 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.simp_tac(@list.List([])), @int.arith_tac)])
  let t7139 = @term_syntax.parse_term("(i : Num)")
  let t7142 = @tactics.use_then("transition", fn(x7141 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7140 : @kernel.Thm) => @bool.spec(t7139, x7140))(x7141))
  })
  let t7144 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.disch_tac), t7142), @tactics.ants_tac), t7143), @tactics.all_tac])
  let t7135 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i <= 2 * (m : Num) → (p : (Num) -> Num)(i) <= 2 * m"), (x7132 : @kernel.Thm) => @tactics.label_tac("pbound", x7132))
  let t7130 = @list.List([@int.arith_tac, @tactics.use_then("predecessor", fn(x7128 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7128
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th])))
  })])
  let t7127 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (m : Num) + 1 - 1 == 2 * m"), (x7124 : @kernel.Thm) => @tactics.label_tac("predecessor", x7124))
  let t7121 = @theorems.intro_tac(("@z p q. ordered transition oldminimal pcycle pathbound closed " + "lower upper self distinct chordless nobase path"))
  let t7116 = @tactics.use_then("least", (x7113 : @kernel.Thm) => @tactics.accept_tac(x7113))
  let t7117 = @tactics.use_then("period", (x7110 : @kernel.Thm) => @tactics.accept_tac(x7110))
  let t7109 = @tactics.use_then("positive", (x7106 : @kernel.Thm) => @tactics.accept_tac(x7106))
  let t7118 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (m : Num) → 2 < 2 * m + 1"))), t7109)
  let t7105 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t7119 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ODD_EXISTS")])), t7105), @int.arith_tac)
  let t7120 = @list.List([@tactics.use_then("continuous", (x7102 : @kernel.Thm) => @tactics.accept_tac(x7102)), t7119, t7118, t7117, t7116])
  let t7122 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7120), t7121])
  let t7100 = @term_syntax.parse_term("2 * (m : Num) + 1")
  let t7101 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7100]), thm_store.get("LEAST_ODD_PERIOD_ORDERED_CYCLE")))
  let t7099 = @theorems.intro_tac("continuous positive period least")
  let t7385 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7099), t7101), @tactics.ants_tac), t7122), t7127), t7130), t7135), t7144), t7149), t7157), t7162), t7171), t7176), t7295), t7296), t7297), t7301), @tactics.ants_tac), t7339), t7345), @tactics.ants_tac), t7378), t7379), t7380), t7384)
  thm_store.set("LEAST_ODD_PERIOD_IMP_EVEN_PERIODS_INDEXED", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ m : Num, real_continuous_on(f, UNIV) && 0 < m && has_period(f, 2 * m + 1) && (∀ d : Num, ODD(d) && 1 < d && d < 2 * m + 1 → !has_period(f, d)) → (∀ s : Num, 0 < s && s <= m → has_period(f, 2 * s))"), t7385))
}

///|
/// LEAST_ODD_PERIOD_IMP_EVEN_PERIODS
fn step_107() -> Unit raise {
  let t7425 = @tactics.use_then("even", @tactics.match_mp_tac)
  let t7424 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t7422 = @tactics.disch_then((x7419 : @kernel.Thm) => @tactics.label_tac("even", x7419))
  let t7413 = @tactics.use_then("least", (x7410 : @kernel.Thm) => @tactics.accept_tac(x7410))
  let t7414 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1"))])), t7413)
  let t7409 = @tactics.use_then("period", (x7406 : @kernel.Thm) => @tactics.accept_tac(x7406))
  let t7415 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1"))])), t7409)
  let t7405 = @tactics.use_then("nontrivial", (x7402 : @kernel.Thm) => @tactics.accept_tac(x7402))
  let t7416 = @tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("2 < SUC(2 * (m : Num)) → 0 < m"))), t7405)
  let t7417 = @list.List([@tactics.use_then("continuous", (x7399 : @kernel.Thm) => @tactics.accept_tac(x7399)), t7416, t7415, t7414])
  let t7423 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7417), t7422])
  let t7397 = @term_syntax.parse_term("(m : Num)")
  let t7398 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7397]), thm_store.get("LEAST_ODD_PERIOD_IMP_EVEN_PERIODS_INDEXED")))
  let t7396 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))((x7393 : @kernel.Thm) => @tactics.subst_all_tac(x7393)))
  let t7390 = @simp.rewrite_rule(@list.List([@arith.thm("ODD_EXISTS")]))
  let t7392 = @tactics.use_then("odd", fn(x7391 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t7390(x7391))
  })
  let t7386 = @theorems.intro_tac("continuous odd nontrivial period least")
  let t7426 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7386), t7392), t7396), t7398), @tactics.ants_tac), t7423), t7424), @tactics.strip_tac), t7425), @int.asm_arith_tac)
  thm_store.set("LEAST_ODD_PERIOD_IMP_EVEN_PERIODS", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, real_continuous_on(f, UNIV) && ODD(n) && 2 < n && has_period(f, n) && (∀ d : Num, ODD(d) && 1 < d && d < n → !has_period(f, d)) → (∀ s : Num, 0 < s && 2 * s < n → has_period(f, 2 * s))"), t7426))
}

///|
/// ODD_PERIOD_IMP_EVEN_PERIOD
fn step_108() -> Unit raise {
  let t7484 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_ODD"))]))
  let t7483 = @tactics.undisch_tac(@term_syntax.parse_term("EVEN((d : Num))"))
  let t7485 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x7480 : @kernel.Thm) => @tactics.subst_all_tac(x7480)), t7483), t7484), @int.asm_arith_tac])
  let t7479 = @tactics.subgoal_then(@term_syntax.parse_term("!((m : Num) == (d : Num))"), (x7476 : @kernel.Thm) => @tactics.assume_tac(x7476))
  let t7475 = @simp.asm_rewrite_tac(@list.List([]))
  let t7473 = @term_syntax.parse_term("(m : Num)")
  let t7474 = @term_syntax.parse_term("(d : Num)")
  let t7486 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7474, t7473]), thm_store.get("ODD_PERIOD_IMP_LARGER_PERIOD"))), t7475), t7479), t7485)
  let t7469 = @simp.simp_tac(@list.List([]))
  let t7470 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t7469])
  let t7466 = @term_syntax.parse_term("(s : Num)")
  let t7471 = @tactics.thenl(@tactics.then_tac(@tactics.disch_then(fn(x7468 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7467 : @kernel.Thm) => @bool.spec(t7466, x7467))(x7468))
  }), @tactics.ants_tac), t7470)
  let t7472 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t7471])
  let t7461 = @term_syntax.parse_term("(d : Num)")
  let t7462 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7461]), thm_store.get("LEAST_ODD_PERIOD_IMP_EVEN_PERIODS")))
  let t7460 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Num)"))((x7457 : @kernel.Thm) => @tactics.subst_all_tac(x7457)))
  let t7455 = @simp.rewrite_rule(@list.List([@arith.thm("EVEN_EXISTS")]))
  let t7487 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("even", fn(x7456 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t7455(x7456))
  }), t7460), t7462), @tactics.ants_tac), t7472), t7486])
  let t7451 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) < (d : Num)"))
  let t7450 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t7449 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Num, ODD(e) && 1 < e && e < (d : Num) → !has_period((f : (Real) -> Real), e)"), (x7446 : @kernel.Thm) => @tactics.label_tac("leastodd", x7446))
  let t7443 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7442 = @tactics.undisch_tac(@term_syntax.parse_term("ODD(2)"))
  let t7441 = @tactics.disch_then((x7438 : @kernel.Thm) => @tactics.subst_all_tac(x7438))
  let t7437 = @simp.asm_rewrite_tac(@list.List([]))
  let t7444 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (d : Num) && !(d == 2) → 2 < d"))), t7437), t7441), t7442), t7443), @tactics.all_tac])
  let t7436 = @tactics.subgoal_then(@term_syntax.parse_term("2 < (d : Num)"), (x7433 : @kernel.Thm) => @tactics.label_tac("dlarge", x7433))
  let t7430 = @theorems.intro_tac("@d. (dodd dnontrivial dperiod) least")
  let t7429 = @simp.asm_rewrite_tac(@list.List([]))
  let t7431 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t7429), t7430])
  let t7428 = @tactics.mp_tac(@equal.beta_rule(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(d : Num) => ODD(d) && 1 < d && has_period((f : (Real) -> Real), d)"), @arith.thm("num_WOP"))).0))
  let t7427 = @theorems.intro_tac("continuous odd nontrivial period even positive")
  let t7488 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7427), t7428), @tactics.ants_tac), t7431), t7436), t7444), t7449), t7450), t7451), t7487)
  thm_store.set("ODD_PERIOD_IMP_EVEN_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, ∀ m : Num, real_continuous_on(f, UNIV) && ODD(n) && 1 < n && has_period(f, n) && EVEN(m) && 0 < m → has_period(f, m)"), t7488))
}

///|
/// HAS_PERIOD_SQUARE_CASES
fn step_109() -> Unit raise {
  let t7567 = @tactics.use_then("minimal", (x7564 : @kernel.Thm) => @tactics.accept_tac(x7564))
  let t7563 = @simp.asm_rewrite_tac(@list.List([@prime.thm("GCD_2_CASES"), @arith.thm("DIV_1")]))
  let t7568 = @list.List([@tactics.then_tac(@tactics.use_then("quotient", (x7560 : @kernel.Thm) => @tactics.mp_tac(x7560)), t7563), t7567])
  let t7559 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == (m : Num)"), (x7556 : @kernel.Thm) => @tactics.subst_all_tac(x7556))
  let t7569 = @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : A)")), t7559), t7568)
  let t7555 = @simp.asm_rewrite_tac(@list.List([@prime.thm("GCD_2_CASES"), @arith.thm("DIV_1"), @equal.gsym(@arith.thm("NOT_EVEN"))]))
  let t7570 = @list.List([@tactics.then_tac(@tactics.use_then("quotient", (x7552 : @kernel.Thm) => @tactics.mp_tac(x7552)), t7555), t7569])
  let t7571 = @tactics.thenl(@tactics.then_tac(@tactics.disj1_tac, @tactics.conj_tac), t7570)
  let t7550 = @tactics.use_then("minimal", (x7547 : @kernel.Thm) => @tactics.accept_tac(x7547))
  let t7546 = @list.List([@simp.asm_simp_tac(@list.List([@arith.thm("DOUBLE_HALF")])), @int.asm_arith_tac])
  let t7545 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((n : Num), 2) * 2 == n"), (x7542 : @kernel.Thm) => @tactics.assume_tac(x7542))
  let t7541 = @simp.asm_rewrite_tac(@list.List([@prime.thm("GCD_2_CASES")]))
  let t7551 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("quotient", (x7538 : @kernel.Thm) => @tactics.mp_tac(x7538)), t7541), t7545), t7546), t7550])
  let t7537 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == 2 * (m : Num)"), (x7534 : @kernel.Thm) => @tactics.subst_all_tac(x7534))
  let t7572 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))), t7537), t7551), t7571])
  let t7533 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t7531 = @tactics.use_then("minimal", (x7528 : @kernel.Thm) => @tactics.accept_tac(x7528))
  let t7527 = @tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_ITER"))
  let t7526 = @simp.asm_rewrite_tac(@list.List([]))
  let t7523 = @term_syntax.parse_term("(x : A)")
  let t7524 = @term_syntax.parse_term("DIV((n : Num), gcd((n, 2)))")
  let t7525 = @term_syntax.parse_term("(m : Num)")
  let t7532 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ITER(2, (f : (A) -> A))"), t7525, t7524, t7523]), thm_store.get("MINIMAL_PERIOD_UNIQUE"))), t7526), t7527), t7531), @tactics.all_tac])
  let t7522 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) == DIV((n : Num), gcd((n, 2)))"), (x7519 : @kernel.Thm) => @tactics.label_tac("quotient", x7519))
  let t7516 = @theorems.intro_tac("@n. divides minimal")
  let t7517 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.asm_arith_tac), t7516])
  let t7513 = @term_syntax.parse_term("(m : Num) * 2")
  let t7514 = @term_syntax.parse_term("(x : A)")
  let t7515 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t7514, t7513]), thm_store.get("PERIODIC_POINT_IMP_MINIMAL_PERIOD")))
  let t7511 = @tactics.use_then("square", (x7508 : @kernel.Thm) => @tactics.accept_tac(x7508))
  let t7507 = @tactics.match_mp_tac(thm_store.get("MINIMAL_PERIOD_PERIODIC"))
  let t7512 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("PERIODIC_POINT_ITER"))])), t7507), t7511), @tactics.all_tac])
  let t7506 = @tactics.subgoal_then(@term_syntax.parse_term("periodic_point((f : (A) -> A), (m : Num) * 2, (x : A))"), (x7503 : @kernel.Thm) => @tactics.label_tac("periodic", x7503))
  let t7499 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t7501 = @list.List([@tactics.then_tac(@tactics.use_then("square", fn(x7500 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t7499(x7500))
  }), @int.arith_tac), @tactics.all_tac])
  let t7495 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (m : Num)"), (x7492 : @kernel.Thm) => @tactics.label_tac("positive", x7492))
  let t7490 = @theorems.intro_tac("@x. square")
  let t7489 = @simp.rewrite_tac(@list.List([thm_store.get("has_period")]))
  let t7573 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7489), t7490), t7495), t7501), t7506), t7512), t7515), @tactics.ants_tac), t7517), t7522), t7532), t7533), t7572)
  thm_store.set("HAS_PERIOD_SQUARE_CASES", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ m : Num, has_period(ITER(2, f), m) → ODD(m) && has_period(f, m) || has_period(f, 2 * m)"), t7573))
}

///|
/// HAS_PERIOD_SQUARE_IMP_DOUBLE
fn step_110() -> Unit raise {
  let t7608 = @tactics.use_then("double", (x7605 : @kernel.Thm) => @tactics.accept_tac(x7605))
  let t7604 = @simp.asm_rewrite_tac(@list.List([]))
  let t7601 = @term_syntax.parse_term("2 * (m : Num)")
  let t7602 = @term_syntax.parse_term("(m : Num)")
  let t7603 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7602, t7601]), thm_store.get("ODD_PERIOD_IMP_LARGER_PERIOD")))
  let t7599 = @simp.asm_rewrite_tac(@list.List([]))
  let t7600 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (m : Num) → m < 2 * m"))), t7599), @tactics.all_tac])
  let t7598 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) < 2 * m"), (x7595 : @kernel.Thm) => @tactics.label_tac("larger", x7595))
  let t7592 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7591 = @tactics.undisch_tac(@term_syntax.parse_term("ODD(2)"))
  let t7590 = @tactics.disch_then((x7587 : @kernel.Thm) => @tactics.subst_all_tac(x7587))
  let t7586 = @simp.asm_rewrite_tac(@list.List([]))
  let t7593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (m : Num) && !(m == 2) → 2 < m"))), t7586), t7590), t7591), t7592), @tactics.all_tac])
  let t7609 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("2 < (m : Num)"), (x7583 : @kernel.Thm) => @tactics.label_tac("nontrivial", x7583)), t7593), t7598), t7600), t7603), t7604), t7608])
  let t7581 = @tactics.disch_then(@tactics.disj_cases_then2(@tactics.strip_assume_tac, (x7578 : @kernel.Thm) => @tactics.label_tac("double", x7578)))
  let t7576 = @simp.asm_rewrite_tac(@list.List([]))
  let t7574 = @term_syntax.parse_term("(m : Num)")
  let t7575 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7574]), thm_store.get("HAS_PERIOD_SQUARE_CASES")))
  let t7610 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t7575), t7576), t7581), t7609)
  thm_store.set("HAS_PERIOD_SQUARE_IMP_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ m : Num, real_continuous_on(f, UNIV) && 1 < m && has_period(ITER(2, f), m) → has_period(f, 2 * m)"), t7610))
}

///|
/// HAS_PERIOD_POWER2_MULTIPLE_IMP_ITER
fn step_111() -> Unit raise {
  let t7648 = @tactics.use_then("nonzero", fn(x7645 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7645
    let t7647 = @term_syntax.parse_term("(m : Num)")
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.specl(@list.List([@term_syntax.parse_term("EXP(2, (a : Num))"), t7647]), @arith.thm("DIV_MULT")))(th)]))
  })
  let t7649 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0")])), @int.arith_tac), t7648])
  let t7650 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(EXP(2, (a : Num)) == 0)"), (x7642 : @kernel.Thm) => @tactics.label_tac("nonzero", x7642)), t7649)
  let t7635 = @simp.simp_tac(@list.List([]))
  let t7636 = @list.List([@simp.asm_rewrite_tac(@list.List([@prime.thm("DIVIDES_REFL")])), t7635])
  let t7632 = @term_syntax.parse_term("EXP(2, (a : Num))")
  let t7637 = @tactics.thenl(@tactics.then_tac(@tactics.use_then("greatest", fn(x7634 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7633 : @kernel.Thm) => @bool.spec(t7632, x7633))(x7634))
  }), @tactics.ants_tac), t7636)
  let t7638 = @list.List([@tactics.use_then("gcddivides", (x7626 : @kernel.Thm) => @tactics.accept_tac(x7626)), t7637])
  let t7625 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("DIVIDES_ANTISYM"))]))
  let t7624 = @theorems.intro_tac("(_ gcddivides) greatest")
  let t7623 = @term_syntax.parse_term("EXP(2, (a : Num))")
  let t7639 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("EXP(2, (a : Num)) * (m : Num)"), t7623]), @int.thm("GCD"))), t7624), t7625), @tactics.conj_tac), t7638)
  let t7622 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t7640 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("divides")])), t7622), @tactics.refl_tac), t7639])
  let t7651 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("divides(EXP(2, (a : Num)), EXP(2, a) * (m : Num))"), (x7619 : @kernel.Thm) => @tactics.assume_tac(x7619)), t7640), t7650])
  let t7618 = @tactics.subgoal_then(@term_syntax.parse_term("gcd((EXP(2, (a : Num)) * (m : Num), EXP(2, a))) == EXP(2, a)"), (x7615 : @kernel.Thm) => @tactics.subst1_tac(x7615))
  let t7614 = @simp.asm_rewrite_tac(@list.List([]))
  let t7611 = @term_syntax.parse_term("EXP(2, (a : Num))")
  let t7612 = @term_syntax.parse_term("EXP(2, (a : Num)) * (m : Num)")
  let t7613 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t7612, t7611]), thm_store.get("HAS_PERIOD_ITER")))
  let t7652 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t7613), t7614), t7618), t7651)
  thm_store.set("HAS_PERIOD_POWER2_MULTIPLE_IMP_ITER", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ a : Num, ∀ m : Num, has_period(f, EXP(2, a) * m) → has_period(ITER(EXP(2, a), f), m)"), t7652))
}

///|
/// HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE
fn step_112() -> Unit raise {
  let t7731 = @tactics.use_then("squareperiod", (x7728 : @kernel.Thm) => @tactics.accept_tac(x7728))
  let t7723 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("LE_REFL")]))
  let t7720 = @term_syntax.parse_term("(m : Num)")
  let t7721 = @term_syntax.parse_term("(m : Num)")
  let t7722 = @term_syntax.parse_term("EXP(2, (a : Num))")
  let t7724 = @tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("1"), t7722, t7721, t7720]), @arith.thm("LE_MULT2"))), t7723)
  let t7719 = @simp.rewrite_tac(@list.List([@arith.thm("LT_NZ"), @arith.thm("EXP_EQ_0")]))
  let t7725 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (k : Num) → 1 <= k"))), t7719), @int.arith_tac), t7724])
  let t7726 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("1 <= EXP(2, (a : Num))"), (x7716 : @kernel.Thm) => @tactics.assume_tac(x7716)), t7725)
  let t7727 = @list.List([@tactics.use_then("nontrivial", (x7713 : @kernel.Thm) => @tactics.accept_tac(x7713)), t7726])
  let t7712 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t7732 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("LTE_TRANS")), t7712), @tactics.conj_tac), t7727)
  let t7733 = @list.List([@tactics.use_then("continuous", (x7709 : @kernel.Thm) => @tactics.accept_tac(x7709)), t7732, t7731])
  let t7708 = @tactics.repeat_tac(@tactics.conj_tac)
  let t7706 = @term_syntax.parse_term("EXP(2, (a : Num)) * (m : Num)")
  let t7707 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7706]), thm_store.get("HAS_PERIOD_SQUARE_IMP_DOUBLE")))
  let t7705 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("MULT_ASSOC"))]))
  let t7704 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t7702 = @tactics.disch_then((x7699 : @kernel.Thm) => @tactics.label_tac("squareperiod", x7699))
  let t7695 = @tactics.use_then("iterate", fn(x7688 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x7688
    let t7693 = @simp.rewrite_rule(@list.List([th_1]))
    @tactics.use_then("period", fn(x7694 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.accept_tac)(t7693(x7694))
    })
  })
  let t7696 = @tactics.use_then("nontrivial", (x7685 : @kernel.Thm) => @tactics.accept_tac(x7685))
  let t7684 = @tactics.use_then("continuous", (x7681 : @kernel.Thm) => @tactics.accept_tac(x7681))
  let t7697 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_ON_ITER")), t7684), t7696, t7695])
  let t7703 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7697), t7702])
  let t7676 = @term_syntax.parse_term("(m : Num)")
  let t7677 = @list.List([@term_syntax.parse_term("ITER(2, (f : (Real) -> Real))"), t7676])
  let t7680 = @tactics.use_then("induction", fn(x7679 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7678 : @kernel.Thm) => @bool.specl(t7677, x7678))(x7679))
  })
  let t7671 = @simp.rewrite_tac(@list.List([@iter.thm("ITER_MUL"), @arith.thm("EXP"), @arith.thm("MULT_SYM")]))
  let t7670 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t7672 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t7670), t7671), @tactics.all_tac])
  let t7669 = @tactics.subgoal_then(@term_syntax.parse_term("ITER(EXP(2, SUC((a : Num))), (f : (Real) -> Real)) == ITER(EXP(2, a), ITER(2, f))"), (x7666 : @kernel.Thm) => @tactics.label_tac("iterate", x7666))
  let t7664 = @theorems.intro_tac("continuous nontrivial period")
  let t7662 = @term_syntax.parse_term("(m : Num)")
  let t7663 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7662]))
  let t7734 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x7659 : @kernel.Thm) => @tactics.label_tac("induction", x7659)), t7663), t7664), t7669), t7672), t7680), @tactics.ants_tac), t7703), t7704), t7705), t7707), t7708), t7733)
  let t7657 = @simp.simp_tac(@list.List([]))
  let t7656 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @iter.thm("ITER_1")]))
  let t7655 = @tactics.subgoal_then(@term_syntax.parse_term("ITER(1, (f : (Real) -> Real)) == f"), fn(x7653 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7653
    @simp.rewrite_tac(@list.List([@arith.thm("EXP"), @arith.thm("MULT_CLAUSES"), th]))
  })
  let t7735 = @tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7655), t7656), t7657), t7734]))
  thm_store.set("HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ f : (Real) -> Real, ∀ m : Num, real_continuous_on(f, UNIV) && 1 < m && has_period(ITER(EXP(2, a), f), m) → has_period(f, EXP(2, a) * m)"), t7735))
}

///|
/// HAS_PERIOD_POWER2_SUC_IMP_POWER2
fn step_113() -> Unit raise {
  let t7810 = @simp.rewrite_tac(@list.List([@arith.thm("EXP"), @arith.thm("MULT_SYM")]))
  let t7809 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, (b : Num)) * 2 == EXP(2, SUC(b))"), fn(x7803 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x7803
    let t7808 = @tactics.use_then("multiple", (x7805 : @kernel.Thm) => @tactics.accept_tac(x7805))
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(th_1)])), t7808)
  })
  let t7801 = @tactics.disch_then((x7798 : @kernel.Thm) => @tactics.label_tac("multiple", x7798))
  let t7802 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t7801])
  let t7794 = @term_syntax.parse_term("2")
  let t7795 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t7796 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : Num)"), t7795, t7794]), thm_store.get("HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE")))
  let t7792 = @simp.asm_rewrite_tac(@list.List([]))
  let t7793 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("PERIOD_4_IMP_PERIOD_2")), t7792), @tactics.all_tac])
  let t7791 = @tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (b : Num)), (f : (Real) -> Real)), 2)"), (x7788 : @kernel.Thm) => @tactics.label_tac("period2", x7788))
  let t7784 = @tactics.use_then("period", (x7781 : @kernel.Thm) => @tactics.accept_tac(x7781))
  let t7785 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP")])), @int.arith_tac), t7784])
  let t7780 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, (b : Num)) * 4 == EXP(2, SUC(SUC(b)))"), fn(x7778 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7778
    @simp.rewrite_tac(@list.List([th]))
  })
  let t7776 = @term_syntax.parse_term("4")
  let t7777 = @term_syntax.parse_term("(b : Num)")
  let t7786 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7777, t7776]), thm_store.get("HAS_PERIOD_POWER2_MULTIPLE_IMP_ITER"))), t7780), t7785), @tactics.all_tac])
  let t7775 = @tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (b : Num)), (f : (Real) -> Real)), 4)"), (x7772 : @kernel.Thm) => @tactics.label_tac("period4", x7772))
  let t7769 = @tactics.use_then("continuous", (x7766 : @kernel.Thm) => @tactics.accept_tac(x7766))
  let t7770 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_ON_ITER")), t7769), @tactics.all_tac])
  let t7765 = @tactics.subgoal_then(@term_syntax.parse_term("real_continuous_on(ITER(EXP(2, (b : Num)), (f : (Real) -> Real)), UNIV)"), (x7762 : @kernel.Thm) => @tactics.label_tac("itercontinuous", x7762))
  let t7758 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : Num)"))((x7755 : @kernel.Thm) => @tactics.subst_all_tac(x7755)))
  let t7754 = @simp.asm_rewrite_tac(@list.List([]))
  let t7759 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : Num)"), @nums.thm("num_CASES"))), t7754), t7758)
  let t7750 = @simp.rewrite_rule(@list.List([@arith.thm("EXP"), @arith.thm("MULT_CLAUSES")]))
  let t7752 = @tactics.use_then("period", fn(x7751 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t7750(x7751))
  })
  let t7753 = @list.List([@tactics.use_then("continuous", (x7744 : @kernel.Thm) => @tactics.accept_tac(x7744)), t7752])
  let t7742 = @term_syntax.parse_term("2")
  let t7743 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7742]), thm_store.get("HAS_PERIOD_IMP_PERIOD_1")))
  let t7741 = @simp.rewrite_tac(@list.List([@arith.thm("EXP"), @arith.thm("MULT_CLAUSES")]))
  let t7760 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x7738 : @kernel.Thm) => @tactics.subst_all_tac(x7738)), t7741), t7743), @tactics.conj_tac), t7753), t7759])
  let t7737 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Num) == 0"))
  let t7736 = @theorems.intro_tac("continuous period")
  let t7811 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7736), t7737), t7760), t7765), t7770), t7775), t7786), t7791), t7793), t7796), @tactics.ants_tac), t7802), t7809), t7810)
  thm_store.set("HAS_PERIOD_POWER2_SUC_IMP_POWER2", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : Num, real_continuous_on(f, UNIV) && has_period(f, EXP(2, SUC(a))) → has_period(f, EXP(2, a))"), t7811))
}

///|
/// HAS_PERIOD_POWER2_MONO
fn step_114() -> Unit raise {
  let t7838 = @simp.simp_tac(@list.List([]))
  let t7835 = @simp.asm_rewrite_tac(@list.List([]))
  let t7836 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_PERIOD_POWER2_SUC_IMP_POWER2")), t7835)
  let t7837 = @list.List([@tactics.use_then("continuous", (x7832 : @kernel.Thm) => @tactics.accept_tac(x7832)), @int.asm_arith_tac, t7836])
  let t7839 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7837), t7838])
  let t7828 = @term_syntax.parse_term("(b : Num)")
  let t7831 = @tactics.use_then("induction", fn(x7830 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x7829 : @kernel.Thm) => @bool.spec(t7828, x7829))(x7830))
  })
  let t7824 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t7823 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) == SUC((a : Num))"))
  let t7822 = @theorems.intro_tac("continuous le period")
  let t7821 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Num)"))
  let t7840 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x7818 : @kernel.Thm) => @tactics.label_tac("induction", x7818)), t7821), t7822), t7823), t7824), t7831), @tactics.ants_tac), t7839)
  let t7816 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t7815 = @tactics.subgoal_then(@term_syntax.parse_term("(b : Num) == 0"), (x7812 : @kernel.Thm) => @tactics.subst_all_tac(x7812))
  let t7841 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(b : Num)")), @tactics.strip_tac), t7815), t7816), t7840])
  let t7842 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t7841)
  thm_store.set("HAS_PERIOD_POWER2_MONO", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : Num, ∀ b : Num, real_continuous_on(f, UNIV) && b <= a && has_period(f, EXP(2, a)) → has_period(f, EXP(2, b))"), t7842))
}

///|
/// ODD_POS
fn step_115() -> Unit raise {
  let t7843 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ODD_EXISTS")])), @int.arith_tac)
  thm_store.set("ODD_POS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(n) → 0 < n"), t7843))
}

///|
/// ODD_GT_1_IMP_GT_2
fn step_116() -> Unit raise {
  let t7859 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7858 = @tactics.use_then("eq", fn(x7856 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7856
    @simp.rewrite_tac(@list.List([th]))
  })
  let t7855 = @tactics.use_then("odd", (x7852 : @kernel.Thm) => @tactics.mp_tac(x7852))
  let t7860 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x7849 : @kernel.Thm) => @tactics.label_tac("eq", x7849)), t7855), t7858), t7859)
  let t7861 = @list.List([@tactics.use_then("large", (x7845 : @kernel.Thm) => @tactics.accept_tac(x7845)), t7860])
  let t7844 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 < (n : Num) && !(n == 2) → 2 < n")))
  let t7862 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @theorems.intro_tac("odd large")), t7844), @tactics.conj_tac), t7861)
  thm_store.set("ODD_GT_1_IMP_GT_2", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(n) && 1 < n → 2 < n"), t7862))
}

///|
/// EVEN_POS_IMP_GT_1
fn step_117() -> Unit raise {
  let t7878 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7877 = @tactics.use_then("eq", fn(x7875 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7875
    @simp.rewrite_tac(@list.List([th]))
  })
  let t7874 = @tactics.use_then("even", (x7871 : @kernel.Thm) => @tactics.mp_tac(x7871))
  let t7879 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x7868 : @kernel.Thm) => @tactics.label_tac("eq", x7868)), t7874), t7877), t7878)
  let t7880 = @list.List([@tactics.use_then("positive", (x7864 : @kernel.Thm) => @tactics.accept_tac(x7864)), t7879])
  let t7863 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 < (n : Num) && !(n == 1) → 1 < n")))
  let t7881 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @theorems.intro_tac("even positive")), t7863), @tactics.conj_tac), t7880)
  thm_store.set("EVEN_POS_IMP_GT_1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) && 0 < n → 1 < n"), t7881))
}

///|
/// POWER2_SPLIT
fn step_118() -> Unit raise {
  let t7882 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("EXP_ADD"))]))
  let t7883 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7882), @tactics.ap_term_tac), @int.asm_arith_tac)
  thm_store.set("POWER2_SPLIT", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, a <= b → EXP(2, a) * EXP(2, b - a) == EXP(2, b)"), t7883))
}

///|
/// ODD_FACTOR_PERIOD_IMP_LATER_PERIOD
fn step_119() -> Unit raise {
  let t8101 = @simp.asm_rewrite_tac(@list.List([]))
  let t8098 = @term_syntax.parse_term("(v : Num)")
  let t8099 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t8100 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : Num)"), t8099, t8098]), thm_store.get("HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE")))
  let t8096 = @simp.asm_rewrite_tac(@list.List([]))
  let t8094 = @term_syntax.parse_term("(v : Num)")
  let t8095 = @term_syntax.parse_term("(u : Num)")
  let t8097 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ITER(EXP(2, (b : Num)), (f : (Real) -> Real))"), t8095, t8094]), thm_store.get("ODD_PERIOD_IMP_LARGER_PERIOD"))), t8096), @tactics.all_tac])
  let t8093 = @tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (b : Num)), (f : (Real) -> Real)), (v : Num))"), (x8090 : @kernel.Thm) => @tactics.label_tac("iterperiod", x8090))
  let t8102 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("abeq", (x8086 : @kernel.Thm) => @tactics.subst_all_tac(x8086)), t8093), t8097), t8100), t8101)
  let t8085 = @list.List([@int.asm_arith_tac, @tactics.disch_then(fn(x8083 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x8083
    @simp.rewrite_tac(@list.List([@arith.thm("MULT_ASSOC"), th_3]))
  })])
  let t8081 = @term_syntax.parse_term("(b : Num)")
  let t8082 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t8081]), thm_store.get("POWER2_SPLIT")))
  let t8080 = @simp.expand_tac("k")
  let t8079 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, (a : Num)) * (k : Num) == EXP(2, (b : Num)) * (v : Num)"), fn(x8072 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x8072
    let t8077 = @simp.rewrite_rule(@list.List([th_2]))
    @tactics.use_then("lifted", fn(x8078 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.accept_tac)(t8077(x8078))
    })
  })
  let t8070 = @tactics.disch_then((x8067 : @kernel.Thm) => @tactics.label_tac("lifted", x8067))
  let t8065 = @simp.asm_rewrite_tac(@list.List([]))
  let t8064 = @tactics.match_mp_tac(thm_store.get("EVEN_POS_IMP_GT_1"))
  let t8071 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t8064), t8065), t8070])
  let t8061 = @term_syntax.parse_term("(k : Num)")
  let t8062 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t8063 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Num)"), t8062, t8061]), thm_store.get("HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE")))
  let t8059 = @simp.asm_rewrite_tac(@list.List([]))
  let t8057 = @term_syntax.parse_term("(k : Num)")
  let t8058 = @term_syntax.parse_term("(u : Num)")
  let t8060 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ITER(EXP(2, (a : Num)), (f : (Real) -> Real))"), t8058, t8057]), thm_store.get("ODD_PERIOD_IMP_EVEN_PERIOD"))), t8059), @tactics.all_tac])
  let t8056 = @tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (a : Num)), (f : (Real) -> Real)), (k : Num))"), (x8053 : @kernel.Thm) => @tactics.label_tac("iterperiod", x8053))
  let t8048 = @simp.asm_rewrite_tac(@list.List([]))
  let t8047 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(v : Num)"), thm_store.get("ODD_POS")))
  let t8049 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_NZ"), @arith.thm("MULT_EQ_0"), @arith.thm("EXP_EQ_0")])), t8047), t8048), @int.arith_tac)
  let t8050 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EVEN_MULT"), @arith.thm("EVEN_EXP")])), @int.asm_arith_tac), t8049])
  let t8051 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.expand_tac("k"), @tactics.conj_tac), t8050), @tactics.all_tac])
  let t8045 = @theorems.destruct_tac("keven kpos")
  let t8046 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN((k : Num)) && 0 < k"), t8045)
  let t8103 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(k : Num) == EXP(2, (b : Num) - (a : Num)) * (v : Num)")), t8046), t8051), t8056), t8060), t8063), @tactics.ants_tac), t8071), t8079), t8080), t8082), @tactics.ants_tac), t8085), t8102])
  let t8104 = @tactics.thenl(@tactics.disch_then(@tactics.disj_cases_then2((x8034 : @kernel.Thm) => @tactics.label_tac("ab", x8034), @tactics.conjuncts_then2((x8038 : @kernel.Thm) => @tactics.label_tac("abeq", x8038), (x8042 : @kernel.Thm) => @tactics.label_tac("uv", x8042)))), t8103)
  let t8032 = @tactics.use_then("vnotone", fn(x8030 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8030
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t8029 = @tactics.use_then("later", (x8026 : @kernel.Thm) => @tactics.mp_tac(x8026))
  let t8024 = @theorems.intro_tac("@c. vform")
  let t8022 = @simp.rewrite_rule(@list.List([@arith.thm("ODD_EXISTS")]))
  let t8025 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("vodd", fn(x8023 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8022(x8023))
  }), t8024), @int.asm_arith_tac), @tactics.all_tac])
  let t8018 = @tactics.subgoal_then(@term_syntax.parse_term("1 < (v : Num)"), (x8015 : @kernel.Thm) => @tactics.label_tac("vlarge", x8015))
  let t8012 = @tactics.pop_assum((x8009 : @kernel.Thm) => @tactics.label_tac("vnotone", x8009))
  let t8003 = @tactics.use_then("nextpower", (x8000 : @kernel.Thm) => @tactics.accept_tac(x8000))
  let t7999 = @simp.once_rewrite_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t8004 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP")])), t7999), t8003)
  let t8005 = @list.List([@tactics.use_then("continuous", (x7996 : @kernel.Thm) => @tactics.accept_tac(x7996)), @int.asm_arith_tac, t8004])
  let t7995 = @tactics.repeat_tac(@tactics.conj_tac)
  let t7992 = @term_syntax.parse_term("(b : Num)")
  let t7993 = @term_syntax.parse_term("SUC((a : Num))")
  let t7994 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7993, t7992]), thm_store.get("HAS_PERIOD_POWER2_MONO")))
  let t7990 = @tactics.disch_then((x7987 : @kernel.Thm) => @tactics.label_tac("nextpower", x7987))
  let t7991 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), t7990])
  let t7983 = @term_syntax.parse_term("2")
  let t7984 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t7985 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Num)"), t7984, t7983]), thm_store.get("HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE")))
  let t7981 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7980 = @simp.asm_rewrite_tac(@list.List([]))
  let t7978 = @term_syntax.parse_term("2")
  let t7979 = @term_syntax.parse_term("(u : Num)")
  let t7982 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ITER(EXP(2, (a : Num)), (f : (Real) -> Real))"), t7979, t7978]), thm_store.get("ODD_PERIOD_IMP_EVEN_PERIOD"))), t7980), t7981), @tactics.all_tac])
  let t8006 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (a : Num)), (f : (Real) -> Real)), 2)"), (x7975 : @kernel.Thm) => @tactics.label_tac("iterperiod2", x7975)), t7982), t7985), @tactics.ants_tac), t7991), t7994), t7995), t8005)
  let t7972 = @tactics.use_then("lifted", (x7969 : @kernel.Thm) => @tactics.accept_tac(x7969))
  let t7973 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.disch_then(fn(x7967 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x7967
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  }), t7972)])
  let t7965 = @term_syntax.parse_term("(b : Num)")
  let t7966 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t7965]), thm_store.get("POWER2_SPLIT")))
  let t7963 = @tactics.disch_then((x7960 : @kernel.Thm) => @tactics.label_tac("lifted", x7960))
  let t7956 = @tactics.use_then("iterpower", (x7953 : @kernel.Thm) => @tactics.accept_tac(x7953))
  let t7952 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXP"), @arith.thm("LT_NZ"), @arith.thm("EXP_EQ_0")]))
  let t7957 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("EVEN_POS_IMP_GT_1")), t7952), @int.asm_arith_tac)
  let t7958 = @list.List([@tactics.use_then("continuous", (x7949 : @kernel.Thm) => @tactics.accept_tac(x7949)), t7957, t7956])
  let t7964 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t7958), t7963])
  let t7946 = @term_syntax.parse_term("EXP(2, (b : Num) - (a : Num))")
  let t7947 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t7948 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Num)"), t7947, t7946]), thm_store.get("HAS_PERIOD_ITER_POWER2_IMP_MULTIPLE")))
  let t7939 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LT_NZ"), @arith.thm("EXP_EQ_0")])), @int.arith_tac)
  let t7940 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXP")])), @int.asm_arith_tac)
  let t7941 = @tactics.use_then("oddperiod", (x7936 : @kernel.Thm) => @tactics.accept_tac(x7936))
  let t7942 = @tactics.use_then("ularge", (x7933 : @kernel.Thm) => @tactics.accept_tac(x7933))
  let t7943 = @tactics.use_then("uodd", (x7930 : @kernel.Thm) => @tactics.accept_tac(x7930))
  let t7944 = @list.List([@tactics.use_then("itercontinuous", (x7927 : @kernel.Thm) => @tactics.accept_tac(x7927)), t7943, t7942, t7941, t7940, t7939])
  let t7926 = @tactics.repeat_tac(@tactics.conj_tac)
  let t7924 = @term_syntax.parse_term("EXP(2, (b : Num) - (a : Num))")
  let t7925 = @term_syntax.parse_term("(u : Num)")
  let t7945 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ITER(EXP(2, (a : Num)), (f : (Real) -> Real))"), t7925, t7924]), thm_store.get("ODD_PERIOD_IMP_EVEN_PERIOD"))), t7926), t7944), @tactics.all_tac])
  let t8007 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (a : Num)), (f : (Real) -> Real)), EXP(2, (b : Num) - a))"), (x7921 : @kernel.Thm) => @tactics.label_tac("iterpower", x7921)), t7945), t7948), @tactics.ants_tac), t7964), t7966), @tactics.ants_tac), t7973), t8006])
  let t7919 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Num) < (b : Num)"))
  let t7918 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t8013 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum((x7915 : @kernel.Thm) => @tactics.subst_all_tac(x7915)), t7918), t7919), t8007), t8012])
  let t7914 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Num) == 1"))
  let t7912 = @simp.asm_rewrite_tac(@list.List([]))
  let t7913 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ODD_GT_1_IMP_GT_2")), t7912), @tactics.all_tac])
  let t7911 = @tactics.subgoal_then(@term_syntax.parse_term("2 < (u : Num)"), (x7908 : @kernel.Thm) => @tactics.label_tac("ugt2", x7908))
  let t7905 = @tactics.use_then("period", (x7902 : @kernel.Thm) => @tactics.accept_tac(x7902))
  let t7900 = @term_syntax.parse_term("(u : Num)")
  let t7901 = @term_syntax.parse_term("(a : Num)")
  let t7906 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t7901, t7900]), thm_store.get("HAS_PERIOD_POWER2_MULTIPLE_IMP_ITER"))), t7905), @tactics.all_tac])
  let t7899 = @tactics.subgoal_then(@term_syntax.parse_term("has_period(ITER(EXP(2, (a : Num)), (f : (Real) -> Real)), (u : Num))"), (x7896 : @kernel.Thm) => @tactics.label_tac("oddperiod", x7896))
  let t7893 = @tactics.use_then("continuous", (x7890 : @kernel.Thm) => @tactics.accept_tac(x7890))
  let t7894 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REAL_CONTINUOUS_ON_ITER")), t7893), @tactics.all_tac])
  let t7889 = @tactics.subgoal_then(@term_syntax.parse_term("real_continuous_on(ITER(EXP(2, (a : Num)), (f : (Real) -> Real)), UNIV)"), (x7886 : @kernel.Thm) => @tactics.label_tac("itercontinuous", x7886))
  let t7884 = @theorems.intro_tac("continuous uodd ularge vodd period later")
  let t8105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7884), t7889), t7894), t7899), t7906), t7911), t7913), t7914), t8013), t8018), t8025), t8029), t8032), t8104)
  thm_store.set("ODD_FACTOR_PERIOD_IMP_LATER_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : Num, ∀ u : Num, ∀ b : Num, ∀ v : Num, real_continuous_on(f, UNIV) && ODD(u) && 1 < u && ODD(v) && has_period(f, EXP(2, a) * u) && (v == 1 || a < b || a == b && u < v) → has_period(f, EXP(2, b) * v)"), t8105))
}

///|
/// sarkovskii_precedes
fn step_120() -> Unit raise {
  thm_store.set("sarkovskii_precedes", @pair.new_definition(@term_syntax.parse_term("(sarkovskii_precedes : (Num, Num) -> Bool)((m : Num), (n : Num)) == (∃ a : Num, ∃ b : Num, ∃ u : Num, ∃ v : Num, ODD(u) && ODD(v) && m == EXP(2, a) * u && n == EXP(2, b) * v && (1 < u && (v == 1 || a < b || a == b && u < v) || u == 1 && v == 1 && b < a))")))
}

///|
/// SARKOVSKII_PRECEDES_POS
fn step_121() -> Unit raise {
  let t8121 = @simp.asm_rewrite_tac(@list.List([]))
  let t8120 = @tactics.match_mp_tac(thm_store.get("ODD_POS"))
  let t8119 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8118 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT"), @arith.thm("EXP_LT_0")]))
  let t8122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("neq", (x8115 : @kernel.Thm) => @tactics.subst1_tac(x8115)), t8118), t8119), t8120), t8121)
  let t8114 = @simp.asm_rewrite_tac(@list.List([]))
  let t8113 = @tactics.match_mp_tac(thm_store.get("ODD_POS"))
  let t8112 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8111 = @simp.rewrite_tac(@list.List([@arith.thm("LT_MULT"), @arith.thm("EXP_LT_0")]))
  let t8123 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("meq", (x8108 : @kernel.Thm) => @tactics.subst1_tac(x8108)), t8111), t8112), t8113), t8114), t8122])
  let t8107 = @theorems.intro_tac("@a b u v. uodd vodd meq neq _")
  let t8106 = @simp.rewrite_tac(@list.List([thm_store.get("sarkovskii_precedes")]))
  let t8124 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8106), t8107), @tactics.conj_tac), t8123)
  thm_store.set("SARKOVSKII_PRECEDES_POS", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, sarkovskii_precedes(m, n) → 0 < m && 0 < n"), t8124))
}

///|
/// ODD_POWER2_FACTOR_LE
fn step_122() -> Unit raise {
  let t8161 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("LE_REFL")]))
  let t8160 = @simp.asm_rewrite_tac(@list.List([]))
  let t8159 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8158 = @simp.rewrite_tac(@list.List([@arith.thm("ODD_MULT"), @arith.thm("ODD_EXP")]))
  let t8157 = @tactics.use_then("factors", fn(x8155 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8155
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t8154 = @tactics.use_then("uodd", (x8151 : @kernel.Thm) => @tactics.mp_tac(x8151))
  let t8150 = @simp.asm_rewrite_tac(@list.List([]))
  let t8162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(c : Num) == 0")), t8150), t8154), t8157), t8158), t8159), t8160), t8161])
  let t8149 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Num) == 0"), (x8146 : @kernel.Thm) => @tactics.subst_all_tac(x8146))
  let t8144 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_ADD"), @equal.gsym(@arith.thm("MULT_ASSOC")), @arith.thm("EQ_MULT_LCANCEL"), @arith.thm("EXP_EQ_0")]))
  let t8143 = @tactics.use_then("split", fn(x8141 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8141
    @simp.rewrite_tac(@list.List([th]))
  })
  let t8145 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("eq", (x8138 : @kernel.Thm) => @tactics.mp_tac(x8138)), t8143), t8144), @int.arith_tac), @tactics.all_tac])
  let t8137 = @tactics.subgoal_then(@term_syntax.parse_term("(u : Num) == EXP(2, (c : Num)) * (v : Num)"), (x8134 : @kernel.Thm) => @tactics.label_tac("factors", x8134))
  let t8132 = @theorems.intro_tac("@c. split")
  let t8129 = @simp.rewrite_rule(@list.List([@arith.thm("LE_EXISTS")]))
  let t8131 = @tactics.use_then("le", fn(x8130 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8129(x8130))
  })
  let t8125 = @theorems.intro_tac("uodd eq le")
  let t8163 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8125), t8131), t8132), t8137), t8145), t8149), t8162)
  thm_store.set("ODD_POWER2_FACTOR_LE", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ u : Num, ∀ v : Num, ODD(u) && EXP(2, a) * u == EXP(2, b) * v && a <= b → b <= a"), t8163))
}

///|
/// ODD_POWER2_FACTOR_UNIQUE
fn step_123() -> Unit raise {
  let t8199 = @simp.rewrite_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL"), @arith.thm("EXP_EQ_0")]))
  let t8198 = @tactics.use_then("exponents", fn(x8196 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8196
    @simp.rewrite_tac(@list.List([th]))
  })
  let t8200 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("eq", (x8193 : @kernel.Thm) => @tactics.mp_tac(x8193)), t8198), t8199), @int.arith_tac)
  let t8201 = @list.List([@tactics.use_then("exponents", (x8190 : @kernel.Thm) => @tactics.accept_tac(x8190)), t8200])
  let t8185 = @simp.asm_rewrite_tac(@list.List([]))
  let t8182 = @term_syntax.parse_term("(u : Num)")
  let t8183 = @term_syntax.parse_term("(v : Num)")
  let t8184 = @term_syntax.parse_term("(a : Num)")
  let t8186 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : Num)"), t8184, t8183, t8182]), thm_store.get("ODD_POWER2_FACTOR_LE"))), t8185), @int.asm_arith_tac])
  let t8187 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(a : Num) <= (b : Num)"), (x8179 : @kernel.Thm) => @tactics.mp_tac(x8179)), t8186)
  let t8177 = @simp.asm_rewrite_tac(@list.List([]))
  let t8174 = @term_syntax.parse_term("(v : Num)")
  let t8175 = @term_syntax.parse_term("(u : Num)")
  let t8176 = @term_syntax.parse_term("(b : Num)")
  let t8178 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Num)"), t8176, t8175, t8174]), thm_store.get("ODD_POWER2_FACTOR_LE"))), t8177), @int.asm_arith_tac])
  let t8188 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(b : Num) <= (a : Num)"), (x8171 : @kernel.Thm) => @tactics.mp_tac(x8171)), t8178), t8187])
  let t8170 = @term_syntax.parse_term("(b : Num)")
  let t8189 = @list.List([@tactics.thenl(@tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t8170]), @arith.thm("LE_CASES"))), t8188), @tactics.all_tac])
  let t8169 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) == (b : Num)"), (x8166 : @kernel.Thm) => @tactics.label_tac("exponents", x8166))
  let t8164 = @theorems.intro_tac("uodd vodd eq")
  let t8202 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8164), t8169), t8189), @tactics.conj_tac), t8201)
  thm_store.set("ODD_POWER2_FACTOR_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ u : Num, ∀ v : Num, ODD(u) && ODD(v) && EXP(2, a) * u == EXP(2, b) * v → a == b && u == v"), t8202))
}

///|
/// SARKOVSKII_PRECEDES_ODD_FACTORS
fn step_124() -> Unit raise {
  let t8223 = @simp.asm_rewrite_tac(@list.List([]))
  let t8219 = @term_syntax.parse_term("(v : Num)")
  let t8220 = @term_syntax.parse_term("(u : Num)")
  let t8221 = @term_syntax.parse_term("(b : Num)")
  let t8222 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(a : Num)"), t8221, t8220, t8219]))
  let t8224 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x8213 : @kernel.Thm) => @tactics.label_tac("order", x8213)), t8222), t8223)
  let t8210 = @simp.asm_rewrite_tac(@list.List([]))
  let t8209 = @simp.asm_rewrite_tac(@list.List([]))
  let t8211 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ODD_POWER2_FACTOR_UNIQUE")), t8209), t8210])
  let t8208 = @tactics.subgoal_then(@term_syntax.parse_term("(b : Num) == (d : Num) && (v : Num) == (x : Num)"), @tactics.strip_assume_tac)
  let t8206 = @simp.asm_rewrite_tac(@list.List([]))
  let t8207 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ODD_POWER2_FACTOR_UNIQUE")), t8206), @tactics.all_tac])
  let t8205 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) == (c : Num) && (u : Num) == (w : Num)"), @tactics.strip_assume_tac)
  let t8225 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@theorems.intro_tac("@c d w x. wodd xodd first second order"), t8205), t8207), t8208), t8211), t8224])
  let t8204 = @simp.rewrite_tac(@list.List([thm_store.get("sarkovskii_precedes")]))
  let t8203 = @theorems.intro_tac("uodd vodd")
  let t8226 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8203), t8204), @tactics.eq_tac), t8225)
  thm_store.set("SARKOVSKII_PRECEDES_ODD_FACTORS", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ u : Num, ∀ v : Num, ODD(u) && ODD(v) → sarkovskii_precedes(EXP(2, a) * u, EXP(2, b) * v) == (1 < u && (v == 1 || a < b || a == b && u < v) || u == 1 && v == 1 && b < a)"), t8226))
}

///|
/// SARKOVSKII_PRECEDES_IRREFLEXIVE
fn step_125() -> Unit raise {
  let t8235 = @tactics.use_then("second", fn(x8233 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8233
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t8232 = @tactics.use_then("first", fn(x8230 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8230
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t8229 = @simp.asm_rewrite_tac(@list.List([]))
  let t8236 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ODD_POWER2_FACTOR_UNIQUE")), t8229), t8232), t8235), @int.asm_arith_tac])
  let t8228 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) == (b : Num) && (u : Num) == (v : Num)"), @tactics.strip_assume_tac)
  let t8227 = @theorems.intro_tac("@a b u v. uodd vodd first second order")
  let t8237 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("sarkovskii_precedes")]))), t8227), t8228), t8236)
  thm_store.set("SARKOVSKII_PRECEDES_IRREFLEXIVE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !sarkovskii_precedes(n, n)"), t8237))
}

///|
/// SARKOVSKII_PRECEDES_TRANSITIVE
fn step_126() -> Unit raise {
  let t8268 = @simp.asm_simp_tac(@list.List([thm_store.get("SARKOVSKII_PRECEDES_ODD_FACTORS")]))
  let t8267 = @tactics.use_then("peq", fn(x8265 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x8265
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t8264 = @tactics.use_then("meq", fn(x8262 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x8262
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t8260 = @tactics.use_then("neqprime", fn(x8258 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8258
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t8257 = @tactics.use_then("neq", fn(x8255 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8255
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t8254 = @simp.asm_rewrite_tac(@list.List([]))
  let t8261 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ODD_POWER2_FACTOR_UNIQUE")), t8254), t8257), t8260), @tactics.all_tac])
  let t8253 = @tactics.subgoal_then(@term_syntax.parse_term("(b : Num) == (c : Num) && (v : Num) == (w : Num)"), @tactics.strip_assume_tac)
  let t8252 = @theorems.intro_tac("@c d w x. wodd xodd neqprime peq order2")
  let t8249 = @simp.rewrite_rule(@list.List([thm_store.get("sarkovskii_precedes")]))
  let t8251 = @tactics.use_then("second", fn(x8250 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8249(x8250))
  })
  let t8245 = @theorems.intro_tac("@a b u v. uodd vodd meq neq order1")
  let t8242 = @simp.rewrite_rule(@list.List([thm_store.get("sarkovskii_precedes")]))
  let t8244 = @tactics.use_then("first", fn(x8243 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8242(x8243))
  })
  let t8238 = @theorems.intro_tac("first second")
  let t8269 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8238), t8244), t8245), t8251), t8252), t8253), t8261), t8264), t8267), t8268), @int.asm_arith_tac)
  thm_store.set("SARKOVSKII_PRECEDES_TRANSITIVE", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, sarkovskii_precedes(m, n) && sarkovskii_precedes(n, p) → sarkovskii_precedes(m, p)"), t8269))
}

///|
/// SARKOVSKII_PRECEDES_ASYMMETRIC
fn step_127() -> Unit raise {
  let t8270 = @meson.meson_tac(@list.List([thm_store.get("SARKOVSKII_PRECEDES_TRANSITIVE"), thm_store.get("SARKOVSKII_PRECEDES_IRREFLEXIVE")]))
  thm_store.set("SARKOVSKII_PRECEDES_ASYMMETRIC", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, sarkovskii_precedes(m, n) → !sarkovskii_precedes(n, m)"), t8270))
}

///|
/// SARKOVSKII_PRECEDES_TRICHOTOMY
fn step_128() -> Unit raise {
  let t8294 = @simp.asm_rewrite_tac(@list.List([]))
  let t8293 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Num) == (v : Num)"))
  let t8292 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Num) == (b : Num)"))
  let t8291 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Num) == 1"))
  let t8290 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Num) == 1"))
  let t8289 = @simp.asm_simp_tac(@list.List([thm_store.get("SARKOVSKII_PRECEDES_ODD_FACTORS")]))
  let t8288 = @tactics.use_then("neq", (x8285 : @kernel.Thm) => @tactics.subst_all_tac(x8285))
  let t8284 = @tactics.use_then("meq", (x8281 : @kernel.Thm) => @tactics.subst_all_tac(x8281))
  let t8279 = @simp.asm_rewrite_tac(@list.List([]))
  let t8280 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(thm_store.get("ODD_POS"))), t8279), @tactics.all_tac])
  let t8278 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (u : Num) && 0 < (v : Num)"), @tactics.strip_assume_tac)
  let t8277 = @theorems.intro_tac("@b v. vodd neq")
  let t8276 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("LT_NZ"))]))
  let t8275 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @arith.thm("EVEN_ODD_DECOMPOSITION")))
  let t8274 = @theorems.intro_tac("@a u. uodd meq")
  let t8273 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("LT_NZ"))]))
  let t8272 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), @arith.thm("EVEN_ODD_DECOMPOSITION")))
  let t8271 = @theorems.intro_tac("mpos npos")
  let t8295 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8271), t8272), t8273), t8274), t8275), t8276), t8277), t8278), t8280), t8284), t8288), t8289), t8290), t8291), t8292), t8293), t8294), @int.asm_arith_tac)
  thm_store.set("SARKOVSKII_PRECEDES_TRICHOTOMY", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, 0 < m && 0 < n → m == n || sarkovskii_precedes(m, n) || sarkovskii_precedes(n, m)"), t8295))
}

///|
/// SARKOVSKII_PRECEDES_3
fn step_129() -> Unit raise {
  let t8327 = @simp.asm_rewrite_tac(@list.List([]))
  let t8328 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(u : Num)"), thm_store.get("ODD_GT_1_IMP_GT_2"))), t8327), @int.asm_arith_tac)])
  let t8326 = @theorems.intro_tac("ularge (aneg | _ usmall)")
  let t8325 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8324 = @tactics.remove_then("order", (x8321 : @kernel.Thm) => @tactics.mp_tac(x8321))
  let t8316 = @tactics.use_then("three", fn(x8315 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(@equal.sym(x8315))
  })
  let t8317 = @tactics.then_tac(@tactics.conv_tac(@calc_num.num_reduce_conv), t8316)
  let t8318 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8319 = @list.List([@tactics.use_then("vodd", (x8309 : @kernel.Thm) => @tactics.accept_tac(x8309)), t8318, t8317])
  let t8308 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8305 = @term_syntax.parse_term("3")
  let t8306 = @term_syntax.parse_term("(v : Num)")
  let t8307 = @term_syntax.parse_term("0")
  let t8320 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : Num)"), t8307, t8306, t8305]), thm_store.get("ODD_POWER2_FACTOR_UNIQUE"))), t8308), t8319), @tactics.all_tac])
  let t8303 = @tactics.conjuncts_then2((x8297 : @kernel.Thm) => @tactics.subst_all_tac(x8297), (x8300 : @kernel.Thm) => @tactics.subst_all_tac(x8300))
  let t8304 = @tactics.subgoal_then(@term_syntax.parse_term("(b : Num) == 0 && (v : Num) == 3"), t8303)
  let t8296 = @theorems.intro_tac("@a b u v. uodd vodd _ three order")
  let t8329 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("sarkovskii_precedes")]))), t8296), t8304), t8320), t8324), t8325), t8326), t8328)
  thm_store.set("SARKOVSKII_PRECEDES_3", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !sarkovskii_precedes(n, 3)"), t8329))
}

///|
/// SARKOVSKII_3_PRECEDES
fn step_130() -> Unit raise {
  let t8353 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SARKOVSKII_PRECEDES_3")]))
  let t8351 = @term_syntax.parse_term("(n : Num)")
  let t8352 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("3"), t8351]), thm_store.get("SARKOVSKII_PRECEDES_TRICHOTOMY")))
  let t8354 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x8348 : @kernel.Thm) => @tactics.label_tac("neq", x8348)), t8352), t8353), @int.arith_tac)
  let t8346 = @simp.rewrite_tac(@list.List([thm_store.get("SARKOVSKII_PRECEDES_IRREFLEXIVE")]))
  let t8345 = @tactics.use_then("precedes", (x8342 : @kernel.Thm) => @tactics.mp_tac(x8342))
  let t8341 = @tactics.disch_then((x8338 : @kernel.Thm) => @tactics.subst_all_tac(x8338))
  let t8355 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x8335 : @kernel.Thm) => @tactics.label_tac("precedes", x8335)), t8341), t8345), t8346), t8354])
  let t8356 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then((x8331 : @kernel.Thm) => @tactics.label_tac("npos", x8331))), @tactics.eq_tac), t8355)
  thm_store.set("SARKOVSKII_3_PRECEDES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 0 < n → sarkovskii_precedes(3, n) == !(n == 3)"), t8356))
}

///|
/// SARKOVSKII_1_PRECEDES
fn step_131() -> Unit raise {
  let t8386 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8385 = @tactics.remove_then("order", (x8382 : @kernel.Thm) => @tactics.mp_tac(x8382))
  let t8377 = @tactics.use_then("one", fn(x8376 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(@equal.sym(x8376))
  })
  let t8378 = @tactics.then_tac(@tactics.conv_tac(@calc_num.num_reduce_conv), t8377)
  let t8379 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t8380 = @list.List([@tactics.use_then("uodd", (x8370 : @kernel.Thm) => @tactics.accept_tac(x8370)), t8379, t8378])
  let t8369 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8366 = @term_syntax.parse_term("1")
  let t8367 = @term_syntax.parse_term("(u : Num)")
  let t8368 = @term_syntax.parse_term("0")
  let t8381 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Num)"), t8368, t8367, t8366]), thm_store.get("ODD_POWER2_FACTOR_UNIQUE"))), t8369), t8380), @tactics.all_tac])
  let t8364 = @tactics.conjuncts_then2((x8358 : @kernel.Thm) => @tactics.subst_all_tac(x8358), (x8361 : @kernel.Thm) => @tactics.subst_all_tac(x8361))
  let t8365 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Num) == 0 && (u : Num) == 1"), t8364)
  let t8357 = @theorems.intro_tac("@a b u v. uodd _ one _ order")
  let t8387 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("sarkovskii_precedes")]))), t8357), t8365), t8381), t8385), t8386), @int.arith_tac)
  thm_store.set("SARKOVSKII_1_PRECEDES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !sarkovskii_precedes(1, n)"), t8387))
}

///|
/// SARKOVSKII_PRECEDES_1
fn step_132() -> Unit raise {
  let t8411 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SARKOVSKII_1_PRECEDES")]))
  let t8409 = @term_syntax.parse_term("1")
  let t8410 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t8409]), thm_store.get("SARKOVSKII_PRECEDES_TRICHOTOMY")))
  let t8412 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x8406 : @kernel.Thm) => @tactics.label_tac("neq", x8406)), t8410), t8411), @int.arith_tac)
  let t8404 = @simp.rewrite_tac(@list.List([thm_store.get("SARKOVSKII_PRECEDES_IRREFLEXIVE")]))
  let t8403 = @tactics.use_then("precedes", (x8400 : @kernel.Thm) => @tactics.mp_tac(x8400))
  let t8399 = @tactics.disch_then((x8396 : @kernel.Thm) => @tactics.subst_all_tac(x8396))
  let t8413 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x8393 : @kernel.Thm) => @tactics.label_tac("precedes", x8393)), t8399), t8403), t8404), t8412])
  let t8414 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then((x8389 : @kernel.Thm) => @tactics.label_tac("npos", x8389))), @tactics.eq_tac), t8413)
  thm_store.set("SARKOVSKII_PRECEDES_1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 0 < n → sarkovskii_precedes(n, 1) == !(n == 1)"), t8414))
}

///|
/// SARKOVSKII_PRECEDES_IMP_PERIOD
fn step_133() -> Unit raise {
  let t8492 = @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(m : Num) == EXP(2, (a : Num)) * 1")), @arith.thm("MULT_CLAUSES")]))
  let t8494 = @tactics.use_then("period", fn(x8493 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t8492(x8493))
  })
  let t8495 = @list.List([@tactics.use_then("continuous", (x8486 : @kernel.Thm) => @tactics.accept_tac(x8486)), @int.asm_arith_tac, t8494])
  let t8485 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8482 = @term_syntax.parse_term("(b : Num)")
  let t8483 = @term_syntax.parse_term("(a : Num)")
  let t8484 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8483, t8482]), thm_store.get("HAS_PERIOD_POWER2_MONO")))
  let t8481 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t8480 = @tactics.use_then("vone", (x8477 : @kernel.Thm) => @tactics.subst_all_tac(x8477))
  let t8496 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("uone", (x8474 : @kernel.Thm) => @tactics.subst_all_tac(x8474)), t8480), t8481), t8484), t8485), t8495)
  let t8468 = @tactics.use_then("later", (x8465 : @kernel.Thm) => @tactics.accept_tac(x8465))
  let t8463 = @simp.rewrite_rule(@list.List([@kernel.assume_rule(@term_syntax.parse_term("(m : Num) == EXP(2, (a : Num)) * (u : Num)"))]))
  let t8469 = @tactics.use_then("period", fn(x8464 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t8463(x8464))
  })
  let t8470 = @tactics.use_then("vodd", (x8457 : @kernel.Thm) => @tactics.accept_tac(x8457))
  let t8471 = @tactics.use_then("ularge", (x8454 : @kernel.Thm) => @tactics.accept_tac(x8454))
  let t8472 = @tactics.use_then("uodd", (x8451 : @kernel.Thm) => @tactics.accept_tac(x8451))
  let t8473 = @list.List([@tactics.use_then("continuous", (x8448 : @kernel.Thm) => @tactics.accept_tac(x8448)), t8472, t8471, t8470, t8469, t8468])
  let t8447 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8443 = @term_syntax.parse_term("(v : Num)")
  let t8444 = @term_syntax.parse_term("(b : Num)")
  let t8445 = @term_syntax.parse_term("(u : Num)")
  let t8446 = @term_syntax.parse_term("(a : Num)")
  let t8497 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8446, t8445, t8444, t8443]), thm_store.get("ODD_FACTOR_PERIOD_IMP_LATER_PERIOD"))), t8447), t8473), t8496])
  let t8441 = @tactics.conjuncts_then2((x8430 : @kernel.Thm) => @tactics.label_tac("uone", x8430), @tactics.conjuncts_then2((x8434 : @kernel.Thm) => @tactics.label_tac("vone", x8434), (x8438 : @kernel.Thm) => @tactics.label_tac("ba", x8438)))
  let t8442 = @tactics.use_then("order", @tactics.disj_cases_then2(@tactics.conjuncts_then2((x8422 : @kernel.Thm) => @tactics.label_tac("ularge", x8422), (x8426 : @kernel.Thm) => @tactics.label_tac("later", x8426)), t8441))
  let t8420 = @tactics.use_then("neq", (x8417 : @kernel.Thm) => @tactics.subst1_tac(x8417))
  let t8416 = @theorems.intro_tac("continuous (@a b u v. uodd vodd meq neq order) period")
  let t8415 = @simp.rewrite_tac(@list.List([thm_store.get("sarkovskii_precedes")]))
  let t8498 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8415), t8416), t8420), t8442), t8497)
  thm_store.set("SARKOVSKII_PRECEDES_IMP_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ m : Num, ∀ n : Num, real_continuous_on(f, UNIV) && sarkovskii_precedes(m, n) && has_period(f, m) → has_period(f, n)"), t8498))
}

///|
/// SARKOVSKII_THEOREM
fn step_134() -> Unit raise {
  let t8519 = @tactics.use_then("period", (x8516 : @kernel.Thm) => @tactics.accept_tac(x8516))
  let t8520 = @tactics.use_then("precedes", (x8513 : @kernel.Thm) => @tactics.accept_tac(x8513))
  let t8521 = @list.List([@tactics.use_then("continuous", (x8510 : @kernel.Thm) => @tactics.accept_tac(x8510)), t8520, t8519])
  let t8509 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8507 = @term_syntax.parse_term("(n : Num)")
  let t8508 = @term_syntax.parse_term("(m : Num)")
  let t8522 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8508, t8507]), thm_store.get("SARKOVSKII_PRECEDES_IMP_PERIOD"))), t8509), t8521)
  let t8523 = @list.List([@tactics.use_then("eq", fn(x8500 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8500
    let t8505 = @simp.rewrite_rule(@list.List([th]))
    @tactics.use_then("period", fn(x8506 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.accept_tac)(t8505(x8506))
    })
  }), t8522])
  let t8499 = @theorems.intro_tac("continuous (eq | precedes) period")
  let t8524 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8499), t8523)
  thm_store.set("SARKOVSKII_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ m : Num, ∀ n : Num, real_continuous_on(f, UNIV) && (m == n || sarkovskii_precedes(m, n)) && has_period(f, m) → has_period(f, n)"), t8524))
}

///|
/// PERIOD_3_IMP_ALL_PERIODS
fn step_135() -> Unit raise {
  let t8529 = @simp.asm_simp_tac(@list.List([thm_store.get("SARKOVSKII_3_PRECEDES")]))
  let t8526 = @term_syntax.parse_term("(n : Num)")
  let t8527 = @term_syntax.parse_term("3")
  let t8528 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8527, t8526]), thm_store.get("SARKOVSKII_THEOREM")))
  let t8525 = @theorems.intro_tac("continuous npos period")
  let t8530 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8525), t8528), t8529), @int.arith_tac)
  thm_store.set("PERIOD_3_IMP_ALL_PERIODS", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ n : Num, real_continuous_on(f, UNIV) && 0 < n && has_period(f, 3) → has_period(f, n)"), t8530))
}

///|
/// has_period_on
fn step_136() -> Unit raise {
  thm_store.set("has_period_on", @pair.new_definition(@term_syntax.parse_term("(has_period_on : ((A) -> A, Num, (A) -> Bool) -> Bool)((f : (A) -> A), (n : Num), (s : (A) -> Bool)) == (∃ x : A, IN(x, s) && minimal_period(f, n, x))")))
}

///|
/// REAL_CONTINUOUS_ON_EQ_CONTINUOUS_MAP
fn step_137() -> Unit raise {
  let t8569 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_SUB")]))
  let t8564 = @term_syntax.parse_term("(e : Real)")
  let t8565 = @list.List([@term_syntax.parse_term("(a : Real)"), t8564])
  let t8568 = @tactics.first_x_assum(fn(x8567 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8566 : @kernel.Thm) => @bool.specl(t8565, x8566))(x8567))
  })
  let t8560 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t8570 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))), @tactics.disch_tac), t8560), @tactics.disch_tac), t8568), t8569)
  let t8559 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_SUB")]))
  let t8555 = @term_syntax.parse_term("(e : Real)")
  let t8558 = @tactics.disch_then(fn(x8557 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8556 : @kernel.Thm) => @bool.spec(t8555, x8556))(x8557))
  })
  let t8551 = @simp.asm_rewrite_tac(@list.List([]))
  let t8547 = @term_syntax.parse_term("(a : Real)")
  let t8550 = @tactics.first_x_assum(fn(x8549 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8548 : @kernel.Thm) => @bool.spec(t8547, x8548))(x8549))
  })
  let t8543 = @term_syntax.parse_term("(e : Real)")
  let t8571 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Real)"), t8543]))), @tactics.strip_tac), t8550), t8551), t8558), t8559), t8570])
  let t8542 = @simp.gen_rewrite_tac(fn(x8541 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x8535 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s8536 = @equal.rand_conv(x8535)
      fn(x8537 : @kernel.Term) -> @kernel.Thm raise {
        s8536(x8537)
      }
    })((fn(x8538 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s8539 = @equal.once_depth_conv(x8538)
      fn(x8540 : @kernel.Term) -> @kernel.Thm raise {
        s8539(x8540)
      }
    })(x8541))
  }, @list.List([@real.thm("REAL_ABS_SUB")]))
  let t8534 = @tactics.repeat_tac(@tactics.gen_tac)
  let t8533 = @simp.rewrite_tac(@list.List([@metric.thm("SUBMETRIC"), @metric.thm("REAL_EUCLIDEAN_METRIC"), @sets.thm("IN_UNIV"), @sets.thm("IN_INTER")]))
  let t8532 = @simp.rewrite_tac(@list.List([@metric.thm("METRIC_CONTINUOUS_MAP"), @realanalysis.thm("real_continuous_on")]))
  let t8531 = @equal.gsym(@metric.thm("MTOPOLOGY_SUBMETRIC"))
  let t8572 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@metric.thm("MTOPOLOGY_REAL_EUCLIDEAN_METRIC")), t8531])), t8532), t8533), t8534), t8542), @tactics.eq_tac), t8571)
  thm_store.set("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, real_continuous_on(f, s) == continuous_map((subtopology(euclideanreal, s), euclideanreal), f)"), t8572))
}

///|
/// REAL_HOMEOMORPHISM
fn step_138() -> Unit raise {
  let t8573 = @simp.rewrite_tac(@list.List([@metric.thm("homeomorphic_maps"), @metric.thm("CONTINUOUS_MAP_IN_SUBTOPOLOGY"), @metric.thm("TOPSPACE_EUCLIDEANREAL_SUBTOPOLOGY"), thm_store.get("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_MAP")]))
  let t8574 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8573), @itab.itaut_tac)
  thm_store.set("REAL_HOMEOMORPHISM", @tactics.prove(@term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, ∀ h : (Real) -> Real, ∀ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, t)), (h, k)) == (real_continuous_on(h, s) && SUBSET(IMAGE(h, s), t) && real_continuous_on(k, t) && SUBSET(IMAGE(k, t), s) && (∀ x : Real, IN(x, s) → k(h(x)) == x) && (∀ y : Real, IN(y, t) → h(k(y)) == y))"), t8574))
}

///|
/// ITER_CONJUGATE_ON
fn step_139() -> Unit raise {
  let t8604 = @tactics.use_then("iterinside", (x8601 : @kernel.Thm) => @tactics.accept_tac(x8601))
  let t8598 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8600 = @tactics.use_then("invariant", fn(x8599 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t8598(x8599))
  })
  let t8597 = @tactics.use_then("leftinv", fn(x8595 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8595
    @simp.asm_simp_tac(@list.List([th_1]))
  })
  let t8594 = @tactics.use_then("iterate", fn(x8592 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8592
    @simp.rewrite_tac(@list.List([th]))
  })
  let t8591 = @simp.rewrite_tac(@list.List([@iter.thm("ITER"), @trivia.thm("o_THM")]))
  let t8590 = @theorems.intro_tac("iterate iterinside")
  let t8589 = @simp.asm_rewrite_tac(@list.List([]))
  let t8585 = @term_syntax.parse_term("(x : Real)")
  let t8588 = @tactics.first_x_assum(fn(x8587 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8586 : @kernel.Thm) => @bool.spec(t8585, x8586))(x8587))
  })
  let t8581 = @tactics.disch_then((x8578 : @kernel.Thm) => @tactics.label_tac("inside", x8578))
  let t8605 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t8581), t8588), t8589), t8590), t8591), t8594), t8597), t8600), t8604)
  let t8606 = @list.List([@simp.simp_tac(@list.List([@iter.thm("ITER")])), t8605])
  let t8576 = @theorems.intro_tac("(_ _ _ _ leftinv _) invariant")
  let t8575 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_HOMEOMORPHISM")]))
  let t8607 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8575), t8576), @nums.induct_tac), t8606)
  thm_store.set("ITER_CONJUGATE_ON", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ h : (Real) -> Real, ∀ k : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, t)), (h, k)) && SUBSET(IMAGE(f, s), s) → (∀ n : Num, ∀ x : Real, IN(x, s) → ITER(n, o(h, o(f, k)), h(x)) == h(ITER(n, f, x)) && IN(ITER(n, f, x), s))"), t8607))
}

///|
/// MINIMAL_PERIOD_CONJUGATE_ON
fn step_140() -> Unit raise {
  let t8654 = @tactics.use_then("periodic", fn(x8652 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8652
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t8655 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("minimal_period")])), t8654)
  let t8650 = @tactics.then_tac(@tactics.disch_then((x8647 : @kernel.Thm) => @tactics.subst1_tac(x8647)), @tactics.refl_tac)
  let t8646 = @simp.asm_simp_tac(@list.List([]))
  let t8644 = @kernel.assume_rule(@term_syntax.parse_term("(h : (Real) -> Real)(ITER((m : Num), (f : (Real) -> Real), (x : Real))) == h(x)"))
  let t8645 = @tactics.mp_tac(@equal.beta_rule(@equal.ap_term(@term_syntax.parse_term("(k : (Real) -> Real)"), t8644)))
  let t8651 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x8641 : @kernel.Thm) => @tactics.label_tac("same", x8641)), t8645), t8646), t8650])
  let t8639 = @tactics.use_then("iterate", fn(x8637 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8637
    @simp.rewrite_tac(@list.List([th]))
  })
  let t8636 = @theorems.intro_tac("_ _ _ _ leftinv _")
  let t8633 = @simp.rewrite_rule(@list.List([thm_store.get("REAL_HOMEOMORPHISM")]))
  let t8635 = @tactics.use_then("homeomorphism", fn(x8634 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8633(x8634))
  })
  let t8629 = @theorems.intro_tac("iterate iterinside")
  let t8628 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t8623 = @term_syntax.parse_term("(x : Real)")
  let t8624 = @list.List([@term_syntax.parse_term("(m : Num)"), t8623])
  let t8627 = @tactics.disch_then(fn(x8626 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8625 : @kernel.Thm) => @bool.specl(t8624, x8625))(x8626))
  })
  let t8619 = @simp.asm_rewrite_tac(@list.List([]))
  let t8614 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t8615 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8616 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t8617 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t8618 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8617, t8616, t8615, t8614]), thm_store.get("ITER_CONJUGATE_ON")))
  let t8656 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t8618), t8619), t8627), t8628), t8629), t8635), t8636), t8639), @tactics.eq_tac), t8651), t8655])
  let t8613 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, periodic_point(o((h : (Real) -> Real), o((f : (Real) -> Real), (k : (Real) -> Real))), m, h((x : Real))) == periodic_point(f, m, x)"), (x8610 : @kernel.Thm) => @tactics.label_tac("periodic", x8610))
  let t8608 = @theorems.intro_tac("homeomorphism invariant inside")
  let t8657 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8608), t8613), t8656)
  thm_store.set("MINIMAL_PERIOD_CONJUGATE_ON", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ h : (Real) -> Real, ∀ k : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, ∀ n : Num, ∀ x : Real, homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, t)), (h, k)) && SUBSET(IMAGE(f, s), s) && IN(x, s) → minimal_period(o(h, o(f, k)), n, h(x)) == minimal_period(f, n, x)"), t8657))
}

///|
/// HAS_PERIOD_ON_CONJUGATE
fn step_141() -> Unit raise {
  let t8708 = @tactics.use_then("rightinv", fn(x8706 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8706
    @simp.asm_simp_tac(@list.List([th]))
  })
  let t8709 = @tactics.then_tac(@tactics.disch_then((x8703 : @kernel.Thm) => @tactics.mp_tac(x8703)), t8708)
  let t8702 = @tactics.use_then("inside", (x8699 : @kernel.Thm) => @tactics.accept_tac(x8699))
  let t8696 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8698 = @tactics.use_then("kinto", fn(x8697 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t8696(x8697))
  })
  let t8710 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t8698), t8702), t8709])
  let t8690 = @term_syntax.parse_term("(k : (Real) -> Real)((y : Real))")
  let t8691 = @term_syntax.parse_term("(n : Num)")
  let t8692 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t8693 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8694 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t8695 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t8711 = @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8695, t8694, t8693, t8692, t8691, t8690]), thm_store.get("MINIMAL_PERIOD_CONJUGATE_ON"))), @tactics.ants_tac), t8710)
  let t8689 = @tactics.use_then("inside", (x8686 : @kernel.Thm) => @tactics.accept_tac(x8686))
  let t8684 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8712 = @list.List([@tactics.then_tac(@tactics.use_then("kinto", fn(x8685 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t8684(x8685))
  }), t8689), t8711])
  let t8683 = @tactics.exists_tac(@term_syntax.parse_term("(k : (Real) -> Real)((y : Real))"))
  let t8713 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("@y. inside minimal"), t8683), @tactics.conj_tac), t8712)
  let t8680 = @simp.asm_rewrite_tac(@list.List([]))
  let t8674 = @term_syntax.parse_term("(x : Real)")
  let t8675 = @term_syntax.parse_term("(n : Num)")
  let t8676 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t8677 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8678 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t8679 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t8681 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8679, t8678, t8677, t8676, t8675, t8674]), thm_store.get("MINIMAL_PERIOD_CONJUGATE_ON"))), t8680)
  let t8673 = @tactics.use_then("inside", (x8670 : @kernel.Thm) => @tactics.accept_tac(x8670))
  let t8668 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8682 = @list.List([@tactics.then_tac(@tactics.use_then("hinto", fn(x8669 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t8668(x8669))
  }), t8673), t8681])
  let t8667 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Real) -> Real)((x : Real))"))
  let t8714 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("@x. inside minimal"), t8667), @tactics.conj_tac), t8682), t8713])
  let t8666 = @simp.rewrite_tac(@list.List([thm_store.get("has_period_on")]))
  let t8665 = @theorems.intro_tac("_ hinto _ kinto leftinv rightinv")
  let t8662 = @simp.rewrite_rule(@list.List([thm_store.get("REAL_HOMEOMORPHISM")]))
  let t8664 = @tactics.use_then("homeomorphism", fn(x8663 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8662(x8663))
  })
  let t8658 = @theorems.intro_tac("homeomorphism invariant")
  let t8715 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8658), t8664), t8665), t8666), @tactics.eq_tac), t8714)
  thm_store.set("HAS_PERIOD_ON_CONJUGATE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ h : (Real) -> Real, ∀ k : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, ∀ n : Num, homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, t)), (h, k)) && SUBSET(IMAGE(f, s), s) → has_period_on(f, n, s) == has_period_on(o(h, o(f, k)), n, t)"), t8715))
}

///|
/// REAL_CONTINUOUS_EXTENSION_INTO_REALINTERVAL
fn step_142() -> Unit raise {
  let t8758 = @tactics.use_then("agrees", (x8755 : @kernel.Thm) => @tactics.accept_tac(x8755))
  let t8754 = @simp.rewrite_tac(@list.List([@metric.thm("TOPSPACE_EUCLIDEANREAL"), @sets.thm("IN_UNIV")]))
  let t8753 = @tactics.use_then("intog", @tactics.match_mp_tac)
  let t8752 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t8759 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_UNIV")])), t8752), t8753), t8754)
  let t8751 = @tactics.use_then("continuousg", (x8748 : @kernel.Thm) => @tactics.accept_tac(x8748))
  let t8747 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.thm("TOPSPACE_EUCLIDEANREAL")), @metric.thm("SUBTOPOLOGY_TOPSPACE")]))
  let t8760 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_MAP")])), t8747), t8751), t8759, t8758])
  let t8746 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8745 = @tactics.exists_tac(@term_syntax.parse_term("(g : (Real) -> Real)"))
  let t8743 = @theorems.intro_tac("@g. continuousg intog agrees")
  let t8735 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8737 = @tactics.use_then("invariant", fn(x8736 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t8735(x8736))
  })
  let t8731 = @tactics.use_then("continuous", (x8728 : @kernel.Thm) => @tactics.accept_tac(x8728))
  let t8738 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_MAP"))])), t8731)
  let t8739 = @tactics.use_then("nonempty", (x8725 : @kernel.Thm) => @tactics.accept_tac(x8725))
  let t8740 = @tactics.use_then("interval", (x8722 : @kernel.Thm) => @tactics.accept_tac(x8722))
  let t8741 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@metric.thm("REAL_CLOSED_IN"))]))
  let t8721 = @simp.rewrite_tac(@list.List([@metric.thm("NORMAL_SPACE_MTOPOLOGY")]))
  let t8742 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@metric.thm("MTOPOLOGY_REAL_EUCLIDEAN_METRIC"))])), t8721), t8741, t8740, t8739, t8738, t8737])
  let t8744 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t8742), t8743])
  let t8717 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8718 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8719 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t8720 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("euclideanreal"), t8719, t8718, t8717]), @metric.thm("TIETZE_EXTENSION_REALINTERVAL")))
  let t8716 = @theorems.intro_tac("closed interval nonempty continuous invariant")
  let t8761 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8716), t8720), @tactics.ants_tac), t8744), t8745), t8746), t8760)
  thm_store.set("REAL_CONTINUOUS_EXTENSION_INTO_REALINTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, real_closed(s) && is_realinterval(s) && !(s == {}) && real_continuous_on(f, s) && SUBSET(IMAGE(f, s), s) → (∃ g : (Real) -> Real, real_continuous_on(g, UNIV) && SUBSET(IMAGE(g, UNIV), s) && (∀ x : Real, IN(x, s) → g(x) == f(x)))"), t8761))
}

///|
/// ITER_EQ_ON_EXTENSION
fn step_143() -> Unit raise {
  let t8790 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t8788 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8791 = @tactics.then_tac(@tactics.use_then("into", fn(x8789 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t8788(x8789))
  }), t8790)
  let t8787 = @tactics.use_then("iterinside", (x8784 : @kernel.Thm) => @tactics.accept_tac(x8784))
  let t8783 = @tactics.use_then("iterate", fn(x8781 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x8781
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t8792 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("agrees", @tactics.match_mp_tac), t8783), t8787), t8791])
  let t8780 = @tactics.use_then("iterate", fn(x8778 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8778
    @simp.rewrite_tac(@list.List([th]))
  })
  let t8777 = @simp.rewrite_tac(@list.List([@iter.thm("ITER")]))
  let t8776 = @theorems.intro_tac("iterate iterinside")
  let t8775 = @simp.asm_rewrite_tac(@list.List([]))
  let t8771 = @term_syntax.parse_term("(x : A)")
  let t8774 = @tactics.first_x_assum(fn(x8773 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8772 : @kernel.Thm) => @bool.spec(t8771, x8772))(x8773))
  })
  let t8767 = @tactics.disch_then((x8764 : @kernel.Thm) => @tactics.label_tac("inside", x8764))
  let t8793 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), t8767), t8774), t8775), t8776), t8777), t8780), @tactics.conj_tac), t8792)
  let t8794 = @list.List([@simp.simp_tac(@list.List([@iter.thm("ITER")])), t8793])
  let t8762 = @theorems.intro_tac("into agrees")
  let t8795 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8762), @nums.induct_tac), t8794)
  thm_store.set("ITER_EQ_ON_EXTENSION", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ g : (A) -> A, ∀ s : (A) -> Bool, SUBSET(IMAGE(f, UNIV), s) && (∀ x : A, IN(x, s) → f(x) == g(x)) → (∀ n : Num, ∀ x : A, IN(x, s) → ITER(n, f, x) == ITER(n, g, x) && IN(ITER(n, f, x), s))"), t8795))
}

///|
/// MINIMAL_PERIOD_EQ_ON_EXTENSION
fn step_144() -> Unit raise {
  let t8818 = @tactics.use_then("periodic", fn(x8816 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x8816
    @simp.rewrite_tac(@list.List([th]))
  })
  let t8819 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("minimal_period")])), t8818)
  let t8815 = @meson.meson_tac(@list.List([]))
  let t8814 = @simp.asm_rewrite_tac(@list.List([thm_store.get("periodic_point")]))
  let t8809 = @term_syntax.parse_term("(x : A)")
  let t8810 = @list.List([@term_syntax.parse_term("(m : Num)"), t8809])
  let t8813 = @tactics.disch_then(fn(x8812 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8811 : @kernel.Thm) => @bool.specl(t8810, x8811))(x8812))
  })
  let t8805 = @simp.asm_rewrite_tac(@list.List([]))
  let t8802 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t8803 = @term_syntax.parse_term("(g : (A) -> A)")
  let t8804 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t8803, t8802]), thm_store.get("ITER_EQ_ON_EXTENSION")))
  let t8820 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t8804), t8805), t8813), t8814), t8815), t8819])
  let t8801 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, periodic_point((f : (A) -> A), m, (x : A)) == periodic_point((g : (A) -> A), m, x)"), (x8798 : @kernel.Thm) => @tactics.label_tac("periodic", x8798))
  let t8796 = @theorems.intro_tac("into agrees inside")
  let t8821 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8796), t8801), t8820)
  thm_store.set("MINIMAL_PERIOD_EQ_ON_EXTENSION", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ g : (A) -> A, ∀ s : (A) -> Bool, ∀ n : Num, ∀ x : A, SUBSET(IMAGE(f, UNIV), s) && (∀ y : A, IN(y, s) → f(y) == g(y)) && IN(x, s) → minimal_period(f, n, x) == minimal_period(g, n, x)"), t8821))
}

///|
/// PERIODIC_POINT_IN_EXTENSION_RANGE
fn step_145() -> Unit raise {
  let t8850 = @meson.meson_tac(@list.List([]))
  let t8849 = @simp.rewrite_tac(@list.List([thm_store.get("periodic_point"), @iter.thm("ITER")]))
  let t8848 = @tactics.use_then("periodic", (x8845 : @kernel.Thm) => @tactics.mp_tac(x8845))
  let t8844 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t8840 = @term_syntax.parse_term("ITER((m : Num), (f : (A) -> A), (x : A))")
  let t8843 = @tactics.disch_then(fn(x8842 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x8841 : @kernel.Thm) => @bool.spec(t8840, x8841))(x8842))
  })
  let t8834 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t8836 = @tactics.use_then("into", fn(x8835 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8834(x8835))
  })
  let t8830 = @tactics.disch_then(@tactics.disj_cases_then2((x8824 : @kernel.Thm) => @tactics.subst_all_tac(x8824), @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))((x8827 : @kernel.Thm) => @tactics.subst_all_tac(x8827))))
  let t8823 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @nums.thm("num_CASES")))
  let t8822 = @theorems.intro_tac("into positive periodic")
  let t8851 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8822), t8823), t8830), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t8836), t8843), t8844), t8848), t8849), t8850)
  thm_store.set("PERIODIC_POINT_IN_EXTENSION_RANGE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ s : (A) -> Bool, ∀ n : Num, ∀ x : A, SUBSET(IMAGE(f, UNIV), s) && 0 < n && periodic_point(f, n, x) → IN(x, s)"), t8851))
}

///|
/// HAS_PERIOD_EXTENSION_EQ
fn step_146() -> Unit raise {
  let t8894 = @simp.asm_rewrite_tac(@list.List([]))
  let t8889 = @term_syntax.parse_term("(x : A)")
  let t8890 = @term_syntax.parse_term("(n : Num)")
  let t8891 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t8892 = @term_syntax.parse_term("(g : (A) -> A)")
  let t8893 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t8892, t8891, t8890, t8889]), thm_store.get("MINIMAL_PERIOD_EQ_ON_EXTENSION")))
  let t8888 = @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))
  let t8895 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@theorems.intro_tac("@x. inside minimal"), t8888), t8893), t8894)
  let t8887 = @simp.asm_rewrite_tac(@list.List([]))
  let t8882 = @term_syntax.parse_term("(x : A)")
  let t8883 = @term_syntax.parse_term("(n : Num)")
  let t8884 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t8885 = @term_syntax.parse_term("(g : (A) -> A)")
  let t8886 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t8885, t8884, t8883, t8882]), thm_store.get("MINIMAL_PERIOD_EQ_ON_EXTENSION")))
  let t8881 = @simp.asm_rewrite_tac(@list.List([]))
  let t8880 = @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))
  let t8874 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_PERIODIC"))
  let t8876 = @tactics.use_then("minimal", fn(x8875 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t8874(x8875))
  })
  let t8869 = @drule.match_mp(thm_store.get("MINIMAL_PERIOD_POS"))
  let t8877 = @tactics.use_then("minimal", fn(x8870 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t8869(x8870))
  })
  let t8878 = @list.List([@tactics.use_then("into", (x8863 : @kernel.Thm) => @tactics.accept_tac(x8863)), t8877, t8876])
  let t8862 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8859 = @term_syntax.parse_term("(x : A)")
  let t8860 = @term_syntax.parse_term("(n : Num)")
  let t8861 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t8879 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (A) -> A)"), t8861, t8860, t8859]), thm_store.get("PERIODIC_POINT_IN_EXTENSION_RANGE"))), t8862), t8878), @tactics.all_tac])
  let t8858 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"), (x8855 : @kernel.Thm) => @tactics.label_tac("inside", x8855))
  let t8896 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@theorems.intro_tac("@x. minimal"), t8858), t8879), t8880), t8881), t8886), t8887), t8895])
  let t8853 = @simp.rewrite_tac(@list.List([thm_store.get("has_period"), thm_store.get("has_period_on")]))
  let t8852 = @theorems.intro_tac("into agrees")
  let t8897 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8852), t8853), @tactics.eq_tac), t8896)
  thm_store.set("HAS_PERIOD_EXTENSION_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> A, ∀ g : (A) -> A, ∀ s : (A) -> Bool, ∀ n : Num, SUBSET(IMAGE(f, UNIV), s) && (∀ x : A, IN(x, s) → f(x) == g(x)) → has_period(f, n) == has_period_on(g, n, s)"), t8897))
}

///|
/// SARKOVSKII_THEOREM_CLOSED_REALINTERVAL
fn step_147() -> Unit raise {
  let t8937 = @simp.asm_rewrite_tac(@list.List([]))
  let t8933 = @term_syntax.parse_term("(n : Num)")
  let t8934 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8935 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t8936 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t8935, t8934, t8933]), thm_store.get("HAS_PERIOD_EXTENSION_EQ")))
  let t8931 = @simp.asm_rewrite_tac(@list.List([]))
  let t8929 = @term_syntax.parse_term("(n : Num)")
  let t8930 = @term_syntax.parse_term("(m : Num)")
  let t8932 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t8930, t8929]), thm_store.get("SARKOVSKII_THEOREM"))), t8931), @tactics.all_tac])
  let t8928 = @tactics.subgoal_then(@term_syntax.parse_term("has_period((g : (Real) -> Real), (n : Num))"), (x8925 : @kernel.Thm) => @tactics.label_tac("targetg", x8925))
  let t8922 = @simp.asm_rewrite_tac(@list.List([]))
  let t8919 = @term_syntax.parse_term("(m : Num)")
  let t8920 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8921 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t8923 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t8921, t8920, t8919]), thm_store.get("HAS_PERIOD_EXTENSION_EQ"))), t8922), @tactics.all_tac])
  let t8918 = @tactics.subgoal_then(@term_syntax.parse_term("has_period((g : (Real) -> Real), (m : Num))"), (x8915 : @kernel.Thm) => @tactics.label_tac("periodg", x8915))
  let t8912 = @theorems.intro_tac("@g. continuousg intog agrees")
  let t8913 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t8912])
  let t8910 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t8911 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t8910]), thm_store.get("REAL_CONTINUOUS_EXTENSION_INTO_REALINTERVAL")))
  let t8908 = @sets.set_tac(@list.List([]))
  let t8907 = @simp.rewrite_tac(@list.List([thm_store.get("has_period_on")]))
  let t8909 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("period", (x8904 : @kernel.Thm) => @tactics.mp_tac(x8904)), t8907), t8908), @tactics.all_tac])
  let t8903 = @tactics.subgoal_then(@term_syntax.parse_term("!((s : (Real) -> Bool) == {})"), (x8900 : @kernel.Thm) => @tactics.label_tac("nonempty", x8900))
  let t8898 = @theorems.intro_tac("closed interval continuous invariant order period")
  let t8938 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8898), t8903), t8909), t8911), @tactics.ants_tac), t8913), t8918), t8923), t8928), t8932), t8936), t8937)
  thm_store.set("SARKOVSKII_THEOREM_CLOSED_REALINTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ m : Num, ∀ n : Num, real_closed(s) && is_realinterval(s) && real_continuous_on(f, s) && SUBSET(IMAGE(f, s), s) && (m == n || sarkovskii_precedes(m, n)) && has_period_on(f, m, s) → has_period_on(f, n, s)"), t8938))
}

///|
/// SARKOVSKII_THEOREM_HOMEOMORPHIC_CLOSED
fn step_148() -> Unit raise {
  let t9063 = @simp.asm_rewrite_tac(@list.List([]))
  let t9057 = @term_syntax.parse_term("(n : Num)")
  let t9058 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t9059 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t9060 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9061 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9062 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t9061, t9060, t9059, t9058, t9057]), thm_store.get("HAS_PERIOD_ON_CONJUGATE")))
  let t9055 = @simp.asm_rewrite_tac(@list.List([]))
  let t9052 = @term_syntax.parse_term("(n : Num)")
  let t9053 = @term_syntax.parse_term("(m : Num)")
  let t9054 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t9056 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o((h : (Real) -> Real), o((f : (Real) -> Real), (k : (Real) -> Real)))"), t9054, t9053, t9052]), thm_store.get("SARKOVSKII_THEOREM_CLOSED_REALINTERVAL"))), t9055), @tactics.all_tac])
  let t9051 = @tactics.subgoal_then(@term_syntax.parse_term("has_period_on(o((h : (Real) -> Real), o((f : (Real) -> Real), (k : (Real) -> Real))), (n : Num), (t : (Real) -> Bool))"), (x9048 : @kernel.Thm) => @tactics.label_tac("conjugatetarget", x9048))
  let t9045 = @simp.asm_rewrite_tac(@list.List([]))
  let t9040 = @term_syntax.parse_term("(m : Num)")
  let t9041 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t9042 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t9043 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9044 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9046 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t9044, t9043, t9042, t9041, t9040]), thm_store.get("HAS_PERIOD_ON_CONJUGATE"))), t9045), @tactics.all_tac])
  let t9039 = @tactics.subgoal_then(@term_syntax.parse_term("has_period_on(o((h : (Real) -> Real), o((f : (Real) -> Real), (k : (Real) -> Real))), (m : Num), (t : (Real) -> Bool))"), (x9036 : @kernel.Thm) => @tactics.label_tac("conjugateperiod", x9036))
  let t9033 = @tactics.use_then("finside", (x9030 : @kernel.Thm) => @tactics.accept_tac(x9030))
  let t9027 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t9029 = @tactics.use_then("hinto", fn(x9028 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t9027(x9028))
  })
  let t9025 = @tactics.use_then("kinside", (x9022 : @kernel.Thm) => @tactics.accept_tac(x9022))
  let t9020 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t9026 = @list.List([@tactics.then_tac(@tactics.use_then("invariant", fn(x9021 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t9020(x9021))
  }), t9025), @tactics.all_tac])
  let t9019 = @tactics.subgoal_then(@term_syntax.parse_term("IN((f : (Real) -> Real)((k : (Real) -> Real)((x : Real))), (s : (Real) -> Bool))"), (x9016 : @kernel.Thm) => @tactics.label_tac("finside", x9016))
  let t9013 = @tactics.use_then("inside", (x9010 : @kernel.Thm) => @tactics.accept_tac(x9010))
  let t9008 = @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t9014 = @list.List([@tactics.then_tac(@tactics.use_then("kinto", fn(x9009 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t9008(x9009))
  }), t9013), @tactics.all_tac])
  let t9007 = @tactics.subgoal_then(@term_syntax.parse_term("IN((k : (Real) -> Real)((x : Real)), (s : (Real) -> Bool))"), (x9004 : @kernel.Thm) => @tactics.label_tac("kinside", x9004))
  let t9002 = @tactics.disch_then((x8999 : @kernel.Thm) => @tactics.label_tac("inside", x8999))
  let t8997 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t9034 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM")])), t8997), t9002), t9007), t9014), t9019), t9026), t9029), t9033), @tactics.all_tac])
  let t8996 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE(o((h : (Real) -> Real), o((f : (Real) -> Real), (k : (Real) -> Real))), (t : (Real) -> Bool)), t)"), (x8993 : @kernel.Thm) => @tactics.label_tac("conjugateinvariant", x8993))
  let t8983 = @tactics.use_then("invariant", (x8980 : @kernel.Thm) => @tactics.accept_tac(x8980))
  let t8979 = @tactics.use_then("kinto", (x8976 : @kernel.Thm) => @tactics.accept_tac(x8976))
  let t8975 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t8974 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((k : (Real) -> Real), (t : (Real) -> Bool))"))
  let t8973 = @tactics.match_mp_tac(@sets.thm("SUBSET_TRANS"))
  let t8984 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("IMAGE_SUBSET")), t8973), t8974), t8975), t8979), t8983])
  let t8972 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Real) -> Real), (s : (Real) -> Bool))"))
  let t8985 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("SUBSET_TRANS")), t8972), @tactics.conj_tac), t8984)
  let t8986 = @list.List([@tactics.use_then("hcontinuous", (x8969 : @kernel.Thm) => @tactics.accept_tac(x8969)), t8985])
  let t8968 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Real) -> Bool)"))
  let t8987 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t8968), @tactics.conj_tac), t8986)
  let t8965 = @tactics.use_then("kinto", (x8962 : @kernel.Thm) => @tactics.accept_tac(x8962))
  let t8961 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t8960 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((k : (Real) -> Real), (t : (Real) -> Bool))"))
  let t8966 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("SUBSET_TRANS")), t8960), t8961), t8965)
  let t8967 = @list.List([@tactics.use_then("continuous", (x8957 : @kernel.Thm) => @tactics.accept_tac(x8957)), t8966])
  let t8956 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Real) -> Bool)"))
  let t8988 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t8956), @tactics.conj_tac), t8967), t8987])
  let t8989 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE")), @tactics.conj_tac), t8988)
  let t8990 = @list.List([@tactics.use_then("kcontinuous", (x8953 : @kernel.Thm) => @tactics.accept_tac(x8953)), t8989])
  let t8952 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t8991 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")])), t8952), @tactics.conj_tac), t8990), @tactics.all_tac])
  let t8951 = @tactics.subgoal_then(@term_syntax.parse_term("real_continuous_on(o((h : (Real) -> Real), o((f : (Real) -> Real), (k : (Real) -> Real))), (t : (Real) -> Bool))"), (x8948 : @kernel.Thm) => @tactics.label_tac("conjugatecontinuous", x8948))
  let t8946 = @theorems.intro_tac("hcontinuous hinto kcontinuous kinto _ _")
  let t8943 = @simp.rewrite_rule(@list.List([thm_store.get("REAL_HOMEOMORPHISM")]))
  let t8945 = @tactics.use_then("homeomorphism", fn(x8944 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t8943(x8944))
  })
  let t8939 = @theorems.intro_tac(("homeomorphism closed interval continuous invariant order " + "period"))
  let t9064 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t8939), t8945), t8946), t8951), t8991), t8996), t9034), t9039), t9046), t9051), t9056), t9062), t9063)
  thm_store.set("SARKOVSKII_THEOREM_HOMEOMORPHIC_CLOSED", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, ∀ h : (Real) -> Real, ∀ k : (Real) -> Real, ∀ m : Num, ∀ n : Num, homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, t)), (h, k)) && real_closed(t) && is_realinterval(t) && real_continuous_on(f, s) && SUBSET(IMAGE(f, s), s) && (m == n || sarkovskii_precedes(m, n)) && has_period_on(f, m, s) → has_period_on(f, n, s)"), t9064))
}

///|
/// REAL_AFFINITY_HOMEOMORPHISM
fn step_149() -> Unit raise {
  let t9107 = @tactics.conv_tac(@calc_rat.real_field)
  let t9106 = @tactics.use_then("nonzero", (x9103 : @kernel.Thm) => @tactics.mp_tac(x9103))
  let t9102 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t9108 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")])), t9102), @tactics.disch_tac), t9106), t9107)
  let t9101 = @tactics.conv_tac(@calc_rat.real_field)
  let t9100 = @tactics.use_then("nonzero", (x9097 : @kernel.Thm) => @tactics.mp_tac(x9097))
  let t9109 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t9100), t9101)
  let t9095 = @tactics.use_then("inside", (x9092 : @kernel.Thm) => @tactics.accept_tac(x9092))
  let t9091 = @tactics.conv_tac(@calc_rat.real_field)
  let t9096 = @list.List([@tactics.then_tac(@tactics.use_then("nonzero", (x9088 : @kernel.Thm) => @tactics.mp_tac(x9088)), t9091), t9095])
  let t9087 = @tactics.subgoal_then(@term_syntax.parse_term("((c : Real) * (x : Real) + (d : Real) - d) / c == x"), (x9084 : @kernel.Thm) => @tactics.subst1_tac(x9084))
  let t9083 = @tactics.disch_then((x9080 : @kernel.Thm) => @tactics.label_tac("inside", x9080))
  let t9078 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t9110 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])), t9078), t9083), t9087), t9096)
  let t9077 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t9076 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUB"))
  let t9075 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t9111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_DIV")), t9075), t9076), t9077)
  let t9112 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t9074 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t9073 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL"))
  let t9072 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t9113 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_ADD")), t9072), t9073), t9074), t9112, t9111, t9110, t9109, t9108])
  let t9071 = @tactics.repeat_tac(@tactics.conj_tac)
  let t9070 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_HOMEOMORPHISM")]))
  let t9069 = @tactics.disch_then((x9066 : @kernel.Thm) => @tactics.label_tac("nonzero", x9066))
  let t9114 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9069), t9070), t9071), t9113)
  thm_store.set("REAL_AFFINITY_HOMEOMORPHISM", @tactics.prove(@term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ c : Real, ∀ d : Real, !(c == real_of_num(0)) → homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, IMAGE((x : Real) => c * x + d, s))), ((x : Real) => c * x + d, (y : Real) => (y - d) / c))"), t9114))
}

///|
/// REAL_EXP_HOMEOMORPHISM
fn step_150() -> Unit raise {
  let t9118 = @simp.simp_tac(@list.List([@transcendentals.thm("EXP_LOG")]))
  let t9119 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t9118)
  let t9120 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @transcendentals.thm("LOG_EXP")]))
  let t9121 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t9117 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t9122 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LOG")), t9117)
  let t9116 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LT")]))
  let t9123 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9116)
  let t9124 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EXP")])), t9123, t9122, t9121, t9120, t9119])
  let t9115 = @tactics.repeat_tac(@tactics.conj_tac)
  let t9125 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("REAL_HOMEOMORPHISM")])), t9115), t9124)
  thm_store.set("REAL_EXP_HOMEOMORPHISM", @tactics.prove(@term_syntax.parse_term("homeomorphic_maps((subtopology(euclideanreal, UNIV), subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x})), (exp, log))"), t9125))
}

///|
/// REAL_SHRINK_NONNEGATIVE_HOMEOMORPHISM
fn step_151() -> Unit raise {
  let t9194 = @simp.asm_rewrite_tac(@list.List([]))
  let t9193 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")]))
  let t9192 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) == y"), fn(x9190 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9190
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9189 = @tactics.match_mp_tac(@calc_rat.thm("REAL_SHRINK_GROW"))
  let t9188 = @tactics.repeat_tac(@tactics.strip_tac)
  let t9195 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t9188), t9189), t9192), t9193), t9194)
  let t9196 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @calc_rat.thm("REAL_GROW_SHRINK")]))
  let t9185 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t9186 = @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t9185), @calc_rat.asm_real_arith_tac)
  let t9184 = @simp.asm_rewrite_tac(@list.List([]))
  let t9187 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")])), t9184), t9186])
  let t9183 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) == y"), (x9180 : @kernel.Thm) => @tactics.assume_tac(x9180))
  let t9179 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9197 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9179), @tactics.strip_tac), t9183), t9187)
  let t9174 = @simp.asm_rewrite_tac(@list.List([]))
  let t9175 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")])), t9174), @calc_rat.asm_real_arith_tac])
  let t9173 = @tactics.subgoal_then(@term_syntax.parse_term("abs((y : Real)) == y"), (x9170 : @kernel.Thm) => @tactics.assume_tac(x9170))
  let t9169 = @tactics.repeat_tac(@tactics.strip_tac)
  let t9176 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t9169), t9173), t9175)
  let t9168 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @class.thm("ETA_AX")]))
  let t9166 = @term_syntax.parse_term("{(x : Real) | real_of_num(0) <= x && x < real_of_num(1)}")
  let t9167 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => x"), t9166]), @realanalysis.thm("REAL_CONTINUOUS_ON_ABS")))
  let t9165 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t9177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUB")), t9165), t9167), t9168)
  let t9178 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")])), t9177, t9176])
  let t9164 = @tactics.repeat_tac(@tactics.conj_tac)
  let t9198 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_DIV")), t9164), t9178)
  let t9161 = @simp.asm_rewrite_tac(@list.List([]))
  let t9160 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @calc_rat.thm("REAL_SHRINK_RANGE")))
  let t9158 = @tactics.use_then("shrinknonnegative", (x9155 : @kernel.Thm) => @tactics.accept_tac(x9155))
  let t9159 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")])), t9158), @tactics.all_tac])
  let t9154 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) / (real_of_num(1) + abs(x))) == x / (real_of_num(1) + abs(x))"), (x9151 : @kernel.Thm) => @tactics.label_tac("absshrink", x9151))
  let t9148 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t9147 = @term_syntax.parse_term("(x : Real)")
  let t9149 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t9147]), @calc_rat.thm("REAL_SHRINK_LE"))), t9148), @tactics.all_tac])
  let t9162 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (x : Real) / (real_of_num(1) + abs(x))"), (x9144 : @kernel.Thm) => @tactics.label_tac("shrinknonnegative", x9144)), t9149), t9154), t9159), t9160), t9161)
  let t9142 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t9141 = @term_syntax.parse_term("(x : Real)")
  let t9163 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t9141]), @calc_rat.thm("REAL_SHRINK_LE"))), t9142), t9162])
  let t9140 = @tactics.disch_then((x9137 : @kernel.Thm) => @tactics.label_tac("nonnegative", x9137))
  let t9135 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t9199 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9135), t9140), @tactics.conj_tac), t9163)
  let t9132 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), @calc_rat.real_arith_tac)
  let t9131 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @class.thm("ETA_AX")]))
  let t9129 = @term_syntax.parse_term("{(x : Real) | real_of_num(0) <= x}")
  let t9130 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => x"), t9129]), @realanalysis.thm("REAL_CONTINUOUS_ON_ABS")))
  let t9128 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t9133 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_ADD")), t9128), t9130), t9131)
  let t9134 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")])), t9133, t9132])
  let t9127 = @tactics.repeat_tac(@tactics.conj_tac)
  let t9200 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_DIV")), t9127), t9134), t9199, t9198, t9197, t9196, t9195])
  let t9126 = @tactics.repeat_tac(@tactics.conj_tac)
  let t9201 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("REAL_HOMEOMORPHISM")])), t9126), t9200)
  thm_store.set("REAL_SHRINK_NONNEGATIVE_HOMEOMORPHISM", @tactics.prove(@term_syntax.parse_term("homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x}), subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x && x < real_of_num(1)})), ((x : Real) => x / (real_of_num(1) + abs(x)), (y : Real) => y / (real_of_num(1) - abs(y))))"), t9201))
}

///|
/// REAL_UNIT_OPEN_HOMEOMORPHIC_UNIV
fn step_152() -> Unit raise {
  let t9233 = @tactics.use_then("affinity", @tactics.match_mp_tac)
  let t9232 = @simp.asm_rewrite_tac(@list.List([]))
  let t9231 = @tactics.exists_tac(@term_syntax.parse_term("subtopology(euclideanreal, real_interval((-real_of_num(1), real_of_num(1))))"))
  let t9230 = @tactics.match_mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_COMPOSE"))
  let t9228 = @term_syntax.parse_term("o((x : Real) => (x - -real_of_num(1)) / real_of_num(2), (y : Real) => y / (real_of_num(1) + abs(y)))")
  let t9229 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("o((y : Real) => y / (real_of_num(1) - abs(y)), (x : Real) => real_of_num(2) * x + -real_of_num(1))"), t9228]))
  let t9223 = @simp.rewrite_tac(@list.List([@metric.thm("HOMEOMORPHIC_MAPS_SYM"), @metric.thm("SUBTOPOLOGY_UNIV")]))
  let t9224 = @list.List([@tactics.then_tac(@tactics.mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_REAL_SHRINK")), t9223), @tactics.all_tac])
  let t9222 = @tactics.subgoal_then(@term_syntax.parse_term("homeomorphic_maps((subtopology(euclideanreal, real_interval((-real_of_num(1), real_of_num(1)))), subtopology(euclideanreal, UNIV)), ((y : Real) => y / (real_of_num(1) - abs(y)), (x : Real) => x / (real_of_num(1) + abs(x))))"), (x9219 : @kernel.Thm) => @tactics.label_tac("grow", x9219))
  let t9216 = @tactics.disch_then((x9213 : @kernel.Thm) => @tactics.label_tac("affinity", x9213))
  let t9209 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t9210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("((y : Real) + real_of_num(1)) / real_of_num(2)"))), t9209), @calc_rat.asm_real_arith_tac)
  let t9211 = @list.List([@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)), @calc_rat.asm_real_arith_tac), t9210])
  let t9208 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9217 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")])), t9208), @tactics.eq_tac), t9211), t9216])
  let t9207 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Real) => real_of_num(2) * x + -real_of_num(1), {(x : Real) | real_of_num(0) < x && x < real_of_num(1)}) == real_interval((-real_of_num(1), real_of_num(1)))"), fn(x9205 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9205
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9204 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9202 = @term_syntax.parse_term("-real_of_num(1)")
  let t9203 = @term_syntax.parse_term("real_of_num(2)")
  let t9234 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Real) | real_of_num(0) < x && x < real_of_num(1)}"), t9203, t9202]), thm_store.get("REAL_AFFINITY_HOMEOMORPHISM"))), t9204), t9207), t9217), t9222), t9224), t9229), t9230), t9231), t9232), t9233), @calc_rat.real_arith_tac)
  thm_store.set("REAL_UNIT_OPEN_HOMEOMORPHIC_UNIV", @tactics.prove(@term_syntax.parse_term("∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x && x < real_of_num(1)}), subtopology(euclideanreal, UNIV)), (h, k))"), t9234))
}

///|
/// REAL_UNIT_HALFOPEN_HOMEOMORPHIC_NONNEGATIVE
fn step_153() -> Unit raise {
  let t9235 = @meson.meson_tac(@list.List([@metric.thm("HOMEOMORPHIC_MAPS_SYM")]))
  let t9236 = @tactics.then_tac(@tactics.mp_tac(thm_store.get("REAL_SHRINK_NONNEGATIVE_HOMEOMORPHISM")), t9235)
  thm_store.set("REAL_UNIT_HALFOPEN_HOMEOMORPHIC_NONNEGATIVE", @tactics.prove(@term_syntax.parse_term("homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x && x < real_of_num(1)}), subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x})), ((y : Real) => y / (real_of_num(1) - abs(y)), (x : Real) => x / (real_of_num(1) + abs(x))))"), t9236))
}

///|
/// REAL_NORMALIZE_OPEN_INTERVAL
fn step_154() -> Unit raise {
  let t9280 = @meson.meson_tac(@list.List([]))
  let t9273 = @tactics.match_mp_tac(@real.thm("REAL_LT_LMUL"))
  let t9274 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x9270 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s9271 = @equal.rand_conv(x9270)
    fn(x9272 : @kernel.Term) -> @kernel.Thm raise {
      s9271(x9272)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))])), t9273), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t9275 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((b : Real) - (a : Real)) * (y : Real) < b - a"), (x9267 : @kernel.Thm) => @tactics.mp_tac(x9267)), t9274)
  let t9266 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t9276 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < ((b : Real) - (a : Real)) * (y : Real)"), (x9263 : @kernel.Thm) => @tactics.mp_tac(x9263)), t9266), t9275]))
  let t9262 = @tactics.conv_tac(@calc_rat.real_field)
  let t9277 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum((x9259 : @kernel.Thm) => @tactics.mp_tac(x9259))), t9262), t9276])
  let t9278 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("(a : Real) + ((b : Real) - a) * (y : Real)"))), @tactics.conj_tac), t9277)
  let t9258 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_LDIV_EQ")]))
  let t9257 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real) - (a : Real)"), (x9254 : @kernel.Thm) => @tactics.assume_tac(x9254))
  let t9253 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real) - (a : Real)"), (x9250 : @kernel.Thm) => @tactics.assume_tac(x9250))
  let t9248 = @tactics.conv_tac(@calc_rat.real_ring)
  let t9249 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t9248), @tactics.all_tac])
  let t9247 = @tactics.subgoal_then(@term_syntax.parse_term("inv((b : Real) - (a : Real)) * (x : Real) + -(inv(b - a) * a) == (x - a) / (b - a)"), fn(x9245 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x9245
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th_1])))
  })
  let t9279 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)), t9247), t9249), t9253), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9257), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9258), @calc_rat.asm_real_arith_tac), t9278])
  let t9244 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9281 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9244), @tactics.eq_tac), t9279), t9280])
  let t9243 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Real) => inv((b : Real) - (a : Real)) * x + -(inv(b - a) * a), {(x : Real) | a < x && x < b}) == {(y : Real) | real_of_num(0) < y && y < real_of_num(1)}"), fn(x9241 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9241
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9240 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t9237 = @term_syntax.parse_term("-(inv((b : Real) - (a : Real)) * a)")
  let t9238 = @term_syntax.parse_term("inv((b : Real) - (a : Real))")
  let t9239 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Real) | (a : Real) < x && x < (b : Real)}"), t9238, t9237]), thm_store.get("REAL_AFFINITY_HOMEOMORPHISM")))
  let t9282 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9239), @tactics.ants_tac), t9240), t9243), t9281)
  thm_store.set("REAL_NORMALIZE_OPEN_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → (∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a < x && x < b}), subtopology(euclideanreal, {(y : Real) | real_of_num(0) < y && y < real_of_num(1)})), (h, k)))"), t9282))
}

///|
/// REAL_NORMALIZE_RIGHT_OPEN_INTERVAL
fn step_155() -> Unit raise {
  let t9330 = @meson.meson_tac(@list.List([]))
  let t9323 = @tactics.match_mp_tac(@real.thm("REAL_LT_LMUL"))
  let t9324 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x9320 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s9321 = @equal.rand_conv(x9320)
    fn(x9322 : @kernel.Term) -> @kernel.Thm raise {
      s9321(x9322)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))])), t9323), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t9325 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((b : Real) - (a : Real)) * (y : Real) < b - a"), (x9317 : @kernel.Thm) => @tactics.mp_tac(x9317)), t9324)
  let t9316 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t9326 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= ((b : Real) - (a : Real)) * (y : Real)"), (x9313 : @kernel.Thm) => @tactics.mp_tac(x9313)), t9316), t9325]))
  let t9312 = @tactics.conv_tac(@calc_rat.real_field)
  let t9327 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum((x9309 : @kernel.Thm) => @tactics.mp_tac(x9309))), t9312), t9326])
  let t9328 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("(a : Real) + ((b : Real) - a) * (y : Real)"))), @tactics.conj_tac), t9327)
  let t9308 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @real.thm("REAL_LT_LDIV_EQ")]))
  let t9307 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (b : Real) - (a : Real)"), (x9304 : @kernel.Thm) => @tactics.assume_tac(x9304))
  let t9303 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real) - (a : Real)"), (x9300 : @kernel.Thm) => @tactics.assume_tac(x9300))
  let t9299 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (x : Real) - (a : Real)"), (x9296 : @kernel.Thm) => @tactics.assume_tac(x9296))
  let t9294 = @tactics.conv_tac(@calc_rat.real_ring)
  let t9295 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t9294), @tactics.all_tac])
  let t9293 = @tactics.subgoal_then(@term_syntax.parse_term("inv((b : Real) - (a : Real)) * (x : Real) + -(inv(b - a) * a) == (x - a) / (b - a)"), fn(x9291 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x9291
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th_1])))
  })
  let t9329 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)), t9293), t9295), t9299), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9303), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9307), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9308), @calc_rat.asm_real_arith_tac), t9328])
  let t9290 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9331 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9290), @tactics.eq_tac), t9329), t9330])
  let t9289 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Real) => inv((b : Real) - (a : Real)) * x + -(inv(b - a) * a), {(x : Real) | a <= x && x < b}) == {(y : Real) | real_of_num(0) <= y && y < real_of_num(1)}"), fn(x9287 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9287
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9286 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t9283 = @term_syntax.parse_term("-(inv((b : Real) - (a : Real)) * a)")
  let t9284 = @term_syntax.parse_term("inv((b : Real) - (a : Real))")
  let t9285 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Real) | (a : Real) <= x && x < (b : Real)}"), t9284, t9283]), thm_store.get("REAL_AFFINITY_HOMEOMORPHISM")))
  let t9332 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9285), @tactics.ants_tac), t9286), t9289), t9331)
  thm_store.set("REAL_NORMALIZE_RIGHT_OPEN_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → (∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a <= x && x < b}), subtopology(euclideanreal, {(y : Real) | real_of_num(0) <= y && y < real_of_num(1)})), (h, k)))"), t9332))
}

///|
/// REAL_NORMALIZE_LEFT_OPEN_INTERVAL
fn step_156() -> Unit raise {
  let t9380 = @meson.meson_tac(@list.List([]))
  let t9374 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t9375 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= ((b : Real) - (a : Real)) * (y : Real)"), (x9371 : @kernel.Thm) => @tactics.mp_tac(x9371)), t9374)
  let t9369 = @tactics.match_mp_tac(@real.thm("REAL_LT_LMUL"))
  let t9370 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x9366 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s9367 = @equal.rand_conv(x9366)
    fn(x9368 : @kernel.Term) -> @kernel.Thm raise {
      s9367(x9368)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))])), t9369), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t9376 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((b : Real) - (a : Real)) * (y : Real) < b - a"), (x9363 : @kernel.Thm) => @tactics.mp_tac(x9363)), t9370), t9375]))
  let t9362 = @tactics.conv_tac(@calc_rat.real_field)
  let t9377 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum((x9359 : @kernel.Thm) => @tactics.mp_tac(x9359))), t9362), t9376])
  let t9378 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("(b : Real) - (b - (a : Real)) * (y : Real)"))), @tactics.conj_tac), t9377)
  let t9358 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @real.thm("REAL_LT_LDIV_EQ")]))
  let t9357 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (b : Real) - (a : Real)"), (x9354 : @kernel.Thm) => @tactics.assume_tac(x9354))
  let t9353 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real) - (a : Real)"), (x9350 : @kernel.Thm) => @tactics.assume_tac(x9350))
  let t9349 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (b : Real) - (x : Real)"), (x9346 : @kernel.Thm) => @tactics.assume_tac(x9346))
  let t9344 = @tactics.conv_tac(@calc_rat.real_ring)
  let t9345 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t9344), @tactics.all_tac])
  let t9343 = @tactics.subgoal_then(@term_syntax.parse_term("-inv((b : Real) - (a : Real)) * (x : Real) + inv(b - a) * b == (b - x) / (b - a)"), fn(x9341 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x9341
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th_1])))
  })
  let t9379 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)), t9343), t9345), t9349), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9353), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9357), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t9358), @calc_rat.asm_real_arith_tac), t9378])
  let t9340 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9381 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9340), @tactics.eq_tac), t9379), t9380])
  let t9339 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Real) => -inv((b : Real) - (a : Real)) * x + inv(b - a) * b, {(x : Real) | a < x && x <= b}) == {(y : Real) | real_of_num(0) <= y && y < real_of_num(1)}"), fn(x9337 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9337
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9336 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_NEG_EQ_0"), @real.thm("REAL_INV_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t9333 = @term_syntax.parse_term("inv((b : Real) - (a : Real)) * b")
  let t9334 = @term_syntax.parse_term("-inv((b : Real) - (a : Real))")
  let t9335 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Real) | (a : Real) < x && x <= (b : Real)}"), t9334, t9333]), thm_store.get("REAL_AFFINITY_HOMEOMORPHISM")))
  let t9382 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9335), @tactics.ants_tac), t9336), t9339), t9381)
  thm_store.set("REAL_NORMALIZE_LEFT_OPEN_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → (∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a < x && x <= b}), subtopology(euclideanreal, {(y : Real) | real_of_num(0) <= y && y < real_of_num(1)})), (h, k)))"), t9382))
}

///|
/// REAL_OPEN_INTERVAL_HOMEOMORPHIC_UNIV
fn step_157() -> Unit raise {
  let t9396 = @simp.asm_rewrite_tac(@list.List([]))
  let t9395 = @tactics.exists_tac(@term_syntax.parse_term("subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x && x < real_of_num(1)})"))
  let t9394 = @tactics.match_mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_COMPOSE"))
  let t9392 = @term_syntax.parse_term("o((k : (Real) -> Real), (k' : (Real) -> Real))")
  let t9393 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("o((h' : (Real) -> Real), (h : (Real) -> Real))"), t9392]))
  let t9388 = @theorems.intro_tac("@h' k'. canonical")
  let t9387 = @tactics.mp_tac(thm_store.get("REAL_UNIT_OPEN_HOMEOMORPHIC_UNIV"))
  let t9386 = @theorems.intro_tac("@h k. normalize")
  let t9385 = @simp.asm_rewrite_tac(@list.List([]))
  let t9383 = @term_syntax.parse_term("(b : Real)")
  let t9384 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t9383]), thm_store.get("REAL_NORMALIZE_OPEN_INTERVAL")))
  let t9397 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9384), t9385), t9386), t9387), t9388), t9393), t9394), t9395), t9396)
  thm_store.set("REAL_OPEN_INTERVAL_HOMEOMORPHIC_UNIV", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → (∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a < x && x < b}), subtopology(euclideanreal, UNIV)), (h, k)))"), t9397))
}

///|
/// REAL_RIGHT_OPEN_INTERVAL_HOMEOMORPHIC_NONNEGATIVE
fn step_158() -> Unit raise {
  let t9409 = @simp.asm_rewrite_tac(@list.List([thm_store.get("REAL_UNIT_HALFOPEN_HOMEOMORPHIC_NONNEGATIVE")]))
  let t9408 = @tactics.exists_tac(@term_syntax.parse_term("subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x && x < real_of_num(1)})"))
  let t9407 = @tactics.match_mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_COMPOSE"))
  let t9405 = @term_syntax.parse_term("o((k : (Real) -> Real), (x : Real) => x / (real_of_num(1) + abs(x)))")
  let t9406 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("o((y : Real) => y / (real_of_num(1) - abs(y)), (h : (Real) -> Real))"), t9405]))
  let t9401 = @theorems.intro_tac("@h k. normalize")
  let t9400 = @simp.asm_rewrite_tac(@list.List([]))
  let t9398 = @term_syntax.parse_term("(b : Real)")
  let t9399 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t9398]), thm_store.get("REAL_NORMALIZE_RIGHT_OPEN_INTERVAL")))
  let t9410 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9399), t9400), t9401), t9406), t9407), t9408), t9409)
  thm_store.set("REAL_RIGHT_OPEN_INTERVAL_HOMEOMORPHIC_NONNEGATIVE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → (∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a <= x && x < b}), subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x})), (h, k)))"), t9410))
}

///|
/// REAL_LEFT_OPEN_INTERVAL_HOMEOMORPHIC_NONNEGATIVE
fn step_159() -> Unit raise {
  let t9422 = @simp.asm_rewrite_tac(@list.List([thm_store.get("REAL_UNIT_HALFOPEN_HOMEOMORPHIC_NONNEGATIVE")]))
  let t9421 = @tactics.exists_tac(@term_syntax.parse_term("subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x && x < real_of_num(1)})"))
  let t9420 = @tactics.match_mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_COMPOSE"))
  let t9418 = @term_syntax.parse_term("o((k : (Real) -> Real), (x : Real) => x / (real_of_num(1) + abs(x)))")
  let t9419 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("o((y : Real) => y / (real_of_num(1) - abs(y)), (h : (Real) -> Real))"), t9418]))
  let t9414 = @theorems.intro_tac("@h k. normalize")
  let t9413 = @simp.asm_rewrite_tac(@list.List([]))
  let t9411 = @term_syntax.parse_term("(b : Real)")
  let t9412 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t9411]), thm_store.get("REAL_NORMALIZE_LEFT_OPEN_INTERVAL")))
  let t9423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9412), t9413), t9414), t9419), t9420), t9421), t9422)
  thm_store.set("REAL_LEFT_OPEN_INTERVAL_HOMEOMORPHIC_NONNEGATIVE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → (∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a < x && x <= b}), subtopology(euclideanreal, {(x : Real) | real_of_num(0) <= x})), (h, k)))"), t9423))
}

///|
/// REAL_OPEN_UPPER_RAY_HOMEOMORPHIC_UNIV
fn step_160() -> Unit raise {
  let t9454 = @tactics.use_then("affinity", @tactics.match_mp_tac)
  let t9453 = @simp.asm_rewrite_tac(@list.List([]))
  let t9452 = @tactics.exists_tac(@term_syntax.parse_term("subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x})"))
  let t9451 = @tactics.match_mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_COMPOSE"))
  let t9449 = @term_syntax.parse_term("o((y : Real) => (y - -(a : Real)) / real_of_num(1), exp)")
  let t9450 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("o(log, (x : Real) => real_of_num(1) * x + -(a : Real))"), t9449]))
  let t9444 = @meson.meson_tac(@list.List([@metric.thm("HOMEOMORPHIC_MAPS_SYM")]))
  let t9445 = @list.List([@tactics.then_tac(@tactics.mp_tac(thm_store.get("REAL_EXP_HOMEOMORPHISM")), t9444), @tactics.all_tac])
  let t9443 = @tactics.subgoal_then(@term_syntax.parse_term("homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x}), subtopology(euclideanreal, UNIV)), (log, exp))"), (x9440 : @kernel.Thm) => @tactics.label_tac("logarithm", x9440))
  let t9437 = @tactics.disch_then((x9434 : @kernel.Thm) => @tactics.label_tac("affinity", x9434))
  let t9431 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("(y : Real) + (a : Real)"))), @calc_rat.asm_real_arith_tac)
  let t9432 = @list.List([@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)), @calc_rat.asm_real_arith_tac), t9431])
  let t9430 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9438 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9430), @tactics.eq_tac), t9432), t9437])
  let t9429 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Real) => real_of_num(1) * x + -(a : Real), {(x : Real) | a < x}) == {(x : Real) | real_of_num(0) < x}"), fn(x9427 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9427
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9426 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9424 = @term_syntax.parse_term("-(a : Real)")
  let t9425 = @term_syntax.parse_term("real_of_num(1)")
  let t9455 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Real) | (a : Real) < x}"), t9425, t9424]), thm_store.get("REAL_AFFINITY_HOMEOMORPHISM")))), t9426), t9429), t9438), t9443), t9445), t9450), t9451), t9452), t9453), t9454), @calc_rat.real_arith_tac)
  thm_store.set("REAL_OPEN_UPPER_RAY_HOMEOMORPHIC_UNIV", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | a < x}), subtopology(euclideanreal, UNIV)), (h, k))"), t9455))
}

///|
/// REAL_OPEN_LOWER_RAY_HOMEOMORPHIC_UNIV
fn step_161() -> Unit raise {
  let t9486 = @tactics.use_then("affinity", @tactics.match_mp_tac)
  let t9485 = @simp.asm_rewrite_tac(@list.List([]))
  let t9484 = @tactics.exists_tac(@term_syntax.parse_term("subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x})"))
  let t9483 = @tactics.match_mp_tac(@metric.thm("HOMEOMORPHIC_MAPS_COMPOSE"))
  let t9481 = @term_syntax.parse_term("o((y : Real) => (y - (b : Real)) / -real_of_num(1), exp)")
  let t9482 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("o(log, (x : Real) => -real_of_num(1) * x + (b : Real))"), t9481]))
  let t9476 = @meson.meson_tac(@list.List([@metric.thm("HOMEOMORPHIC_MAPS_SYM")]))
  let t9477 = @list.List([@tactics.then_tac(@tactics.mp_tac(thm_store.get("REAL_EXP_HOMEOMORPHISM")), t9476), @tactics.all_tac])
  let t9475 = @tactics.subgoal_then(@term_syntax.parse_term("homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | real_of_num(0) < x}), subtopology(euclideanreal, UNIV)), (log, exp))"), (x9472 : @kernel.Thm) => @tactics.label_tac("logarithm", x9472))
  let t9469 = @tactics.disch_then((x9466 : @kernel.Thm) => @tactics.label_tac("affinity", x9466))
  let t9463 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("(b : Real) - (y : Real)"))), @calc_rat.asm_real_arith_tac)
  let t9464 = @list.List([@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)), @calc_rat.asm_real_arith_tac), t9463])
  let t9462 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t9470 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t9462), @tactics.eq_tac), t9464), t9469])
  let t9461 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Real) => -real_of_num(1) * x + (b : Real), {(x : Real) | x < b}) == {(x : Real) | real_of_num(0) < x}"), fn(x9459 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x9459
    @simp.rewrite_tac(@list.List([th]))
  })
  let t9458 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t9456 = @term_syntax.parse_term("(b : Real)")
  let t9457 = @term_syntax.parse_term("-real_of_num(1)")
  let t9487 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(x : Real) | x < (b : Real)}"), t9457, t9456]), thm_store.get("REAL_AFFINITY_HOMEOMORPHISM")))), t9458), t9461), t9470), t9475), t9477), t9482), t9483), t9484), t9485), t9486), @calc_rat.real_arith_tac)
  thm_store.set("REAL_OPEN_LOWER_RAY_HOMEOMORPHIC_UNIV", @tactics.prove(@term_syntax.parse_term("∀ b : Real, ∃ h : (Real) -> Real, ∃ k : (Real) -> Real, homeomorphic_maps((subtopology(euclideanreal, {(x : Real) | x < b}), subtopology(euclideanreal, UNIV)), (h, k))"), t9487))
}

///|
/// IS_REALINTERVAL_HOMEOMORPHIC_CLOSED
fn step_162() -> Unit raise {
  let t9640 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_REAL_INTERVAL"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES"), @metric.thm("HOMEOMORPHIC_MAPS_I"), @misc.thm("IS_REALINTERVAL_INTERVAL")]))
  let t9637 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9638 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9639 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("real_interval([((a : Real), (b : Real))])"), t9638, t9637]))
  let t9633 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @misc.thm("IN_REAL_INTERVAL")])), @tactics.all_tac])
  let t9632 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Real) | (a : Real) <= x && x <= (b : Real)} == real_interval([(a, b)])"), (x9629 : @kernel.Thm) => @tactics.subst_all_tac(x9629))
  let t9641 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("boundedclosed", (x9626 : @kernel.Thm) => @tactics.subst_all_tac(x9626)), t9632), t9633), t9639), t9640)
  let t9625 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_ge")), @metric.thm("REAL_CLOSED_HALFSPACE_GE"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES")]))
  let t9622 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9623 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9624 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("{(x : Real) | real_of_num(0) <= x}"), t9623, t9622]))
  let t9618 = @theorems.intro_tac("@h k. homeomorphism")
  let t9617 = @simp.asm_rewrite_tac(@list.List([]))
  let t9615 = @term_syntax.parse_term("(b : Real)")
  let t9616 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t9615]), thm_store.get("REAL_RIGHT_OPEN_INTERVAL_HOMEOMORPHIC_NONNEGATIVE")))
  let t9613 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t9612 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Real) | (a : Real) <= x && x < (b : Real)} == {}"), fn(x9608 : @kernel.Thm) -> @tactics.Tactic {
    let th_2 = x9608
    @tactics.use_then("nonempty", fn(x9610 : @kernel.Thm) -> @tactics.Tactic raise {
      let nth_2 = x9610
      @tactics.contr_tac(@bool.mp(@bool.not_elim(nth_2), th_2))
    })
  })
  let t9607 = @simp.asm_rewrite_tac(@list.List([]))
  let t9614 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(a : Real) < (b : Real)")), t9607), t9612), t9613), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t9606 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) < (b : Real)"), (x9603 : @kernel.Thm) => @tactics.label_tac("ordered", x9603))
  let t9642 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("rightopen", (x9599 : @kernel.Thm) => @tactics.subst_all_tac(x9599)), t9606), t9614), t9616), t9617), t9618), t9624), t9625)
  let t9598 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_ge")), @metric.thm("REAL_CLOSED_HALFSPACE_GE"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES")]))
  let t9595 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9596 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9597 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("{(x : Real) | real_of_num(0) <= x}"), t9596, t9595]))
  let t9591 = @theorems.intro_tac("@h k. homeomorphism")
  let t9590 = @simp.asm_rewrite_tac(@list.List([]))
  let t9588 = @term_syntax.parse_term("(b : Real)")
  let t9589 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t9588]), thm_store.get("REAL_LEFT_OPEN_INTERVAL_HOMEOMORPHIC_NONNEGATIVE")))
  let t9586 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t9585 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Real) | (a : Real) < x && x <= (b : Real)} == {}"), fn(x9581 : @kernel.Thm) -> @tactics.Tactic {
    let th_1 = x9581
    @tactics.use_then("nonempty", fn(x9583 : @kernel.Thm) -> @tactics.Tactic raise {
      let nth_1 = x9583
      @tactics.contr_tac(@bool.mp(@bool.not_elim(nth_1), th_1))
    })
  })
  let t9580 = @simp.asm_rewrite_tac(@list.List([]))
  let t9587 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(a : Real) < (b : Real)")), t9580), t9585), t9586), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t9579 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) < (b : Real)"), (x9576 : @kernel.Thm) => @tactics.label_tac("ordered", x9576))
  let t9643 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("leftopen", (x9572 : @kernel.Thm) => @tactics.subst_all_tac(x9572)), t9579), t9587), t9589), t9590), t9591), t9597), t9598)
  let t9571 = @simp.asm_rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_UNIV"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES")]))
  let t9568 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9569 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9570 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t9569, t9568]))
  let t9564 = @theorems.intro_tac("@h k. homeomorphism")
  let t9563 = @simp.asm_rewrite_tac(@list.List([]))
  let t9561 = @term_syntax.parse_term("(b : Real)")
  let t9562 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t9561]), thm_store.get("REAL_OPEN_INTERVAL_HOMEOMORPHIC_UNIV")))
  let t9559 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t9558 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Real) | (a : Real) < x && x < (b : Real)} == {}"), fn(x9554 : @kernel.Thm) -> @tactics.Tactic {
    let th = x9554
    @tactics.use_then("nonempty", fn(x9556 : @kernel.Thm) -> @tactics.Tactic raise {
      let nth = x9556
      @tactics.contr_tac(@bool.mp(@bool.not_elim(nth), th))
    })
  })
  let t9553 = @simp.asm_rewrite_tac(@list.List([]))
  let t9560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(a : Real) < (b : Real)")), t9553), t9558), t9559), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t9552 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) < (b : Real)"), (x9549 : @kernel.Thm) => @tactics.label_tac("ordered", x9549))
  let t9644 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.use_then("boundedopen", (x9545 : @kernel.Thm) => @tactics.subst_all_tac(x9545)), t9552), t9560), t9562), t9563), t9564), t9570), t9571)
  let t9544 = @simp.asm_rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_UNIV"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES")]))
  let t9541 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9542 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9543 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t9542, t9541]))
  let t9537 = @theorems.intro_tac("@h k. homeomorphism")
  let t9536 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(b : Real)"), thm_store.get("REAL_OPEN_LOWER_RAY_HOMEOMORPHIC_UNIV")))
  let t9645 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("loweropen", (x9533 : @kernel.Thm) => @tactics.subst_all_tac(x9533)), t9536), t9537), t9543), t9544)
  let t9532 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_HALFSPACE_LE"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES"), @metric.thm("HOMEOMORPHIC_MAPS_I")]))
  let t9529 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9530 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9531 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("{(x : Real) | x <= (b : Real)}"), t9530, t9529]))
  let t9646 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("lowerclosed", (x9523 : @kernel.Thm) => @tactics.subst_all_tac(x9523)), t9531), t9532)
  let t9522 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_ge")), @metric.thm("REAL_CLOSED_HALFSPACE_GE"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES"), @metric.thm("HOMEOMORPHIC_MAPS_I")]))
  let t9519 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9520 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9521 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("{(x : Real) | (a : Real) <= x}"), t9520, t9519]))
  let t9647 = @tactics.then_tac(@tactics.then_tac(@tactics.use_then("upperclosed", (x9513 : @kernel.Thm) => @tactics.subst_all_tac(x9513)), t9521), t9522)
  let t9512 = @simp.asm_rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_UNIV"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES")]))
  let t9509 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9510 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9511 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t9510, t9509]))
  let t9505 = @theorems.intro_tac("@h k. homeomorphism")
  let t9504 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : Real)"), thm_store.get("REAL_OPEN_UPPER_RAY_HOMEOMORPHIC_UNIV")))
  let t9648 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("upperopen", (x9501 : @kernel.Thm) => @tactics.subst_all_tac(x9501)), t9504), t9505), t9511), t9512)
  let t9500 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_UNIV"), @realanalysis.thm("IS_REALINTERVAL_CLAUSES"), @metric.thm("HOMEOMORPHIC_MAPS_I")]))
  let t9497 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9498 = @term_syntax.parse_term("(I : (Real) -> Real)")
  let t9499 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t9498, t9497]))
  let t9649 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("univ", (x9491 : @kernel.Thm) => @tactics.subst_all_tac(x9491)), t9499), t9500), t9648, t9647, t9646, t9645, t9644, t9643, t9642, t9641])
  let t9490 = @theorems.intro_tac(("univ | (@a. upperopen) | (@a. upperclosed) | " + ("(@b. lowerclosed) | (@b. loweropen) | (@a b. boundedopen) | " + ("(@a b. leftopen) | (@a b. rightopen) | " + "(@a b. boundedclosed)"))))
  let t9489 = @simp.asm_rewrite_tac(@list.List([]))
  let t9488 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), @realanalysis.thm("IS_REAL_INTERVAL_CASES")))
  let t9650 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @theorems.intro_tac("interval nonempty")), t9488), t9489), t9490), t9649)
  thm_store.set("IS_REALINTERVAL_HOMEOMORPHIC_CLOSED", @tactics.prove(@term_syntax.parse_term("∀ s : (Real) -> Bool, is_realinterval(s) && !(s == {}) → (∃ t : (Real) -> Bool, ∃ h : (Real) -> Real, ∃ k : (Real) -> Real, real_closed(t) && is_realinterval(t) && homeomorphic_maps((subtopology(euclideanreal, s), subtopology(euclideanreal, t)), (h, k)))"), t9650))
}

///|
/// SARKOVSKII_THEOREM_ON_REALINTERVAL
fn step_163() -> Unit raise {
  let t9673 = @simp.asm_rewrite_tac(@list.List([]))
  let t9666 = @term_syntax.parse_term("(n : Num)")
  let t9667 = @term_syntax.parse_term("(m : Num)")
  let t9668 = @term_syntax.parse_term("(k : (Real) -> Real)")
  let t9669 = @term_syntax.parse_term("(h : (Real) -> Real)")
  let t9670 = @term_syntax.parse_term("(t : (Real) -> Bool)")
  let t9671 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t9672 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t9671, t9670, t9669, t9668, t9667, t9666]), thm_store.get("SARKOVSKII_THEOREM_HOMEOMORPHIC_CLOSED")))
  let t9665 = @theorems.intro_tac("@t h k. closed targetinterval homeomorphism")
  let t9664 = @simp.asm_rewrite_tac(@list.List([]))
  let t9663 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), thm_store.get("IS_REALINTERVAL_HOMEOMORPHIC_CLOSED")))
  let t9661 = @sets.set_tac(@list.List([]))
  let t9660 = @simp.rewrite_tac(@list.List([thm_store.get("has_period_on")]))
  let t9662 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.use_then("period", (x9657 : @kernel.Thm) => @tactics.mp_tac(x9657)), t9660), t9661), @tactics.all_tac])
  let t9656 = @tactics.subgoal_then(@term_syntax.parse_term("!((s : (Real) -> Bool) == {})"), (x9653 : @kernel.Thm) => @tactics.label_tac("nonempty", x9653))
  let t9651 = @theorems.intro_tac("interval continuous invariant order period")
  let t9674 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9651), t9656), t9662), t9663), t9664), t9665), t9672), t9673)
  thm_store.set("SARKOVSKII_THEOREM_ON_REALINTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ m : Num, ∀ n : Num, is_realinterval(s) && real_continuous_on(f, s) && SUBSET(IMAGE(f, s), s) && (m == n || sarkovskii_precedes(m, n)) && has_period_on(f, m, s) → has_period_on(f, n, s)"), t9674))
}

///|
/// PERIOD_3_IMP_ALL_PERIODS_ON_REALINTERVAL
fn step_164() -> Unit raise {
  let t9680 = @simp.asm_simp_tac(@list.List([thm_store.get("SARKOVSKII_3_PRECEDES")]))
  let t9676 = @term_syntax.parse_term("(n : Num)")
  let t9677 = @term_syntax.parse_term("3")
  let t9678 = @term_syntax.parse_term("(s : (Real) -> Bool)")
  let t9679 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t9678, t9677, t9676]), thm_store.get("SARKOVSKII_THEOREM_ON_REALINTERVAL")))
  let t9675 = @theorems.intro_tac("interval continuous invariant positive period")
  let t9681 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9675), t9679), t9680), @int.arith_tac)
  thm_store.set("PERIOD_3_IMP_ALL_PERIODS_ON_REALINTERVAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ s : (Real) -> Bool, ∀ n : Num, is_realinterval(s) && real_continuous_on(f, s) && SUBSET(IMAGE(f, s), s) && 0 < n && has_period_on(f, 3, s) → has_period_on(f, n, s)"), t9681))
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
}
