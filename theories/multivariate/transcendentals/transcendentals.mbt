// Translated from upstream Multivariate/transcendentals.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/transcendentals")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Multivariate/transcendentals.ml:10
fn step_1() -> Unit raise {
  @complexes.prioritize_complex(())
}

///|
/// cexp
fn step_2() -> Unit raise {
  thm_store.set("cexp", @pair.new_definition(@term_syntax.parse_term("(cexp : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == infsum(from(0), (n : Num) => pow(z, n) / Cx(real_of_num(FACT(n))))")))
}

///|
/// CEXP_0
fn step_3() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_SING"), @arith.thm("FACT"), @complexes.thm("COMPLEX_DIV_1"), @complexes.thm("complex_pow")]))
  let t6 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_VEC_0")]))
  let t8 = @list.List([@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN_SING"), @nums.thm("NOT_SUC")]))), t6), t7])
  let t5 = @simp.simp_tac(@list.List([@misc.thm("FROM_0"), @sets.thm("INTER_UNIV"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_RULES")]))
  let t2 = @term_syntax.parse_term("from(0)")
  let t3 = @term_syntax.parse_term("{0}")
  let t4 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => pow(Cx(real_of_num(0)), i) / Cx(real_of_num(FACT(i)))"), t3, t2]), @topology.thm("SERIES_FINITE_SUPPORT")))
  let t1 = @tactics.match_mp_tac(@topology.thm("INFSUM_UNIQUE"))
  let t9 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cexp")])), t1), t4), t5), @tactics.ants_tac), t8)
  thm_store.set("CEXP_0", @tactics.prove(@term_syntax.parse_term("cexp(Cx(real_of_num(0))) == Cx(real_of_num(1))"), t9))
}

///|
/// CEXP_CONVERGES_UNIFORMLY_CAUCHY
fn step_4() -> Unit raise {
  let t62 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE2"), @vectors.thm("NORM_POS_LE")]))
  let t61 = @simp.simp_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @real.thm("REAL_LE_DIV2_EQ"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("FACT_LT")]))
  let t60 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_POW"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t59 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t58 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]))
  let t57 = @tactics.match_mp_tac(@vectors.thm("VSUM_NORM_LE"))
  let t55 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("FACT_LT"), @real.thm("REAL_POW_LT")]))
  let t54 = @tactics.match_mp_tac(@iterate.thm("SUM_POS_LE_NUMSEG"))
  let t56 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")])), t54), t55), @tactics.all_tac])
  let t53 = @tactics.subgoal_then(@term_syntax.parse_term("abs(sum(op_dot_dot((m : Num), (n : Num)), (i : Num) => pow((R : Real), i) / real_of_num(FACT(i)))) == sum(op_dot_dot(m, n), (i : Num) => pow(R, i) / real_of_num(FACT(i)))"), x50 => @tactics.subst1_tac(x50))
  let t49 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) → y < (e : Real) → x < e")))
  let t47 = @equal.gsym(@complexes.thm("CX_POW"))
  let t48 = @simp.asm_simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_DIV")), t47, @complexes.thm("VSUM_CX_NUMSEG"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t46 = @tactics.disch_then(fn(x43 : @kernel.Thm) -> @tactics.Tactic {
    let th = x43
    let t45 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t45)
  })
  let t42 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_FORALL")), @tactics.gen_tac))
  let t41 = @simp.rewrite_tac(@list.List([@misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t40 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t39 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t38 = @simp.asm_rewrite_tac(@list.List([]))
  let t35 = @term_syntax.parse_term("(e : Real)")
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x37 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x36 : @kernel.Thm) => @bool.spec(t35, x36))(x37))
  }), t38), t39), t40), t41), t42), t46), t48), t49), t53), t56), t57), t58), t59), t60), t61), t62)
  let t30 = @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))
  let t31 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_LE")), t30]))
  let t29 = @tactics.repeat_tac(@tactics.pop_assum(x26 => @tactics.mp_tac(x26)))
  let t25 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LT_0")]))
  let t24 = @simp.simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_POS"), @real.thm("REAL_POW_LE"), @realarith.thm("REAL_SUB_LE"), @real.thm("REAL_LE_INV_EQ"), @real.thm("REAL_ABS_POS")]))
  let t23 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t22 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((z : Real) * (zn : Real) * ((is_ : Real) * (ik : Real)) <= real_of_num(1) * inv(real_of_num(2)) * (zn * ik)) == (real_of_num(0) <= (real_of_num(1) - real_of_num(2) * z * is_) * (zn * ik))"))]))
  let t21 = @simp.simp_tac(@list.List([@arith.thm("FACT"), @realax.thm("real_pow"), @equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), @realax.thm("real_div"), @real.thm("REAL_INV_MUL")]))
  let t20 = @simp.rewrite_tac(@list.List([@arith.thm("GE")]))
  let t19 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t18 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t64 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t18), @tactics.disch_tac), t19), t20), @tactics.disch_tac), t21), t22), t23), t24), t25), t29), t31), @calc_rat.real_arith_tac), t63])
  let t17 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && ((c : Bool) → (d : Bool)) → a → (b → c) → d")))
  let t16 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t15 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_POW")]))
  let t14 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(2) * norm(Cx((R : Real)))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t13 = @simp.rewrite_tac(@list.List([@topology.thm("SERIES_CAUCHY"), @theorems.thm("LEFT_FORALL_IMP_THM")]))
  let t10 = @term_syntax.parse_term("from(0)")
  let t11 = @term_syntax.parse_term("(i : Num) => pow(Cx((R : Real)), i) / Cx(real_of_num(FACT(i)))")
  let t12 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("real_of_num(1) / real_of_num(2)"), t11, t10]), @topology.thm("SERIES_RATIO")))
  let t65 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t12), t13), t14), t15), t16), t17), @tactics.conj_tac), t64)
  thm_store.set("CEXP_CONVERGES_UNIFORMLY_CAUCHY", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∀ e : Real, real_of_num(0) < e && real_of_num(0) < R → (∃ N : Num, ∀ m : Num, ∀ n : Num, ∀ z : Cart[Real, 2], m >= N && norm(z) <= R → norm(vsum(op_dot_dot(m, n), (i : Num) => pow(z, i) / Cx(real_of_num(FACT(i))))) < e)"), t65))
}

///|
/// CEXP_CONVERGES
fn step_5() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= x + real_of_num(1)"))]))
  let t68 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < x + real_of_num(1)")), @vectors.thm("NORM_POS_LE")]))
  let t67 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("norm((z : Cart[Real, 2])) + real_of_num(1)"), thm_store.get("CEXP_CONVERGES_UNIFORMLY_CAUCHY")))
  let t66 = @simp.rewrite_tac(@list.List([@misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("cexp"), @topology.thm("SUMS_INFSUM"), @topology.thm("summable"), @topology.thm("SERIES_CAUCHY")]))), t66), t67), t68), t69)
  thm_store.set("CEXP_CONVERGES", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], sums((n : Num) => pow(z, n) / Cx(real_of_num(FACT(n))), cexp(z), from(0))"), t70))
}

///|
/// CEXP_CONVERGES_UNIQUE
fn step_6() -> Unit raise {
  let t81 = @simp.rewrite_tac(@list.List([@topology.thm("SERIES_UNIQUE")]))
  let t77 = @bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CEXP_CONVERGES"))
  let t80 = @tactics.disch_then(fn(x79 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac((fn(x78 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x75 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x76 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x75, x76)
        }
      })(x78)(t77)
    })(x79))
  })
  let t71 = @simp.simp_tac(@list.List([thm_store.get("CEXP_CONVERGES")]))
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t71), t80), t81)
  thm_store.set("CEXP_CONVERGES_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], sums((n : Num) => pow(z, n) / Cx(real_of_num(FACT(n))), w, from(0)) == (w == cexp(z))"), t82))
}

///|
/// CEXP_CONVERGES_UNIFORMLY
fn step_7() -> Unit raise {
  let t118 = @tactics.conv_tac(@equal.once_depth_conv(@equal.alpha_conv(@term_syntax.parse_term("(i : Num)"))))
  let t117 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @vectors.thm("VSUM_ADD_SPLIT"), @arith.thm("LE_0")]))
  let t116 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) >= (N : Num) → n + 1 >= N) && (M : Num) <= n + (M + 1)"))]))
  let t110 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t111 = @term_syntax.parse_term("(n : Num) + ((M : Num) + 1)")
  let t112 = @list.List([@term_syntax.parse_term("(n : Num) + 1"), t111, t110])
  let t115 = @tactics.first_x_assum(fn(x114 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x113 : @kernel.Thm) => @bool.specl(t112, x113))(x114))
  })
  let t103 = @term_syntax.parse_term("(n : Num) + ((M : Num) + 1)")
  let t106 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M : Num)"))(fn(x105 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x104 : @kernel.Thm) => @bool.spec(t103, x104))(x105))
  }))
  let t99 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t95 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t98 = @tactics.disch_then(fn(x97 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x96 : @kernel.Thm) => @bool.spec(t95, x96))(x97))
  })
  let t91 = @simp.rewrite_tac(@list.List([@topology.thm("sums"), @topology.thm("LIM_SEQUENTIALLY"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV"), @vectors.thm("dist")]))
  let t90 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CEXP_CONVERGES")))
  let t88 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t89 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Num)"), t88]))
  let t87 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t86 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t85 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t83 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t84 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(R : Real)"), t83]), thm_store.get("CEXP_CONVERGES_UNIFORMLY_CAUCHY")))
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t84), t85), t86), t87), @tactics.disch_tac), t89), @tactics.strip_tac), t90), t91), t98), t99), t106), t115), t116), t117), t118), @vectors.norm_arith_tac)
  thm_store.set("CEXP_CONVERGES_UNIFORMLY", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∀ e : Real, real_of_num(0) < R && real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ z : Cart[Real, 2], n >= N && norm(z) < R → norm(vsum(op_dot_dot(0, n), (i : Num) => pow(z, i) / Cx(real_of_num(FACT(i)))) - cexp(z)) <= e)"), t119))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CEXP
fn step_8() -> Unit raise {
  let t203 = @simp.simp_tac(@list.List([]))
  let t202 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t201 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t200 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t199 = @tactics.pop_assum(x196 => @tactics.mp_tac(x196))
  let t194 = @list.List([@calc_rat.real_arith_tac, @simp.simp_tac(@list.List([]))])
  let t191 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t195 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x193 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x192 : @kernel.Thm) => @bool.spec(t191, x192))(x193))
  }), @tactics.ants_tac), t194)])
  let t187 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t185 = @term_syntax.parse_term("real_of_num(1)")
  let t186 = @tactics.map_every(x182 => @tactics.exists_tac(x182), @list.List([@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, 2])"), t185]))
  let t181 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_TRANSFORM_AT"))
  let t180 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_CONVERGES_UNIQUE")]))
  let t204 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, 2])"))(x177 => @tactics.mp_tac(x177))), t180), @tactics.strip_tac), t181), t186), t187), @tactics.conj_tac), t195), t199), t200), t201), t202), t203), @vectors.norm_arith_tac)
  let t176 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (z : Real) → real_of_num(0) < z + real_of_num(1)")), @vectors.thm("NORM_POS_LE")]))
  let t175 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_CONVERGES"), @complexes.thm("COMPLEX_NORM_0")]))
  let t174 = @term_syntax.parse_term("cexp(Cx(real_of_num(0)))")
  let t205 = @tactics.then_tac(@tactics.then_tac(@tactics.map_every(x171 => @tactics.exists_tac(x171), @list.List([@term_syntax.parse_term("Cx(real_of_num(0))"), t174])), t175), t176)
  let t170 = @simp.simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @nums.thm("NOT_SUC"), @trivia.thm("o_THM"), @arith.thm("SUC_SUB1")]))
  let t169 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t168 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_IMAGE"), @iterate.thm("FINITE_NUMSEG"), @nums.thm("SUC_INJ")]))
  let t167 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @nums.thm("NOT_SUC"), @complexes.thm("COMPLEX_ADD_LID")]))
  let t166 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @sets.thm("FINITE_IMAGE"), @iterate.thm("FINITE_NUMSEG")]))
  let t164 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) >= (N : Num) + 1"))
  let t163 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0"), @nums.thm("NOT_SUC"), @nums.thm("SUC_INJ"), @theorems.thm("UNWIND_THM1")]))
  let t165 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_INSERT"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), @nums.induct_tac), t163), t164), @int.arith_tac), @tactics.all_tac])
  let t162 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(0, (n : Num)) == INSERT(0, IMAGE(SUC, op_dot_dot(0, n - 1)))"), x159 => @tactics.subst1_tac(x159))
  let t158 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t157 = @simp.rewrite_tac(@list.List([@misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t156 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) >= (m : Num) + 1 → n - 1 >= m"))]))
  let t151 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t152 = @list.List([@term_syntax.parse_term("(n : Num) - 1"), t151])
  let t155 = @tactics.first_x_assum(fn(x154 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x153 : @kernel.Thm) => @bool.specl(t152, x153))(x154))
  })
  let t146 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t147 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Num)"), t146]))
  let t145 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) + 1"))
  let t142 = @term_syntax.parse_term("(N : Num)")
  let t144 = @tactics.disch_then((x143 : @kernel.Thm) => @tactics.x_choose_tac(t142, x143))
  let t141 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_POS_LE"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < x + real_of_num(1)"))]))
  let t139 = @term_syntax.parse_term("(e : Real)")
  let t140 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("norm((z : Cart[Real, 2])) + real_of_num(1)"), t139]), thm_store.get("CEXP_CONVERGES_UNIFORMLY")))
  let t206 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t140), t141), t144), t145), t147), @tactics.strip_tac), t155), t156), t157), t158), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t162), t165), t166), t167), t168), t169), t170)
  let t138 = @tactics.conv_tac(@complexes.complex_field)
  let t137 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Cart[Real, 2]) == inv(Cx(real_of_num(FACT((n : Num)))))"))
  let t136 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num((n : Num)) + real_of_num(1) == real_of_num(0))"))]))
  let t134 = @equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))
  let t135 = @simp.rewrite_tac(@list.List([@nums.thm("NOT_SUC"), @arith.thm("SUC_SUB1"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @arith.thm("FACT"), @complexes.thm("CX_ADD"), @complexes.thm("CX_MUL"), t134, @complexes.thm("COMPLEX_INV_MUL")]))
  let t132 = @term_syntax.parse_term("real_of_num(0)")
  let t133 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num((n : Num)) + real_of_num(1)"), t132]), @complexes.thm("CX_INJ")))
  let t131 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t129 = @term_syntax.parse_term("(n : Num)")
  let t130 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t129)
  let t128 = @tactics.repeat_tac(@tactics.strip_tac)
  let t207 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t128), @canal.complex_diff_tac), t130), @nums.induct_tac), t131), t133), t135), t136), t137), t138), t206, t205, t204])
  let t127 = @tactics.repeat_tac(@tactics.conj_tac)
  let t126 = @simp.simp_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_WITHIN_OPEN"), @topology.thm("OPEN_BALL"), @topology.thm("IN_BALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @complexes.thm("COMPLEX_SUB_RZERO"), @vectors.thm("NORM_NEG")]))
  let t125 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_BALL"), @topology.thm("OPEN_BALL"), @topology.thm("IN_BALL"), @vectors.thm("dist")]))
  let t120 = @term_syntax.parse_term("from(0)")
  let t121 = @term_syntax.parse_term("cexp")
  let t122 = @term_syntax.parse_term("(n : Num) => (z : Cart[Real, 2]) => if n == 0 { Cx(real_of_num(0)) } else { pow(z, n - 1) / Cx(real_of_num(FACT(n - 1))) }")
  let t123 = @term_syntax.parse_term("(n : Num) => (z : Cart[Real, 2]) => pow(z, n) / Cx(real_of_num(FACT(n)))")
  let t124 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ball((Cx(real_of_num(0)), norm((z : Cart[Real, 2])) + real_of_num(1)))"), t123, t122, t121, t120]), @canal.thm("HAS_COMPLEX_DERIVATIVE_SERIES")))
  let t208 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t124), t125), t126), @tactics.ants_tac), t127), t207)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], has_complex_derivative(cexp, cexp(z), at(z))"), t208))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CEXP
fn step_9() -> Unit raise {
  let t209 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP")]))
  let t210 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t209)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_differentiable(cexp, at(z))"), t210))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CEXP
fn step_10() -> Unit raise {
  let t211 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CEXP")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CEXP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], complex_differentiable(cexp, within(at(z), s))"), t211))
}

///|
/// CONTINUOUS_AT_CEXP
fn step_11() -> Unit raise {
  let t212 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], continuous(cexp, at(z))"), t212))
}

///|
/// CONTINUOUS_WITHIN_CEXP
fn step_12() -> Unit raise {
  let t213 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CEXP")]))
  thm_store.set("CONTINUOUS_WITHIN_CEXP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], continuous(cexp, within(at(z), s))"), t213))
}

///|
/// CONTINUOUS_ON_CEXP
fn step_13() -> Unit raise {
  let t214 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CEXP")]))
  thm_store.set("CONTINUOUS_ON_CEXP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, continuous_on(cexp, s)"), t214))
}

///|
/// HOLOMORPHIC_ON_CEXP
fn step_14() -> Unit raise {
  let t215 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP")]))
  let t216 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t215)
  thm_store.set("HOLOMORPHIC_ON_CEXP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, holomorphic_on(cexp, s)"), t216))
}

///|
/// Multivariate/transcendentals.ml:197
fn step_15() -> Unit raise {
  let t217 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN_UNIV"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t217)))
}

///|
/// CEXP_ADD_MUL
fn step_16() -> Unit raise {
  let t222 = @tactics.conv_tac(@complexes.complex_ring)
  let t221 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_RID"), @complexes.thm("COMPLEX_NEG_0"), thm_store.get("CEXP_0"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t220 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_UNIV"), @convex.thm("CONVEX_UNIV"), @sets.thm("IN_UNIV")]))
  let t219 = @tactics.exists_tac(@term_syntax.parse_term("Cx(real_of_num(0))"))
  let t218 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_ZERO_UNIQUE"))
  let t223 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x)) == (∀ x : _, IN(x, UNIV) → P(x))"))]))), t218), t219), t220), t221), @tactics.gen_tac), @canal.complex_diff_tac), t222)
  thm_store.set("CEXP_ADD_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cexp(w + z) * cexp(-z) == cexp(w)"), t223))
}

///|
/// CEXP_NEG_RMUL
fn step_17() -> Unit raise {
  let t225 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_ADD_LID"), thm_store.get("CEXP_0")]))
  let t224 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(0))"), thm_store.get("CEXP_ADD_MUL"))), t224), t225)
  thm_store.set("CEXP_NEG_RMUL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cexp(z) * cexp(-z) == Cx(real_of_num(1))"), t226))
}

///|
/// CEXP_NEG_LMUL
fn step_18() -> Unit raise {
  let t227 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_NEG_RMUL")]))
  let t228 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_SYM")])), t227)
  thm_store.set("CEXP_NEG_LMUL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cexp(-z) * cexp(z) == Cx(real_of_num(1))"), t228))
}

///|
/// CEXP_NEG
fn step_19() -> Unit raise {
  let t230 = @tactics.conv_tac(@complexes.complex_field)
  let t229 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t231 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("CEXP_NEG_LMUL")), t229), t230)
  thm_store.set("CEXP_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cexp(-z) == inv(cexp(z))"), t231))
}

///|
/// CEXP_ADD
fn step_20() -> Unit raise {
  let t235 = @tactics.conv_tac(@complexes.complex_field)
  let t234 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CEXP_NEG_LMUL")))
  let t232 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t233 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t232]), thm_store.get("CEXP_ADD_MUL")))
  let t236 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t233), t234), t235)
  thm_store.set("CEXP_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cexp(w + z) == cexp(w) * cexp(z)"), t236))
}

///|
/// CEXP_SUB
fn step_21() -> Unit raise {
  let t237 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub"), @complexes.thm("complex_div"), thm_store.get("CEXP_ADD"), thm_store.get("CEXP_NEG")]))
  let t238 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t237)
  thm_store.set("CEXP_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cexp(w - z) == cexp(w) / cexp(z)"), t238))
}

///|
/// CEXP_NZ
fn step_22() -> Unit raise {
  let t240 = @tactics.conv_tac(@complexes.complex_field)
  let t239 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t241 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("CEXP_NEG_LMUL")), t239), t240)
  thm_store.set("CEXP_NZ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(cexp(z) == Cx(real_of_num(0)))"), t241))
}

///|
/// CEXP_N
fn step_23() -> Unit raise {
  let t244 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t243 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_RDISTRIB"), thm_store.get("CEXP_ADD"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t242 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("complex_pow"), thm_store.get("CEXP_0")]))
  let t245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @complexes.thm("CX_ADD")]))), t242), t243), t244)
  thm_store.set("CEXP_N", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Cart[Real, 2], cexp(Cx(real_of_num(n)) * x) == pow(cexp(x), n)"), t245))
}

///|
/// CEXP_VSUM
fn step_24() -> Unit raise {
  let t246 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @complexes.thm("CPRODUCT_CLAUSES"), thm_store.get("CEXP_ADD"), @complexes.thm("COMPLEX_VEC_0"), thm_store.get("CEXP_0")]))
  let t247 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t246)
  thm_store.set("CEXP_VSUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Cart[Real, 2], ∀ s : (_) -> Bool, FINITE(s) → cexp(vsum(s, f)) == cproduct(s, (x : _) => cexp(f(x)))"), t247))
}

///|
/// LIM_CEXP_MINUS_1
fn step_25() -> Unit raise {
  let t249 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t248 = @simp.rewrite_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT"), thm_store.get("CEXP_0"), @complexes.thm("COMPLEX_SUB_REFL")]))
  let t250 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@canal.complex_diff_conv(@term_syntax.parse_term("has_complex_derivative((z : Cart[Real, 2]) => cexp(z) - Cx(real_of_num(1)), (f' : Cart[Real, 2]), at(Cx(real_of_num(0))))"))), t248), t249)
  thm_store.set("LIM_CEXP_MINUS_1", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((z : Cart[Real, 2]) => (cexp(z) - Cx(real_of_num(1))) / z, Cx(real_of_num(1)), at(Cx(real_of_num(0))))"), t250))
}

///|
/// CEXP_BOUND_BLEMMA
fn step_26() -> Unit raise {
  let t281 = @tactics.pop_assum(x278 => @tactics.mp_tac(x278))
  let t277 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX")]))
  let t273 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t276 = @tactics.first_x_assum(fn(x275 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x274 : @kernel.Thm) => @bool.spec(t273, x274))(x275))
  })
  let t269 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t268 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @realax.thm("real_div"), @calc_int.thm("REAL_ABS_NUM")]))
  let t267 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((y : Cart[Real, 2])) == real_of_num(1) && (d : Real) <= (e : Real) → norm((x : Cart[Real, 2]) - y) <= d → norm(x) <= real_of_num(1) + e")))
  let t266 = @simp.asm_rewrite_tac(@list.List([]))
  let t265 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t264 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0"), thm_store.get("CEXP_0"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t259 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t260 = @list.List([@term_syntax.parse_term("(z : Cart[Real, 2])"), t259])
  let t263 = @tactics.disch_then(fn(x262 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x261 : @kernel.Thm) => @bool.specl(t260, x261))(x262))
  })
  let t255 = @simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_CBALL"), @topology.thm("IN_CBALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG"), @canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP")]))
  let t251 = @term_syntax.parse_term("(B : Real)")
  let t252 = @term_syntax.parse_term("cball((Cx(real_of_num(0)), real_of_num(1) / real_of_num(2)))")
  let t253 = @term_syntax.parse_term("cexp")
  let t254 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("cexp"), t253, t252, t251]), @canal.thm("COMPLEX_DIFFERENTIABLE_BOUND")))
  let t282 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t254), t255), t263), t264), t265), t266), t267), t268), t269), t276), t277), t281), @vectors.norm_arith_tac)
  thm_store.set("CEXP_BOUND_BLEMMA", @tactics.prove(@term_syntax.parse_term("∀ B : Real, (∀ z : Cart[Real, 2], norm(z) <= real_of_num(1) / real_of_num(2) → norm(cexp(z)) <= B) → (∀ z : Cart[Real, 2], norm(z) <= real_of_num(1) / real_of_num(2) → norm(cexp(z)) <= real_of_num(1) + B / real_of_num(2))"), t282))
}

///|
/// CEXP_BOUND_HALF
fn step_27() -> Unit raise {
  let t304 = @simp.asm_rewrite_tac(@list.List([]))
  let t300 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t303 = @tactics.first_x_assum(fn(x302 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x301 : @kernel.Thm) => @bool.spec(t300, x301))(x302))
  })
  let t294 = @drule.match_mp(thm_store.get("CEXP_BOUND_BLEMMA"))
  let t291 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t296 = @tactics.first_assum(fn(x295 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x293 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x292 : @kernel.Thm) => @bool.spec(t291, x292))(x293))
    })(t294(x295))
  })
  let t287 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(w : Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t286 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t285 = @simp.simp_tac(@list.List([@topology.thm("COMPACT_CONTINUOUS_IMAGE"), @topology.thm("COMPACT_CBALL"), thm_store.get("CONTINUOUS_ON_CEXP"), @sets.thm("IMAGE_EQ_EMPTY"), @topology.thm("CBALL_EQ_EMPTY"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("EXISTS_IN_IMAGE"), @topology.thm("IN_CBALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG")]))
  let t283 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t284 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE(cexp, cball((Cx(real_of_num(0)), real_of_num(1) / real_of_num(2))))"), t283]), @topology.thm("DISTANCE_ATTAINS_SUP")))
  let t305 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t284), t285), t286), t287), t296), t303), t304), @calc_rat.real_arith_tac)
  thm_store.set("CEXP_BOUND_HALF", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(z) <= real_of_num(1) / real_of_num(2) → norm(cexp(z)) <= real_of_num(2)"), t305))
}

///|
/// CEXP_BOUND_LEMMA
fn step_28() -> Unit raise {
  let t323 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t322 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((y : Cart[Real, 2])) == real_of_num(1) → norm((x : Cart[Real, 2]) - y) <= (d : Real) → norm(x) <= real_of_num(1) + d")))
  let t321 = @simp.asm_rewrite_tac(@list.List([]))
  let t320 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t319 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0"), thm_store.get("CEXP_0"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t314 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t315 = @list.List([@term_syntax.parse_term("(z : Cart[Real, 2])"), t314])
  let t318 = @tactics.disch_then(fn(x317 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x316 : @kernel.Thm) => @bool.specl(t315, x316))(x317))
  })
  let t310 = @simp.asm_simp_tac(@list.List([@convex.thm("CONVEX_CBALL"), @topology.thm("IN_CBALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG"), @canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP"), thm_store.get("CEXP_BOUND_HALF")]))
  let t306 = @term_syntax.parse_term("real_of_num(2)")
  let t307 = @term_syntax.parse_term("cball((Cx(real_of_num(0)), real_of_num(1) / real_of_num(2)))")
  let t308 = @term_syntax.parse_term("cexp")
  let t309 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("cexp"), t308, t307, t306]), @canal.thm("COMPLEX_DIFFERENTIABLE_BOUND")))
  let t324 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t309), t310), t318), t319), t320), t321), t322), t323)
  thm_store.set("CEXP_BOUND_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(z) <= real_of_num(1) / real_of_num(2) → norm(cexp(z)) <= real_of_num(1) + real_of_num(2) * norm(z)"), t324))
}

///|
/// ccos
fn step_29() -> Unit raise {
  thm_store.set("ccos", @pair.new_definition(@term_syntax.parse_term("(ccos : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == (cexp(ii * z) + cexp(-ii * z)) / Cx(real_of_num(2))")))
}

///|
/// csin
fn step_30() -> Unit raise {
  thm_store.set("csin", @pair.new_definition(@term_syntax.parse_term("(csin : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == (cexp(ii * z) - cexp(-ii * z)) / (Cx(real_of_num(2)) * ii)")))
}

///|
/// CSIN_0
fn step_31() -> Unit raise {
  let t325 = @tactics.conv_tac(@complexes.complex_field)
  let t326 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_SUB_REFL")])), t325)
  thm_store.set("CSIN_0", @tactics.prove(@term_syntax.parse_term("csin(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t326))
}

///|
/// CCOS_0
fn step_32() -> Unit raise {
  let t327 = @tactics.conv_tac(@complexes.complex_field)
  let t328 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), @complexes.thm("COMPLEX_MUL_RZERO"), thm_store.get("CEXP_0")])), t327)
  thm_store.set("CCOS_0", @tactics.prove(@term_syntax.parse_term("ccos(Cx(real_of_num(0))) == Cx(real_of_num(1))"), t328))
}

///|
/// CSIN_CIRCLE
fn step_33() -> Unit raise {
  let t331 = @tactics.conv_tac(@complexes.complex_field)
  let t330 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG")]))
  let t329 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ii * (z : Cart[Real, 2])"), thm_store.get("CEXP_NEG_LMUL")))
  let t332 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos")]))), t329), t330), t331)
  thm_store.set("CSIN_CIRCLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], pow(csin(z), 2) + pow(ccos(z), 2) == Cx(real_of_num(1))"), t332))
}

///|
/// CSIN_ADD
fn step_34() -> Unit raise {
  let t334 = @tactics.conv_tac(@complexes.complex_field)
  let t333 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos"), @complexes.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("CEXP_ADD")]))
  let t335 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t333), t334)
  thm_store.set("CSIN_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(w + z) == csin(w) * ccos(z) + ccos(w) * csin(z)"), t335))
}

///|
/// CCOS_ADD
fn step_35() -> Unit raise {
  let t337 = @tactics.conv_tac(@complexes.complex_field)
  let t336 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos"), @complexes.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("CEXP_ADD")]))
  let t338 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t336), t337)
  thm_store.set("CCOS_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(w + z) == ccos(w) * ccos(z) - csin(w) * csin(z)"), t338))
}

///|
/// CSIN_NEG
fn step_36() -> Unit raise {
  let t339 = @tactics.conv_tac(@complexes.complex_field)
  let t340 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_RNEG"), @complexes.thm("COMPLEX_NEG_NEG")])), t339)
  thm_store.set("CSIN_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], csin(-z) == -csin(z)"), t340))
}

///|
/// CCOS_NEG
fn step_37() -> Unit raise {
  let t341 = @tactics.conv_tac(@complexes.complex_field)
  let t342 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_RNEG"), @complexes.thm("COMPLEX_NEG_NEG")])), t341)
  thm_store.set("CCOS_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ccos(-z) == ccos(z)"), t342))
}

///|
/// CSIN_DOUBLE
fn step_38() -> Unit raise {
  let t343 = @tactics.conv_tac(@complexes.complex_ring)
  let t344 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (x : Cart[Real, 2]) == x + x")), thm_store.get("CSIN_ADD")])), t343)
  thm_store.set("CSIN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], csin(Cx(real_of_num(2)) * z) == Cx(real_of_num(2)) * (csin(z) * ccos(z))"), t344))
}

///|
/// CCOS_DOUBLE
fn step_39() -> Unit raise {
  let t345 = @tactics.conv_tac(@complexes.complex_ring)
  let t346 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (x : Cart[Real, 2]) == x + x")), thm_store.get("CCOS_ADD")])), t345)
  thm_store.set("CCOS_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ccos(Cx(real_of_num(2)) * z) == pow(ccos(z), 2) - pow(csin(z), 2)"), t346))
}

///|
/// CSIN_SUB
fn step_40() -> Unit raise {
  let t347 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub"), @complexes.thm("COMPLEX_MUL_RNEG"), thm_store.get("CSIN_ADD"), thm_store.get("CSIN_NEG"), thm_store.get("CCOS_NEG")]))
  thm_store.set("CSIN_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(w - z) == csin(w) * ccos(z) - ccos(w) * csin(z)"), t347))
}

///|
/// CCOS_SUB
fn step_41() -> Unit raise {
  let t348 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub"), thm_store.get("CCOS_ADD"), thm_store.get("CSIN_NEG"), thm_store.get("CCOS_NEG"), @complexes.thm("COMPLEX_MUL_RNEG"), @complexes.thm("COMPLEX_NEG_NEG")]))
  thm_store.set("CCOS_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(w - z) == ccos(w) * ccos(z) + csin(w) * csin(z)"), t348))
}

///|
/// COMPLEX_MUL_CSIN_CSIN
fn step_42() -> Unit raise {
  let t349 = @tactics.conv_tac(@complexes.complex_ring)
  let t350 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CCOS_ADD"), thm_store.get("CCOS_SUB")])), t349)
  thm_store.set("COMPLEX_MUL_CSIN_CSIN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(w) * csin(z) == (ccos(w - z) - ccos(w + z)) / Cx(real_of_num(2))"), t350))
}

///|
/// COMPLEX_MUL_CSIN_CCOS
fn step_43() -> Unit raise {
  let t351 = @tactics.conv_tac(@complexes.complex_ring)
  let t352 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CSIN_ADD"), thm_store.get("CSIN_SUB")])), t351)
  thm_store.set("COMPLEX_MUL_CSIN_CCOS", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(w) * ccos(z) == (csin(w + z) + csin(w - z)) / Cx(real_of_num(2))"), t352))
}

///|
/// COMPLEX_MUL_CCOS_CSIN
fn step_44() -> Unit raise {
  let t353 = @tactics.conv_tac(@complexes.complex_ring)
  let t354 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CSIN_ADD"), thm_store.get("CSIN_SUB")])), t353)
  thm_store.set("COMPLEX_MUL_CCOS_CSIN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(w) * csin(z) == (csin(w + z) - csin(w - z)) / Cx(real_of_num(2))"), t354))
}

///|
/// COMPLEX_MUL_CCOS_CCOS
fn step_45() -> Unit raise {
  let t355 = @tactics.conv_tac(@complexes.complex_ring)
  let t356 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CCOS_ADD"), thm_store.get("CCOS_SUB")])), t355)
  thm_store.set("COMPLEX_MUL_CCOS_CCOS", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(w) * ccos(z) == (ccos(w - z) + ccos(w + z)) / Cx(real_of_num(2))"), t356))
}

///|
/// COMPLEX_ADD_CSIN
fn step_46() -> Unit raise {
  let t358 = @tactics.conv_tac(@complexes.complex_ring)
  let t357 = @tactics.repeat_tac(@tactics.gen_tac)
  let t359 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("COMPLEX_MUL_CSIN_CCOS"), @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * ((x : Cart[Real, 2]) / Cx(real_of_num(2))) == x"))])), t357), @tactics.binop_tac), @tactics.ap_term_tac), t358)
  thm_store.set("COMPLEX_ADD_CSIN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(w) + csin(z) == Cx(real_of_num(2)) * (csin((w + z) / Cx(real_of_num(2))) * ccos((w - z) / Cx(real_of_num(2))))"), t359))
}

///|
/// COMPLEX_SUB_CSIN
fn step_47() -> Unit raise {
  let t362 = @tactics.conv_tac(@complexes.complex_ring)
  let t361 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub"), @equal.gsym(thm_store.get("CSIN_NEG"))]))
  let t360 = @tactics.repeat_tac(@tactics.gen_tac)
  let t363 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("COMPLEX_MUL_CSIN_CCOS"), @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * ((x : Cart[Real, 2]) / Cx(real_of_num(2))) == x"))])), t360), t361), @tactics.binop_tac), @tactics.ap_term_tac), t362)
  thm_store.set("COMPLEX_SUB_CSIN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(w) - csin(z) == Cx(real_of_num(2)) * (csin((w - z) / Cx(real_of_num(2))) * ccos((w + z) / Cx(real_of_num(2))))"), t363))
}

///|
/// COMPLEX_ADD_CCOS
fn step_48() -> Unit raise {
  let t369 = @tactics.conv_tac(@complexes.complex_ring)
  let t368 = @simp.gen_rewrite_tac(fn(x365 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s366 = @equal.land_conv(x365)
    fn(x367 : @kernel.Term) -> @kernel.Thm raise {
      s366(x367)
    }
  }, @list.List([@complexes.thm("COMPLEX_ADD_SYM")]))
  let t364 = @tactics.repeat_tac(@tactics.gen_tac)
  let t370 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("COMPLEX_MUL_CCOS_CCOS"), @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * ((x : Cart[Real, 2]) / Cx(real_of_num(2))) == x"))])), t364), t368), @tactics.binop_tac), @tactics.ap_term_tac), t369)
  thm_store.set("COMPLEX_ADD_CCOS", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(w) + ccos(z) == Cx(real_of_num(2)) * (ccos((w + z) / Cx(real_of_num(2))) * ccos((w - z) / Cx(real_of_num(2))))"), t370))
}

///|
/// COMPLEX_SUB_CCOS
fn step_49() -> Unit raise {
  let t372 = @tactics.conv_tac(@complexes.complex_ring)
  let t371 = @tactics.repeat_tac(@tactics.gen_tac)
  let t373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("COMPLEX_MUL_CSIN_CSIN"), @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * ((x : Cart[Real, 2]) / Cx(real_of_num(2))) == x"))])), t371), @tactics.binop_tac), @tactics.ap_term_tac), t372)
  thm_store.set("COMPLEX_SUB_CCOS", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(w) - ccos(z) == Cx(real_of_num(2)) * (csin((w + z) / Cx(real_of_num(2))) * csin((z - w) / Cx(real_of_num(2))))"), t373))
}

///|
/// CCOS_DOUBLE_CCOS
fn step_50() -> Unit raise {
  let t375 = @tactics.conv_tac(@complexes.complex_ring)
  let t374 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CSIN_CIRCLE")))
  let t376 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (x : Cart[Real, 2]) == x + x")), thm_store.get("CCOS_ADD")]))), t374), t375)
  thm_store.set("CCOS_DOUBLE_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ccos(Cx(real_of_num(2)) * z) == Cx(real_of_num(2)) * pow(ccos(z), 2) - Cx(real_of_num(1))"), t376))
}

///|
/// CCOS_DOUBLE_CSIN
fn step_51() -> Unit raise {
  let t378 = @tactics.conv_tac(@complexes.complex_ring)
  let t377 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CSIN_CIRCLE")))
  let t379 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (x : Cart[Real, 2]) == x + x")), thm_store.get("CCOS_ADD")]))), t377), t378)
  thm_store.set("CCOS_DOUBLE_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ccos(Cx(real_of_num(2)) * z) == Cx(real_of_num(1)) - Cx(real_of_num(2)) * pow(csin(z), 2)"), t379))
}

///|
/// CEXP_EULER
fn step_52() -> Unit raise {
  let t380 = @tactics.conv_tac(@complexes.complex_field)
  let t381 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("csin")])), t380)
  thm_store.set("CEXP_EULER", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cexp(ii * z) == ccos(z) + ii * csin(z)"), t381))
}

///|
/// DEMOIVRE
fn step_53() -> Unit raise {
  let t383 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t382 = @equal.gsym(thm_store.get("CEXP_N"))
  let t384 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_EULER")), t382])), t383)
  thm_store.set("DEMOIVRE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, pow(ccos(z) + ii * csin(z), n) == ccos(Cx(real_of_num(n)) * z) + ii * csin(Cx(real_of_num(n)) * z)"), t384))
}

///|
/// exp
fn step_54() -> Unit raise {
  thm_store.set("exp", @pair.new_definition(@term_syntax.parse_term("(exp : (Real) -> Real)((x : Real)) == Re(cexp(Cx(x)))")))
}

///|
/// CNJ_CEXP
fn step_55() -> Unit raise {
  let t390 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_DIV"), @complexes.thm("CNJ_CX"), @complexes.thm("CNJ_POW"), thm_store.get("CEXP_CONVERGES")]))
  let t391 = @list.List([@simp.rewrite_tac(@list.List([@canal.thm("SUMS_CNJ"), thm_store.get("CEXP_CONVERGES")])), t390])
  let t388 = @term_syntax.parse_term("from(0)")
  let t389 = @tactics.map_every(x385 => @tactics.exists_tac(x385), @list.List([@term_syntax.parse_term("(n : Num) => cnj(pow((z : Cart[Real, 2]), n) / Cx(real_of_num(FACT(n))))"), t388]))
  let t392 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@topology.thm("SERIES_UNIQUE"))), t389), @tactics.conj_tac), t391)
  thm_store.set("CNJ_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(cexp(z)) == cexp(cnj(z))"), t392))
}

///|
/// REAL_EXP
fn step_56() -> Unit raise {
  let t393 = @simp.simp_tac(@list.List([@complexes.thm("REAL_CNJ"), thm_store.get("CNJ_CEXP")]))
  thm_store.set("REAL_EXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → real(cexp(z))"), t393))
}

///|
/// CX_EXP
fn step_57() -> Unit raise {
  let t394 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), @complexes.thm("REAL_CX"), thm_store.get("REAL_EXP")]))
  let t395 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("exp")])), t394)
  thm_store.set("CX_EXP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(exp(x)) == cexp(Cx(x))"), t395))
}

///|
/// REAL_EXP_ADD
fn step_58() -> Unit raise {
  let t396 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_MUL"), thm_store.get("CX_EXP"), @complexes.thm("CX_ADD"), thm_store.get("CEXP_ADD")]))
  thm_store.set("REAL_EXP_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, exp(x + y) == exp(x) * exp(y)"), t396))
}

///|
/// REAL_EXP_0
fn step_59() -> Unit raise {
  let t397 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_EXP"), thm_store.get("CEXP_0")]))
  thm_store.set("REAL_EXP_0", @tactics.prove(@term_syntax.parse_term("exp(real_of_num(0)) == real_of_num(1)"), t397))
}

///|
/// REAL_EXP_ADD_MUL
fn step_60() -> Unit raise {
  let t398 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_MUL"), thm_store.get("CX_EXP"), @complexes.thm("CX_ADD"), @complexes.thm("CX_NEG"), thm_store.get("CEXP_ADD_MUL")]))
  let t399 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")])), t398)
  thm_store.set("REAL_EXP_ADD_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, exp(x + y) * exp(-x) == exp(y)"), t399))
}

///|
/// REAL_EXP_NEG_MUL
fn step_61() -> Unit raise {
  let t400 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_MUL"), thm_store.get("CX_EXP"), @complexes.thm("CX_NEG"), thm_store.get("CEXP_NEG_RMUL")]))
  thm_store.set("REAL_EXP_NEG_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Real, exp(x) * exp(-x) == real_of_num(1)"), t400))
}

///|
/// REAL_EXP_NEG_MUL2
fn step_62() -> Unit raise {
  let t401 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_MUL"), thm_store.get("CX_EXP"), @complexes.thm("CX_NEG"), thm_store.get("CEXP_NEG_LMUL")]))
  thm_store.set("REAL_EXP_NEG_MUL2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, exp(-x) * exp(x) == real_of_num(1)"), t401))
}

///|
/// REAL_EXP_NEG
fn step_63() -> Unit raise {
  let t402 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_INV"), thm_store.get("CX_EXP"), @complexes.thm("CX_NEG"), thm_store.get("CEXP_NEG")]))
  thm_store.set("REAL_EXP_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, exp(-x) == inv(exp(x))"), t402))
}

///|
/// REAL_EXP_N
fn step_64() -> Unit raise {
  let t403 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_EXP"), @complexes.thm("CX_POW"), @complexes.thm("CX_MUL"), thm_store.get("CEXP_N")]))
  thm_store.set("REAL_EXP_N", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, exp(real_of_num(n) * x) == pow(exp(x), n)"), t403))
}

///|
/// REAL_EXP_SUB
fn step_65() -> Unit raise {
  let t404 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_SUB"), @complexes.thm("CX_DIV"), thm_store.get("CX_EXP"), thm_store.get("CEXP_SUB")]))
  thm_store.set("REAL_EXP_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, exp(x - y) == exp(x) / exp(y)"), t404))
}

///|
/// REAL_EXP_NZ
fn step_66() -> Unit raise {
  let t405 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_EXP"), thm_store.get("CEXP_NZ")]))
  thm_store.set("REAL_EXP_NZ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, !(exp(x) == real_of_num(0))"), t405))
}

///|
/// REAL_EXP_POS_LE
fn step_67() -> Unit raise {
  let t406 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_ADD"), @realarith.thm("REAL_LE_SQUARE")]))
  let t407 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == x / real_of_num(2) + x / real_of_num(2)")))), t406)
  thm_store.set("REAL_EXP_POS_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= exp(x)"), t407))
}

///|
/// REAL_EXP_POS_LT
fn step_68() -> Unit raise {
  let t408 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LT_LE"), thm_store.get("REAL_EXP_NZ"), thm_store.get("REAL_EXP_POS_LE")]))
  thm_store.set("REAL_EXP_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < exp(x)"), t408))
}

///|
/// REAL_EXP_LE_X
fn step_69() -> Unit raise {
  let t447 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW")), @real.thm("REAL_POW_LE"), @real.thm("REAL_LE_POW_2")]))
  let t446 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t445 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t442 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(2 * (m : Num) + 1) == 2 * (m + 1)"))]))
  let t441 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t440 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG")]))
  let t439 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(2 * (n : Num)) == 2 * n + 1"))]))
  let t438 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("ADD1")])), @tactics.all_tac])
  let t437 = @simp.asm_simp_tac(@list.List([@arith.thm("EVEN_EXISTS"), @arith.thm("ODD_EXISTS"), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → (n - 1 == (d : Num)) == (n == SUC(d))"))]))
  let t436 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) - 1"), @arith.thm("EVEN_OR_ODD")))
  let t435 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t443 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("MULT_CLAUSES")]))), t435), @tactics.disch_tac), t436), t437), @tactics.strip_tac), t438), t439), t440), @class.cond_cases_tac), @list.List([@tactics.all_tac, @int.asm_arith_tac])), t441), t442)
  let t433 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t432 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @arith.thm("LT_0"), @real.thm("REAL_OF_NUM_LT")]))
  let t434 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (a : Real) + (b : Real)) == (-a <= b)"))])), t432), t433), @calc_rat.asm_real_arith_tac)])
  let t431 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t430 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @arith.thm("FACT_NZ"), @nums.thm("NOT_SUC"), @calc_rat.real_field(@term_syntax.parse_term("!((k : Real) == real_of_num(0)) && !((f : Real) == real_of_num(0)) → (p : Real) / f + (x : Real) * p / (k * f) == p / f * (real_of_num(1) + x / k)"))]))
  let t428 = @equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))
  let t429 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1")), @realax.thm("real_pow"), @arith.thm("FACT"), t428]))
  let t427 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t426 = @tactics.match_mp_tac(@iterate.thm("SUM_POS_LE_NUMSEG"))
  let t444 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@iterate.thm("SUM_PAIR")]))), t426), t427), @tactics.strip_tac), t429), t430), t431), @tactics.conj_tac), t434), t443])
  let t425 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(0) <= sum(op_dot_dot(2 * 1, 2 * n + 1), (k : Num) => pow((x : Real), k) / real_of_num(FACT(k)))"), x422 => @tactics.assume_tac(x422))
  let t421 = @simp.simp_tac(@list.List([@realax.thm("real_pow"), @real.thm("REAL_POW_1"), @real.thm("REAL_DIV_1"), @real.thm("REAL_LE_ADDR"), @realax.thm("REAL_ADD_ASSOC")]))
  let t420 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t419 = @simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES_LEFT"), @arith.thm("LE_0"), @arith.thm("ADD_CLAUSES")]))
  let t418 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t415 = @equal.gsym(@complexes.thm("CX_POW"))
  let t416 = @equal.gsym(@complexes.thm("RE_DEF"))
  let t417 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_DIV")), t416, @complexes.thm("RE_CX"), t415]))
  let t414 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY"), @vectors.thm("VSUM_COMPONENT"), @metric.thm("EVENTUALLY_SEQUENTIALLY"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t411 = @bool.spec(@term_syntax.parse_term("Cx((x : Real))"), thm_store.get("CEXP_CONVERGES"))
  let t412 = @simp.rewrite_rule(@list.List([@topology.thm("sums")]))(t411)
  let t413 = @tactics.match_mp_tac(@drule.match_mp(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (b → a && c → d)"))]))(@topology.thm("LIM_COMPONENT_LBOUND")))(t412))
  let t410 = @simp.rewrite_tac(@list.List([thm_store.get("exp"), @complexes.thm("RE_DEF")]))
  let t409 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("REAL_EXP_POS_LT"))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t448 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(1) + (x : Real) < real_of_num(0)"))), t409), t410), t413), t414), t417), t418), t419), t420), t421), t425), t444), t445), t446), t447)
  thm_store.set("REAL_EXP_LE_X", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) + x <= exp(x)"), t448))
}

///|
/// REAL_EXP_LT_1
fn step_70() -> Unit raise {
  let t449 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t450 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("REAL_EXP_LE_X")), t449), @calc_rat.real_arith_tac)
  thm_store.set("REAL_EXP_LT_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → real_of_num(1) < exp(x)"), t450))
}

///|
/// REAL_EXP_MONO_IMP
fn step_71() -> Unit raise {
  let t461 = @simp.simp_tac(@list.List([thm_store.get("REAL_EXP_SUB"), @real.thm("REAL_LT_RDIV_EQ"), thm_store.get("REAL_EXP_POS_LT"), @realax.thm("REAL_MUL_LID")]))
  let t458 = @drule.match_mp(thm_store.get("REAL_EXP_LT_1"))
  let t460 = @tactics.disch_then(fn(x459 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t458(x459))
  })
  let t454 = @simp.gen_rewrite_tac(fn(x451 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s452 = @equal.land_conv(x451)
    fn(x453 : @kernel.Term) -> @kernel.Thm raise {
      s452(x453)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_SUB_LT"))]))
  let t462 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t454), t460), t461)
  thm_store.set("REAL_EXP_MONO_IMP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → exp(x) < exp(y)"), t462))
}

///|
/// REAL_EXP_MONO_LT
fn step_72() -> Unit raise {
  let t464 = @simp.simp_tac(@list.List([thm_store.get("REAL_EXP_MONO_IMP")]))
  let t463 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < (y : Real) → (f : Real) < (g : Real)) && (x == y → f == g) && (y < x → g < f) → (f < g) == (x < y)")))
  let t465 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t463), t464)
  thm_store.set("REAL_EXP_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (exp(x) < exp(y)) == (x < y)"), t465))
}

///|
/// REAL_EXP_MONO_LE
fn step_73() -> Unit raise {
  let t466 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), thm_store.get("REAL_EXP_MONO_LT")]))
  thm_store.set("REAL_EXP_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (exp(x) <= exp(y)) == (x <= y)"), t466))
}

///|
/// REAL_EXP_INJ
fn step_74() -> Unit raise {
  let t467 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM")), thm_store.get("REAL_EXP_MONO_LE")]))
  thm_store.set("REAL_EXP_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (exp(x) == exp(y)) == (x == y)"), t467))
}

///|
/// REAL_EXP_EQ_1
fn step_75() -> Unit raise {
  let t468 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_INJ")]))
  let t469 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_0"))])), t468)
  thm_store.set("REAL_EXP_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (exp(x) == real_of_num(1)) == (x == real_of_num(0))"), t469))
}

///|
/// REAL_ABS_EXP
fn step_76() -> Unit raise {
  let t470 = @simp.rewrite_tac(@list.List([@realax.thm("real_abs"), thm_store.get("REAL_EXP_POS_LE")]))
  thm_store.set("REAL_ABS_EXP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(exp(x)) == exp(x)"), t470))
}

///|
/// REAL_EXP_SUM
fn step_77() -> Unit raise {
  let t471 = @simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES"), @iterate.thm("PRODUCT_CLAUSES"), thm_store.get("REAL_EXP_ADD"), thm_store.get("REAL_EXP_0")]))
  let t472 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t471)
  thm_store.set("REAL_EXP_SUM", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → exp(sum(s, f)) == product(s, (x : _) => exp(f(x)))"), t472))
}

///|
/// REAL_EXP_BOUND_LEMMA
fn step_78() -> Unit raise {
  let t474 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_EXP")), @complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("RE_CX")]))
  let t473 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((x : Real))"), thm_store.get("CEXP_BOUND_LEMMA")))
  let t475 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t473), t474), @calc_rat.asm_real_arith_tac)
  thm_store.set("REAL_EXP_BOUND_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= inv(real_of_num(2)) → exp(x) <= real_of_num(1) + real_of_num(2) * x"), t475))
}

///|
/// sin
fn step_79() -> Unit raise {
  thm_store.set("sin", @pair.new_definition(@term_syntax.parse_term("(sin : (Real) -> Real)((x : Real)) == Re(csin(Cx(x)))")))
}

///|
/// cos
fn step_80() -> Unit raise {
  thm_store.set("cos", @pair.new_definition(@term_syntax.parse_term("(cos : (Real) -> Real)((x : Real)) == Re(ccos(Cx(x)))")))
}

///|
/// CNJ_CSIN
fn step_81() -> Unit raise {
  let t476 = @tactics.conv_tac(@complexes.complex_field)
  let t477 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), @complexes.thm("CNJ_DIV"), @complexes.thm("CNJ_SUB"), @complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_CX"), thm_store.get("CNJ_CEXP"), @complexes.thm("CNJ_NEG"), @complexes.thm("CNJ_II"), @complexes.thm("COMPLEX_NEG_NEG")])), t476)
  thm_store.set("CNJ_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(csin(z)) == csin(cnj(z))"), t477))
}

///|
/// CNJ_CCOS
fn step_82() -> Unit raise {
  let t478 = @simp.rewrite_tac(@list.List([thm_store.get("ccos"), @complexes.thm("CNJ_DIV"), @complexes.thm("CNJ_ADD"), @complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_CX"), thm_store.get("CNJ_CEXP"), @complexes.thm("CNJ_NEG"), @complexes.thm("CNJ_II"), @complexes.thm("COMPLEX_NEG_NEG"), @complexes.thm("COMPLEX_ADD_AC")]))
  thm_store.set("CNJ_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(ccos(z)) == ccos(cnj(z))"), t478))
}

///|
/// REAL_SIN
fn step_83() -> Unit raise {
  let t479 = @simp.simp_tac(@list.List([@complexes.thm("REAL_CNJ"), thm_store.get("CNJ_CSIN")]))
  thm_store.set("REAL_SIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → real(csin(z))"), t479))
}

///|
/// REAL_COS
fn step_84() -> Unit raise {
  let t480 = @simp.simp_tac(@list.List([@complexes.thm("REAL_CNJ"), thm_store.get("CNJ_CCOS")]))
  thm_store.set("REAL_COS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → real(ccos(z))"), t480))
}

///|
/// CX_SIN
fn step_85() -> Unit raise {
  let t481 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), @complexes.thm("REAL_CX"), thm_store.get("REAL_SIN")]))
  let t482 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("sin")])), t481)
  thm_store.set("CX_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(sin(x)) == csin(Cx(x))"), t482))
}

///|
/// CX_COS
fn step_86() -> Unit raise {
  let t483 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), @complexes.thm("REAL_CX"), thm_store.get("REAL_COS")]))
  let t484 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cos")])), t483)
  thm_store.set("CX_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(cos(x)) == ccos(Cx(x))"), t484))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CSIN
fn step_87() -> Unit raise {
  let t493 = @tactics.conv_tac(@complexes.complex_field)
  let t492 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos")]))
  let t494 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x491 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x485 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s486 = @equal.rator_conv(x485)
      fn(x487 : @kernel.Term) -> @kernel.Thm raise {
        s486(x487)
      }
    })((fn(x488 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s489 = @equal.land_conv(x488)
      fn(x490 : @kernel.Term) -> @kernel.Thm raise {
        s489(x490)
      }
    })(x491))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))), t492), @canal.complex_diff_tac), t493)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], has_complex_derivative(csin, ccos(z), at(z))"), t494))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CSIN
fn step_88() -> Unit raise {
  let t495 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CSIN")]))
  let t496 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t495)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_differentiable(csin, at(z))"), t496))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CSIN
fn step_89() -> Unit raise {
  let t497 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CSIN")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CSIN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], complex_differentiable(csin, within(at(z), s))"), t497))
}

///|
/// Multivariate/transcendentals.ml:656
fn step_90() -> Unit raise {
  let t498 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN_UNIV"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CSIN"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t498)))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CCOS
fn step_91() -> Unit raise {
  let t507 = @tactics.conv_tac(@complexes.complex_field)
  let t506 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("ccos")]))
  let t508 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x505 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x499 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s500 = @equal.rator_conv(x499)
      fn(x501 : @kernel.Term) -> @kernel.Thm raise {
        s500(x501)
      }
    })((fn(x502 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s503 = @equal.land_conv(x502)
      fn(x504 : @kernel.Term) -> @kernel.Thm raise {
        s503(x504)
      }
    })(x505))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))), t506), @canal.complex_diff_tac), t507)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], has_complex_derivative(ccos, -csin(z), at(z))"), t508))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CCOS
fn step_92() -> Unit raise {
  let t509 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CCOS")]))
  let t510 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t509)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], complex_differentiable(ccos, at(z))"), t510))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CCOS
fn step_93() -> Unit raise {
  let t511 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CCOS")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CCOS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], complex_differentiable(ccos, within(at(z), s))"), t511))
}

///|
/// Multivariate/transcendentals.ml:677
fn step_94() -> Unit raise {
  let t512 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN_UNIV"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CCOS"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t512)))
}

///|
/// CONTINUOUS_AT_CSIN
fn step_95() -> Unit raise {
  let t513 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CSIN"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], continuous(csin, at(z))"), t513))
}

///|
/// CONTINUOUS_WITHIN_CSIN
fn step_96() -> Unit raise {
  let t514 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CSIN")]))
  thm_store.set("CONTINUOUS_WITHIN_CSIN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], continuous(csin, within(at(z), s))"), t514))
}

///|
/// CONTINUOUS_ON_CSIN
fn step_97() -> Unit raise {
  let t515 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CSIN")]))
  thm_store.set("CONTINUOUS_ON_CSIN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, continuous_on(csin, s)"), t515))
}

///|
/// HOLOMORPHIC_ON_CSIN
fn step_98() -> Unit raise {
  let t516 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CSIN")]))
  let t517 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t516)
  thm_store.set("HOLOMORPHIC_ON_CSIN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, holomorphic_on(csin, s)"), t517))
}

///|
/// CONTINUOUS_AT_CCOS
fn step_99() -> Unit raise {
  let t518 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CCOS"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], continuous(ccos, at(z))"), t518))
}

///|
/// CONTINUOUS_WITHIN_CCOS
fn step_100() -> Unit raise {
  let t519 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CCOS")]))
  thm_store.set("CONTINUOUS_WITHIN_CCOS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], continuous(ccos, within(at(z), s))"), t519))
}

///|
/// CONTINUOUS_ON_CCOS
fn step_101() -> Unit raise {
  let t520 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CCOS")]))
  thm_store.set("CONTINUOUS_ON_CCOS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, continuous_on(ccos, s)"), t520))
}

///|
/// HOLOMORPHIC_ON_CCOS
fn step_102() -> Unit raise {
  let t521 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CCOS")]))
  let t522 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t521)
  thm_store.set("HOLOMORPHIC_ON_CCOS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, holomorphic_on(ccos, s)"), t522))
}

///|
/// SIN_0
fn step_103() -> Unit raise {
  let t523 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CSIN_0")]))
  thm_store.set("SIN_0", @tactics.prove(@term_syntax.parse_term("sin(real_of_num(0)) == real_of_num(0)"), t523))
}

///|
/// COS_0
fn step_104() -> Unit raise {
  let t524 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CCOS_0")]))
  thm_store.set("COS_0", @tactics.prove(@term_syntax.parse_term("cos(real_of_num(0)) == real_of_num(1)"), t524))
}

///|
/// SIN_CIRCLE
fn step_105() -> Unit raise {
  let t525 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_POW"), thm_store.get("CSIN_CIRCLE")]))
  thm_store.set("SIN_CIRCLE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, pow(sin(x), 2) + pow(cos(x), 2) == real_of_num(1)"), t525))
}

///|
/// SIN_ADD
fn step_106() -> Unit raise {
  let t526 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_MUL"), thm_store.get("CSIN_ADD")]))
  thm_store.set("SIN_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x + y) == sin(x) * cos(y) + cos(x) * sin(y)"), t526))
}

///|
/// COS_ADD
fn step_107() -> Unit raise {
  let t527 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), thm_store.get("CCOS_ADD")]))
  thm_store.set("COS_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, cos(x + y) == cos(x) * cos(y) - sin(x) * sin(y)"), t527))
}

///|
/// SIN_NEG
fn step_108() -> Unit raise {
  let t528 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), @complexes.thm("CX_NEG"), thm_store.get("CSIN_NEG")]))
  thm_store.set("SIN_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(-x) == -sin(x)"), t528))
}

///|
/// COS_NEG
fn step_109() -> Unit raise {
  let t529 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), @complexes.thm("CX_NEG"), thm_store.get("CCOS_NEG")]))
  thm_store.set("COS_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(-x) == cos(x)"), t529))
}

///|
/// SIN_DOUBLE
fn step_110() -> Unit raise {
  let t530 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_MUL"), thm_store.get("CSIN_DOUBLE")]))
  thm_store.set("SIN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(real_of_num(2) * x) == real_of_num(2) * (sin(x) * cos(x))"), t530))
}

///|
/// COS_DOUBLE
fn step_111() -> Unit raise {
  let t531 = @simp.simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_POW"), thm_store.get("CCOS_DOUBLE")]))
  thm_store.set("COS_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(real_of_num(2) * x) == pow(cos(x), 2) - pow(sin(x), 2)"), t531))
}

///|
/// COS_DOUBLE_COS
fn step_112() -> Unit raise {
  let t533 = @simp.rewrite_tac(@list.List([thm_store.get("COS_DOUBLE")]))
  let t532 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t534 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("SIN_CIRCLE")), t532), t533), @calc_rat.real_arith_tac)
  thm_store.set("COS_DOUBLE_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(real_of_num(2) * x) == real_of_num(2) * pow(cos(x), 2) - real_of_num(1)"), t534))
}

///|
/// SIN_BOUND, COS_BOUND
fn step_113() -> Unit raise {
  let t546 = @term_syntax.parse_term("cos((x : Real))")
  let t547 = @tactics.map_every(fn(x545 : @kernel.Term) -> @tactics.Tactic raise {
    @tactics.mp_tac((fn(x544 : @kernel.Term) -> @kernel.Thm raise {
      (fn(x542 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x543 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.spec(x542, x543)
        }
      })(x544)(@realarith.thm("REAL_LE_SQUARE"))
    })(x545))
  }, @list.List([@term_syntax.parse_term("sin((x : Real))"), t546]))
  let t538 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SIN_CIRCLE")))
  let t537 = @simp.once_rewrite_tac(@list.List([@real.thm("REAL_LE_SQUARE_ABS")]))
  let t536 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_ABS_NUM"))]))
  let t548 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.gen_tac), t536), t537), t538), t547), @calc_rat.real_arith_tac)
  let t549 = (@term_syntax.parse_term("(∀ x : Real, abs(sin(x)) <= real_of_num(1)) && (∀ x : Real, abs(cos(x)) <= real_of_num(1))"), t548)
  let (sin_bound, cos_bound) = @bool.conj_pair((fn(x535 : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
    @tactics.prove(x535.0, x535.1)
  })(t549))
  thm_store.set("SIN_BOUND", sin_bound)
  thm_store.set("COS_BOUND", cos_bound)
}

///|
/// SIN_BOUNDS
fn step_114() -> Unit raise {
  let t550 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t551 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("SIN_BOUND")), t550), @calc_rat.real_arith_tac)
  thm_store.set("SIN_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= sin(x) && sin(x) <= real_of_num(1)"), t551))
}

///|
/// COS_BOUNDS
fn step_115() -> Unit raise {
  let t552 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t553 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("COS_BOUND")), t552), @calc_rat.real_arith_tac)
  thm_store.set("COS_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= cos(x) && cos(x) <= real_of_num(1)"), t553))
}

///|
/// COS_ABS
fn step_116() -> Unit raise {
  let t554 = @meson.meson_tac(@list.List([thm_store.get("COS_NEG")]))
  let t555 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_abs")])), t554)
  thm_store.set("COS_ABS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(abs(x)) == cos(x)"), t555))
}

///|
/// SIN_SUB
fn step_117() -> Unit raise {
  let t556 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), thm_store.get("CSIN_SUB")]))
  thm_store.set("SIN_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Real, ∀ z : Real, sin(w - z) == sin(w) * cos(z) - cos(w) * sin(z)"), t556))
}

///|
/// COS_SUB
fn step_118() -> Unit raise {
  let t557 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_SUB"), @complexes.thm("CX_ADD"), @complexes.thm("CX_MUL"), thm_store.get("CCOS_SUB")]))
  thm_store.set("COS_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Real, ∀ z : Real, cos(w - z) == cos(w) * cos(z) + sin(w) * sin(z)"), t557))
}

///|
/// REAL_MUL_SIN_SIN
fn step_119() -> Unit raise {
  let t558 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_CSIN_CSIN")]))
  let t559 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t558)
  thm_store.set("REAL_MUL_SIN_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x) * sin(y) == (cos(x - y) - cos(x + y)) / real_of_num(2)"), t559))
}

///|
/// REAL_MUL_SIN_COS
fn step_120() -> Unit raise {
  let t560 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_CSIN_CCOS")]))
  let t561 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t560)
  thm_store.set("REAL_MUL_SIN_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x) * cos(y) == (sin(x + y) + sin(x - y)) / real_of_num(2)"), t561))
}

///|
/// REAL_MUL_COS_SIN
fn step_121() -> Unit raise {
  let t562 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_CCOS_CSIN")]))
  let t563 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t562)
  thm_store.set("REAL_MUL_COS_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, cos(x) * sin(y) == (sin(x + y) - sin(x - y)) / real_of_num(2)"), t563))
}

///|
/// REAL_MUL_COS_COS
fn step_122() -> Unit raise {
  let t564 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_CCOS_CCOS")]))
  let t565 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t564)
  thm_store.set("REAL_MUL_COS_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, cos(x) * cos(y) == (cos(x - y) + cos(x + y)) / real_of_num(2)"), t565))
}

///|
/// REAL_ADD_SIN
fn step_123() -> Unit raise {
  let t566 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_ADD_CSIN")]))
  let t567 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t566)
  thm_store.set("REAL_ADD_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x) + sin(y) == real_of_num(2) * (sin((x + y) / real_of_num(2)) * cos((x - y) / real_of_num(2)))"), t567))
}

///|
/// REAL_SUB_SIN
fn step_124() -> Unit raise {
  let t568 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_CSIN")]))
  let t569 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t568)
  thm_store.set("REAL_SUB_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x) - sin(y) == real_of_num(2) * (sin((x - y) / real_of_num(2)) * cos((x + y) / real_of_num(2)))"), t569))
}

///|
/// REAL_ADD_COS
fn step_125() -> Unit raise {
  let t570 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_ADD_CCOS")]))
  let t571 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t570)
  thm_store.set("REAL_ADD_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, cos(x) + cos(y) == real_of_num(2) * (cos((x + y) / real_of_num(2)) * cos((x - y) / real_of_num(2)))"), t571))
}

///|
/// REAL_SUB_COS
fn step_126() -> Unit raise {
  let t572 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_CCOS")]))
  let t573 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CX_SIN"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t572)
  thm_store.set("REAL_SUB_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, cos(x) - cos(y) == real_of_num(2) * (sin((x + y) / real_of_num(2)) * sin((y - x) / real_of_num(2)))"), t573))
}

///|
/// COS_DOUBLE_SIN
fn step_127() -> Unit raise {
  let t575 = @tactics.conv_tac(@calc_rat.real_ring)
  let t574 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SIN_CIRCLE")))
  let t576 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("real_of_num(2) * (x : Real) == x + x")), thm_store.get("COS_ADD")]))), t574), t575)
  thm_store.set("COS_DOUBLE_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(real_of_num(2) * x) == real_of_num(1) - real_of_num(2) * pow(sin(x), 2)"), t576))
}

///|
/// EULER
fn step_128() -> Unit raise {
  let t584 = @equal.gsym(thm_store.get("CX_EXP"))
  let t585 = @equal.gsym(thm_store.get("CX_COS"))
  let t586 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_ADD"), thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_SIN")), t585, t584]))
  let t587 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x583 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x577 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s578 = @equal.land_conv(x577)
      fn(x579 : @kernel.Term) -> @kernel.Thm raise {
        s578(x579)
      }
    })((fn(x580 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s581 = @equal.rand_conv(x580)
      fn(x582 : @kernel.Term) -> @kernel.Thm raise {
        s581(x582)
      }
    })(x583))
  }, @list.List([@complexes.thm("COMPLEX_EXPAND")]))), t586)
  thm_store.set("EULER", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cexp(z) == Cx(exp(Re(z))) * (Cx(cos(Im(z))) + ii * Cx(sin(Im(z))))"), t587))
}

///|
/// RE_CEXP
fn step_129() -> Unit raise {
  let t588 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("EULER"), @complexes.thm("RE_ADD"), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")])), @calc_rat.real_arith_tac)
  thm_store.set("RE_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(cexp(z)) == exp(Re(z)) * cos(Im(z))"), t588))
}

///|
/// IM_CEXP
fn step_130() -> Unit raise {
  let t589 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("EULER"), @complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")])), @calc_rat.real_arith_tac)
  thm_store.set("IM_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Im(cexp(z)) == exp(Re(z)) * sin(Im(z))"), t589))
}

///|
/// RE_CSIN
fn step_131() -> Unit raise {
  let t593 = @tactics.conv_tac(@calc_rat.real_ring)
  let t592 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG"), thm_store.get("SIN_NEG")]))
  let t591 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_II"), @complexes.thm("IM_DIV_CX"), @complexes.thm("RE_NEG"), @complexes.thm("IM_SUB"), thm_store.get("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("IM_NEG")]))
  let t590 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(x : Cart[Real, 2]) / (Cx(real_of_num(2)) * ii) == ii * -(x / Cx(real_of_num(2)))"))]))
  let t594 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csin")]))), t590), t591), t592), t593)
  thm_store.set("RE_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(csin(z)) == (exp(Im(z)) + exp(-Im(z))) / real_of_num(2) * sin(Re(z))"), t594))
}

///|
/// IM_CSIN
fn step_132() -> Unit raise {
  let t598 = @tactics.conv_tac(@calc_rat.real_ring)
  let t597 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG"), thm_store.get("COS_NEG")]))
  let t596 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_II"), @complexes.thm("RE_DIV_CX"), @complexes.thm("RE_NEG"), @complexes.thm("RE_SUB"), thm_store.get("RE_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("IM_NEG")]))
  let t595 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(x : Cart[Real, 2]) / (Cx(real_of_num(2)) * ii) == ii * -(x / Cx(real_of_num(2)))"))]))
  let t599 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csin")]))), t595), t596), t597), t598)
  thm_store.set("IM_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Im(csin(z)) == (exp(Im(z)) - exp(-Im(z))) / real_of_num(2) * cos(Re(z))"), t599))
}

///|
/// RE_CCOS
fn step_133() -> Unit raise {
  let t602 = @tactics.conv_tac(@calc_rat.real_ring)
  let t601 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG")]))
  let t600 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_DIV_CX"), @complexes.thm("RE_ADD"), thm_store.get("RE_CEXP"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG"), thm_store.get("COS_NEG")]))
  let t603 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ccos")]))), t600), t601), t602)
  thm_store.set("RE_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(ccos(z)) == (exp(Im(z)) + exp(-Im(z))) / real_of_num(2) * cos(Re(z))"), t603))
}

///|
/// IM_CCOS
fn step_134() -> Unit raise {
  let t606 = @tactics.conv_tac(@calc_rat.real_ring)
  let t605 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG")]))
  let t604 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_DIV_CX"), @complexes.thm("IM_ADD"), thm_store.get("IM_CEXP"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG"), thm_store.get("SIN_NEG")]))
  let t607 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ccos")]))), t604), t605), t606)
  thm_store.set("IM_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Im(ccos(z)) == (exp(-Im(z)) - exp(Im(z))) / real_of_num(2) * sin(Re(z))"), t607))
}

///|
/// IVT_INCREASING_RE
fn step_135() -> Unit raise {
  let t625 = @meson.meson_tac(@list.List([]))
  let t624 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_1"))]))
  let t622 = @equal.gsym(@vectors.thm("DROP_SUB"))
  let t623 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @equal.gsym(@complexes.thm("CX_SUB")), t622, @complexes.thm("COMPLEX_NORM_CX")]))
  let t621 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_at"), @trivia.thm("o_THM")]))
  let t620 = @simp.asm_simp_tac(@list.List([@trivia.thm("o_THM")]))
  let t619 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t618 = @tactics.repeat_tac(@tactics.strip_tac)
  let t617 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t616 = @tactics.disch_then(@tactics.match_mp_tac)
  let t615 = @simp.asm_rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @vectors.thm("LIFT_DROP")]))
  let t613 = @equal.gsym(@complexes.thm("RE_DEF"))
  let t614 = @simp.rewrite_tac(@list.List([@vectors.thm("EXISTS_DROP"), @equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @trivia.thm("o_THM"), t613]))
  let t608 = @term_syntax.parse_term("1")
  let t609 = @term_syntax.parse_term("(y : Real)")
  let t610 = @term_syntax.parse_term("lift((b : Real))")
  let t611 = @term_syntax.parse_term("lift((a : Real))")
  let t612 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o((f : (Cart[Real, 2]) -> Cart[Real, 2]), o(Cx, drop))"), t611, t610, t609, t608]), @convex.thm("IVT_INCREASING_COMPONENT_1")))
  let t626 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t612), t614), t615), t616), t617), t618), t619), t620), t621), t623), t624), t625)
  thm_store.set("IVT_INCREASING_RE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ a : Real, ∀ b : Real, ∀ y : Real, a <= b && (∀ x : Real, a <= x && x <= b → continuous(f, at(Cx(x)))) && Re(f(Cx(a))) <= y && y <= Re(f(Cx(b))) → (∃ x : Real, a <= x && x <= b && Re(f(Cx(x))) == y)"), t626))
}

///|
/// IVT_DECREASING_RE
fn step_136() -> Unit raise {
  let t630 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_NEG"), @complexes.thm("RE_NEG"), @calc_int.thm("REAL_LE_NEG2")]))
  let t629 = @tactics.match_mp_tac(thm_store.get("IVT_INCREASING_RE"))
  let t628 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("RE_NEG"))]))
  let t627 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_EQ_NEG2"))]))
  let t631 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t627), t628), t629), t630)
  thm_store.set("IVT_DECREASING_RE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ a : Real, ∀ b : Real, ∀ y : Real, a <= b && (∀ x : Real, a <= x && x <= b → continuous(f, at(Cx(x)))) && Re(f(Cx(b))) <= y && y <= Re(f(Cx(a))) → (∃ x : Real, a <= x && x <= b && Re(f(Cx(x))) == y)"), t631))
}

///|
/// IVT_INCREASING_IM
fn step_137() -> Unit raise {
  let t636 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_MUL_II"), @calc_int.thm("REAL_LE_NEG2")]))
  let t635 = @simp.asm_simp_tac(@list.List([@canal.thm("CONTINUOUS_COMPLEX_MUL"), @class.thm("ETA_AX"), @topology.thm("CONTINUOUS_CONST")]))
  let t634 = @tactics.match_mp_tac(thm_store.get("IVT_DECREASING_RE"))
  let t633 = @simp.rewrite_tac(@list.List([@equal.sym(@bool.conjunct2(@bool.spec_all(@complexes.thm("RE_MUL_II"))))]))
  let t632 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_EQ_NEG2"))]))
  let t637 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t632), t633), t634), t635), t636)
  thm_store.set("IVT_INCREASING_IM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ a : Real, ∀ b : Real, ∀ y : Real, a <= b && (∀ x : Real, a <= x && x <= b → continuous(f, at(Cx(x)))) && Im(f(Cx(a))) <= y && y <= Im(f(Cx(b))) → (∃ x : Real, a <= x && x <= b && Im(f(Cx(x))) == y)"), t637))
}

///|
/// IVT_DECREASING_IM
fn step_138() -> Unit raise {
  let t641 = @simp.asm_simp_tac(@list.List([@topology.thm("CONTINUOUS_NEG"), @complexes.thm("IM_NEG"), @calc_int.thm("REAL_LE_NEG2")]))
  let t640 = @tactics.match_mp_tac(thm_store.get("IVT_INCREASING_IM"))
  let t639 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_NEG"))]))
  let t638 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_EQ_NEG2"))]))
  let t642 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t638), t639), t640), t641)
  thm_store.set("IVT_DECREASING_IM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ a : Real, ∀ b : Real, ∀ y : Real, a <= b && (∀ x : Real, a <= x && x <= b → continuous(f, at(Cx(x)))) && Im(f(Cx(b))) <= y && y <= Im(f(Cx(a))) → (∃ x : Real, a <= x && x <= b && Im(f(Cx(x))) == y)"), t642))
}

///|
/// log_def
fn step_139() -> Unit raise {
  thm_store.set("log_def", @pair.new_definition(@term_syntax.parse_term("(log : (Real) -> Real)((y : Real)) == select((x : Real) => exp(x) == y)")))
}

///|
/// EXP_LOG
fn step_140() -> Unit raise {
  let t659 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_LE_X"), @real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t658 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (x : Real) <= (y : Real) → x <= y")))
  let t655 = @simp.asm_rewrite_tac(@list.List([thm_store.get("REAL_EXP_NEG"), @real.thm("REAL_INV_INV"), @real.thm("REAL_LT_INV_EQ")]))
  let t654 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t656 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_INV"))])), t654), t655)
  let t653 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t657 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) && real_of_num(0) < (y : Real) → -y <= x"))), t653), t656, @tactics.all_tac])
  let t652 = @tactics.repeat_tac(@tactics.conj_tac)
  let t651 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("CX_EXP")), @complexes.thm("RE_CX"), thm_store.get("CONTINUOUS_AT_CEXP")]))
  let t650 = @tactics.match_mp_tac(thm_store.get("IVT_INCREASING_RE"))
  let t649 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("CX_EXP"), @complexes.thm("RE_CX")]))])
  let t648 = @tactics.subgoal_then(@term_syntax.parse_term("∃ y : Real, -inv((x : Real)) <= y && y <= x && Re(cexp(Cx(y))) == x"), x645 => @tactics.mp_tac(x645))
  let t644 = @tactics.conv_tac(@class.select_conv)
  let t643 = @simp.rewrite_tac(@list.List([thm_store.get("log_def")]))
  let t660 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t643), t644), t648), t649), t650), t651), t652), t657), t658), t659)
  thm_store.set("EXP_LOG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → exp(log(x)) == x"), t660))
}

///|
/// LOG_EXP
fn step_141() -> Unit raise {
  let t661 = @simp.simp_tac(@list.List([thm_store.get("EXP_LOG"), thm_store.get("REAL_EXP_POS_LT")]))
  let t662 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_INJ"))]))), t661)
  thm_store.set("LOG_EXP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, log(exp(x)) == x"), t662))
}

///|
/// REAL_EXP_LOG
fn step_142() -> Unit raise {
  let t663 = @meson.meson_tac(@list.List([thm_store.get("EXP_LOG"), thm_store.get("REAL_EXP_POS_LT")]))
  thm_store.set("REAL_EXP_LOG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (exp(log(x)) == x) == (real_of_num(0) < x)"), t663))
}

///|
/// LOG_MUL
fn step_143() -> Unit raise {
  let t665 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_ADD"), @real.thm("REAL_LT_MUL"), thm_store.get("EXP_LOG")]))
  let t664 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_INJ"))]))
  let t666 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t664), t665)
  thm_store.set("LOG_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y → log(x * y) == log(x) + log(y)"), t666))
}

///|
/// LOG_INJ
fn step_144() -> Unit raise {
  let t671 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG")]))
  let t670 = @simp.gen_rewrite_tac(fn(x667 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s668 = @equal.land_conv(x667)
    fn(x669 : @kernel.Term) -> @kernel.Thm raise {
      s668(x669)
    }
  }, @list.List([@equal.gsym(thm_store.get("REAL_EXP_INJ"))]))
  let t672 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t670), t671)
  thm_store.set("LOG_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y → (log(x) == log(y)) == (x == y)"), t672))
}

///|
/// LOG_1
fn step_145() -> Unit raise {
  let t673 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_0"), thm_store.get("REAL_EXP_LOG"), @real.thm("REAL_LT_01")]))
  let t674 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_INJ"))])), t673)
  thm_store.set("LOG_1", @tactics.prove(@term_syntax.parse_term("log(real_of_num(1)) == real_of_num(0)"), t674))
}

///|
/// LOG_INV
fn step_146() -> Unit raise {
  let t676 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_NEG"), thm_store.get("EXP_LOG"), @real.thm("REAL_LT_INV_EQ")]))
  let t675 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_INJ"))]))
  let t677 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t675), t676)
  thm_store.set("LOG_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → log(inv(x)) == -log(x)"), t677))
}

///|
/// LOG_DIV
fn step_147() -> Unit raise {
  let t678 = @simp.simp_tac(@list.List([@realax.thm("real_div"), @realax.thm("real_sub"), thm_store.get("LOG_MUL"), thm_store.get("LOG_INV"), @real.thm("REAL_LT_INV_EQ")]))
  thm_store.set("LOG_DIV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y → log(x / y) == log(x) - log(y)"), t678))
}

///|
/// LOG_MONO_LT
fn step_148() -> Unit raise {
  let t683 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG")]))
  let t682 = @simp.gen_rewrite_tac(fn(x679 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s680 = @equal.land_conv(x679)
    fn(x681 : @kernel.Term) -> @kernel.Thm raise {
      s680(x681)
    }
  }, @list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LT"))]))
  let t684 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t682), t683)
  thm_store.set("LOG_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y → (log(x) < log(y)) == (x < y)"), t684))
}

///|
/// LOG_MONO_LT_IMP
fn step_149() -> Unit raise {
  let t685 = @meson.meson_tac(@list.List([thm_store.get("LOG_MONO_LT"), @realarith.thm("REAL_LT_TRANS")]))
  thm_store.set("LOG_MONO_LT_IMP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && x < y → log(x) < log(y)"), t685))
}

///|
/// LOG_MONO_LT_REV
fn step_150() -> Unit raise {
  let t686 = @meson.meson_tac(@list.List([thm_store.get("LOG_MONO_LT")]))
  thm_store.set("LOG_MONO_LT_REV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y && log(x) < log(y) → x < y"), t686))
}

///|
/// LOG_MONO_LE
fn step_151() -> Unit raise {
  let t691 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG")]))
  let t690 = @simp.gen_rewrite_tac(fn(x687 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s688 = @equal.land_conv(x687)
    fn(x689 : @kernel.Term) -> @kernel.Thm raise {
      s688(x689)
    }
  }, @list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LE"))]))
  let t692 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t690), t691)
  thm_store.set("LOG_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y → (log(x) <= log(y)) == (x <= y)"), t692))
}

///|
/// LOG_MONO_LE_IMP
fn step_152() -> Unit raise {
  let t693 = @meson.meson_tac(@list.List([thm_store.get("LOG_MONO_LE"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_LTE_TRANS")]))
  thm_store.set("LOG_MONO_LE_IMP", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && x <= y → log(x) <= log(y)"), t693))
}

///|
/// LOG_MONO_LE_REV
fn step_153() -> Unit raise {
  let t694 = @meson.meson_tac(@list.List([thm_store.get("LOG_MONO_LE")]))
  thm_store.set("LOG_MONO_LE_REV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) < y && log(x) <= log(y) → x <= y"), t694))
}

///|
/// LOG_POW
fn step_154() -> Unit raise {
  let t696 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_N"), thm_store.get("EXP_LOG"), @real.thm("REAL_POW_LT")]))
  let t695 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_INJ"))]))
  let t697 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t695), t696)
  thm_store.set("LOG_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, real_of_num(0) < x → log(pow(x, n)) == real_of_num(n) * log(x)"), t697))
}

///|
/// LOG_LE_STRONG
fn step_155() -> Unit raise {
  let t699 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), thm_store.get("REAL_EXP_LE_X")]))
  let t698 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LE"))]))
  let t700 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t698), t699)
  thm_store.set("LOG_LE_STRONG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < real_of_num(1) + x → log(real_of_num(1) + x) <= x"), t700))
}

///|
/// LOG_LE
fn step_156() -> Unit raise {
  let t702 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < real_of_num(1) + x")), thm_store.get("REAL_EXP_LE_X")]))
  let t701 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LE"))]))
  let t703 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t701), t702)
  thm_store.set("LOG_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → log(real_of_num(1) + x) <= x"), t703))
}

///|
/// LOG_LT_X
fn step_157() -> Unit raise {
  let t710 = @tactics.pop_assum(x707 => @tactics.mp_tac(x707))
  let t706 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("REAL_EXP_LE_X")))
  let t705 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG")]))
  let t704 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LT"))]))
  let t711 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t704), t705), t706), t710), @calc_rat.real_arith_tac)
  thm_store.set("LOG_LT_X", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → log(x) < x"), t711))
}

///|
/// LOG_POS
fn step_158() -> Unit raise {
  let t712 = @simp.simp_tac(@list.List([thm_store.get("LOG_MONO_LE"), @int.arith_rule(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x")), @real.thm("REAL_LT_01")]))
  let t713 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("LOG_1"))])), t712)
  thm_store.set("LOG_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) <= x → real_of_num(0) <= log(x)"), t713))
}

///|
/// LOG_POS_LT
fn step_159() -> Unit raise {
  let t714 = @simp.simp_tac(@list.List([thm_store.get("LOG_MONO_LT"), @int.arith_rule(@term_syntax.parse_term("real_of_num(1) < (x : Real) → real_of_num(0) < x")), @real.thm("REAL_LT_01")]))
  let t715 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("LOG_1"))])), t714)
  thm_store.set("LOG_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) < x → real_of_num(0) < log(x)"), t715))
}

///|
/// LOG_PRODUCT
fn step_160() -> Unit raise {
  let t717 = @simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @iterate.thm("SUM_CLAUSES"), thm_store.get("LOG_1"), @sets.thm("FORALL_IN_INSERT"), thm_store.get("LOG_MUL"), @products.thm("PRODUCT_POS_LT")]))
  let t716 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t718 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM"), @theorems.thm("IMP_CONJ")]))), t716), t717)
  thm_store.set("LOG_PRODUCT", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Real, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → real_of_num(0) < f(x)) → log(product(s, f)) == sum(s, (x : A) => log(f(x)))"), t718))
}

///|
/// SIN_NEARZERO
fn step_161() -> Unit raise {
  let t734 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t735 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_SIN")), @complexes.thm("COMPLEX_NORM_CX"), t734]))
  let t730 = @term_syntax.parse_term("Cx((y : Real))")
  let t733 = @tactics.first_x_assum(fn(x732 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x731 : @kernel.Thm) => @bool.spec(t730, x731))(x732))
  })
  let t726 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t725 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t724 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real) / real_of_num(2)"))
  let t723 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t722 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_0"), @complexes.thm("COMPLEX_SUB_RZERO"), thm_store.get("CCOS_0"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t721 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t719 = @bool.ispec(@term_syntax.parse_term("Cx(real_of_num(0))"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CSIN"))
  let t720 = @bool.conjunct2(@simp.rewrite_rule(@list.List([@canal.thm("has_complex_derivative"), @derivatives.thm("HAS_DERIVATIVE_AT_ALT")]))(t719))
  let t736 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(1) / real_of_num(2)"), t720)), t721), t722), t723), t724), t725), t726), @tactics.strip_tac), t733), t735), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_NEARZERO", @tactics.prove(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && (∀ y : Real, real_of_num(0) < y && y <= x → real_of_num(0) < sin(y))"), t736))
}

///|
/// SIN_NONTRIVIAL
fn step_162() -> Unit raise {
  let t737 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL"), @realarith.thm("REAL_LT_REFL"), thm_store.get("SIN_NEARZERO")]))
  thm_store.set("SIN_NONTRIVIAL", @tactics.prove(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && !(sin(x) == real_of_num(0))"), t737))
}

///|
/// COS_NONTRIVIAL
fn step_163() -> Unit raise {
  let t741 = @tactics.conv_tac(@calc_rat.real_field)
  let t740 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t739 = @tactics.mp_tac(thm_store.get("SIN_CIRCLE"))
  let t738 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t742 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("SIN_NONTRIVIAL")), t738), t739), t740), t741)
  thm_store.set("COS_NONTRIVIAL", @tactics.prove(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && !(cos(x) == real_of_num(1))"), t742))
}

///|
/// COS_DOUBLE_BOUND
fn step_164() -> Unit raise {
  let t744 = @simp.simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @real.thm("REAL_LE_RMUL"), thm_store.get("COS_BOUNDS")]))
  let t743 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * (real_of_num(1) - (a : Real)) <= real_of_num(1) - (real_of_num(2) * (b : Real) - real_of_num(1))) == (b <= real_of_num(1) * a)"))]))
  let t745 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COS_DOUBLE_COS")])), t743), t744)
  thm_store.set("COS_DOUBLE_BOUND", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= cos(x) → real_of_num(2) * (real_of_num(1) - cos(x)) <= real_of_num(1) - cos(real_of_num(2) * x)"), t745))
}

///|
/// COS_GOESNEGATIVE_LEMMA
fn step_165() -> Unit raise {
  let t763 = @term_syntax.parse_term("(n : Num)")
  let t766 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x765 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x764 : @kernel.Thm) => @bool.spec(t763, x764))(x765))
  }))
  let t759 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(x756 => @tactics.mp_tac(x756)))
  let t755 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @realarith.thm("REAL_SUB_LT")]))
  let t767 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("real_of_num(1) / (real_of_num(1) - cos((x : Real)))"), @real.thm("REAL_ARCH_POW2"))), t755), t759), t766), @calc_rat.real_arith_tac)
  let t754 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @real.thm("REAL_LE_LMUL"), @realarith.thm("REAL_POS"), thm_store.get("COS_DOUBLE_BOUND")]))
  let t753 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (real_of_num(1) - cos(pow(real_of_num(2), (n : Num)) * (x : Real)))"))
  let t752 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t768 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @realax.thm("REAL_LE_REFL")]))), t752), t753), t754), t767])
  let t751 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, pow(real_of_num(2), n) * (real_of_num(1) - cos((x : Real))) <= real_of_num(1) - cos(pow(real_of_num(2), n) * x)"), x748 => @tactics.assume_tac(x748))
  let t747 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM"), @realarith.thm("REAL_NOT_LT")]))
  let t746 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → p) → p")))
  let t769 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t746), t747), @tactics.disch_tac), t751), t768)
  thm_store.set("COS_GOESNEGATIVE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x) < real_of_num(1) → (∃ n : Num, cos(pow(real_of_num(2), n) * x) < real_of_num(0))"), t769))
}

///|
/// COS_GOESNEGATIVE
fn step_166() -> Unit raise {
  let t771 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_POW_LT"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t772 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("COS_BOUNDS"))), @calc_rat.asm_real_arith_tac), t771])
  let t770 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("COS_GOESNEGATIVE_LEMMA")))
  let t773 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_tac(@term_syntax.parse_term("(x : Real)"), thm_store.get("COS_NONTRIVIAL")), t770), @tactics.ants_tac), t772)
  thm_store.set("COS_GOESNEGATIVE", @tactics.prove(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && cos(x) < real_of_num(0)"), t773))
}

///|
/// COS_HASZERO
fn step_167() -> Unit raise {
  let t781 = @meson.meson_tac(@list.List([thm_store.get("COS_0"), @realarith.thm("REAL_LE_LT"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))]))
  let t780 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_COS")), @complexes.thm("RE_CX")]))
  let t782 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t780), t781)
  let t779 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CCOS")]))
  let t778 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CX_COS")), @complexes.thm("RE_CX"), @realarith.thm("REAL_LT_IMP_LE"), thm_store.get("COS_0"), @realarith.thm("REAL_POS")]))
  let t783 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("IVT_DECREASING_RE")), t778), t779), t782])
  let t777 = @tactics.subgoal_then(@term_syntax.parse_term("∃ x : Real, real_of_num(0) <= x && x <= (z : Real) && Re(ccos(Cx(x))) == real_of_num(0)"), x774 => @tactics.mp_tac(x774))
  let t784 = @tactics.thenl(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(z : Real)"))(@tactics.strip_assume_tac)(thm_store.get("COS_GOESNEGATIVE")), t777), t783)
  thm_store.set("COS_HASZERO", @tactics.prove(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && cos(x) == real_of_num(0)"), t784))
}

///|
/// SIN_HASZERO
fn step_168() -> Unit raise {
  let t786 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_DOUBLE")]))
  let t785 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (x : Real)"))
  let t787 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac)(thm_store.get("COS_HASZERO")), t785), t786), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_HASZERO", @tactics.prove(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && sin(x) == real_of_num(0)"), t787))
}

///|
/// SIN_HASZERO_MINIMAL
fn step_169() -> Unit raise {
  let t818 = @meson.meson_tac(@list.List([]))
  let t817 = @simp.rewrite_tac(@list.List([@complexes.thm("FORALL_COMPLEX"), @complexes.thm("COMPLEX_EQ"), @complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t816 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM")]))
  let t815 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(Cx, {(x : Real) | x >= (e : Real)}) == INTER({(z : Cart[Real, 2]) | Im(z) == real_of_num(0)}, {(z : Cart[Real, 2]) | Re(z) >= e})"), fn(x813 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x813
    @simp.simp_tac(@list.List([th, @topology.thm("CLOSED_INTER"), @canal.thm("CLOSED_HALFSPACE_IM_EQ"), @canal.thm("CLOSED_HALFSPACE_RE_GE")]))
  })
  let t812 = @simp.rewrite_tac(@list.List([thm_store.get("CONTINUOUS_ON_CSIN"), @topology.thm("CLOSED_SING")]))
  let t811 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_CLOSED_PREIMAGE"))
  let t809 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) >= (w : Real) || x <= w")), @realarith.thm("REAL_LT_REFL")]))
  let t808 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_SING"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @equal.gsym(thm_store.get("CX_SIN"))]))
  let t807 = @tactics.exists_tac(@term_syntax.parse_term("Cx((a : Real))"))
  let t810 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))])), t807), t808), t809)])
  let t806 = @tactics.x_choose_tac(@term_syntax.parse_term("(a : Real)"), thm_store.get("SIN_HASZERO"))
  let t800 = @term_syntax.parse_term("(x : Real)")
  let t803 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x802 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x801 : @kernel.Thm) => @bool.spec(t800, x801))(x802))
  }))
  let t804 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t803)])
  let t796 = @simp.asm_rewrite_tac(@list.List([]))
  let t795 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs(real_of_num(0) - (x : Real)) == abs(x)"))]))
  let t794 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t792 = @equal.gsym(thm_store.get("CX_SIN"))
  let t793 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @equal.gsym(@complexes.thm("CX_SUB")), t792, @complexes.thm("CX_INJ"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t791 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING"), @realax.thm("real_ge"), @equal.gsym(thm_store.get("CX_COS")), @complexes.thm("CX_INJ")]))
  let t790 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @sets.thm("EXISTS_IN_IMAGE")]))
  let t805 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("IMP_CONJ")])), t790), t791), t793), t794), @tactics.gen_tac), t795), @tactics.strip_tac), t796), @tactics.conj_tac), t804), @calc_rat.asm_real_arith_tac)])
  let t788 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t789 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(z : Cart[Real, 2]) | IN(z, IMAGE(Cx, {(x : Real) | x >= (e : Real)})) && IN(csin(z), {Cx(real_of_num(0))})}"), t788]), @topology.thm("DISTANCE_ATTAINS_INF")))
  let t819 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(e : Real)"))(@tactics.strip_assume_tac)(thm_store.get("SIN_NEARZERO")), t789), @tactics.ants_tac), t805), t806), @tactics.conj_tac), t810), t811), t812), t815), t816), t817), t818)
  thm_store.set("SIN_HASZERO_MINIMAL", @tactics.prove(@term_syntax.parse_term("∃ p : Real, real_of_num(0) < p && sin(p) == real_of_num(0) && (∀ x : Real, real_of_num(0) < x && x < p → !(sin(x) == real_of_num(0)))"), t819))
}

///|
/// pi
fn step_170() -> Unit raise {
  thm_store.set("pi", @pair.new_definition(@term_syntax.parse_term("(pi : Real) == select((p : Real) => real_of_num(0) < p && sin(p) == real_of_num(0) && (∀ x : Real, real_of_num(0) < x && x < p → !(sin(x) == real_of_num(0))))")))
}

///|
/// PI_WORKS
fn step_171() -> Unit raise {
  let t821 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_HASZERO_MINIMAL")]))
  let t820 = @tactics.conv_tac(@class.select_conv)
  let t822 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("pi")])), t820), t821)
  thm_store.set("PI_WORKS", @tactics.prove(@term_syntax.parse_term("real_of_num(0) < pi && sin(pi) == real_of_num(0) && (∀ x : Real, real_of_num(0) < x && x < pi → !(sin(x) == real_of_num(0)))"), t822))
}

///|
/// PI_POS
fn step_172() -> Unit raise {
  let t823 = @simp.rewrite_tac(@list.List([thm_store.get("PI_WORKS")]))
  thm_store.set("PI_POS", @tactics.prove(@term_syntax.parse_term("real_of_num(0) < pi"), t823))
}

///|
/// PI_POS_LE
fn step_173() -> Unit raise {
  let t824 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT"), thm_store.get("PI_POS")]))
  thm_store.set("PI_POS_LE", @tactics.prove(@term_syntax.parse_term("real_of_num(0) <= pi"), t824))
}

///|
/// PI_NZ
fn step_174() -> Unit raise {
  let t825 = @simp.simp_tac(@list.List([thm_store.get("PI_POS"), @real.thm("REAL_LT_IMP_NZ")]))
  thm_store.set("PI_NZ", @tactics.prove(@term_syntax.parse_term("!(pi == real_of_num(0))"), t825))
}

///|
/// REAL_ABS_PI
fn step_175() -> Unit raise {
  let t826 = @simp.rewrite_tac(@list.List([@realax.thm("real_abs"), thm_store.get("PI_POS_LE")]))
  thm_store.set("REAL_ABS_PI", @tactics.prove(@term_syntax.parse_term("abs(pi) == pi"), t826))
}

///|
/// SIN_PI
fn step_176() -> Unit raise {
  let t827 = @simp.rewrite_tac(@list.List([thm_store.get("PI_WORKS")]))
  thm_store.set("SIN_PI", @tactics.prove(@term_syntax.parse_term("sin(pi) == real_of_num(0)"), t827))
}

///|
/// SIN_POS_PI
fn step_177() -> Unit raise {
  let t835 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TOTAL"), @real.thm("REAL_LET_ANTISYM"), thm_store.get("PI_WORKS"), @realarith.thm("REAL_LET_TRANS"), @realarith.thm("REAL_LTE_TRANS")]))
  let t834 = @simp.asm_simp_tac(@list.List([@class.thm("NOT_IMP"), thm_store.get("CONTINUOUS_AT_CSIN"), @equal.gsym(thm_store.get("CX_SIN")), @complexes.thm("RE_CX"), thm_store.get("SIN_0")]))
  let t830 = @term_syntax.parse_term("real_of_num(0)")
  let t831 = @term_syntax.parse_term("(x : Real)")
  let t832 = @term_syntax.parse_term("(e : Real)")
  let t833 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("csin"), t832, t831, t830]), thm_store.get("IVT_DECREASING_RE")))
  let t829 = @tactics.x_choose_then(@term_syntax.parse_term("(e : Real)"))(@tactics.strip_assume_tac)(thm_store.get("SIN_NEARZERO"))
  let t828 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t836 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t828), @tactics.disch_tac), t829), t833), t834), t835)
  thm_store.set("SIN_POS_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x && x < pi → real_of_num(0) < sin(x)"), t836))
}

///|
/// COS_PI2
fn step_178() -> Unit raise {
  let t840 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t839 = @tactics.match_mp_tac(thm_store.get("SIN_POS_PI"))
  let t838 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (y : Real) → y == real_of_num(0) || (z : Real) == real_of_num(0) → z == real_of_num(0)")))
  let t837 = @simp.rewrite_tac(@list.List([@misc.thm("REAL_HALF"), thm_store.get("SIN_PI"), @realarith.thm("REAL_ENTIRE"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH")]))
  let t841 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.sym(@bool.spec(@term_syntax.parse_term("pi / real_of_num(2)"), thm_store.get("SIN_DOUBLE")))), t837), t838), t839), t840), @calc_rat.real_arith_tac)
  thm_store.set("COS_PI2", @tactics.prove(@term_syntax.parse_term("cos(pi / real_of_num(2)) == real_of_num(0)"), t841))
}

///|
/// COS_PI
fn step_179() -> Unit raise {
  let t842 = @simp.rewrite_tac(@list.List([thm_store.get("COS_DOUBLE_COS"), thm_store.get("COS_PI2")]))
  let t843 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pi == real_of_num(2) * (pi / real_of_num(2))"))])), t842), @calc_rat.real_arith_tac)
  thm_store.set("COS_PI", @tactics.prove(@term_syntax.parse_term("cos(pi) == -real_of_num(1)"), t843))
}

///|
/// SIN_PI2
fn step_180() -> Unit raise {
  let t847 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t846 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(2)"), thm_store.get("SIN_POS_PI")))
  let t845 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((x : Real) * x == real_of_num(1)) == (x == real_of_num(1) || x == -real_of_num(1))"))]))
  let t844 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI2"), @realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_ADD_RID"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t848 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(2)"), thm_store.get("SIN_CIRCLE"))), t844), t845), t846), t847), @calc_rat.real_arith_tac)
  thm_store.set("SIN_PI2", @tactics.prove(@term_syntax.parse_term("sin(pi / real_of_num(2)) == real_of_num(1)"), t848))
}

///|
/// SIN_COS
fn step_181() -> Unit raise {
  let t849 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COS_SUB"), thm_store.get("COS_PI2"), thm_store.get("SIN_PI2")])), @calc_rat.real_arith_tac)
  thm_store.set("SIN_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(x) == cos(pi / real_of_num(2) - x)"), t849))
}

///|
/// COS_SIN
fn step_182() -> Unit raise {
  let t850 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("COS_PI2"), thm_store.get("SIN_PI2")])), @calc_rat.real_arith_tac)
  thm_store.set("COS_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x) == sin(pi / real_of_num(2) - x)"), t850))
}

///|
/// SIN_PERIODIC_PI
fn step_183() -> Unit raise {
  let t851 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_ADD"), thm_store.get("SIN_PI"), thm_store.get("COS_PI")])), @calc_rat.real_arith_tac)
  thm_store.set("SIN_PERIODIC_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(x + pi) == -sin(x)"), t851))
}

///|
/// COS_PERIODIC_PI
fn step_184() -> Unit raise {
  let t852 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COS_ADD"), thm_store.get("SIN_PI"), thm_store.get("COS_PI")])), @calc_rat.real_arith_tac)
  thm_store.set("COS_PERIODIC_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x + pi) == -cos(x)"), t852))
}

///|
/// SIN_PERIODIC
fn step_185() -> Unit raise {
  let t853 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_2"), @realax.thm("REAL_ADD_ASSOC"), thm_store.get("SIN_PERIODIC_PI"), @calc_int.thm("REAL_NEG_NEG")]))
  thm_store.set("SIN_PERIODIC", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(x + real_of_num(2) * pi) == sin(x)"), t853))
}

///|
/// COS_PERIODIC
fn step_186() -> Unit raise {
  let t854 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_2"), @realax.thm("REAL_ADD_ASSOC"), thm_store.get("COS_PERIODIC_PI"), @calc_int.thm("REAL_NEG_NEG")]))
  thm_store.set("COS_PERIODIC", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x + real_of_num(2) * pi) == cos(x)"), t854))
}

///|
/// SIN_NPI
fn step_187() -> Unit raise {
  let t855 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_ADD_RDISTRIB"), @calc_int.thm("REAL_NEG_0"), thm_store.get("SIN_PERIODIC_PI"), @calc_int.thm("REAL_MUL_LZERO"), thm_store.get("SIN_0")])))
  thm_store.set("SIN_NPI", @tactics.prove(@term_syntax.parse_term("∀ n : Num, sin(real_of_num(n) * pi) == real_of_num(0)"), t855))
}

///|
/// COS_NPI
fn step_188() -> Unit raise {
  let t856 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@realax.thm("real_pow"), @calc_int.thm("REAL_MUL_LZERO"), thm_store.get("COS_0"), thm_store.get("COS_PERIODIC_PI"), @realax.thm("REAL_MUL_LID"), @calc_int.thm("REAL_MUL_LNEG"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @real.thm("REAL_ADD_RDISTRIB")])))
  thm_store.set("COS_NPI", @tactics.prove(@term_syntax.parse_term("∀ n : Num, cos(real_of_num(n) * pi) == pow(-real_of_num(1), n)"), t856))
}

///|
/// COS_POS_PI2
fn step_189() -> Unit raise {
  let t879 = @tactics.pop_assum(x876 => @tactics.mp_tac(x876))
  let t875 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COS_0")]))
  let t874 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t873 = @tactics.repeat_tac(@tactics.pop_assum(x870 => @tactics.mp_tac(x870)))
  let t869 = @tactics.match_mp_tac(@lib.last(@bool.conjuncts_rule(thm_store.get("PI_WORKS"))))
  let t868 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t867 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), thm_store.get("SIN_DOUBLE")))
  let t864 = @term_syntax.parse_term("(y : Real)")
  let t866 = @tactics.disch_then((x865 : @kernel.Thm) => @tactics.x_choose_tac(t864, x865))
  let t863 = @simp.rewrite_tac(@list.List([thm_store.get("COS_0"), @realarith.thm("REAL_POS")]))
  let t862 = @simp.asm_simp_tac(@list.List([thm_store.get("CONTINUOUS_AT_CCOS"), @realarith.thm("REAL_LT_IMP_LE"), @equal.gsym(thm_store.get("CX_COS")), @complexes.thm("RE_CX")]))
  let t858 = @term_syntax.parse_term("real_of_num(0)")
  let t859 = @term_syntax.parse_term("(x : Real)")
  let t860 = @term_syntax.parse_term("real_of_num(0)")
  let t861 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ccos"), t860, t859, t858]), thm_store.get("IVT_DECREASING_RE")))
  let t857 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t880 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t857), @tactics.disch_tac), t861), t862), t863), t866), t867), t868), t869), t873), t874), t875), t879), @calc_rat.real_arith_tac)
  thm_store.set("COS_POS_PI2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x && x < pi / real_of_num(2) → real_of_num(0) < cos(x)"), t880))
}

///|
/// SIN_POS_PI2
fn step_190() -> Unit raise {
  let t881 = @tactics.match_mp_tac(thm_store.get("SIN_POS_PI"))
  let t882 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t881), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_POS_PI2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x && x < pi / real_of_num(2) → real_of_num(0) < sin(x)"), t882))
}

///|
/// COS_POS_PI
fn step_191() -> Unit raise {
  let t889 = @tactics.pop_assum(x886 => @tactics.mp_tac(x886))
  let t885 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COS_0")]))
  let t884 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t883 = @simp.rewrite_tac(@list.List([thm_store.get("COS_ABS")]))
  let t890 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("abs((x : Real))"), thm_store.get("COS_POS_PI2")))), t883), t884), t885), t889), @calc_rat.real_arith_tac)
  thm_store.set("COS_POS_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -(pi / real_of_num(2)) < x && x < pi / real_of_num(2) → real_of_num(0) < cos(x)"), t890))
}

///|
/// COS_POS_PI_LE
fn step_192() -> Unit raise {
  let t891 = @meson.meson_tac(@list.List([thm_store.get("COS_PI2"), thm_store.get("COS_NEG"), thm_store.get("COS_POS_PI")]))
  let t892 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t891)
  thm_store.set("COS_POS_PI_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -(pi / real_of_num(2)) <= x && x <= pi / real_of_num(2) → real_of_num(0) <= cos(x)"), t892))
}

///|
/// SIN_POS_PI_LE
fn step_193() -> Unit raise {
  let t893 = @meson.meson_tac(@list.List([thm_store.get("SIN_0"), thm_store.get("SIN_PI"), thm_store.get("SIN_POS_PI")]))
  let t894 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t893)
  thm_store.set("SIN_POS_PI_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= pi → real_of_num(0) <= sin(x)"), t894))
}

///|
/// SIN_PIMUL_EQ_0
fn step_194() -> Unit raise {
  let t909 = @simp.asm_rewrite_tac(@list.List([@floor.thm("FLOOR"), @calc_int.thm("REAL_ADD_RID")]))
  let t908 = @class.asm_cases_tac(@term_syntax.parse_term("frac((n : Real)) == real_of_num(0)"))
  let t907 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Real)"), @floor.thm("FLOOR_FRAC")))
  let t905 = @equal.gsym(@real.thm("REAL_LT_LDIV_EQ"))
  let t906 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @equal.gsym(@real.thm("REAL_LT_RDIV_EQ")), t905, thm_store.get("PI_POS"), @real.thm("REAL_DIV_REFL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t904 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("frac((n : Real)) * pi"), thm_store.get("SIN_POS_PI")))
  let t903 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_ADD_LID"), @realarith.thm("REAL_ENTIRE"), @floor.thm("FLOOR")]))
  let t902 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), @floor.thm("FLOOR"), thm_store.get("SIN_ADD"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t901 = @tactics.subst1_tac(@lib.last(@bool.conjuncts_rule(@bool.spec(@term_syntax.parse_term("(n : Real)"), @floor.thm("FLOOR_FRAC")))))
  let t900 = @simp.asm_simp_tac(@list.List([]))
  let t898 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), thm_store.get("COS_NPI"), thm_store.get("SIN_NPI"), thm_store.get("SIN_NEG"), thm_store.get("COS_NEG"), @real.thm("REAL_POW_EQ_0")]))
  let t899 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.thm("INTEGER_CASES")])), @tactics.gen_tac), @tactics.strip_tac), @tactics.conj_tac), t898), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t910 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Real, integer(n) → sin(n * pi) == real_of_num(0) && !(cos(n * pi) == real_of_num(0))"), x895 => @tactics.assume_tac(x895)), t899), @tactics.gen_tac), @tactics.eq_tac), t900), t901), t902), t903), @tactics.disch_tac), t904), t906), t907), t908), t909), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_PIMUL_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ n : Real, (sin(n * pi) == real_of_num(0)) == integer(n)"), t910))
}

///|
/// SIN_EQ_0
fn step_195() -> Unit raise {
  let t913 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM1")]))
  let t912 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t911 = @simp.simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_IMP_NZ"), @equal.gsym(@real.thm("REAL_EQ_LDIV_EQ")), thm_store.get("PI_POS")]))
  let t914 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) / pi"), thm_store.get("SIN_PIMUL_EQ_0")))), t911), t912), t913)
  thm_store.set("SIN_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (sin(x) == real_of_num(0)) == (∃ n : Real, integer(n) && x == n * pi)"), t914))
}

///|
/// COS_EQ_0
fn step_196() -> Unit raise {
  let t917 = @simp.asm_rewrite_tac(@list.List([@floor.thm("INTEGER_NEG")]))
  let t916 = @tactics.exists_tac(@term_syntax.parse_term("-(n : Real)"))
  let t915 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac))
  let t918 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("COS_SIN"), thm_store.get("SIN_EQ_0")]))), @tactics.eq_tac), t915), t916), t917), @calc_rat.asm_real_arith_tac)
  thm_store.set("COS_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (cos(x) == real_of_num(0)) == (∃ n : Real, integer(n) && x == (n + real_of_num(1) / real_of_num(2)) * pi)"), t918))
}

///|
/// SIN_ZERO_PI
fn step_197() -> Unit raise {
  let t919 = @meson.meson_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG")]))
  let t920 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_EQ_0"), @floor.thm("INTEGER_CASES")])), t919)
  thm_store.set("SIN_ZERO_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (sin(x) == real_of_num(0)) == ((∃ n : Num, x == real_of_num(n) * pi) || (∃ n : Num, x == -(real_of_num(n) * pi)))"), t920))
}

///|
/// COS_ZERO_PI
fn step_198() -> Unit raise {
  let t934 = @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))
  let t935 = @equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))
  let t936 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUB")), t935, t934]))
  let t930 = @tactics.then_tac(@tactics.disj2_tac, @tactics.exists_tac(@term_syntax.parse_term("(n : Num) + 1")))
  let t931 = @tactics.then_tac(@tactics.disj1_tac, @tactics.exists_tac(@term_syntax.parse_term("(n : Num)")))
  let t928 = @tactics.then_tac(@tactics.disj2_tac, @tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1")))
  let t929 = @list.List([@tactics.then_tac(@tactics.disj1_tac, @tactics.exists_tac(@term_syntax.parse_term("0"))), t928])
  let t932 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t929)
  let t933 = @list.List([@tactics.then_tac(@tactics.disj1_tac, @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))), t932, t931, t930])
  let t927 = @tactics.disch_then(@tactics.disj_cases_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(x924 => @tactics.subst1_tac(x924))))
  let t923 = @simp.simp_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t922 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t921 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM"), @theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t937 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("COS_EQ_0"), @floor.thm("INTEGER_CASES"), @theorems.thm("RIGHT_OR_DISTRIB")]))), t921), t922), t923), @tactics.eq_tac), t927), t933), t936), @calc_rat.real_arith_tac)
  thm_store.set("COS_ZERO_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (cos(x) == real_of_num(0)) == ((∃ n : Num, x == (real_of_num(n) + real_of_num(1) / real_of_num(2)) * pi) || (∃ n : Num, x == -((real_of_num(n) + real_of_num(1) / real_of_num(2)) * pi)))"), t937))
}

///|
/// SIN_ZERO
fn step_199() -> Unit raise {
  let t940 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) * ((y : Real) / real_of_num(2)) == x * y"))
  let t941 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t940]))
  let t939 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t938 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t942 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_ZERO_PI"), @arith.thm("EVEN_EXISTS"), @theorems.thm("LEFT_AND_EXISTS_THM")])), t938), t939), t941)
  thm_store.set("SIN_ZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (sin(x) == real_of_num(0)) == ((∃ n : Num, EVEN(n) && x == real_of_num(n) * (pi / real_of_num(2))) || (∃ n : Num, EVEN(n) && x == -(real_of_num(n) * (pi / real_of_num(2)))))"), t942))
}

///|
/// COS_ZERO
fn step_200() -> Unit raise {
  let t945 = @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * (x : Real) + real_of_num(1)) * ((y : Real) / real_of_num(2)) == (x + real_of_num(1) / real_of_num(2)) * y"))
  let t946 = @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))
  let t947 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t946, t945]))
  let t944 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t943 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t948 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COS_ZERO_PI"), @arith.thm("NOT_EVEN"), @arith.thm("ODD_EXISTS"), @theorems.thm("LEFT_AND_EXISTS_THM")])), t943), t944), t947)
  thm_store.set("COS_ZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (cos(x) == real_of_num(0)) == ((∃ n : Num, !EVEN(n) && x == real_of_num(n) * (pi / real_of_num(2))) || (∃ n : Num, !EVEN(n) && x == -(real_of_num(n) * (pi / real_of_num(2)))))"), t948))
}

///|
/// COS_ONE_2PI
fn step_201() -> Unit raise {
  let t978 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COS_NEG"), @realax.thm("REAL_MUL_ASSOC"), @realax.thm("REAL_OF_NUM_MUL"), thm_store.get("COS_NPI"), @calc_int.thm("REAL_POW_NEG"), @arith.thm("EVEN_MULT"), @calc_num.thm("ARITH"), @real.thm("REAL_POW_ONE")]))
  let t979 = @tactics.then_tac(@tactics.first_x_assum(@tactics.disj_cases_then(@tactics.choose_tac)), t978)
  let t977 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t976 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t975 = @simp.rewrite_tac(@list.List([@theorems.thm("OR_EXISTS_THM")]))
  let t972 = @simp.rewrite_rule(@list.List([@arith.thm("EVEN_EXISTS")]))
  let t974 = @tactics.first_x_assum(fn(x973 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t972(x973))
  })
  let t968 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t967 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")]))
  let t966 = @simp.rewrite_tac(@list.List([thm_store.get("COS_NEG"), thm_store.get("COS_NPI"), @calc_int.thm("REAL_POW_NEG")]))
  let t965 = @tactics.pop_assum(x962 => @tactics.mp_tac(x962))
  let t961 = @tactics.disch_then(@tactics.disj_cases_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(x958 => @tactics.subst_all_tac(x958))))
  let t957 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_ZERO_PI"), thm_store.get("SIN_CIRCLE")]))
  let t955 = @drule.match_mp(@calc_rat.real_ring(@term_syntax.parse_term("(c : Real) == real_of_num(1) → (∀ s : Real, pow(s, 2) + pow(c, 2) == real_of_num(1) → s == real_of_num(0))")))
  let t952 = @term_syntax.parse_term("sin((x : Real))")
  let t980 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x956 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x954 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x953 : @kernel.Thm) => @bool.spec(t952, x953))(x954))
    })(t955(x956))
  }), t957), t961), t965), t966), @class.cond_cases_tac), t967), t968), t974), t975), t976), t977), @calc_rat.real_arith_tac), t979])
  let t981 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), @tactics.disch_tac), t980)
  thm_store.set("COS_ONE_2PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (cos(x) == real_of_num(1)) == ((∃ n : Num, x == real_of_num(n) * (real_of_num(2) * pi)) || (∃ n : Num, x == -(real_of_num(n) * (real_of_num(2) * pi))))"), t981))
}

///|
/// SIN_COS_SQRT
fn step_202() -> Unit raise {
  let t984 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_CIRCLE"), @real.thm("REAL_EQ_SUB_LADD")]))
  let t983 = @tactics.match_mp_tac(@real.thm("SQRT_UNIQUE"))
  let t982 = @tactics.conv_tac(@equal.sym_conv)
  let t985 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t982), t983), t984)
  thm_store.set("SIN_COS_SQRT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= sin(x) → sin(x) == sqrt(real_of_num(1) - pow(cos(x), 2))"), t985))
}

///|
/// SIN_EQ_0_PI
fn step_203() -> Unit raise {
  let t993 = @simp.asm_rewrite_tac(@list.List([]))
  let t992 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Real)"), @floor.thm("REAL_ABS_INTEGER_LEMMA")))
  let t991 = @simp.simp_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_LT_RMUL_EQ"), thm_store.get("PI_POS")]))
  let t990 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) < (n : Real) * p && n * p < p) == (-real_of_num(1) * p < n * p && n * p < real_of_num(1) * p)"))]))
  let t989 = @tactics.disch_then(@tactics.conjuncts_then2(x986 => @tactics.mp_tac(x986), @tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac)))
  let t994 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("SIN_EQ_0"), @theorems.thm("CONJ_ASSOC")]))), t989), t990), t991), t992), t993), @calc_rat.real_arith_tac)
  thm_store.set("SIN_EQ_0_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -pi < x && x < pi && sin(x) == real_of_num(0) → x == real_of_num(0)"), t994))
}

///|
/// COS_TREBLE_COS
fn step_204() -> Unit raise {
  let t997 = @tactics.conv_tac(@calc_rat.real_ring)
  let t996 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SIN_CIRCLE")))
  let t995 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_DOUBLE"), thm_store.get("COS_DOUBLE_COS")]))
  let t998 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("COS_ADD"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) * (x : Real) == real_of_num(2) * x + x"))]))), t995), t996), t997)
  thm_store.set("COS_TREBLE_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(real_of_num(3) * x) == real_of_num(4) * pow(cos(x), 3) - real_of_num(3) * cos(x)"), t998))
}

///|
/// COS_PI6
fn step_205() -> Unit raise {
  let t1017 = @simp.asm_simp_tac(@list.List([@real.thm("POW_2_SQRT"), @realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_POS")]))
  let t1013 = @term_syntax.parse_term("sqrt")
  let t1016 = @tactics.disch_then(fn(x1015 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1014 : @kernel.Thm) => @equal.ap_term(t1013, x1014))(x1015))
  })
  let t1009 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_REFL")])), @tactics.all_tac])
  let t1018 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.disch_then(@tactics.disj_cases_then(x1006 => @tactics.mp_tac(x1006))), t1009), t1016), t1017), @calc_rat.real_arith_tac)
  let t1005 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t1019 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("COS_POS_PI")), t1005), @calc_rat.real_arith_tac), t1018])
  let t1004 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < cos(pi / real_of_num(6))"), x1001 => @tactics.assume_tac(x1001))
  let t1000 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(real_of_num(0) == real_of_num(4) * pow((c : Real), 3) - real_of_num(3) * c) == (c == real_of_num(0) || pow(real_of_num(2) * c, 2) == real_of_num(3))"))]))
  let t999 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) * ((x : Real) / real_of_num(6)) == x / real_of_num(2)")), thm_store.get("COS_PI2")]))
  let t1020 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("pi / real_of_num(6)"), thm_store.get("COS_TREBLE_COS"))), t999), t1000), t1004), t1019)
  thm_store.set("COS_PI6", @tactics.prove(@term_syntax.parse_term("cos(pi / real_of_num(6)) == sqrt(real_of_num(3)) / real_of_num(2)"), t1020))
}

///|
/// SIN_PI6
fn step_206() -> Unit raise {
  let t1026 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t1025 = @tactics.match_mp_tac(thm_store.get("SIN_POS_PI"))
  let t1024 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x + real_of_num(1) / real_of_num(2) == real_of_num(0))")))
  let t1023 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((s : Real) + real_of_num(1) / real_of_num(2) == real_of_num(0)) → pow(s, 2) + real_of_num(3) / pow(real_of_num(2), 2) == real_of_num(1) → s == real_of_num(1) / real_of_num(2)")))
  let t1022 = @simp.simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_POS")]))
  let t1021 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI6")]))
  let t1027 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(6)"), thm_store.get("SIN_CIRCLE"))), t1021), t1022), t1023), t1024), t1025), t1026), @calc_rat.real_arith_tac)
  thm_store.set("SIN_PI6", @tactics.prove(@term_syntax.parse_term("sin(pi / real_of_num(6)) == real_of_num(1) / real_of_num(2)"), t1027))
}

///|
/// SIN_POS_PI_REV
fn step_207() -> Unit raise {
  let t1039 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("SIN_NPI"), thm_store.get("COS_NPI")])), @calc_rat.asm_real_arith_tac)
  let t1040 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIN_POS_PI")), @calc_rat.asm_real_arith_tac), t1039])
  let t1038 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < sin(real_of_num(2) * pi - (x : Real))"), x1035 => @tactics.mp_tac(x1035))
  let t1034 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t1033 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1032 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_NPI"), @realarith.thm("REAL_LT_REFL")]))
  let t1031 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(2) * pi"))
  let t1030 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_PI"), @realarith.thm("REAL_LT_REFL")]))
  let t1029 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == pi"))
  let t1028 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_0"), @realarith.thm("REAL_LT_REFL")]))
  let t1041 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))), t1028), t1029), t1030), t1031), t1032), t1033), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1034), @tactics.disch_tac), t1038), t1040)
  thm_store.set("SIN_POS_PI_REV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= real_of_num(2) * pi && real_of_num(0) < sin(x) → real_of_num(0) < x && x < pi"), t1041))
}

///|
/// SIN_PI3
fn step_208() -> Unit raise {
  let t1042 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_DOUBLE"), thm_store.get("COS_PI6"), thm_store.get("SIN_PI6"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) / real_of_num(3) == real_of_num(2) * (x / real_of_num(6))"))])), @calc_rat.real_arith_tac)
  thm_store.set("SIN_PI3", @tactics.prove(@term_syntax.parse_term("sin(pi / real_of_num(3)) == sqrt(real_of_num(3)) / real_of_num(2)"), t1042))
}

///|
/// COS_PI3
fn step_209() -> Unit raise {
  let t1043 = @simp.simp_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_POS"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * ((s : Real) / pow(real_of_num(2), 2)) - real_of_num(1) == real_of_num(1) / real_of_num(2)) == (s == real_of_num(3))"))]))
  let t1044 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COS_DOUBLE_COS"), thm_store.get("COS_PI6"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) / real_of_num(3) == real_of_num(2) * (x / real_of_num(6))"))])), t1043)
  thm_store.set("COS_PI3", @tactics.prove(@term_syntax.parse_term("cos(pi / real_of_num(3)) == real_of_num(1) / real_of_num(2)"), t1044))
}

///|
/// CEXP_II_PI
fn step_210() -> Unit raise {
  let t1046 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG")]))
  let t1045 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), thm_store.get("SIN_PI"), thm_store.get("COS_PI"), thm_store.get("REAL_EXP_0")]))
  let t1047 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("EULER"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")])), t1045), t1046), @complexes.simple_complex_arith_tac)
  thm_store.set("CEXP_II_PI", @tactics.prove(@term_syntax.parse_term("cexp(ii * Cx(pi)) == -Cx(real_of_num(1))"), t1047))
}

///|
/// SIN_TOTAL_POS
fn step_211() -> Unit raise {
  let t1053 = @simp.simp_tac(@list.List([thm_store.get("CONTINUOUS_AT_CSIN"), thm_store.get("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x / real_of_num(2)"))]))
  let t1052 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_SIN")), @complexes.thm("RE_CX"), thm_store.get("SIN_0"), thm_store.get("SIN_PI2")]))
  let t1048 = @term_syntax.parse_term("(y : Real)")
  let t1049 = @term_syntax.parse_term("pi / real_of_num(2)")
  let t1050 = @term_syntax.parse_term("real_of_num(0)")
  let t1051 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("csin"), t1050, t1049, t1048]), thm_store.get("IVT_INCREASING_RE")))
  let t1054 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1051), t1052), t1053)
  thm_store.set("SIN_TOTAL_POS", @tactics.prove(@term_syntax.parse_term("∀ y : Real, real_of_num(0) <= y && y <= real_of_num(1) → (∃ x : Real, real_of_num(0) <= x && x <= pi / real_of_num(2) && sin(x) == y)"), t1054))
}

///|
/// SINCOS_TOTAL_PI2
fn step_212() -> Unit raise {
  let t1072 = @tactics.conv_tac(@calc_rat.real_field)
  let t1071 = @tactics.repeat_tac(@tactics.pop_assum(x1068 => @tactics.mp_tac(x1068)))
  let t1066 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), thm_store.get("COS_POS_PI_LE")))
  let t1067 = @list.List([@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), thm_store.get("SIN_CIRCLE"))), t1066])
  let t1065 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == cos((t : Real)) || x == -cos(t)"), x1062 => @tactics.mp_tac(x1062))
  let t1061 = @simp.asm_rewrite_tac(@list.List([]))
  let t1060 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1073 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t1060), @tactics.strip_tac), t1061), t1065), t1067), t1071), t1072)
  let t1059 = @simp.simp_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @real.thm("REAL_POW_LT2"), @realarith.thm("REAL_POS"), @calc_num.thm("ARITH")]))
  let t1056 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 2) + pow((y : Real), 2) == real_of_num(1) → (real_of_num(1) < y → pow(real_of_num(1), 2) < pow(y, 2)) && real_of_num(0) <= x * x → y <= real_of_num(1)")))
  let t1058 = @tactics.first_assum(fn(x1057 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1056(x1057))
  })
  let t1074 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1058), t1059), t1073])
  let t1055 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), thm_store.get("SIN_TOTAL_POS")))
  let t1075 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1055), @tactics.ants_tac), t1074)
  thm_store.set("SINCOS_TOTAL_PI2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && real_of_num(0) <= y && pow(x, 2) + pow(y, 2) == real_of_num(1) → (∃ t : Real, real_of_num(0) <= t && t <= pi / real_of_num(2) && x == cos(t) && y == sin(t))"), t1075))
}

///|
/// SINCOS_TOTAL_PI
fn step_213() -> Unit raise {
  let t1085 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("COS_SUB"), thm_store.get("SIN_PI"), thm_store.get("COS_PI")]))
  let t1083 = @tactics.exists_tac(@term_syntax.parse_term("pi - (t : Real)"))
  let t1084 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(t : Real)")), t1083])
  let t1082 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(@tactics.strip_assume_tac))
  let t1081 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @calc_num.thm("ARITH")]))
  let t1078 = @term_syntax.parse_term("(y : Real)")
  let t1079 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-(x : Real)"), t1078]), thm_store.get("SINCOS_TOTAL_PI2")))
  let t1077 = @term_syntax.parse_term("(y : Real)")
  let t1080 = @list.List([@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t1077]), thm_store.get("SINCOS_TOTAL_PI2"))), t1079])
  let t1076 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) || real_of_num(0) <= -x")))
  let t1086 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1076), t1080), t1081), t1082), t1084), t1085), @calc_rat.asm_real_arith_tac)
  thm_store.set("SINCOS_TOTAL_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= y && pow(x, 2) + pow(y, 2) == real_of_num(1) → (∃ t : Real, real_of_num(0) <= t && t <= pi && x == cos(t) && y == sin(t))"), t1086))
}

///|
/// SINCOS_TOTAL_2PI
fn step_214() -> Unit raise {
  let t1111 = @tactics.pop_assum(x1108 => @tactics.mp_tac(x1108))
  let t1107 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_0"), thm_store.get("COS_0")]))
  let t1106 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t1105 = @tactics.repeat_tac(@tactics.pop_assum(x1102 => @tactics.mp_tac(x1102)))
  let t1101 = @list.List([@tactics.then_tac(@tactics.mp_tac(thm_store.get("PI_POS")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1100 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("COS_SUB"), thm_store.get("SIN_NPI"), thm_store.get("COS_NPI")]))
  let t1098 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * pi - (t : Real)"))
  let t1099 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(t : Real)")), t1098])
  let t1097 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(@tactics.strip_assume_tac))
  let t1096 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @calc_num.thm("ARITH")]))
  let t1093 = @term_syntax.parse_term("-(y : Real)")
  let t1094 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t1093]), thm_store.get("SINCOS_TOTAL_PI")))
  let t1092 = @term_syntax.parse_term("(y : Real)")
  let t1095 = @list.List([@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t1092]), thm_store.get("SINCOS_TOTAL_PI"))), t1094])
  let t1091 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) || real_of_num(0) <= -y")))
  let t1089 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t1088 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_0"), thm_store.get("COS_0")]))
  let t1090 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t1088), t1089), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1087 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(1) && (y : Real) == real_of_num(0)"))
  let t1112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1087), t1090), t1091), t1095), t1096), t1097), t1099), t1100), t1101), t1105), t1106), t1107), t1111), @calc_rat.real_arith_tac)
  thm_store.set("SINCOS_TOTAL_2PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, pow(x, 2) + pow(y, 2) == real_of_num(1) → (∃ t : Real, real_of_num(0) <= t && t < real_of_num(2) * pi && x == cos(t) && y == sin(t))"), t1112))
}

///|
/// CIRCLE_SINCOS
fn step_215() -> Unit raise {
  let t1113 = @meson.meson_tac(@list.List([thm_store.get("SINCOS_TOTAL_2PI")]))
  thm_store.set("CIRCLE_SINCOS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, pow(x, 2) + pow(y, 2) == real_of_num(1) → (∃ t : Real, x == cos(t) && y == sin(t))"), t1113))
}

///|
/// CX_PI_NZ
fn step_216() -> Unit raise {
  let t1114 = @simp.simp_tac(@list.List([@complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("PI_POS")]))
  thm_store.set("CX_PI_NZ", @tactics.prove(@term_syntax.parse_term("!(Cx(pi) == Cx(real_of_num(0)))"), t1114))
}

///|
/// COMPLEX_UNIMODULAR_POLAR
fn step_217() -> Unit raise {
  let t1135 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE"), @complexes.thm("IM")]))
  let t1134 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real)"))
  let t1131 = @drule.match_mp(thm_store.get("CIRCLE_SINCOS"))
  let t1129 = @term_syntax.parse_term("(t : Real)")
  let t1133 = @tactics.disch_then(fn(x1132 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x1130 : @kernel.Thm) => @tactics.x_choose_tac(t1129, x1130))(t1131(x1132))
  })
  let t1128 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @realax.thm("REAL_MUL_LID")]))
  let t1127 = @simp.simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @simp.rewrite_rule(@list.List([@realarith.thm("REAL_POW_2")]))(@real.thm("SQRT_POW_2")), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_LE_ADD")]))
  let t1126 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_norm")]))
  let t1123 = @term_syntax.parse_term("real_pow")
  let t1120 = @term_syntax.parse_term("2")
  let t1136 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1125 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1122 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac((fn(x1121 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1118 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) {
          fn(x1119 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x1118, x1119)
          }
        })(x1121)(t1120)
      })(x1122))
    })(((x1124 : @kernel.Thm) => @equal.ap_term(t1123, x1124))(x1125))
  })), t1126), t1127), t1128), t1133), t1134), t1135)
  thm_store.set("COMPLEX_UNIMODULAR_POLAR", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(z) == real_of_num(1) → (∃ x : Real, z == complex((cos(x), sin(x))))"), t1136))
}

///|
/// SIN_INTEGER_2PI
fn step_218() -> Unit raise {
  let t1137 = @meson.meson_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t1138 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_EQ_0"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi * (n : Real) == real_of_num(2) * n * pi"))])), t1137)
  thm_store.set("SIN_INTEGER_2PI", @tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → sin(real_of_num(2) * pi * n) == real_of_num(0)"), t1138))
}

///|
/// SIN_INTEGER_PI
fn step_219() -> Unit raise {
  let t1140 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), thm_store.get("SIN_NPI"), thm_store.get("SIN_NEG"), @calc_int.thm("REAL_NEG_0")]))
  let t1139 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1141 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.thm("INTEGER_CASES")])), t1139), t1140)
  thm_store.set("SIN_INTEGER_PI", @tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → sin(n * pi) == real_of_num(0)"), t1141))
}

///|
/// COS_INTEGER_2PI
fn step_220() -> Unit raise {
  let t1144 = @simp.simp_tac(@list.List([thm_store.get("COS_NEG"), thm_store.get("COS_NPI"), @calc_int.thm("REAL_POW_NEG"), @calc_int.thm("REAL_MUL_LNEG"), @calc_num.thm("ARITH"), @arith.thm("EVEN_MULT"), @real.thm("REAL_POW_ONE")]))
  let t1143 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @realax.thm("REAL_OF_NUM_MUL")]))
  let t1142 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1145 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.thm("INTEGER_CASES"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi * (n : Real) == real_of_num(2) * n * pi"))])), t1142), t1143), t1144)
  thm_store.set("COS_INTEGER_2PI", @tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → cos(real_of_num(2) * pi * n) == real_of_num(1)"), t1145))
}

///|
/// SINCOS_PRINCIPAL_VALUE
fn step_221() -> Unit raise {
  let t1149 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1148 = @simp.simp_tac(@list.List([@floor.thm("FLOOR_FRAC"), thm_store.get("SIN_INTEGER_2PI"), thm_store.get("COS_INTEGER_2PI")]))
  let t1147 = @simp.simp_tac(@list.List([@real.thm("REAL_DIV_LMUL"), @realarith.thm("REAL_ENTIRE"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (a - (b : Real) - (c : Real)) == b + c")), thm_store.get("SIN_ADD"), thm_store.get("COS_ADD")]))
  let t1150 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.thm("FRAC_FLOOR"), @real.thm("REAL_SUB_LDISTRIB")])), t1147), t1148), t1149)
  let t1146 = @calc_rat.real_arith(@term_syntax.parse_term("((p : Real) - (x : Real) <= p) == (real_of_num(2) * p * real_of_num(0) <= x)"))
  let t1151 = @list.List([@simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) < p - (x : Real)) == (x < real_of_num(2) * p * real_of_num(1))")), t1146, @real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_LE_LMUL_EQ"), @real.thm("REAL_LT_MUL"), thm_store.get("PI_POS"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @floor.thm("FLOOR_FRAC")])), t1150])
  let t1152 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("pi - real_of_num(2) * pi * frac((pi - (x : Real)) / (real_of_num(2) * pi))"))), @tactics.conj_tac), t1151)
  thm_store.set("SINCOS_PRINCIPAL_VALUE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∃ y : Real, (-pi < y && y <= pi) && sin(y) == sin(x) && cos(y) == cos(x)"), t1152))
}

///|
/// CEXP_COMPLEX
fn step_222() -> Unit raise {
  let t1162 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_TRAD"), thm_store.get("CX_SIN"), thm_store.get("CX_COS")]))
  let t1161 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM"), thm_store.get("CEXP_ADD"), thm_store.get("CEXP_EULER"), thm_store.get("CX_EXP")]))
  let t1160 = @simp.gen_rewrite_tac(fn(x1159 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1153 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1154 = @equal.land_conv(x1153)
      fn(x1155 : @kernel.Term) -> @kernel.Thm raise {
        s1154(x1155)
      }
    })((fn(x1156 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1157 = @equal.rand_conv(x1156)
      fn(x1158 : @kernel.Term) -> @kernel.Thm raise {
        s1157(x1158)
      }
    })(x1159))
  }, @list.List([@complexes.thm("COMPLEX_EXPAND")]))
  let t1163 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1160), t1161), t1162)
  thm_store.set("CEXP_COMPLEX", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ t : Real, cexp(complex((r, t))) == Cx(exp(r)) * complex((cos(t), sin(t)))"), t1163))
}

///|
/// NORM_COSSIN
fn step_223() -> Unit raise {
  let t1165 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_CIRCLE"), @real.thm("SQRT_1")]))
  let t1164 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t1166 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("complex_norm"), @complexes.thm("RE"), @complexes.thm("IM")])), t1164), t1165)
  thm_store.set("NORM_COSSIN", @tactics.prove(@term_syntax.parse_term("∀ t : Real, norm(complex((cos(t), sin(t)))) == real_of_num(1)"), t1166))
}

///|
/// NORM_CEXP
fn step_224() -> Unit raise {
  let t1169 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1168 = @tactics.mp_tac(thm_store.get("REAL_EXP_POS_LT"))
  let t1167 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_COSSIN"), @complexes.thm("RE"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1170 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("FORALL_COMPLEX"), thm_store.get("CEXP_COMPLEX"), @complexes.thm("COMPLEX_NORM_MUL")])), t1167), t1168), t1169), @calc_rat.real_arith_tac)
  thm_store.set("NORM_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(cexp(z)) == exp(Re(z))"), t1170))
}

///|
/// NORM_CEXP_II
fn step_225() -> Unit raise {
  let t1171 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), thm_store.get("REAL_EXP_0")]))
  thm_store.set("NORM_CEXP_II", @tactics.prove(@term_syntax.parse_term("∀ t : Real, norm(cexp(ii * Cx(t))) == real_of_num(1)"), t1171))
}

///|
/// NORM_CEXP_IMAGINARY
fn step_226() -> Unit raise {
  let t1172 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), thm_store.get("REAL_EXP_EQ_1")]))
  thm_store.set("NORM_CEXP_IMAGINARY", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(cexp(z)) == real_of_num(1) → Re(z) == real_of_num(0)"), t1172))
}

///|
/// CEXP_EQ_1
fn step_227() -> Unit raise {
  let t1252 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_INTEGER_2PI"), thm_store.get("COS_INTEGER_2PI")]))
  let t1251 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((x : Real) * (y : Real)) == real_of_num(2) * y * x"))]))
  let t1250 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_0"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t1248 = @term_syntax.parse_term("(n : Real)")
  let t1253 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(x1245 => @tactics.subst1_tac(x1245), (x1249 : @kernel.Thm) => @tactics.x_choose_tac(t1248, x1249))), t1250), t1251), t1252), @complexes.simple_complex_arith_tac)
  let t1244 = @simp.rewrite_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t1242 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) / real_of_num(2) == x"))
  let t1243 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t1242]))
  let t1238 = @simp.rewrite_rule(@list.List([@arith.thm("EVEN_EXISTS")]))
  let t1239 = @tactics.choose_then(x1235 => @tactics.subst1_tac(x1235))
  let t1241 = @tactics.first_x_assum(fn(x1240 : @kernel.Thm) -> @tactics.Tactic raise {
    t1239(t1238(x1240))
  })
  let t1234 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1233 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @real.thm("REAL_POW_ONE")]))
  let t1232 = @simp.simp_tac(@list.List([@realax.thm("real_abs"), thm_store.get("PI_POS"), @realarith.thm("REAL_LT_IMP_LE"), thm_store.get("COS_NPI")]))
  let t1231 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(x1228 => @tactics.subst_all_tac(x1228)))
  let t1225 = @simp.gen_rewrite_rule(fn(x1224 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1224
  }, @list.List([@int.thm("integer")]))
  let t1227 = @tactics.first_x_assum(fn(x1226 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1225(x1226))
  })
  let t1220 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t1217 = @simp.gen_rewrite_rule(fn(x1214 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1215 = @equal.land_conv(x1214)
    fn(x1216 : @kernel.Term) -> @kernel.Thm raise {
      s1215(x1216)
    }
  }, @list.List([@equal.gsym(thm_store.get("COS_ABS"))]))
  let t1219 = @tactics.first_x_assum(fn(x1218 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1217(x1218))
  })
  let t1210 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@floor.thm("INTEGER_ABS"))]))
  let t1209 = @tactics.exists_tac(@term_syntax.parse_term("(m : Real) / real_of_num(2)"))
  let t1207 = @tactics.conjuncts_then2(x1201 => @tactics.assume_tac(x1201), x1204 => @tactics.subst_all_tac(x1204))
  let t1208 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Real)"))(t1207))
  let t1198 = @simp.gen_rewrite_rule(fn(x1197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1197
  }, @list.List([thm_store.get("SIN_EQ_0")]))
  let t1200 = @tactics.first_x_assum(fn(x1199 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1198(x1199))
  })
  let t1193 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t1192 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_0"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t1191 = @tactics.pop_assum(x1188 => @tactics.mp_tac(x1188))
  let t1187 = @tactics.disch_then(x1184 => @tactics.subst_all_tac(x1184))
  let t1183 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_EQ_1")]))
  let t1182 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_COSSIN"), @calc_int.thm("REAL_ABS_NUM"), thm_store.get("REAL_ABS_EXP"), @realarith.thm("REAL_MUL_RID")]))
  let t1181 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), thm_store.get("CX_EXP"), thm_store.get("NORM_CEXP"), @complexes.thm("RE_CX"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1178 = @term_syntax.parse_term("(norm : (Cart[Real, 2]) -> Real)")
  let t1254 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_assum(fn(x1180 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1179 : @kernel.Thm) => @equal.ap_term(t1178, x1179))(x1180))
  })), t1181), t1182), t1183), t1187), t1191), t1192), t1193), @tactics.strip_tac), t1200), t1208), t1209), @tactics.conj_tac), @list.List([@tactics.all_tac, @calc_rat.real_arith_tac])), t1210), t1219), t1220), t1227), t1231), t1232), t1233), @class.cond_cases_tac), t1234), t1241), t1243), t1244), t1253])
  let t1173 = @term_syntax.parse_term("(y : Real)")
  let t1174 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t1173]))
  let t1255 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("FORALL_COMPLEX"), thm_store.get("CEXP_COMPLEX"), @complexes.thm("RE"), @complexes.thm("IM")])), t1174), @tactics.eq_tac), t1254)
  thm_store.set("CEXP_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (cexp(z) == Cx(real_of_num(1))) == (Re(z) == real_of_num(0) && (∃ n : Real, integer(n) && Im(z) == real_of_num(2) * (n * pi)))"), t1255))
}

///|
/// CEXP_EQ
fn step_228() -> Unit raise {
  let t1259 = @meson.meson_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t1258 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_EQ_SUB_RADD")]))
  let t1257 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t1256 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_SUB")), thm_store.get("CEXP_EQ_1"), @complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @realarith.thm("REAL_SUB_0")]))
  let t1260 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → ((w : Cart[Real, 2]) == z) == (w / z == Cx(real_of_num(1)))"))])), t1256), t1257), t1258), t1259)
  thm_store.set("CEXP_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (cexp(w) == cexp(z)) == (∃ n : Real, integer(n) && w == z + Cx(real_of_num(2) * (n * pi)) * ii)"), t1260))
}

///|
/// COMPLEX_EQ_CEXP
fn step_229() -> Unit raise {
  let t1282 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t1281 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_SUB_0"))]))
  let t1280 = @simp.rewrite_tac(@list.List([]))
  let t1279 = @tactics.undisch_tac(@term_syntax.parse_term("!((w : Cart[Real, 2]) == (z : Cart[Real, 2]))"))
  let t1278 = @tactics.disch_then(x1275 => @tactics.subst_all_tac(x1275))
  let t1274 = @simp.asm_rewrite_tac(@list.List([]))
  let t1273 = @tactics.match_mp_tac(@floor.thm("REAL_ABS_INTEGER_LEMMA"))
  let t1272 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → !(real_of_num(2) * x < real_of_num(2))")))
  let t1271 = @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @real.thm("REAL_LT_RMUL_EQ"), thm_store.get("PI_POS")]))
  let t1270 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_SUB")), @real.thm("REAL_ABS_MUL"), thm_store.get("REAL_ABS_PI"), @calc_int.thm("REAL_ABS_NUM")]))
  let t1269 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1268 = @tactics.undisch_tac(@term_syntax.parse_term("abs(Im((w : Cart[Real, 2])) - Im((z : Cart[Real, 2]))) < real_of_num(2) * pi"))
  let t1267 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac))
  let t1266 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(x1263 => @tactics.assume_tac(x1263)))
  let t1262 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1261 = @complexes.complex_field(@term_syntax.parse_term("!((a : Cart[Real, 2]) == Cx(real_of_num(0))) && !((b : Cart[Real, 2]) == Cx(real_of_num(0))) → (a == b) == (a / b == Cx(real_of_num(1)))"))
  let t1283 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @equal.gsym(thm_store.get("CEXP_SUB")), thm_store.get("CEXP_EQ_1"), t1261])), t1262), t1266), t1267), t1268), t1269), @tactics.disch_tac), t1270), t1271), t1272), t1273), t1274), t1278), t1279), t1280), t1281), t1282)
  thm_store.set("COMPLEX_EQ_CEXP", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], abs(Im(w) - Im(z)) < real_of_num(2) * pi && cexp(w) == cexp(z) → w == z"), t1283))
}

///|
/// CEXP_INTEGER_2PI
fn step_230() -> Unit raise {
  let t1285 = @meson.meson_tac(@list.List([]))
  let t1284 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0")]))
  let t1286 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CEXP_EQ_1"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")])), t1284), t1285)
  thm_store.set("CEXP_INTEGER_2PI", @tactics.prove(@term_syntax.parse_term("∀ n : Real, integer(n) → cexp(Cx(real_of_num(2) * (n * pi)) * ii) == Cx(real_of_num(1))"), t1286))
}

///|
/// CEXP_LIPSCHITZ_BOUNDED
fn step_231() -> Unit raise {
  let t1304 = @simp.asm_rewrite_tac(@list.List([]))
  let t1303 = @simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG")]))
  let t1299 = @term_syntax.parse_term("(b : Cart[Real, 2])")
  let t1300 = @list.List([@term_syntax.parse_term("(a : Cart[Real, 2])"), t1299])
  let t1305 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1302 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1301 : @kernel.Thm) => @bool.specl(t1300, x1301))(x1302))
  }), t1303), t1304)
  let t1293 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Cart[Real, 2])"), @complexes.thm("COMPLEX_NORM_GE_RE_IM")))
  let t1294 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), thm_store.get("REAL_EXP_MONO_LE")])), t1293), @calc_rat.asm_real_arith_tac)
  let t1295 = @list.List([@simp.simp_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP")])), t1294])
  let t1292 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, 2])"))
  let t1306 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("IN_CBALL"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG")])), t1292), @tactics.disch_tac), @tactics.conj_tac), t1295), t1305])
  let t1291 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_CBALL")]))
  let t1287 = @term_syntax.parse_term("exp((M : Real))")
  let t1288 = @term_syntax.parse_term("cball((Cx(real_of_num(0)), (M : Real)))")
  let t1289 = @term_syntax.parse_term("cexp")
  let t1290 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("cexp"), t1289, t1288, t1287]), @canal.thm("COMPLEX_DIFFERENTIABLE_BOUND")))
  let t1307 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1290), t1291), @tactics.ants_tac), t1306)
  thm_store.set("CEXP_LIPSCHITZ_BOUNDED", @tactics.prove(@term_syntax.parse_term("∀ M : Real, ∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], norm(a) <= M && norm(b) <= M → norm(cexp(a) - cexp(b)) <= exp(M) * norm(a - b)"), t1307))
}

///|
/// SIN_COS_EQ
fn step_232() -> Unit raise {
  let t1320 = @meson.meson_tac(@list.List([]))
  let t1319 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID")]))
  let t1318 = @tactics.disch_then(fn(x1317 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x1317))
  })
  let t1313 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), @complexes.thm("CX_INJ")]))
  let t1312 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(ii * (y : Cart[Real, 2]) == ii * (x : Cart[Real, 2]) + (z : Cart[Real, 2]) * ii) == (y == x + z)"))]))
  let t1310 = @equal.gsym(thm_store.get("CX_COS"))
  let t1311 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_SIN")), t1310]))
  let t1308 = @term_syntax.parse_term("ii * Cx((x : Real))")
  let t1309 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("ii * Cx((y : Real))"), t1308]), thm_store.get("CEXP_EQ")))
  let t1321 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1309), t1311), t1312), t1313), t1318), t1319), t1320)
  thm_store.set("SIN_COS_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (sin(y) == sin(x) && cos(y) == cos(x)) == (∃ n : Real, integer(n) && y == x + real_of_num(2) * (n * pi))"), t1321))
}

///|
/// SIN_COS_INJ
fn step_233() -> Unit raise {
  let t1327 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t1325 = @equal.gsym(thm_store.get("CX_COS"))
  let t1326 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_SIN")), t1325]))
  let t1324 = @tactics.match_mp_tac(thm_store.get("COMPLEX_EQ_CEXP"))
  let t1323 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("ii * (x : Cart[Real, 2]) == ii * (y : Cart[Real, 2]) → x == y")))
  let t1322 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))]))
  let t1328 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1322), t1323), t1324), t1326), t1327)
  thm_store.set("SIN_COS_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sin(x) == sin(y) && cos(x) == cos(y) && abs(x - y) < real_of_num(2) * pi → x == y"), t1328))
}

///|
/// CEXP_II_NE_1
fn step_234() -> Unit raise {
  let t1350 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL_EQ"), thm_store.get("PI_POS"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t1347 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((n : Real) * pi) < real_of_num(2) * pi → real_of_num(0) < (real_of_num(1) - n) * (real_of_num(2) * pi)")))
  let t1349 = @tactics.first_x_assum(fn(x1348 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1347(x1348))
  })
  let t1343 = @simp.asm_rewrite_tac(@list.List([]))
  let t1342 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(n : Real)"), @floor.thm("REAL_ABS_INTEGER_LEMMA")))
  let t1341 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_LT_REFL")]))
  let t1340 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Real) == real_of_num(0)"))
  let t1339 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) * ((n : Real) * pi)"))
  let t1337 = @tactics.conjuncts_then2(x1331 => @tactics.assume_tac(x1331), x1334 => @tactics.subst_all_tac(x1334))
  let t1338 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(t1337))
  let t1330 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @complexes.thm("RE_CX")]))
  let t1329 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EQ_1")]))
  let t1351 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t1329), t1330), t1338), t1339), t1340), t1341), t1342), t1343), @tactics.disch_tac), t1349), t1350), @calc_rat.asm_real_arith_tac)
  thm_store.set("CEXP_II_NE_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x && x < real_of_num(2) * pi → !(cexp(ii * Cx(x)) == Cx(real_of_num(1)))"), t1351))
}

///|
/// CSIN_EQ_0
fn step_235() -> Unit raise {
  let t1357 = @simp.simp_tac(@list.List([]))
  let t1356 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1355 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX"), @theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t1354 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II")]))
  let t1353 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), thm_store.get("CEXP_EQ_1")]))
  let t1352 = @simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → ((z - inv(z)) / (Cx(real_of_num(2)) * ii) == Cx(real_of_num(0))) == (pow(z, 2) == Cx(real_of_num(1)))"))]))
  let t1358 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csin"), @complexes.thm("COMPLEX_MUL_LNEG"), thm_store.get("CEXP_NEG")]))), t1352), t1353), t1354), t1355), @tactics.eq_tac), t1356), t1357), @calc_rat.real_arith_tac)
  thm_store.set("CSIN_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (csin(z) == Cx(real_of_num(0))) == (∃ n : Real, integer(n) && z == Cx(n * pi))"), t1358))
}

///|
/// CCOS_EQ_0
fn step_236() -> Unit raise {
  let t1363 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / real_of_num(2) * (x : Real) == x / real_of_num(2)"))]))
  let t1362 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), @complexes.thm("COMPLEX_EQ_SUB_RADD"), @complexes.thm("CX_ADD")]))
  let t1361 = @simp.simp_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((s : Cart[Real, 2]) * Cx(real_of_num(0)) - (c : Cart[Real, 2]) * Cx(real_of_num(1)) == Cx(real_of_num(0))) == (c == Cx(real_of_num(0)))"))]))
  let t1359 = @equal.gsym(thm_store.get("CX_COS"))
  let t1360 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_SUB"), @equal.gsym(thm_store.get("CX_SIN")), t1359, thm_store.get("SIN_PI2"), thm_store.get("COS_PI2")]))
  let t1364 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2]) - Cx(pi / real_of_num(2))"), thm_store.get("CSIN_EQ_0")))), t1360), t1361), t1362), t1363)
  thm_store.set("CCOS_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (ccos(z) == Cx(real_of_num(0))) == (∃ n : Real, integer(n) && z == Cx((n + real_of_num(1) / real_of_num(2)) * pi))"), t1364))
}

///|
/// CCOS_EQ_1
fn step_237() -> Unit raise {
  let t1380 = @tactics.conv_tac(@complexes.complex_ring)
  let t1379 = @simp.simp_tac(@list.List([]))
  let t1378 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1377 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_EQ_0"), @complexes.thm("CX_MUL")]))
  let t1376 = @simp.rewrite_tac(@list.List([thm_store.get("CCOS_DOUBLE_CSIN"), @complexes.complex_ring(@term_syntax.parse_term("((a : Cart[Real, 2]) - Cx(real_of_num(2)) * pow((s : Cart[Real, 2]), 2) == a) == (s == Cx(real_of_num(0)))"))]))
  let t1381 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x1375 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1371 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1365 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1366 = @equal.land_conv(x1365)
        fn(x1367 : @kernel.Term) -> @kernel.Thm raise {
          s1366(x1367)
        }
      })((fn(x1368 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1369 = @equal.land_conv(x1368)
        fn(x1370 : @kernel.Term) -> @kernel.Thm raise {
          s1369(x1370)
        }
      })(x1371))
    })((fn(x1372 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1373 = @equal.rand_conv(x1372)
      fn(x1374 : @kernel.Term) -> @kernel.Thm raise {
        s1373(x1374)
      }
    })(x1375))
  }, @list.List([@complexes.complex_ring(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(2)) * (z / Cx(real_of_num(2)))"))]))), t1376), t1377), @tactics.eq_tac), t1378), t1379), t1380)
  thm_store.set("CCOS_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (ccos(z) == Cx(real_of_num(1))) == (∃ n : Real, integer(n) && z == Cx(real_of_num(2) * (n * pi)))"), t1381))
}

///|
/// CSIN_EQ_1
fn step_238() -> Unit raise {
  let t1386 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / real_of_num(2) * (x : Real) == x / real_of_num(2)"))]))
  let t1385 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), @complexes.thm("COMPLEX_EQ_SUB_RADD"), @complexes.thm("CX_ADD")]))
  let t1384 = @simp.simp_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((s : Cart[Real, 2]) * Cx(real_of_num(0)) + (c : Cart[Real, 2]) * Cx(real_of_num(1)) == Cx(real_of_num(1))) == (c == Cx(real_of_num(1)))"))]))
  let t1382 = @equal.gsym(thm_store.get("CX_COS"))
  let t1383 = @simp.rewrite_tac(@list.List([thm_store.get("CCOS_SUB"), @equal.gsym(thm_store.get("CX_SIN")), t1382, thm_store.get("SIN_PI2"), thm_store.get("COS_PI2")]))
  let t1387 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2]) - Cx(pi / real_of_num(2))"), thm_store.get("CCOS_EQ_1")))), t1383), t1384), t1385), t1386)
  thm_store.set("CSIN_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (csin(z) == Cx(real_of_num(1))) == (∃ n : Real, integer(n) && z == Cx((real_of_num(2) * n + real_of_num(1) / real_of_num(2)) * pi))"), t1387))
}

///|
/// CSIN_EQ_MINUS1
fn step_239() -> Unit raise {
  let t1393 = @simp.asm_simp_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t1392 = @tactics.exists_tac(@term_syntax.parse_term("-((n : Real) + real_of_num(1))"))
  let t1391 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_NEG")), @complexes.thm("CX_INJ")]))
  let t1390 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac))
  let t1389 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(-(z : Cart[Real, 2]) == (w : Cart[Real, 2])) == (z == -w)"))]))
  let t1388 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CSIN_NEG")), thm_store.get("CSIN_EQ_1")]))
  let t1394 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((z : Cart[Real, 2]) == -(w : Cart[Real, 2])) == (-z == w)"))]))), t1388), t1389), @tactics.eq_tac), t1390), t1391), t1392), t1393), @calc_rat.real_arith_tac)
  thm_store.set("CSIN_EQ_MINUS1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (csin(z) == -Cx(real_of_num(1))) == (∃ n : Real, integer(n) && z == Cx((real_of_num(2) * n + real_of_num(3) / real_of_num(2)) * pi))"), t1394))
}

///|
/// CCOS_EQ_MINUS1
fn step_240() -> Unit raise {
  let t1400 = @simp.simp_tac(@list.List([@complexes.thm("CX_INJ")]))
  let t1399 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1398 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), @complexes.thm("COMPLEX_EQ_SUB_RADD"), @equal.gsym(@complexes.thm("CX_ADD"))]))
  let t1397 = @simp.simp_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((s : Cart[Real, 2]) * Cx(real_of_num(0)) - (c : Cart[Real, 2]) * Cx(real_of_num(1)) == Cx(real_of_num(1))) == (c == -Cx(real_of_num(1)))"))]))
  let t1395 = @equal.gsym(thm_store.get("CX_COS"))
  let t1396 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_SUB"), @equal.gsym(thm_store.get("CX_SIN")), t1395, thm_store.get("SIN_PI2"), thm_store.get("COS_PI2")]))
  let t1401 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2]) - Cx(pi / real_of_num(2))"), thm_store.get("CSIN_EQ_1")))), t1396), t1397), t1398), @tactics.disch_tac), @tactics.eq_tac), t1399), t1400), @calc_rat.real_arith_tac)
  thm_store.set("CCOS_EQ_MINUS1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (ccos(z) == -Cx(real_of_num(1))) == (∃ n : Real, integer(n) && z == Cx((real_of_num(2) * n + real_of_num(1)) * pi))"), t1401))
}

///|
/// COS_EQ_1
fn step_241() -> Unit raise {
  let t1402 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CCOS_EQ_1")]))
  thm_store.set("COS_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (cos(x) == real_of_num(1)) == (∃ n : Real, integer(n) && x == real_of_num(2) * (n * pi))"), t1402))
}

///|
/// SIN_EQ_1
fn step_242() -> Unit raise {
  let t1403 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CSIN_EQ_1")]))
  thm_store.set("SIN_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (sin(x) == real_of_num(1)) == (∃ n : Real, integer(n) && x == (real_of_num(2) * n + real_of_num(1) / real_of_num(2)) * pi)"), t1403))
}

///|
/// SIN_EQ_MINUS1
fn step_243() -> Unit raise {
  let t1404 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_NEG"), thm_store.get("CX_SIN"), thm_store.get("CSIN_EQ_MINUS1")]))
  thm_store.set("SIN_EQ_MINUS1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (sin(x) == -real_of_num(1)) == (∃ n : Real, integer(n) && x == (real_of_num(2) * n + real_of_num(3) / real_of_num(2)) * pi)"), t1404))
}

///|
/// COS_EQ_MINUS1
fn step_244() -> Unit raise {
  let t1405 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_NEG"), thm_store.get("CX_COS"), thm_store.get("CCOS_EQ_MINUS1")]))
  thm_store.set("COS_EQ_MINUS1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (cos(x) == -real_of_num(1)) == (∃ n : Real, integer(n) && x == (real_of_num(2) * n + real_of_num(1)) * pi)"), t1405))
}

///|
/// DIST_CEXP_II_1
fn step_245() -> Unit raise {
  let t1414 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1413 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), thm_store.get("SIN_CIRCLE")))
  let t1412 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((t : Real) / real_of_num(2)) == t"))]))
  let t1411 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : Real) / real_of_num(2)"), thm_store.get("COS_DOUBLE_SIN")))
  let t1410 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @real.thm("REAL_POW2_ABS"), @real.thm("REAL_POW_MUL")]))
  let t1409 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("RE_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("RE_SUB"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_MUL_II")]))
  let t1407 = @equal.gsym(thm_store.get("CX_SIN"))
  let t1408 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @complexes.thm("COMPLEX_SQNORM"), @equal.gsym(thm_store.get("CX_COS")), t1407]))
  let t1406 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POW_2"))]))])
  let t1415 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_SQUARE")]))), @tactics.conj_tac), t1406), t1408), t1409), t1410), t1411), t1412), t1413), t1414)
  thm_store.set("DIST_CEXP_II_1", @tactics.prove(@term_syntax.parse_term("∀ t : Real, norm(cexp(ii * Cx(t)) - Cx(real_of_num(1))) == real_of_num(2) * abs(sin(t / real_of_num(2)))"), t1415))
}

///|
/// CX_SINH
fn step_246() -> Unit raise {
  let t1418 = @tactics.conv_tac(@complexes.complex_field)
  let t1416 = @equal.gsym(@complexes.thm("CX_INV"))
  let t1417 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_NEG"), @equal.gsym(thm_store.get("CX_EXP")), t1416, @complexes.thm("CX_SUB"), @complexes.thm("CX_DIV")]))
  let t1419 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), @complexes.complex_ring(@term_syntax.parse_term("-ii * (ii * (z : Cart[Real, 2])) == z && ii * (ii * z) == -z"))])), t1417), t1418)
  thm_store.set("CX_SINH", @tactics.prove(@term_syntax.parse_term("Cx((exp((x : Real)) - inv(exp(x))) / real_of_num(2)) == -ii * csin(ii * Cx(x))"), t1419))
}

///|
/// CX_COSH
fn step_247() -> Unit raise {
  let t1422 = @tactics.conv_tac(@complexes.complex_field)
  let t1420 = @equal.gsym(@complexes.thm("CX_INV"))
  let t1421 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_NEG"), @equal.gsym(thm_store.get("CX_EXP")), t1420, @complexes.thm("CX_ADD"), @complexes.thm("CX_DIV")]))
  let t1423 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), @complexes.complex_ring(@term_syntax.parse_term("-ii * (ii * (z : Cart[Real, 2])) == z && ii * (ii * z) == -z"))])), t1421), t1422)
  thm_store.set("CX_COSH", @tactics.prove(@term_syntax.parse_term("Cx((exp((x : Real)) + inv(exp(x))) / real_of_num(2)) == ccos(ii * Cx(x))"), t1423))
}

///|
/// NORM_CCOS_POW_2
fn step_248() -> Unit raise {
  let t1435 = @tactics.conv_tac(@calc_rat.real_field)
  let t1434 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), thm_store.get("REAL_EXP_NZ")))
  let t1433 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SIN_CIRCLE")))
  let t1431 = @term_syntax.parse_term("(y : Real)")
  let t1432 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t1431]))
  let t1429 = @equal.gsym(@complexes.thm("CX_INV"))
  let t1430 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_EXP")), t1429, @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t1428 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("RE_SUB"), @complexes.thm("IM_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_DIV_CX"), @complexes.thm("IM_DIV_CX"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG")]))
  let t1427 = @simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("csin"), thm_store.get("CEXP_NEG"), @complexes.complex_field(@term_syntax.parse_term("-ii * (ii * (z : Cart[Real, 2])) == z && ii * (ii * z) == -z && z / (Cx(real_of_num(2)) * ii) == -(ii * (z / Cx(real_of_num(2))))"))]))
  let t1425 = @equal.gsym(thm_store.get("CX_SIN"))
  let t1426 = @simp.simp_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @equal.gsym(thm_store.get("CX_COS")), t1425, @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_CX")]))
  let t1424 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_TRAD"), thm_store.get("CCOS_ADD"), @complexes.thm("COMPLEX_SQNORM")]))
  let t1436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("FORALL_COMPLEX"), @complexes.thm("RE"), @complexes.thm("IM")])), t1424), t1426), t1427), t1428), t1430), t1432), t1433), t1434), t1435)
  thm_store.set("NORM_CCOS_POW_2", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], pow(norm(ccos(z)), 2) == pow(cos(Re(z)), 2) + pow(exp(Im(z)) - inv(exp(Im(z))), 2) / real_of_num(4)"), t1436))
}

///|
/// NORM_CSIN_POW_2
fn step_249() -> Unit raise {
  let t1450 = @tactics.conv_tac(@calc_rat.real_field)
  let t1449 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), thm_store.get("REAL_EXP_NZ")))
  let t1448 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SIN_CIRCLE")))
  let t1446 = @term_syntax.parse_term("(y : Real)")
  let t1447 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t1446]))
  let t1445 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_N"), thm_store.get("COS_DOUBLE")]))
  let t1443 = @equal.gsym(@complexes.thm("CX_INV"))
  let t1444 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_EXP")), t1443, @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t1442 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("RE_SUB"), @complexes.thm("IM_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_DIV_CX"), @complexes.thm("IM_DIV_CX"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG")]))
  let t1441 = @simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("csin"), thm_store.get("CEXP_NEG"), @complexes.complex_field(@term_syntax.parse_term("-ii * (ii * (z : Cart[Real, 2])) == z && ii * (ii * z) == -z && z / (Cx(real_of_num(2)) * ii) == -(ii * (z / Cx(real_of_num(2))))"))]))
  let t1438 = @equal.gsym(thm_store.get("CX_COS"))
  let t1439 = @equal.gsym(thm_store.get("CX_SIN"))
  let t1440 = @simp.simp_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @equal.gsym(thm_store.get("CX_SIN")), t1439, @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_CX"), t1438]))
  let t1437 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_TRAD"), thm_store.get("CSIN_ADD"), @complexes.thm("COMPLEX_SQNORM")]))
  let t1451 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("FORALL_COMPLEX"), @complexes.thm("RE"), @complexes.thm("IM")])), t1437), t1440), t1441), t1442), t1444), t1445), t1447), t1448), t1449), t1450)
  thm_store.set("NORM_CSIN_POW_2", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], pow(norm(csin(z)), 2) == (exp(real_of_num(2) * Im(z)) + (inv(exp(real_of_num(2) * Im(z))) - real_of_num(2) * cos(real_of_num(2) * Re(z)))) / real_of_num(4)"), t1451))
}

///|
/// CSIN_EQ
fn step_250() -> Unit raise {
  let t1464 = @tactics.conv_tac(@complexes.complex_ring)
  let t1462 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (((n : Real) + real_of_num(1) / real_of_num(2)) * pi) == (real_of_num(2) * n + real_of_num(1)) * pi"))
  let t1463 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL")), t1462]))
  let t1461 = @simp.asm_rewrite_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("((a : Cart[Real, 2]) / Cx(real_of_num(2)) == (b : Cart[Real, 2])) == (a == Cx(real_of_num(2)) * b)"))]))
  let t1460 = @class.asm_cases_tac(@term_syntax.parse_term("integer((n : Real))"))
  let t1459 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Real)"))
  let t1458 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1457 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ"), @theorems.thm("OR_EXISTS_THM")]))
  let t1456 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_CSIN"), @complexes.thm("COMPLEX_ENTIRE"), thm_store.get("CSIN_EQ_0"), thm_store.get("CCOS_EQ_0")]))
  let t1455 = @simp.gen_rewrite_tac(fn(x1452 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1453 = @equal.land_conv(x1452)
    fn(x1454 : @kernel.Term) -> @kernel.Thm raise {
      s1453(x1454)
    }
  }, @list.List([@equal.gsym(@complexes.thm("COMPLEX_SUB_0"))]))
  let t1465 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1455), t1456), t1457), @tactics.ap_term_tac), t1458), t1459), t1460), t1461), t1463), t1464)
  thm_store.set("CSIN_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (csin(w) == csin(z)) == (∃ n : Real, integer(n) && (w == z + Cx(real_of_num(2) * (n * pi)) || w == -z + Cx((real_of_num(2) * n + real_of_num(1)) * pi)))"), t1465))
}

///|
/// CCOS_EQ
fn step_251() -> Unit raise {
  let t1477 = @tactics.conv_tac(@complexes.complex_ring)
  let t1476 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CX_MUL")]))
  let t1475 = @class.asm_cases_tac(@term_syntax.parse_term("integer((n : Real))"))
  let t1474 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Real)"))
  let t1473 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1472 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ"), @theorems.thm("OR_EXISTS_THM")]))
  let t1471 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_CCOS"), @complexes.thm("COMPLEX_ENTIRE"), thm_store.get("CSIN_EQ_0")]))
  let t1470 = @simp.gen_rewrite_tac(fn(x1467 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1468 = @equal.land_conv(x1467)
    fn(x1469 : @kernel.Term) -> @kernel.Thm raise {
      s1468(x1469)
    }
  }, @list.List([@equal.gsym(@complexes.thm("COMPLEX_SUB_0"))]))
  let t1466 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t1478 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1466), t1470), t1471), t1472), @tactics.ap_term_tac), t1473), t1474), t1475), t1476), t1477)
  thm_store.set("CCOS_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (ccos(w) == ccos(z)) == (∃ n : Real, integer(n) && (w == z + Cx(real_of_num(2) * (n * pi)) || w == -z + Cx(real_of_num(2) * (n * pi))))"), t1478))
}

///|
/// SIN_EQ
fn step_252() -> Unit raise {
  let t1479 = @equal.gsym(@complexes.thm("CX_NEG"))
  let t1480 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), t1479, @complexes.thm("CX_INJ")]))
  let t1481 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_SIN"), thm_store.get("CSIN_EQ")])), t1480)
  thm_store.set("SIN_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (sin(x) == sin(y)) == (∃ n : Real, integer(n) && (x == y + real_of_num(2) * (n * pi) || x == -y + (real_of_num(2) * n + real_of_num(1)) * pi))"), t1481))
}

///|
/// COS_EQ
fn step_253() -> Unit raise {
  let t1482 = @equal.gsym(@complexes.thm("CX_NEG"))
  let t1483 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), t1482, @complexes.thm("CX_INJ")]))
  let t1484 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_COS"), thm_store.get("CCOS_EQ")])), t1483)
  thm_store.set("COS_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (cos(x) == cos(y)) == (∃ n : Real, integer(n) && (x == y + real_of_num(2) * (n * pi) || x == -y + real_of_num(2) * (n * pi)))"), t1484))
}

///|
/// NORM_CCOS_LE
fn step_254() -> Unit raise {
  let t1493 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @complexes.thm("COMPLEX_NORM_GE_RE_IM")))
  let t1492 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_0")]))
  let t1491 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_NEG")), thm_store.get("REAL_EXP_MONO_LE")]))
  let t1490 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("exp(real_of_num(0)) == real_of_num(1) && (exp(real_of_num(0)) <= (w : Real) || exp(real_of_num(0)) <= (z : Real)) && w <= (u : Real) && z <= u → w + z <= real_of_num(2) * u")))
  let t1489 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("RE_MUL_II"), @calc_int.thm("REAL_ABS_NUM")]))
  let t1488 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_NEG"), thm_store.get("REAL_EXP_NEG")]))
  let t1487 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((a : Cart[Real, 2])) + norm((b : Cart[Real, 2])) <= (d : Real) → norm(a + b) <= d")))
  let t1486 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) <= (y : Real)) == (x <= real_of_num(2) * y)"))]))
  let t1485 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t1494 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ccos")]))), t1485), t1486), t1487), t1488), t1489), t1490), t1491), t1492), t1493), @calc_rat.real_arith_tac)
  thm_store.set("NORM_CCOS_LE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(ccos(z)) <= exp(norm(z))"), t1494))
}

///|
/// NORM_CCOS_PLUS1_LE
fn step_255() -> Unit raise {
  let t1503 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @complexes.thm("COMPLEX_NORM_GE_RE_IM")))
  let t1502 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_0")]))
  let t1501 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_NEG")), thm_store.get("REAL_EXP_MONO_LE")]))
  let t1500 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("exp(real_of_num(0)) == real_of_num(1) && (exp(real_of_num(0)) <= (w : Real) || exp(real_of_num(0)) <= (z : Real)) && w <= (u : Real) && z <= u → real_of_num(2) + (w + z) <= real_of_num(4) * u")))
  let t1499 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("RE_MUL_II"), @calc_int.thm("REAL_ABS_NUM")]))
  let t1498 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_NEG"), thm_store.get("REAL_EXP_NEG")]))
  let t1497 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((a : Cart[Real, 2])) + (norm((b : Cart[Real, 2])) + norm((c : Cart[Real, 2]))) <= (d : Real) → norm(a + (b + c)) <= d")))
  let t1496 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) <= real_of_num(2) * (y : Real)) == (x <= real_of_num(4) * y)"))]))
  let t1495 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM"), @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(1)) + ((z : Cart[Real, 2]) + (z' : Cart[Real, 2])) / Cx(real_of_num(2)) == (Cx(real_of_num(2)) + (z + z')) / Cx(real_of_num(2))"))]))
  let t1504 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ccos")]))), t1495), t1496), t1497), t1498), t1499), t1500), t1501), t1502), t1503), @calc_rat.real_arith_tac)
  thm_store.set("NORM_CCOS_PLUS1_LE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(Cx(real_of_num(1)) + ccos(z)) <= real_of_num(2) * exp(norm(z))"), t1504))
}

///|
/// TAYLOR_CEXP
fn step_256() -> Unit raise {
  let t1536 = @simp.simp_tac(@list.List([@topology.thm("ENDS_IN_SEGMENT"), @complexes.thm("COMPLEX_SUB_RZERO"), thm_store.get("CEXP_0"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t1532 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1533 = @list.List([@term_syntax.parse_term("Cx(real_of_num(0))"), t1532])
  let t1537 = @tactics.then_tac(@tactics.disch_then(fn(x1535 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x1534 : @kernel.Thm) => @bool.specl(t1533, x1534))(x1535))
  }), t1536)
  let t1526 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1525 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @real.thm("REAL_ABS_MUL")]))
  let t1524 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (a : Real) → x <= a")))
  let t1523 = @simp.gen_rewrite_tac(fn(x1520 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1521 = @equal.rand_conv(x1520)
    fn(x1522 : @kernel.Term) -> @kernel.Thm raise {
      s1521(x1522)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t1519 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LID"), @complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_NORM_MUL")]))
  let t1527 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @vectors.thm("VECTOR_MUL_RZERO")])), t1519), t1523), t1524), t1525), t1526), @calc_rat.asm_real_arith_tac)
  let t1518 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t1528 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1517 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1511 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1512 = @equal.rator_conv(x1511)
      fn(x1513 : @kernel.Term) -> @kernel.Thm raise {
        s1512(x1513)
      }
    })((fn(x1514 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1515 = @equal.land_conv(x1514)
      fn(x1516 : @kernel.Term) -> @kernel.Thm raise {
        s1515(x1516)
      }
    })(x1517))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))])), @canal.complex_diff_tac), t1518), t1527])
  let t1510 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1538 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("IN_SEGMENT")])), t1510), t1528), t1537])
  let t1509 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_SEGMENT"), thm_store.get("NORM_CEXP"), thm_store.get("REAL_EXP_MONO_LE")]))
  let t1505 = @term_syntax.parse_term("exp(abs(Re((z : Cart[Real, 2]))))")
  let t1506 = @term_syntax.parse_term("segment([(Cx(real_of_num(0)), (z : Cart[Real, 2]))])")
  let t1507 = @term_syntax.parse_term("(n : Num)")
  let t1508 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => cexp"), t1507, t1506, t1505]), @canal.thm("COMPLEX_TAYLOR")))
  let t1539 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1508), t1509), @tactics.ants_tac), t1538)
  thm_store.set("TAYLOR_CEXP", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], norm(cexp(z) - vsum(op_dot_dot(0, n), (k : Num) => pow(z, k) / Cx(real_of_num(FACT(k))))) <= exp(abs(Re(z))) * (pow(norm(z), n + 1) / real_of_num(FACT(n)))"), t1539))
}

///|
/// E_APPROX_32
fn step_257() -> Unit raise {
  let t1549 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1548 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1547 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1545 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t1546 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), t1545, @complexes.thm("COMPLEX_NORM_CX")]))
  let t1544 = @tactics.conv_tac(@equal.once_depth_conv(@vectors.expand_vsum_conv))
  let t1541 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t1542 = @equal.gsym(@complexes.thm("CX_DIV"))
  let t1543 = @simp.simp_tac(@list.List([@complexes.thm("RE_CX"), @calc_int.thm("REAL_ABS_NUM"), @equal.gsym(thm_store.get("CX_EXP")), t1542, t1541, @complexes.thm("COMPLEX_POW_ONE"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1540 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t1550 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("14"), t1540]), thm_store.get("TAYLOR_CEXP"))), t1543), t1544), t1546), t1547), t1548), t1549), @calc_rat.real_arith_tac)
  thm_store.set("E_APPROX_32", @tactics.prove(@term_syntax.parse_term("abs(exp(real_of_num(1)) - real_of_num(5837465777) / real_of_num(2147483648)) <= inv(pow(real_of_num(2), 32))"), t1550))
}

///|
/// TAYLOR_CSIN_RAW
fn step_258() -> Unit raise {
  let t1570 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (ii * -(ii * (z : Cart[Real, 2]))) == Cx(real_of_num(2)) * z"))]))
  let t1569 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_REFL"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t1568 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((k : Num))"))
  let t1567 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_NEG"), @equal.gsym(@arith.thm("NOT_EVEN"))]))
  let t1566 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1565 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t1563 = @equal.gsym(@complexes.thm("VSUM_COMPLEX_LMUL"))
  let t1564 = @simp.simp_tac(@list.List([@equal.gsym(@vectors.thm("VSUM_SUB")), t1563, @iterate.thm("FINITE_NUMSEG")]))
  let t1562 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(sp : Cart[Real, 2]) - (sn : Cart[Real, 2]) == (s2 : Cart[Real, 2]) → norm((en : Cart[Real, 2]) - sn) <= (d : Real) → norm((ep : Cart[Real, 2]) - sp) <= d → norm(ep - en - s2) <= real_of_num(2) * d")))
  let t1561 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX"), @vectors.thm("NORM_NEG"), @complexes.thm("COMPLEX_NORM_II"), @calc_int.thm("REAL_ABS_NUM"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) <= (y : Real)) == (x <= real_of_num(2) * y)"))]))
  let t1560 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_NEG"), @calc_int.thm("REAL_ABS_NEG"), @complexes.thm("RE_MUL_II")]))
  let t1559 = @tactics.first_assum(fn(x1556 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1556
    let t1558 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-ii * (z : Cart[Real, 2])"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ii * (z : Cart[Real, 2])"), th)), t1558)
  })
  let t1555 = @simp.rewrite_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(a : Cart[Real, 2]) / (Cx(real_of_num(2)) * ii) - (b : Cart[Real, 2]) == (a - Cx(real_of_num(2)) * (ii * b)) / (Cx(real_of_num(2)) * ii)"))]))
  let t1554 = @simp.rewrite_tac(@list.List([thm_store.get("csin")]))
  let t1553 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t1552 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1551 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1571 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("TAYLOR_CEXP")), t1551), t1552), @tactics.disch_tac), t1553), t1554), t1555), t1559), t1560), t1561), t1562), t1564), t1565), t1566), @tactics.disch_tac), t1567), t1568), t1569), t1570), @complexes.simple_complex_arith_tac)
  thm_store.set("TAYLOR_CSIN_RAW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], norm(csin(z) - vsum(op_dot_dot(0, n), (k : Num) => if ODD(k) { -ii * (pow(ii * z, k) / Cx(real_of_num(FACT(k)))) } else { Cx(real_of_num(0)) })) <= exp(abs(Im(z))) * (pow(norm(z), n + 1) / real_of_num(FACT(n)))"), t1571))
}

///|
/// TAYLOR_CSIN
fn step_259() -> Unit raise {
  let t1583 = @tactics.conv_tac(@complexes.complex_ring)
  let t1582 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_II_2")]))
  let t1581 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_ADD"), @equal.gsym(@complexes.thm("COMPLEX_POW_POW"))]))
  let t1580 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1579 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1578 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t1577 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(s : Cart[Real, 2]) == (t : Cart[Real, 2]) → norm((x : Cart[Real, 2]) - s) <= (e : Real) → norm(x - t) <= e")))
  let t1575 = @equal.gsym(@arith.thm("ADD_ASSOC"))
  let t1576 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(2 * (n : Num) + 1) == 2 * n + 2")), t1575, @calc_num.thm("ARITH")]))
  let t1574 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_NUMSEG"), @vectors.thm("VSUM_PAIR_0"), @arith.thm("ODD_ADD"), @arith.thm("ODD_MULT"), @calc_num.thm("ARITH_ODD"), @arith.thm("LE_0"), @arith.thm("ODD"), @complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t1572 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1573 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("SUC(2 * (n : Num) + 1)"), t1572]), thm_store.get("TAYLOR_CSIN_RAW")))
  let t1584 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1573), t1574), t1576), t1577), t1578), t1579), @tactics.strip_tac), t1580), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1581), t1582), t1583)
  thm_store.set("TAYLOR_CSIN", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], norm(csin(z) - vsum(op_dot_dot(0, n), (k : Num) => pow(-Cx(real_of_num(1)), k) * (pow(z, 2 * k + 1) / Cx(real_of_num(FACT(2 * k + 1)))))) <= exp(abs(Im(z))) * (pow(norm(z), 2 * n + 3) / real_of_num(FACT(2 * n + 2)))"), t1584))
}

///|
/// CSIN_CONVERGES
fn step_260() -> Unit raise {
  let t1612 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1611 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1610 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1609 = @simp.rewrite_tac(@list.List([]))
  let t1608 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1607 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1606 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_SEQUENTIALLY")]))
  let t1604 = @equal.gsym(@realax.thm("real_div"))
  let t1605 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @equal.gsym(@vectors.thm("LIFT_CMUL")), t1604]))
  let t1603 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_POW"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1602 = @simp.gen_rewrite_tac(fn(x1599 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1600 = @equal.land_conv(x1599)
    fn(x1601 : @kernel.Term) -> @kernel.Thm raise {
      s1600(x1601)
    }
  }, @list.List([@topology.thm("LIM_NULL_NORM")]))
  let t1597 = @bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CEXP_CONVERGES"))
  let t1598 = @tactics.mp_tac(@drule.match_mp(@topology.thm("SERIES_TERMS_TOZERO"))(t1597))
  let t1596 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t1595 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t1594 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL"), @realax.thm("real_pow")]))
  let t1593 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 3 == SUC(2 * n + 2)")), @realax.thm("real_div")]))
  let t1592 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t1591 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))
  let t1590 = @simp.rewrite_tac(@list.List([thm_store.get("TAYLOR_CSIN")]))
  let t1589 = @simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")]))
  let t1588 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t1587 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => exp(abs(Im((z : Cart[Real, 2])))) * (pow(norm(z), 2 * n + 3) / real_of_num(FACT(2 * n + 2)))"))
  let t1586 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_COMPARISON"))
  let t1585 = @simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL")]))
  let t1613 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@topology.thm("sums"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))), t1585), t1586), t1587), t1588), t1589), t1590), t1591), t1592), t1593), t1594), t1595), t1596), t1598), t1602), t1603), t1605), t1606), t1607), @tactics.gen_tac), t1608), t1609), t1610), @tactics.gen_tac), t1611), t1612), @int.asm_arith_tac)
  thm_store.set("CSIN_CONVERGES", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], sums((n : Num) => pow(-Cx(real_of_num(1)), n) * (pow(z, 2 * n + 1) / Cx(real_of_num(FACT(2 * n + 1)))), csin(z), from(0))"), t1613))
}

///|
/// TAYLOR_CCOS_RAW
fn step_261() -> Unit raise {
  let t1632 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_RINV"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t1631 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((k : Num))"))
  let t1630 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_NEG"), @equal.gsym(@arith.thm("NOT_EVEN"))]))
  let t1629 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1628 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t1626 = @equal.gsym(@complexes.thm("VSUM_COMPLEX_LMUL"))
  let t1627 = @simp.simp_tac(@list.List([@equal.gsym(@vectors.thm("VSUM_ADD")), t1626, @iterate.thm("FINITE_NUMSEG")]))
  let t1625 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(sp : Cart[Real, 2]) + (sn : Cart[Real, 2]) == (s2 : Cart[Real, 2]) → norm((en : Cart[Real, 2]) - sn) <= (d : Real) → norm((ep : Cart[Real, 2]) - sp) <= d → norm(ep + en - s2) <= real_of_num(2) * d")))
  let t1624 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX"), @vectors.thm("NORM_NEG"), @complexes.thm("COMPLEX_NORM_II"), @calc_int.thm("REAL_ABS_NUM"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) <= (y : Real)) == (x <= real_of_num(2) * y)"))]))
  let t1623 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_NEG"), @calc_int.thm("REAL_ABS_NEG"), @complexes.thm("RE_MUL_II")]))
  let t1622 = @tactics.first_assum(fn(x1619 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1619
    let t1621 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-ii * (z : Cart[Real, 2])"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ii * (z : Cart[Real, 2])"), th)), t1621)
  })
  let t1618 = @simp.rewrite_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(a : Cart[Real, 2]) / Cx(real_of_num(2)) - (b : Cart[Real, 2]) == (a - Cx(real_of_num(2)) * b) / Cx(real_of_num(2))"))]))
  let t1617 = @simp.rewrite_tac(@list.List([thm_store.get("ccos")]))
  let t1616 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t1615 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1614 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1633 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("TAYLOR_CEXP")), t1614), t1615), @tactics.disch_tac), t1616), t1617), t1618), t1622), t1623), t1624), t1625), t1627), t1628), t1629), @tactics.disch_tac), t1630), t1631), t1632), @complexes.simple_complex_arith_tac)
  thm_store.set("TAYLOR_CCOS_RAW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], norm(ccos(z) - vsum(op_dot_dot(0, n), (k : Num) => if EVEN(k) { pow(ii * z, k) / Cx(real_of_num(FACT(k))) } else { Cx(real_of_num(0)) })) <= exp(abs(Im(z))) * (pow(norm(z), n + 1) / real_of_num(FACT(n)))"), t1633))
}

///|
/// TAYLOR_CCOS
fn step_262() -> Unit raise {
  let t1642 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_POW_POW")), @complexes.thm("COMPLEX_POW_II_2")]))
  let t1641 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1640 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1639 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t1638 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("(s : Cart[Real, 2]) == (t : Cart[Real, 2]) → norm((x : Cart[Real, 2]) - s) <= (e : Real) → norm(x - t) <= e")))
  let t1637 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 1 + 1 == 2 * n + 2"))]))
  let t1636 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_PAIR_0"), @arith.thm("EVEN_ADD"), @arith.thm("EVEN_MULT"), @calc_num.thm("ARITH_EVEN"), @arith.thm("LE_0"), @arith.thm("EVEN"), @complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t1634 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1635 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("2 * (n : Num) + 1"), t1634]), thm_store.get("TAYLOR_CCOS_RAW")))
  let t1643 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1635), t1636), t1637), t1638), t1639), t1640), @tactics.strip_tac), t1641), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1642)
  thm_store.set("TAYLOR_CCOS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], norm(ccos(z) - vsum(op_dot_dot(0, n), (k : Num) => pow(-Cx(real_of_num(1)), k) * (pow(z, 2 * k) / Cx(real_of_num(FACT(2 * k)))))) <= exp(abs(Im(z))) * (pow(norm(z), 2 * n + 2) / real_of_num(FACT(2 * n + 1)))"), t1643))
}

///|
/// CCOS_CONVERGES
fn step_263() -> Unit raise {
  let t1671 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1670 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1669 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1668 = @simp.rewrite_tac(@list.List([]))
  let t1667 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1666 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1665 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_SEQUENTIALLY")]))
  let t1663 = @equal.gsym(@realax.thm("real_div"))
  let t1664 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @equal.gsym(@vectors.thm("LIFT_CMUL")), t1663]))
  let t1662 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_POW"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1661 = @simp.gen_rewrite_tac(fn(x1658 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1659 = @equal.land_conv(x1658)
    fn(x1660 : @kernel.Term) -> @kernel.Thm raise {
      s1659(x1660)
    }
  }, @list.List([@topology.thm("LIM_NULL_NORM")]))
  let t1656 = @bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CEXP_CONVERGES"))
  let t1657 = @tactics.mp_tac(@drule.match_mp(@topology.thm("SERIES_TERMS_TOZERO"))(t1656))
  let t1655 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t1654 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t1653 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL"), @realax.thm("real_pow")]))
  let t1652 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 2 == SUC(2 * n + 1)")), @realax.thm("real_div")]))
  let t1651 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_CMUL"))
  let t1650 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))
  let t1649 = @simp.rewrite_tac(@list.List([thm_store.get("TAYLOR_CCOS")]))
  let t1648 = @simp.once_rewrite_tac(@list.List([@vectors.thm("NORM_SUB")]))
  let t1647 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t1646 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => exp(abs(Im((z : Cart[Real, 2])))) * (pow(norm(z), 2 * n + 2) / real_of_num(FACT(2 * n + 1)))"))
  let t1645 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_COMPARISON"))
  let t1644 = @simp.once_rewrite_tac(@list.List([@topology.thm("LIM_NULL")]))
  let t1672 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@topology.thm("sums"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))), t1644), t1645), t1646), t1647), t1648), t1649), t1650), t1651), t1652), t1653), t1654), t1655), t1657), t1661), t1662), t1664), t1665), t1666), @tactics.gen_tac), t1667), t1668), t1669), @tactics.gen_tac), t1670), t1671), @int.asm_arith_tac)
  thm_store.set("CCOS_CONVERGES", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], sums((n : Num) => pow(-Cx(real_of_num(1)), n) * (pow(z, 2 * n) / Cx(real_of_num(FACT(2 * n)))), ccos(z), from(0))"), t1672))
}

///|
/// Arg_DEF
fn step_264() -> Unit raise {
  thm_store.set("Arg_DEF", @pair.new_definition(@term_syntax.parse_term("(Arg : (Cart[Real, 2]) -> Real)((z : Cart[Real, 2])) == (if z == Cx(real_of_num(0)) { real_of_num(0) } else { select((t : Real) => real_of_num(0) <= t && t < real_of_num(2) * pi && z == Cx(norm(z)) * cexp(ii * Cx(t))) })")))
}

///|
/// ARG_0
fn step_265() -> Unit raise {
  let t1673 = @simp.rewrite_tac(@list.List([thm_store.get("Arg_DEF")]))
  thm_store.set("ARG_0", @tactics.prove(@term_syntax.parse_term("Arg(Cx(real_of_num(0))) == real_of_num(0)"), t1673))
}

///|
/// ARG
fn step_266() -> Unit raise {
  let t1682 = @equal.gsym(thm_store.get("CX_COS"))
  let t1683 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), thm_store.get("CEXP_EULER"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @equal.gsym(thm_store.get("CX_SIN")), t1682, @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t1681 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_ZERO"), @calc_rat.real_field(@term_syntax.parse_term("!((z : Real) == real_of_num(0)) → ((x : Real) / z == (y : Real)) == (x == z * y)"))]))
  let t1680 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1679 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_SQNORM"), @complexes.thm("COMPLEX_NORM_ZERO"), @calc_rat.real_field(@term_syntax.parse_term("!((z : Real) == real_of_num(0)) && pow((x : Real), 2) + pow((y : Real), 2) == pow(z, 2) → pow(x / z, 2) + pow(y / z, 2) == real_of_num(1)"))]))
  let t1677 = @term_syntax.parse_term("Im((z : Cart[Real, 2])) / norm(z)")
  let t1678 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("Re((z : Cart[Real, 2])) / norm(z)"), t1677]), thm_store.get("SINCOS_TOTAL_2PI")))
  let t1676 = @tactics.conv_tac(@class.select_conv)
  let t1675 = @simp.simp_tac(@list.List([@realax.thm("REAL_LE_REFL"), @real.thm("REAL_LT_MUL"), thm_store.get("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t1674 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t1684 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("Arg_DEF")]))), @class.cond_cases_tac), t1674), t1675), t1676), t1678), t1679), t1680), t1681), t1683), @calc_rat.real_arith_tac)
  thm_store.set("ARG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) <= Arg(z) && Arg(z) < real_of_num(2) * pi && z == Cx(norm(z)) * cexp(ii * Cx(Arg(z)))"), t1684))
}

///|
/// COMPLEX_NORM_EQ_1_CEXP
fn step_267() -> Unit raise {
  let t1688 = @meson.meson_tac(@list.List([]))
  let t1687 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t1686 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t1685 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), thm_store.get("REAL_EXP_0")]))
  let t1689 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), @tactics.strip_tac), t1685), t1686), t1687), t1688)
  thm_store.set("COMPLEX_NORM_EQ_1_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (norm(z) == real_of_num(1)) == (∃ t : Real, z == cexp(ii * Cx(t)))"), t1689))
}

///|
/// ARG_UNIQUE
fn step_268() -> Unit raise {
  let t1703 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP_II"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1702 = @simp.expand_tac("z")
  let t1701 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ")]))
  let t1700 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ARG"))]))
  let t1698 = @term_syntax.parse_term("(r : Real)")
  let t1699 = @tactics.map_every(x1695 => @tactics.exists_tac(x1695), @list.List([@term_syntax.parse_term("norm((z : Cart[Real, 2]))"), t1698]))
  let t1704 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, Cx(a) == Cx(b) && !(Cx(b) == Cx(real_of_num(0))) && Cx(a) * (w : Cart[Real, 2]) == Cx(b) * (z : Cart[Real, 2]) → w == z"))), t1699), t1700), t1701), t1702), t1703), @calc_rat.asm_real_arith_tac)
  let t1694 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG")]))
  let t1693 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < (p : Real) && real_of_num(0) <= (y : Real) && y < p → abs(x - y) < p")))
  let t1705 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")])), t1693), t1694), t1704])
  let t1692 = @tactics.match_mp_tac(thm_store.get("COMPLEX_EQ_CEXP"))
  let t1691 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("ii * (x : Cart[Real, 2]) == ii * (y : Cart[Real, 2]) → x == y")))
  let t1690 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))]))
  let t1706 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1690), t1691), t1692), @tactics.conj_tac), t1705)
  thm_store.set("ARG_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ r : Real, ∀ z : Cart[Real, 2], real_of_num(0) < r && Cx(r) * cexp(ii * Cx(a)) == z && real_of_num(0) <= a && a < real_of_num(2) * pi → Arg(z) == a"), t1706))
}

///|
/// ARG_MUL_CX
fn step_269() -> Unit raise {
  let t1713 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1711 = @equal.gsym(thm_store.get("ARG"))
  let t1712 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CX_MUL"), @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC")), t1711]))
  let t1710 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real) * norm((z : Cart[Real, 2]))"))
  let t1709 = @tactics.match_mp_tac(thm_store.get("ARG_UNIQUE"))
  let t1708 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RZERO")]))
  let t1707 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t1714 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1707), t1708), t1709), t1710), t1712), t1713)
  thm_store.set("ARG_MUL_CX", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ z : Cart[Real, 2], real_of_num(0) < r → Arg(Cx(r) * z) == Arg(z)"), t1714))
}

///|
/// ARG_DIV_CX
fn step_270() -> Unit raise {
  let t1715 = @simp.simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_INV")), thm_store.get("ARG_MUL_CX"), @real.thm("REAL_LT_INV_EQ")]))
  let t1716 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))(@complexes.thm("complex_div"))])), t1715)
  thm_store.set("ARG_DIV_CX", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ z : Cart[Real, 2], real_of_num(0) < r → Arg(z / Cx(r)) == Arg(z)"), t1716))
}

///|
/// ARG_LT_NZ
fn step_271() -> Unit raise {
  let t1717 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t1718 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("ARG")), t1717), @calc_rat.real_arith_tac)
  thm_store.set("ARG_LT_NZ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) < Arg(z)) == !(Arg(z) == real_of_num(0))"), t1718))
}

///|
/// ARG_LE_PI
fn step_272() -> Unit raise {
  let t1736 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("SIN_NPI"), thm_store.get("COS_NPI")])), @calc_rat.real_arith_tac)
  let t1735 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t1737 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIN_POS_PI")), t1735), @calc_rat.asm_real_arith_tac), t1736])
  let t1734 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < sin(real_of_num(2) * pi - Arg((z : Cart[Real, 2])))"), x1731 => @tactics.mp_tac(x1731))
  let t1730 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1729 = @simp.simp_tac(@list.List([thm_store.get("ARG"), thm_store.get("SIN_POS_PI_LE")]))
  let t1728 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID")]))
  let t1726 = @equal.gsym(thm_store.get("CX_COS"))
  let t1727 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @equal.gsym(thm_store.get("CX_SIN")), t1726, @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t1725 = @simp.asm_simp_tac(@list.List([@complexes.thm("IM_MUL_CX"), thm_store.get("CEXP_EULER"), @real.thm("REAL_LE_MUL_EQ"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1724 = @simp.gen_rewrite_tac((x1723 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x1720 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1721 = @equal.rand_conv(x1720)
    fn(x1722 : @kernel.Term) -> @kernel.Thm raise {
      s1721(x1722)
    }
  }, x1723), @list.List([thm_store.get("ARG")]))
  let t1719 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("Arg_DEF"), @complexes.thm("IM_CX"), @realax.thm("REAL_LE_REFL"), thm_store.get("PI_POS_LE")])), @tactics.all_tac])
  let t1738 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t1719), t1724), t1725), t1727), t1728), @tactics.eq_tac), t1729), t1730), @tactics.disch_tac), t1734), t1737)
  thm_store.set("ARG_LE_PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Arg(z) <= pi) == (real_of_num(0) <= Im(z))"), t1738))
}

///|
/// ARG_LT_PI
fn step_273() -> Unit raise {
  let t1759 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("SIN_NPI"), thm_store.get("COS_NPI")])), @calc_rat.real_arith_tac)
  let t1758 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t1760 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIN_POS_PI_LE")), t1758), @calc_rat.asm_real_arith_tac), t1759])
  let t1757 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= sin(real_of_num(2) * pi - Arg((z : Cart[Real, 2])))"), x1754 => @tactics.mp_tac(x1754))
  let t1753 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG"), @calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → (real_of_num(0) < x) == (real_of_num(0) <= x)"))]))
  let t1752 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_0"), @realarith.thm("REAL_LT_REFL")]))
  let t1751 = @class.asm_cases_tac(@term_syntax.parse_term("Arg((z : Cart[Real, 2])) == real_of_num(0)"))
  let t1750 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1749 = @simp.simp_tac(@list.List([thm_store.get("SIN_POS_PI")]))
  let t1748 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID")]))
  let t1746 = @equal.gsym(thm_store.get("CX_COS"))
  let t1747 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @equal.gsym(thm_store.get("CX_SIN")), t1746, @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t1745 = @simp.asm_simp_tac(@list.List([@complexes.thm("IM_MUL_CX"), thm_store.get("CEXP_EULER"), @real.thm("REAL_LT_MUL_EQ"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1744 = @simp.gen_rewrite_tac((x1743 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x1740 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1741 = @equal.rand_conv(x1740)
    fn(x1742 : @kernel.Term) -> @kernel.Thm raise {
      s1741(x1742)
    }
  }, x1743), @list.List([thm_store.get("ARG")]))
  let t1739 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("Arg_DEF"), @complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL"), thm_store.get("PI_POS_LE")])), @tactics.all_tac])
  let t1761 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t1739), t1744), t1745), t1747), t1748), @tactics.eq_tac), t1749), t1750), t1751), t1752), t1753), @tactics.disch_tac), t1757), t1760)
  thm_store.set("ARG_LT_PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) < Arg(z) && Arg(z) < pi) == (real_of_num(0) < Im(z))"), t1761))
}

///|
/// ARG_EQ_0
fn step_274() -> Unit raise {
  let t1788 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("SIN_PI")]))
  let t1787 = @tactics.match_mp_tac(thm_store.get("SIN_EQ_0_PI"))
  let t1786 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == pi) == (x - pi == real_of_num(0))"))]))
  let t1785 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1784 = @tactics.undisch_tac(@term_syntax.parse_term("!(Arg((z : Cart[Real, 2])) == pi)"))
  let t1783 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_EQ_0_PI")]))
  let t1782 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1779 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < real_of_num(2) * pi → -pi < x && x < pi || -pi < x - pi && x - pi < pi")))
  let t1781 = @tactics.disch_then(fn(x1780 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(t1779(x1780))
  })
  let t1778 = @tactics.disch_then(fn(x1777 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@bool.conjunct1(x1777))
  })
  let t1773 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t1772 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t1771 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("COS_PI")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1770 = @class.asm_cases_tac(@term_syntax.parse_term("Arg((z : Cart[Real, 2])) == pi"))
  let t1769 = @simp.simp_tac(@list.List([thm_store.get("SIN_0"), thm_store.get("COS_0"), @realarith.thm("REAL_POS")]))
  let t1768 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_NEG_0")]))
  let t1766 = @equal.gsym(thm_store.get("CX_COS"))
  let t1767 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @equal.gsym(thm_store.get("CX_SIN")), t1766, @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t1765 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_ZERO"), thm_store.get("CEXP_EULER")]))
  let t1764 = @simp.asm_simp_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("REAL_MUL_CX"), @real.thm("REAL_LE_MUL_EQ"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1763 = @tactics.conv_tac(@equal.rand_conv(@equal.subs_conv(@list.List([@lib.last(@bool.conjuncts_rule(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG"))))]))))
  let t1762 = @list.List([@simp.asm_rewrite_tac(@list.List([@complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), thm_store.get("Arg_DEF"), @realax.thm("REAL_LE_REFL")])), @tactics.all_tac])
  let t1789 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t1762), t1763), t1764), t1765), t1767), t1768), @tactics.eq_tac), t1769), t1770), t1771), t1772), t1773), t1778), t1781), t1782), t1783), t1784), t1785), @tactics.disch_tac), t1786), t1787), t1788), @calc_rat.real_arith_tac)
  thm_store.set("ARG_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Arg(z) == real_of_num(0)) == (real(z) && real_of_num(0) <= Re(z))"), t1789))
}

///|
/// ARG_NUM
fn step_275() -> Unit raise {
  let t1790 = @simp.rewrite_tac(@list.List([thm_store.get("ARG_EQ_0"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @realarith.thm("REAL_POS")]))
  thm_store.set("ARG_NUM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, Arg(Cx(real_of_num(n))) == real_of_num(0)"), t1790))
}

///|
/// ARG_EQ_PI
fn step_276() -> Unit raise {
  let t1791 = @simp.rewrite_tac(@list.List([thm_store.get("ARG_EQ_0"), thm_store.get("ARG"), thm_store.get("ARG_LT_PI"), thm_store.get("ARG_LE_PI"), @complexes.thm("real")]))
  let t1792 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("ARG"), thm_store.get("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < pi && real_of_num(0) <= (z : Real) → (z == pi) == (z <= pi && !(z == real_of_num(0)) && !(real_of_num(0) < z && z < pi))"))])), t1791), @calc_rat.real_arith_tac)
  thm_store.set("ARG_EQ_PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Arg(z) == pi) == (real(z) && Re(z) < real_of_num(0))"), t1792))
}

///|
/// ARG_EQ_0_PI
fn step_277() -> Unit raise {
  let t1793 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ARG_EQ_0"), thm_store.get("ARG_EQ_PI"), @complexes.thm("real")])), @calc_rat.real_arith_tac)
  thm_store.set("ARG_EQ_0_PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Arg(z) == real_of_num(0) || Arg(z) == pi) == real(z)"), t1793))
}

///|
/// ARG_INV
fn step_278() -> Unit raise {
  let t1810 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t1809 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("real")]))
  let t1808 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG_EQ_0")))
  let t1807 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ARG"))]))
  let t1806 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("CX_INV"), @equal.gsym(@complexes.thm("COMPLEX_INV_MUL"))]))
  let t1805 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1804 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_NPI"), thm_store.get("COS_NPI"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t1801 = @equal.gsym(thm_store.get("CX_COS"))
  let t1802 = @equal.gsym(thm_store.get("CX_SIN"))
  let t1803 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL")), t1802, t1801]))
  let t1800 = @tactics.subst1_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(2)) * Cx(pi)"), thm_store.get("CEXP_EULER")))
  let t1799 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB"), @complexes.thm("CX_MUL"), @complexes.thm("COMPLEX_SUB_LDISTRIB"), thm_store.get("CEXP_SUB")]))
  let t1798 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ"), @real.thm("REAL_LT_INV_EQ")]))
  let t1797 = @tactics.exists_tac(@term_syntax.parse_term("inv(norm((z : Cart[Real, 2])))"))
  let t1796 = @tactics.match_mp_tac(thm_store.get("ARG_UNIQUE"))
  let t1795 = @simp.rewrite_tac(@list.List([@complexes.thm("real")]))
  let t1794 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @realax.thm("REAL_LE_REFL")]))
  let t1811 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t1794), t1795), @tactics.strip_tac), t1796), t1797), t1798), t1799), t1800), t1803), t1804), t1805), t1806), t1807), t1808), t1809), t1810), @calc_rat.real_arith_tac)
  thm_store.set("ARG_INV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(real(z) && real_of_num(0) <= Re(z)) → Arg(inv(z)) == real_of_num(2) * pi - Arg(z)"), t1811))
}

///|
/// ARG_EQ
fn step_279() -> Unit raise {
  let t1831 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_DIV_RMUL"), @complexes.thm("COMPLEX_NORM_ZERO"), @complexes.thm("CX_INJ")]))
  let t1830 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1829 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @complexes.thm("COMPLEX_NORM_NZ"), @complexes.thm("CX_DIV")]))
  let t1828 = @tactics.exists_tac(@term_syntax.parse_term("norm((w : Cart[Real, 2])) / norm((z : Cart[Real, 2]))"))
  let t1827 = @tactics.disch_then(fn(x1825 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1825
    @tactics.conv_tac(@equal.subs_conv(@bool.conjuncts_rule(th)))
  })
  let t1824 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t1822 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1823 = @tactics.map_every(fn(x1821 : @kernel.Term) -> @tactics.Tactic raise {
    (fn(x1817 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x1816 : @kernel.Thm) -> @tactics.Tactic raise {
        @tactics.mp_tac(@bool.conjunct2(x1816))
      })(@bool.conjunct2(x1817))
    })((fn(x1820 : @kernel.Term) -> @kernel.Thm raise {
      (fn(x1818 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x1819 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.spec(x1818, x1819)
        }
      })(x1820)(thm_store.get("ARG"))
    })(x1821))
  }, @list.List([@term_syntax.parse_term("(z : Cart[Real, 2])"), t1822]))
  let t1812 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.strip_tac, @simp.asm_simp_tac(@list.List([thm_store.get("ARG_MUL_CX")])))])
  let t1832 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t1812), @tactics.disch_tac), t1823), t1824), t1827), t1828), t1829), t1830), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1831)
  thm_store.set("ARG_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → (Arg(w) == Arg(z)) == (∃ x : Real, real_of_num(0) < x && w == Cx(x) * z)"), t1832))
}

///|
/// ARG_INV_EQ_0
fn step_280() -> Unit raise {
  let t1841 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_INV_EQ")]))
  let t1840 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → x * inv(pow(x, 2)) == inv(x)"))]))
  let t1839 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t1838 = @class.asm_cases_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2])) == real_of_num(0)"))
  let t1837 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID")]))
  let t1836 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1835 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_inv"), @complexes.thm("RE")]))
  let t1834 = @simp.rewrite_tac(@list.List([@complexes.thm("real")]))
  let t1833 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)")))
  let t1842 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ARG_EQ_0"), @complexes.thm("REAL_INV_EQ")]))), t1833), t1834), @tactics.disch_tac), t1835), t1836), t1837), t1838), t1839), t1840), t1841)
  thm_store.set("ARG_INV_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Arg(inv(z)) == real_of_num(0)) == (Arg(z) == real_of_num(0))"), t1842))
}

///|
/// ARG_LE_DIV_SUM
fn step_281() -> Unit raise {
  let t1854 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("ARG"))]))
  let t1853 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_INV_MUL"))]))
  let t1852 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(a : Cart[Real, 2]) * (b : Cart[Real, 2]) * ((c : Cart[Real, 2]) * (d : Cart[Real, 2])) == a * c * (b * d)"))]))
  let t1851 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div")]))
  let t1850 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_LDISTRIB"), thm_store.get("CEXP_SUB"), @complexes.thm("CX_SUB")]))
  let t1849 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1848 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("CX_DIV")]))
  let t1847 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LE")]))
  let t1846 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && a < real_of_num(2) * pi && real_of_num(0) <= (b : Real) && b <= a → a - b < real_of_num(2) * pi"))]))
  let t1845 = @tactics.exists_tac(@term_syntax.parse_term("norm((z : Cart[Real, 2]) / (w : Cart[Real, 2]))"))
  let t1844 = @tactics.match_mp_tac(thm_store.get("ARG_UNIQUE"))
  let t1843 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (b : Real) + (c : Real)) == (c == a - b)"))]))
  let t1855 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1843), t1844), t1845), t1846), t1847), t1848), t1849), t1850), t1851), t1852), t1853), t1854)
  thm_store.set("ARG_LE_DIV_SUM", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) && Arg(w) <= Arg(z) → Arg(z) == Arg(w) + Arg(z / w)"), t1855))
}

///|
/// ARG_LE_DIV_SUM_EQ
fn step_282() -> Unit raise {
  let t1856 = @meson.meson_tac(@list.List([thm_store.get("ARG_LE_DIV_SUM"), @real.thm("REAL_LE_ADDR"), thm_store.get("ARG")]))
  thm_store.set("ARG_LE_DIV_SUM_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → (Arg(w) <= Arg(z)) == (Arg(z) == Arg(w) + Arg(z / w))"), t1856))
}

///|
/// REAL_SUB_ARG
fn step_283() -> Unit raise {
  let t1881 = @simp.asm_rewrite_tac(@list.List([]))
  let t1879 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1880 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t1879]), thm_store.get("ARG_LE_DIV_SUM")))
  let t1878 = @simp.rewrite_tac(@list.List([thm_store.get("ARG_INV_EQ_0")]))
  let t1877 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_INV_DIV"))]))
  let t1876 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ARG_EQ_0"))]))
  let t1875 = @tactics.match_mp_tac(thm_store.get("ARG_INV"))
  let t1874 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(2) * pi - (y : Real) → -x == y - real_of_num(2) * pi")))
  let t1873 = @simp.gen_rewrite_tac(fn(x1872 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1866 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1867 = @equal.land_conv(x1866)
      fn(x1868 : @kernel.Term) -> @kernel.Thm raise {
        s1867(x1868)
      }
    })((fn(x1869 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1870 = @equal.once_depth_conv(x1869)
      fn(x1871 : @kernel.Term) -> @kernel.Thm raise {
        s1870(x1871)
      }
    })(x1872))
  }, @list.List([@equal.gsym(@complexes.thm("COMPLEX_INV_DIV"))]))
  let t1865 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (a + (b : Real)) == -b"))]))
  let t1864 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.disch_then(x1861 => @tactics.subst1_tac(x1861))])
  let t1860 = @simp.asm_rewrite_tac(@list.List([]))
  let t1859 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1882 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 2])"), t1859]), thm_store.get("ARG_LE_DIV_SUM"))), t1860), @tactics.ants_tac), t1864), t1865), t1873), t1874), t1875), t1876), t1877), t1878), t1880), t1881), @calc_rat.asm_real_arith_tac)
  let t1858 = @simp.asm_rewrite_tac(@list.List([]))
  let t1857 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t1883 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, 2])"), t1857]), thm_store.get("ARG_LE_DIV_SUM"))), t1858), @calc_rat.real_arith_tac), t1882])
  let t1884 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t1883)
  thm_store.set("REAL_SUB_ARG", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → Arg(w) - Arg(z) == (if Arg(z) <= Arg(w) { Arg(w / z) } else { Arg(w / z) - real_of_num(2) * pi })"), t1884))
}

///|
/// REAL_ADD_ARG
fn step_284() -> Unit raise {
  let t1892 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((w : Real) + (p : Real) < p) == !(real_of_num(0) <= w)")), thm_store.get("ARG")]))
  let t1893 = @tactics.then_tac(@simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((wz : Real) - (z : Real) == (w : Real) - real_of_num(2) * pi) == (w + z == wz + real_of_num(2) * pi)"))])), t1892)
  let t1894 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("ARG"), @realax.thm("REAL_ADD_SYM")])), t1893])
  let t1891 = @simp.asm_rewrite_tac(@list.List([]))
  let t1890 = @class.asm_cases_tac(@term_syntax.parse_term("Arg((w : Cart[Real, 2]) * (z : Cart[Real, 2])) == Arg(z) + Arg(w)"))
  let t1889 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_ENTIRE"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → (w : Cart[Real, 2]) * z / z == w"))]))
  let t1887 = @term_syntax.parse_term("(w : Cart[Real, 2]) * (z : Cart[Real, 2])")
  let t1888 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(z : Cart[Real, 2])"), t1887]), thm_store.get("ARG_LE_DIV_SUM_EQ")))
  let t1885 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t1886 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(w : Cart[Real, 2]) * (z : Cart[Real, 2])"), t1885]), thm_store.get("REAL_SUB_ARG")))
  let t1895 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1886), t1888), t1889), t1890), t1891), t1894)
  thm_store.set("REAL_ADD_ARG", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → Arg(w) + Arg(z) == (if Arg(w) + Arg(z) < real_of_num(2) * pi { Arg(w * z) } else { Arg(w * z) + real_of_num(2) * pi })"), t1895))
}

///|
/// ARG_MUL
fn step_285() -> Unit raise {
  let t1899 = @drule.match_mp(thm_store.get("REAL_ADD_ARG"))
  let t1901 = @tactics.disch_then(fn(x1900 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1899(x1900))
  })
  let t1902 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1901), @calc_rat.real_arith_tac)
  thm_store.set("ARG_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → Arg(w * z) == (if Arg(w) + Arg(z) < real_of_num(2) * pi { Arg(w) + Arg(z) } else { Arg(w) + Arg(z) - real_of_num(2) * pi })"), t1902))
}

///|
/// ARG_CNJ
fn step_286() -> Unit raise {
  let t1908 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG_INV")]))
  let t1907 = @simp.asm_simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_POW")), thm_store.get("ARG_DIV_CX"), @real.thm("REAL_POW_LT"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1909 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_CNJ")])), t1907), t1908])
  let t1906 = @tactics.exists_tac(@term_syntax.parse_term("Arg(inv((z : Cart[Real, 2])))"))
  let t1905 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t1904 = @simp.asm_simp_tac(@list.List([@complexes.thm("REAL_IMP_CNJ")]))
  let t1903 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CNJ_CX"), thm_store.get("ARG_0"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @realax.thm("REAL_LE_REFL")]))
  let t1910 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t1903), @class.cond_cases_tac), t1904), t1905), t1906), @tactics.conj_tac), t1909)
  thm_store.set("ARG_CNJ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Arg(cnj(z)) == (if real(z) && real_of_num(0) <= Re(z) { Arg(z) } else { real_of_num(2) * pi - Arg(z) })"), t1910))
}

///|
/// ARG_REAL
fn step_287() -> Unit raise {
  let t1911 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARG_EQ_PI"), thm_store.get("ARG_EQ_0")]))
  let t1912 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t1911), @calc_rat.asm_real_arith_tac)
  thm_store.set("ARG_REAL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → Arg(z) == (if real_of_num(0) <= Re(z) { real_of_num(0) } else { pi })"), t1912))
}

///|
/// ARG_CEXP
fn step_288() -> Unit raise {
  let t1916 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_EXPAND"))]))
  let t1915 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CX_EXP"), @equal.gsym(thm_store.get("CEXP_ADD")), thm_store.get("REAL_EXP_POS_LT")]))
  let t1914 = @tactics.exists_tac(@term_syntax.parse_term("exp(Re((z : Cart[Real, 2])))"))
  let t1913 = @tactics.match_mp_tac(thm_store.get("ARG_UNIQUE"))
  let t1917 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1913), t1914), t1915), t1916)
  thm_store.set("ARG_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) <= Im(z) && Im(z) < real_of_num(2) * pi → Arg(cexp(z)) == Im(z)"), t1917))
}

///|
/// rotate2d
fn step_289() -> Unit raise {
  thm_store.set("rotate2d", @pair.new_definition(@term_syntax.parse_term("(rotate2d : (Real, Cart[Real, 2]) -> Cart[Real, 2])((t : Real), (x : Cart[Real, 2])) == vector([op_dollar(x, 1) * cos(t) - op_dollar(x, 2) * sin(t), op_dollar(x, 1) * sin(t) + op_dollar(x, 2) * cos(t)])")))
}

///|
/// LINEAR_ROTATE2D
fn step_290() -> Unit raise {
  let t1918 = @tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("linear"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("rotate2d")])), @calc_rat.real_arith_tac)
  thm_store.set("LINEAR_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, linear(rotate2d(t))"), t1918))
}

///|
/// ROTATE2D_ADD_VECTORS
fn step_291() -> Unit raise {
  let t1919 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_ADD"), thm_store.get("LINEAR_ROTATE2D")]))
  thm_store.set("ROTATE2D_ADD_VECTORS", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], rotate2d(t, w + z) == rotate2d(t, w) + rotate2d(t, z)"), t1919))
}

///|
/// ROTATE2D_SUB
fn step_292() -> Unit raise {
  let t1920 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_SUB"), thm_store.get("LINEAR_ROTATE2D")]))
  thm_store.set("ROTATE2D_SUB", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], rotate2d(t, w - z) == rotate2d(t, w) - rotate2d(t, z)"), t1920))
}

///|
/// NORM_ROTATE2D
fn step_293() -> Unit raise {
  let t1923 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1922 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : Real)"), thm_store.get("SIN_CIRCLE")))
  let t1921 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1924 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ"), thm_store.get("rotate2d"), @cart.thm("DIMINDEX_2"), @vectors.thm("DOT_2"), @vectors.thm("VECTOR_2")])), t1921), t1922), t1923)
  thm_store.set("NORM_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ z : Cart[Real, 2], norm(rotate2d(t, z)) == norm(z)"), t1924))
}

///|
/// ROTATE2D_0
fn step_294() -> Unit raise {
  let t1925 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_NORM_ZERO")), thm_store.get("NORM_ROTATE2D"), @complexes.thm("COMPLEX_NORM_0")]))
  thm_store.set("ROTATE2D_0", @tactics.prove(@term_syntax.parse_term("∀ t : Real, rotate2d(t, Cx(real_of_num(0))) == Cx(real_of_num(0))"), t1925))
}

///|
/// ROTATE2D_EQ_0
fn step_295() -> Unit raise {
  let t1926 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_NORM_ZERO")), thm_store.get("NORM_ROTATE2D")]))
  thm_store.set("ROTATE2D_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ z : Cart[Real, 2], (rotate2d(t, z) == Cx(real_of_num(0))) == (z == Cx(real_of_num(0)))"), t1926))
}

///|
/// ROTATE2D_ZERO
fn step_296() -> Unit raise {
  let t1927 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2")]))
  let t1928 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rotate2d"), thm_store.get("SIN_0"), thm_store.get("COS_0")])), t1927), @calc_rat.real_arith_tac)
  thm_store.set("ROTATE2D_ZERO", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], rotate2d(real_of_num(0), z) == z"), t1928))
}

///|
/// ORTHOGONAL_TRANSFORMATION_ROTATE2D
fn step_297() -> Unit raise {
  let t1929 = @simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION"), thm_store.get("LINEAR_ROTATE2D"), thm_store.get("NORM_ROTATE2D")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, orthogonal_transformation(rotate2d(t))"), t1929))
}

///|
/// ROTATE2D_POLAR
fn step_298() -> Unit raise {
  let t1930 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_ADD"), thm_store.get("COS_ADD")]))
  let t1931 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("rotate2d"), @cart.thm("DIMINDEX_2"), @vectors.thm("VECTOR_2"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_2")])), t1930), @calc_rat.real_arith_tac)
  thm_store.set("ROTATE2D_POLAR", @tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ t : Real, ∀ s : Real, rotate2d(t, vector([r * cos(s), r * sin(s)])) == vector([r * cos(t + s), r * sin(t + s)])"), t1931))
}

///|
/// MATRIX_ROTATE2D
fn step_299() -> Unit raise {
  let t1932 = @simp.simp_tac(@list.List([@vectors.thm("matrix_vector_mul"), thm_store.get("rotate2d"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_2"), @calc_num.thm("ARITH"), @vectors.thm("SUM_2")]))
  let t1933 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("MATRIX_EQ"), @vectors.thm("MATRIX_WORKS"), thm_store.get("LINEAR_ROTATE2D")])), t1932), @calc_rat.real_arith_tac)
  thm_store.set("MATRIX_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, matrix(rotate2d(t)) == vector([vector([cos(t), -sin(t)]), vector([sin(t), cos(t)])])"), t1933))
}

///|
/// DET_MATRIX_ROTATE2D
fn step_300() -> Unit raise {
  let t1934 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), thm_store.get("SIN_CIRCLE")))
  let t1935 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("MATRIX_ROTATE2D"), @determinants.thm("DET_2"), @vectors.thm("VECTOR_2")]))), t1934), @calc_rat.real_arith_tac)
  thm_store.set("DET_MATRIX_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, det(matrix(rotate2d(t))) == real_of_num(1)"), t1935))
}

///|
/// ROTATION_ROTATE2D
fn step_301() -> Unit raise {
  let t1955 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2")]))
  let t1954 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LINEAR_ROTATE2D"), thm_store.get("MATRIX_ROTATE2D")]))
  let t1953 = @tactics.match_mp_tac(@vectors.thm("LINEAR_EQ_MATRIX"))
  let t1952 = @simp.asm_rewrite_tac(@list.List([]))
  let t1951 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1950 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1948 = @drule.match_mp(thm_store.get("SINCOS_TOTAL_2PI"))
  let t1956 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1949 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t1948(x1949))
  }), t1950), t1951), t1952), t1953), t1954), t1955)
  let t1944 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1957 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x1943 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(@equal.sym(x1943))
  })), t1944), t1956])
  let t1939 = @tactics.subgoal_then(@term_syntax.parse_term("pow(op_dollar(op_dollar(matrix((f : (Cart[Real, 2]) -> Cart[Real, 2])), 1), 1), 2) + pow(op_dollar(op_dollar(matrix(f), 2), 1), 2) == real_of_num(1) && op_dollar(op_dollar(matrix(f), 1), 2) == -op_dollar(op_dollar(matrix(f), 2), 1) && op_dollar(op_dollar(matrix(f), 2), 2) == op_dollar(op_dollar(matrix(f), 1), 1)"), @tactics.strip_assume_tac)
  let t1938 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1937 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("SUM_2"), @vectors.thm("FORALL_2"), @cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @cart.thm("CART_EQ"), @vectors.thm("mat"), @determinants.thm("DET_2")]))
  let t1936 = @simp.rewrite_tac(@list.List([@vectors.thm("matrix_mul"), @determinants.thm("orthogonal_matrix"), @vectors.thm("transp")]))
  let t1958 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_MATRIX")])), t1936), t1937), t1938), t1939), t1957)
  thm_store.set("ROTATION_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], orthogonal_transformation(f) && det(matrix(f)) == real_of_num(1) → (∃ t : Real, real_of_num(0) <= t && t < real_of_num(2) * pi && f == rotate2d(t))"), t1958))
}

///|
/// ROTATE2D_ADD
fn step_302() -> Unit raise {
  let t1959 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_ADD"), thm_store.get("COS_ADD")]))
  let t1960 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("rotate2d"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2")])), t1959), @calc_rat.real_arith_tac)
  thm_store.set("ROTATE2D_ADD", @tactics.prove(@term_syntax.parse_term("∀ s : Real, ∀ t : Real, ∀ x : Cart[Real, 2], rotate2d(s + t, x) == rotate2d(s, rotate2d(t, x))"), t1960))
}

///|
/// ROTATE2D_COMPLEX
fn step_303() -> Unit raise {
  let t1968 = @equal.gsym(@complexes.thm("IM_DEF"))
  let t1969 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("RE_DEF")), t1968, @complexes.thm("RE"), @complexes.thm("IM")]))
  let t1967 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2"), @cart.thm("DIMINDEX_2")]))
  let t1965 = @equal.gsym(thm_store.get("CX_COS"))
  let t1966 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), thm_store.get("rotate2d"), @equal.gsym(thm_store.get("CX_SIN")), t1965, @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t1964 = @simp.gen_rewrite_tac(fn(x1961 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1962 = @equal.rand_conv(x1961)
    fn(x1963 : @kernel.Term) -> @kernel.Thm raise {
      s1962(x1963)
    }
  }, @list.List([@complexes.thm("complex_mul")]))
  let t1970 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1964), t1966), t1967), t1969), @calc_rat.real_arith_tac)
  thm_store.set("ROTATE2D_COMPLEX", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ z : Cart[Real, 2], rotate2d(t, z) == cexp(ii * Cx(t)) * z"), t1970))
}

///|
/// ROTATE2D_PI2
fn step_304() -> Unit raise {
  let t1972 = @tactics.conv_tac(@complexes.complex_ring)
  let t1971 = @equal.gsym(thm_store.get("CX_COS"))
  let t1973 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ROTATE2D_COMPLEX"), thm_store.get("CEXP_EULER"), thm_store.get("SIN_PI2"), thm_store.get("COS_PI2"), @equal.gsym(thm_store.get("CX_SIN")), t1971])), t1972)
  thm_store.set("ROTATE2D_PI2", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], rotate2d(pi / real_of_num(2), z) == ii * z"), t1973))
}

///|
/// ROTATE2D_PI
fn step_305() -> Unit raise {
  let t1975 = @tactics.conv_tac(@complexes.complex_ring)
  let t1974 = @equal.gsym(thm_store.get("CX_COS"))
  let t1976 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ROTATE2D_COMPLEX"), thm_store.get("CEXP_EULER"), thm_store.get("SIN_PI"), thm_store.get("COS_PI"), @equal.gsym(thm_store.get("CX_SIN")), t1974])), t1975)
  thm_store.set("ROTATE2D_PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], rotate2d(pi, z) == -z"), t1976))
}

///|
/// ROTATE2D_NPI
fn step_306() -> Unit raise {
  let t1978 = @tactics.conv_tac(@complexes.complex_ring)
  let t1977 = @equal.gsym(thm_store.get("CX_COS"))
  let t1979 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ROTATE2D_COMPLEX"), thm_store.get("CEXP_EULER"), thm_store.get("SIN_NPI"), thm_store.get("COS_NPI"), @equal.gsym(thm_store.get("CX_SIN")), t1977, @complexes.thm("CX_NEG"), @complexes.thm("CX_POW")])), t1978)
  thm_store.set("ROTATE2D_NPI", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], rotate2d(real_of_num(n) * pi, z) == pow(-Cx(real_of_num(1)), n) * z"), t1979))
}

///|
/// ROTATE2D_2PI
fn step_307() -> Unit raise {
  let t1980 = @tactics.conv_tac(@complexes.complex_ring)
  let t1981 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ROTATE2D_NPI")])), t1980)
  thm_store.set("ROTATE2D_2PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], rotate2d(real_of_num(2) * pi, z) == z"), t1981))
}

///|
/// ARG_ROTATE2D
fn step_308() -> Unit raise {
  let t1994 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t1993 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_ADD"), @complexes.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("CEXP_ADD")]))
  let t1992 = @simp.gen_rewrite_tac(fn(x1991 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1985 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1986 = @equal.rand_conv(x1985)
      fn(x1987 : @kernel.Term) -> @kernel.Thm raise {
        s1986(x1987)
      }
    })((fn(x1988 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1989 = @equal.rand_conv(x1988)
      fn(x1990 : @kernel.Term) -> @kernel.Thm raise {
        s1989(x1990)
      }
    })(x1991))
  }, @list.List([thm_store.get("ARG")]))
  let t1984 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG"), thm_store.get("ROTATE2D_COMPLEX"), @realarith.thm("REAL_LE_ADD"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t1983 = @tactics.exists_tac(@term_syntax.parse_term("norm((z : Cart[Real, 2]))"))
  let t1982 = @tactics.match_mp_tac(thm_store.get("ARG_UNIQUE"))
  let t1995 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1982), t1983), t1984), t1992), t1993), t1994)
  thm_store.set("ARG_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) && real_of_num(0) <= t + Arg(z) && t + Arg(z) < real_of_num(2) * pi → Arg(rotate2d(t, z)) == t + Arg(z)"), t1995))
}

///|
/// ARG_ROTATE2D_UNIQUE
fn step_309() -> Unit raise {
  let t2015 = @complexes.complex_ring(@term_syntax.parse_term("(ii * (t : Cart[Real, 2]) + ii * (z : Cart[Real, 2]) == ii * (a : Cart[Real, 2]) + (n : Cart[Real, 2]) * ii) == (t == n + (a - z))"))
  let t2016 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t2017 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), t2016, @complexes.thm("CX_INJ"), t2015]))
  let t2014 = @tactics.match_mp_tac(@theorems.thm("MONO_AND"))
  let t2013 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2011 = @equal.gsym(thm_store.get("CEXP_ADD"))
  let t2012 = @simp.asm_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((a : Cart[Real, 2]) * ((z : Cart[Real, 2]) * (b : Cart[Real, 2])) == z * (c : Cart[Real, 2])) == (z == Cx(real_of_num(0)) || a * b == c)")), @complexes.thm("CX_INJ"), @complexes.thm("COMPLEX_NORM_ZERO"), t2011, thm_store.get("CEXP_EQ")]))
  let t2010 = @simp.gen_rewrite_tac(fn(x2009 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2005 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1999 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2000 = @equal.land_conv(x1999)
        fn(x2001 : @kernel.Term) -> @kernel.Thm raise {
          s2000(x2001)
        }
      })((fn(x2002 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2003 = @equal.land_conv(x2002)
        fn(x2004 : @kernel.Term) -> @kernel.Thm raise {
          s2003(x2004)
        }
      })(x2005))
    })((fn(x2006 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2007 = @equal.rand_conv(x2006)
      fn(x2008 : @kernel.Term) -> @kernel.Thm raise {
        s2007(x2008)
      }
    })(x2009))
  }, @list.List([thm_store.get("ARG")]))
  let t1998 = @simp.rewrite_tac(@list.List([thm_store.get("ROTATE2D_COMPLEX")]))
  let t1997 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NORM_ROTATE2D")]))
  let t1996 = @tactics.mp_tac(@lib.last(@bool.conjuncts_rule(@bool.ispec(@term_syntax.parse_term("rotate2d((t : Real), (z : Cart[Real, 2]))"), thm_store.get("ARG")))))
  let t2018 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1996), t1997), t1998), t2010), t2012), t2013), @tactics.gen_tac), t2014), t2017)
  thm_store.set("ARG_ROTATE2D_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ a : Real, ∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) && Arg(rotate2d(t, z)) == a → (∃ n : Real, integer(n) && t == real_of_num(2) * (n * pi) + (a - Arg(z)))"), t2018))
}

///|
/// ARG_ROTATE2D_UNIQUE_2PI
fn step_310() -> Unit raise {
  let t2032 = @meson.asm_meson_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t2030 = @equal.gsym(@real.thm("REAL_SUB_RDISTRIB"))
  let t2031 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SUB_LDISTRIB")), t2030]))
  let t2033 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_COS_EQ"), @calc_rat.real_ring(@term_syntax.parse_term("((x : Real) + (az : Real) == (y : Real) + az + (z : Real)) == (x - y == z)"))])), t2031), t2032), @calc_rat.asm_real_arith_tac])
  let t2029 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t2028 = @tactics.match_mp_tac(thm_store.get("SIN_COS_INJ"))
  let t2027 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2026 = @simp.asm_rewrite_tac(@list.List([]))
  let t2023 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t2024 = @term_syntax.parse_term("(a : Real)")
  let t2025 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real)"), t2024, t2023]), thm_store.get("ARG_ROTATE2D_UNIQUE")))
  let t2020 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t2021 = @term_syntax.parse_term("(a : Real)")
  let t2022 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : Real)"), t2021, t2020]), thm_store.get("ARG_ROTATE2D_UNIQUE")))
  let t2019 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == Arg(rotate2d((t : Real), (z : Cart[Real, 2])))"))
  let t2034 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2019), t2022), t2025), t2026), t2027), t2028), t2029), @tactics.conj_tac), t2033)
  thm_store.set("ARG_ROTATE2D_UNIQUE_2PI", @tactics.prove(@term_syntax.parse_term("∀ s : Real, ∀ t : Real, ∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) && real_of_num(0) <= s && s < real_of_num(2) * pi && real_of_num(0) <= t && t < real_of_num(2) * pi && Arg(rotate2d(s, z)) == Arg(rotate2d(t, z)) → s == t"), t2034))
}

///|
/// COMPLEX_DIV_ROTATION
fn step_311() -> Unit raise {
  let t2043 = @simp.simp_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_MUL"), thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((a : Cart[Real, 2]) == Cx(real_of_num(0))) → a * (w : Cart[Real, 2]) * (inv(a) * (z : Cart[Real, 2])) == w * z"))]))
  let t2042 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ROTATE2D_COMPLEX")]))
  let t2041 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(@tactics.strip_assume_tac))
  let t2038 = @drule.match_mp(thm_store.get("ROTATION_ROTATE2D"))
  let t2040 = @tactics.disch_then(fn(x2039 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2038(x2039))
  })
  let t2044 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2040), t2041), t2042), t2043)
  thm_store.set("COMPLEX_DIV_ROTATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], orthogonal_transformation(f) && det(matrix(f)) == real_of_num(1) → f(w) / f(z) == w / z"), t2044))
}

///|
/// Multivariate/transcendentals.ml:2534
fn step_312() -> Unit raise {
  let t2045 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @equal.gsym(@determinants.thm("ORTHOGONAL_TRANSFORMATION")), @cart.thm("DIMINDEX_2"), @arith.thm("LE_REFL"), thm_store.get("COMPLEX_DIV_ROTATION")]))
  let th = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (linear : ((Cart[Real, 2]) -> Cart[Real, 2]) -> Bool)(f) && (∀ x : Cart[Real, 2], (norm : (Cart[Real, 2]) -> Real)(f(x)) == (norm : (Cart[Real, 2]) -> Real)(x)) && (2 <= (dimindex : ((2) -> Bool) -> Num)((UNIV : (2) -> Bool)) → (det : (Cart[Cart[Real, 2], 2]) -> Real)((matrix : ((Cart[Real, 2]) -> Cart[Real, 2]) -> Cart[Cart[Real, 2], 2])(f)) == real_of_num(1)) → f(w) / f(z) == w / z"), t2045)
  @vectors.add_linear_invariants(@list.List([th]))
}

///|
/// Multivariate/transcendentals.ml:2542
fn step_313() -> Unit raise {
  let t2051 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t2050 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ROTATE2D_ADD"))]))
  let t2049 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Real)"))(@tactics.strip_assume_tac))
  let t2048 = @simp.asm_rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION")]))
  let t2047 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])"), thm_store.get("ROTATION_ROTATE2D")))
  let t2046 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2052 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @arith.thm("LE_REFL")])), t2046), t2047), t2048), t2049), t2050), t2051)
  let th = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ t : Real, ∀ z : Cart[Real, 2], (linear : ((Cart[Real, 2]) -> Cart[Real, 2]) -> Bool)(f) && (∀ x : Cart[Real, 2], (norm : (Cart[Real, 2]) -> Real)(f(x)) == (norm : (Cart[Real, 2]) -> Real)(x)) && (2 <= (dimindex : ((2) -> Bool) -> Num)((UNIV : (2) -> Bool)) → (det : (Cart[Cart[Real, 2], 2]) -> Real)((matrix : ((Cart[Real, 2]) -> Cart[Real, 2]) -> Cart[Cart[Real, 2], 2])(f)) == real_of_num(1)) → rotate2d(t, f(z)) == f(rotate2d(t, z))"), t2052)
  @vectors.add_linear_invariants(@list.List([th]))
}

///|
/// ROTATION_ROTATE2D_EXISTS_GEN
fn step_314() -> Unit raise {
  let t2074 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL"), thm_store.get("LINEAR_ROTATE2D")]))
  let t2073 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2072 = @tactics.first_x_assum(fn(x2071 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2071))
  })
  let t2067 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2064 = @drule.match_mp(thm_store.get("ROTATION_ROTATE2D"))
  let t2066 = @tactics.first_assum(fn(x2065 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2064(x2065))
  })
  let t2059 = @tactics.conjuncts_then(x2056 => @tactics.assume_tac(x2056))
  let t2060 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, 2])"))(t2059))
  let t2055 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("NORM_MUL"), @calc_num.thm("ARITH"), @vectors.thm("REAL_ABS_NORM"), @bool.eqt_intro(@bool.spec_all(@realax.thm("REAL_MUL_SYM"))), @theorems.thm("CONJ_ASSOC")]))
  let t2053 = @term_syntax.parse_term("op_pct(norm((x : Cart[Real, 2])), (y : Cart[Real, 2]))")
  let t2054 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("op_pct(norm((y : Cart[Real, 2])), (x : Cart[Real, 2]))"), t2053]), @determinants.thm("ROTATION_EXISTS")))
  let t2075 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2054), t2055), t2060), t2066), t2067), t2072), t2073), t2074)
  thm_store.set("ROTATION_ROTATE2D_EXISTS_GEN", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∃ t : Real, real_of_num(0) <= t && t < real_of_num(2) * pi && op_pct(norm(y), rotate2d(t, x)) == op_pct(norm(x), y)"), t2075))
}

///|
/// ROTATION_ROTATE2D_EXISTS
fn step_315() -> Unit raise {
  let t2081 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LCANCEL")]))
  let t2080 = @term_syntax.parse_term("(y : Cart[Real, 2])")
  let t2082 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, 2])"), t2080]), thm_store.get("ROTATION_ROTATE2D_EXISTS_GEN")))), t2081)
  let t2079 = @meson.asm_meson_tac(@list.List([@complexes.thm("COMPLEX_NORM_ZERO"), thm_store.get("ROTATE2D_0")]))
  let t2078 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_MUL"), thm_store.get("PI_POS"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @realax.thm("REAL_LE_REFL")]))
  let t2077 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2083 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.disch_tac), t2077), t2078), t2079), t2082])
  let t2076 = @class.asm_cases_tac(@term_syntax.parse_term("norm((y : Cart[Real, 2])) == real_of_num(0)"))
  let t2084 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2076), t2083)
  thm_store.set("ROTATION_ROTATE2D_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], norm(x) == norm(y) → (∃ t : Real, real_of_num(0) <= t && t < real_of_num(2) * pi && rotate2d(t, x) == y)"), t2084))
}

///|
/// ROTATION_ROTATE2D_EXISTS_ORTHOGONAL
fn step_316() -> Unit raise {
  let t2087 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2086 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI2"), thm_store.get("SIN_PI2"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_SUB_LZERO"), @real.thm("REAL_SUB_RZERO"), @realarith.thm("REAL_MUL_RID")]))
  let t2085 = @simp.simp_tac(@list.List([@vectors.thm("DOT_2"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @cart.thm("DIMINDEX_2"), thm_store.get("rotate2d"), @vectors.thm("VECTOR_2")]))
  let t2088 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_1"), @vectors.thm("orthogonal")])), t2085), t2086), t2087)
  thm_store.set("ROTATION_ROTATE2D_EXISTS_ORTHOGONAL", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 2], ∀ e2 : Cart[Real, 2], norm(e1) == real_of_num(1) && norm(e2) == real_of_num(1) && orthogonal(e1, e2) → e1 == rotate2d(pi / real_of_num(2), e2) || e2 == rotate2d(pi / real_of_num(2), e1)"), t2088))
}

///|
/// ROTATION_ROTATE2D_EXISTS_ORTHOGONAL_ORIENTED
fn step_317() -> Unit raise {
  let t2120 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE")]))
  let t2119 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t2118 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) * x - (y : Real) * y <= real_of_num(0)) == (real_of_num(0) <= x * x + y * y)"))]))
  let t2117 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI2"), thm_store.get("SIN_PI2"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_SUB_LZERO"), @real.thm("REAL_SUB_RZERO"), @realarith.thm("REAL_MUL_RID")]))
  let t2116 = @simp.simp_tac(@list.List([@vectors.thm("DOT_2"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_2"), @cart.thm("DIMINDEX_2"), thm_store.get("rotate2d"), @vectors.thm("VECTOR_2")]))
  let t2115 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t2113 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t2110 = @simp.gen_rewrite_rule(fn(x2109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2109
  }, @list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t2112 = @tactics.first_x_assum(fn(x2111 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2110(x2111))
  })
  let t2105 = @simp.rewrite_tac(@list.List([]))
  let t2101 = @drule.match_mp(thm_store.get("ROTATION_ROTATE2D_EXISTS_ORTHOGONAL"))
  let t2102 = @tactics.disj_cases_then(x2098 => @tactics.subst_all_tac(x2098))
  let t2104 = @tactics.first_assum(fn(x2103 : @kernel.Thm) -> @tactics.Tactic raise {
    t2102(t2101(x2103))
  })
  let t2097 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t2096 = @tactics.disch_then(@tactics.conjuncts_then2(x2090 => @tactics.mp_tac(x2090), x2093 => @tactics.assume_tac(x2093)))
  let t2089 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t2121 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2089), t2096), t2097), @tactics.disch_tac), t2104), t2105), t2112), t2113), t2115), t2116), t2117), t2118), t2119), t2120)
  thm_store.set("ROTATION_ROTATE2D_EXISTS_ORTHOGONAL_ORIENTED", @tactics.prove(@term_syntax.parse_term("∀ e1 : Cart[Real, 2], ∀ e2 : Cart[Real, 2], norm(e1) == real_of_num(1) && norm(e2) == real_of_num(1) && orthogonal(e1, e2) && real_of_num(0) < op_dollar(e1, 1) * op_dollar(e2, 2) - op_dollar(e1, 2) * op_dollar(e2, 1) → e2 == rotate2d(pi / real_of_num(2), e1)"), t2121))
}

///|
/// ROTATE2D_EQ
fn step_318() -> Unit raise {
  let t2122 = @meson.meson_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_INJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_ROTATE2D")]))
  thm_store.set("ROTATE2D_EQ", @tactics.prove(@term_syntax.parse_term("∀ t : Real, ∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], (rotate2d(t, x) == rotate2d(t, y)) == (x == y)"), t2122))
}

///|
/// ROTATE2D_SUB_ARG
fn step_319() -> Unit raise {
  let t2130 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t2129 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2128 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_0"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t2127 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_NPI"), thm_store.get("COS_NPI"), thm_store.get("REAL_EXP_NEG"), thm_store.get("REAL_EXP_0"), @complexes.thm("CX_NEG")]))
  let t2126 = @simp.rewrite_tac(@list.List([thm_store.get("EULER"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), thm_store.get("COS_NEG"), thm_store.get("SIN_NEG")]))
  let t2125 = @simp.rewrite_tac(@list.List([thm_store.get("ROTATE2D_COMPLEX")]))
  let t2124 = @simp.rewrite_tac(@list.List([@realax.thm("real_sub"), thm_store.get("ROTATE2D_ADD"), @class.thm("FUN_EQ_THM")]))
  let t2123 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_SUB_ARG")]))
  let t2131 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2123), @class.cond_cases_tac), t2124), @tactics.gen_tac), @tactics.ap_term_tac), t2125), t2126), t2127), t2128), t2129), t2130)
  thm_store.set("ROTATE2D_SUB_ARG", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → rotate2d(Arg(w) - Arg(z)) == rotate2d(Arg(w / z))"), t2131))
}

///|
/// ROTATION_MATRIX_ROTATE2D
fn step_320() -> Unit raise {
  let t2132 = @meson.meson_tac(@list.List([thm_store.get("SIN_CIRCLE"), @realax.thm("REAL_ADD_SYM")]))
  let t2133 = @tactics.then_tac(@simp.simp_tac(@list.List([@determinants.thm("ROTATION_MATRIX_2"), thm_store.get("MATRIX_ROTATE2D"), @vectors.thm("VECTOR_2")])), t2132)
  thm_store.set("ROTATION_MATRIX_ROTATE2D", @tactics.prove(@term_syntax.parse_term("∀ t : Real, rotation_matrix(matrix(rotate2d(t)))"), t2133))
}

///|
/// ROTATION_MATRIX_ROTATE2D_EQ
fn step_321() -> Unit raise {
  let t2144 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("VECTOR_2")]))
  let t2143 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2142 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2139 = @drule.match_mp(thm_store.get("SINCOS_TOTAL_2PI"))
  let t2141 = @tactics.first_x_assum(fn(x2140 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2139(x2140))
  })
  let t2135 = @simp.rewrite_tac(@list.List([@determinants.thm("ROTATION_MATRIX_2"), thm_store.get("MATRIX_ROTATE2D")]))
  let t2134 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("ROTATION_MATRIX_ROTATE2D")]))
  let t2145 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t2134), t2135), @tactics.strip_tac), t2141), t2142), t2143), t2144), @calc_rat.asm_real_arith_tac)
  thm_store.set("ROTATION_MATRIX_ROTATE2D_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 2], 2], rotation_matrix(A) == (∃ t : Real, A == matrix(rotate2d(t)))"), t2145))
}

///|
/// NULLHOMOTOPIC_ORTHOGONAL_TRANSFORMATION
fn step_322() -> Unit raise {
  let t2146 = @simp.rewrite_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_I"), @vectors.thm("MATRIX_I"), @determinants.thm("DET_I")]))
  let t2147 = @tactics.then_tac(@simp.simp_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV")])), t2146)
  thm_store.set("NULLHOMOTOPIC_ORTHOGONAL_TRANSFORMATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && det(matrix(f)) == real_of_num(1) → homotopic_with(orthogonal_transformation, (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, I)"), t2147))
}

///|
/// HOMOTOPIC_SPECIAL_ORTHOGONAL_TRANSFORMATIONS, HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV
fn step_323() -> Unit raise {
  let t2250 = @simp.asm_simp_tac(@list.List([@vectors.thm("ENDS_IN_UNIT_INTERVAL"), @equal.gsym(@vectors.thm("LIFT_EQ"))]))
  let t2249 = @tactics.repeat_tac(@tactics.disch_then(fn(x2248 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2248))
  }))
  let t2242 = @simp.gen_rewrite_rule(fn(x2241 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2241
  }, @list.List([@equal.gsym(@class.thm("FUN_EQ_THM"))]))
  let t2244 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x2243 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2242(x2243))
  }))
  let t2237 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, Unit])"))
  let t2251 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), t2237), @tactics.disch_tac), t2244), t2249), t2250)
  let t2235 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2234 = @simp.asm_rewrite_tac(@list.List([]))
  let t2231 = @drule.match_mp(@determinants.thm("ORTHOGONAL_MATRIX_MATRIX"))
  let t2229 = @drule.match_mp(@determinants.thm("DET_ORTHOGONAL_MATRIX"))
  let t2233 = @tactics.disch_then(@tactics.conjuncts_then(fn(x2232 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2230 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.strip_assume_tac(t2229(x2230))
    })(t2231(x2232))
  }))
  let t2228 = @list.List([@simp.asm_simp_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.all_tac])
  let t2227 = @tactics.subgoal_then(@term_syntax.parse_term("orthogonal_transformation(o((k : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N]), pastecart((t : Cart[Real, Unit])))) && orthogonal_transformation(o(k, pastecart((u : Cart[Real, Unit]))))"), x2224 => @tactics.mp_tac(x2224))
  let t2223 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("LIFT_SUB")), @vectors.thm("NORM_LIFT"), @vectors.thm("LIFT_EQ")]))
  let t2222 = @tactics.disch_then(@tactics.conjuncts_then2(x2216 => @tactics.assume_tac(x2216), x2219 => @tactics.mp_tac(x2219)))
  let t2215 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Cart[Real, Unit])"))
  let t2214 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t2213 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2236 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, Unit])")), @tactics.disch_tac), t2213), t2214), t2215), t2222), t2223), t2227), t2228), t2233), t2234), t2235)
  let t2212 = @simp.simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_UNIV")]))
  let t2209 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t2211 = @tactics.first_x_assum(fn(x2210 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t2209(x2210))
  })
  let t2208 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_PASTECART"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t2207 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2206 = @simp.gen_rewrite_tac(fn(x2203 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2204 = @equal.land_conv(x2203)
    fn(x2205 : @kernel.Term) -> @kernel.Thm raise {
      s2204(x2205)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2202 = @simp.asm_rewrite_tac(@list.List([]))
  let t2201 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_COMPONENT_COMPOSE"))
  let t2199 = @term_syntax.parse_term("(j : Num)")
  let t2200 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2199]))
  let t2198 = @simp.simp_tac(@list.List([@vectors.thm("matrix"), @cart.thm("LAMBDA_BETA"), @trivia.thm("o_DEF")]))
  let t2252 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_DET")), t2198), t2200), @tactics.strip_tac), t2201), t2202), t2206), t2207), t2208), t2211), t2212), t2236])), t2251])
  let t2197 = @simp.rewrite_tac(@list.List([@convex.thm("CONNECTED_INTERVAL")]))
  let t2195 = @term_syntax.parse_term("(interval : (List[(Cart[Real, Unit], Cart[Real, Unit])], Cart[Real, Unit]) -> Bool)([((vec : (Num) -> Cart[Real, Unit])(0), (vec : (Num) -> Cart[Real, Unit])(1))])")
  let t2196 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Cart[Real, Unit]) => lift(det(matrix(o((k : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N]), pastecart(t)))))"), t2195]), @topology.thm("CONTINUOUS_DISCRETE_RANGE_CONSTANT")))
  let t2194 = @simp.asm_simp_tac(@list.List([]))
  let t2193 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])"))
  let t2192 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2253 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")])), t2192), t2193), @tactics.strip_tac), t2194), t2196), t2197), @tactics.ants_tac), t2252)
  let t2189 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_COMPOSE"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_COMPOSE"), @determinants.thm("DET_MUL"), @vectors.thm("MATRIX_I"), @determinants.thm("DET_I")]))
  let t2185 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N]) => det(matrix(f))")
  let t2188 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x2187 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2186 : @kernel.Thm) => @equal.ap_term(t2185, x2186))(x2187))
  }))
  let t2190 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("NULLHOMOTOPIC_ORTHOGONAL_TRANSFORMATION")), t2188), t2189)
  let t2181 = @simp.asm_simp_tac(@list.List([@trivia.thm("o_ASSOC"), @trivia.thm("I_O_ID")]))
  let t2178 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@determinants.thm("ORTHOGONAL_TRANSFORMATION_COMPOSE")))
  let t2175 = @term_syntax.parse_term("(h : (Cart[Real, N]) -> Cart[Real, N])")
  let t2180 = @tactics.disch_then(fn(x2179 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2177 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2176 : @kernel.Thm) => @bool.spec(t2175, x2176))(x2177))
    })(t2178(x2179))
  })
  let t2171 = @simp.asm_simp_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_COMPOSE")]))
  let t2191 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t2171), t2180), t2181), t2190])
  let t2170 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(o((g : (Cart[Real, N]) -> Cart[Real, N]), k)) == orthogonal_transformation(k)"), fn(x2168 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x2168
    @simp.rewrite_tac(@list.List([th_1, @class.thm("ETA_AX")]))
  })
  let t2167 = @simp.asm_simp_tac(@list.List([@determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR"), @topology.thm("LINEAR_CONTINUOUS_ON")]))
  let t2166 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t2165 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, N]) -> Bool)"))
  let t2164 = @tactics.match_mp_tac(@paths.thm("HOMOTOPIC_WITH_COMPOSE_CONTINUOUS_LEFT"))
  let t2163 = @list.List([@simp.asm_rewrite_tac(@list.List([@trivia.thm("o_ASSOC"), @trivia.thm("I_O_ID")])), @tactics.all_tac])
  let t2162 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N]) == o((g : (Cart[Real, N]) -> Cart[Real, N]), o((h : (Cart[Real, N]) -> Cart[Real, N]), f)) && g == o(g, I)"), fn(x2160 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2160
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t2159 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(h : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t2158 = @simp.asm_rewrite_tac(@list.List([]))
  let t2254 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_INVERSE_o")))), t2158), t2159), t2162), t2163), t2164), t2165), t2166), t2167), t2170), t2191)
  let t2157 = @meson.meson_tac(@list.List([]))
  let t2155 = @drule.match_mp(@metric.thm("HOMOTOPIC_WITH_IMP_PROPERTY"))
  let t2255 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x2156 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2155(x2156))
  }), t2157), t2254, t2253])
  let t2151 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2150 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((u : Bool) → (s : Bool)) && (s → (t : Bool)) && (t → u) → u == t && t == s")))
  let t2149 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2256 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])), t2149), t2150), t2151), t2255)
  let t2257 = (@term_syntax.parse_term("(∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], homotopic_with((h : (Cart[Real, N]) -> Cart[Real, N]) => orthogonal_transformation(h) && det(matrix(h)) == det(matrix(f)), (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == homotopic_with(orthogonal_transformation, (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], homotopic_with(orthogonal_transformation, (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (orthogonal_transformation(f) && orthogonal_transformation(g) && det(matrix(f)) == det(matrix(g))))"), t2256)
  let (homotopic_special_orthogonal_transformations, homotopic_with_orthogonal_transformations_univ) = @bool.conj_pair((fn(x2148 : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
    @tactics.prove(x2148.0, x2148.1)
  })(t2257))
  thm_store.set("HOMOTOPIC_SPECIAL_ORTHOGONAL_TRANSFORMATIONS", homotopic_special_orthogonal_transformations)
  thm_store.set("HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV", homotopic_with_orthogonal_transformations_univ)
}

///|
/// HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_SPHERE
fn step_324() -> Unit raise {
  let t2261 = @meson.asm_meson_tac(@list.List([]))
  let t2260 = @tactics.match_mp_tac(@paths.thm("HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_GEN"))
  let t2259 = @simp.rewrite_tac(@list.List([@topology.thm("sphere"), @vectors.thm("DIST_0")]))
  let t2258 = @simp.rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV")]))
  let t2262 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2258), t2259), t2260), t2261)
  thm_store.set("HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_SPHERE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], ∀ r : Real, real_of_num(0) < r → homotopic_with(orthogonal_transformation, (subtopology(euclidean, sphere((vec(0), r))), subtopology(euclidean, sphere((vec(0), r)))), f, g) == homotopic_with(orthogonal_transformation, (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g)"), t2262))
}

///|
/// HOMOTOPIC_LINEAR_MAPS
fn step_325() -> Unit raise {
  let t2277 = @simp.asm_rewrite_tac(@list.List([]))
  let t2276 = @tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE_CMUL"))
  let t2275 = @tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE_ADD"))
  let t2278 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2275), @tactics.conj_tac), t2276), t2277)
  let t2274 = @simp.asm_simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t2273 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2272 = @simp.gen_rewrite_tac(fn(x2269 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2270 = @equal.land_conv(x2269)
    fn(x2271 : @kernel.Term) -> @kernel.Thm raise {
      s2270(x2271)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2268 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_SUB"), @vectors.thm("LINEAR_FSTCART"), @class.thm("ETA_AX"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("LINEAR_CONTINUOUS_ON")]))
  let t2267 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_MUL"))
  let t2279 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD")), @tactics.conj_tac), t2267), t2268), t2272), t2273), t2274), t2278])
  let t2266 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("DROP_VEC"), @sets.thm("SUBSET_UNIV"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_SUB_REFL"), @vectors.thm("VECTOR_ADD_LID"), @vectors.thm("VECTOR_ADD_RID")]))
  let t2265 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, M]]) => op_pct(real_of_num(1) - drop(fstcart(z)), (f : (Cart[Real, M]) -> Cart[Real, N])(sndcart(z))) + op_pct(drop(fstcart(z)), (g : (Cart[Real, M]) -> Cart[Real, N])(sndcart(z)))"))
  let t2264 = @simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t2263 = @simp.rewrite_tac(@list.List([@metric.thm("HOMOTOPIC_WITH_IMP_PROPERTY")]))
  let t2280 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t2263), @tactics.strip_tac), t2264), t2265), t2266), @tactics.conj_tac), t2279)
  thm_store.set("HOMOTOPIC_LINEAR_MAPS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ g : (Cart[Real, M]) -> Cart[Real, N], homotopic_with(linear, (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (linear(f) && linear(g))"), t2280))
}

///|
/// HOMOTOPIC_LINEAR_POSITIVE_SEMIDEFINITE_MAPS
fn step_326() -> Unit raise {
  let t2303 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LE")]))
  let t2302 = @tactics.match_mp_tac(@determinants.thm("POSITIVE_SEMIDEFINITE_CMUL"))
  let t2301 = @tactics.match_mp_tac(@determinants.thm("POSITIVE_SEMIDEFINITE_ADD"))
  let t2300 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2299 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE_ADD"), @vectors.thm("MATRIX_ADD"), @vectors.thm("LINEAR_COMPOSE_CMUL"), @vectors.thm("MATRIX_CMUL")]))
  let t2304 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @equal.gsym(@vectors.thm("FORALL_DROP")), @vectors.thm("DROP_VEC")])), t2299), t2300), t2301), @tactics.conj_tac), t2302), t2303)
  let t2298 = @simp.asm_simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t2297 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2296 = @simp.gen_rewrite_tac(fn(x2293 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2294 = @equal.land_conv(x2293)
    fn(x2295 : @kernel.Term) -> @kernel.Thm raise {
      s2294(x2295)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2292 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_SUB"), @vectors.thm("LINEAR_FSTCART"), @class.thm("ETA_AX"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("LINEAR_CONTINUOUS_ON")]))
  let t2291 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_MUL"))
  let t2305 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD")), @tactics.conj_tac), t2291), t2292), t2296), t2297), t2298), t2304])
  let t2290 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("DROP_VEC"), @sets.thm("SUBSET_UNIV"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_SUB_REFL"), @vectors.thm("VECTOR_ADD_LID"), @vectors.thm("VECTOR_ADD_RID")]))
  let t2289 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => op_pct(real_of_num(1) - drop(fstcart(z)), (f : (Cart[Real, N]) -> Cart[Real, N])(sndcart(z))) + op_pct(drop(fstcart(z)), (g : (Cart[Real, N]) -> Cart[Real, N])(sndcart(z)))"))
  let t2287 = @simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t2286 = @simp.simp_tac(@list.List([]))
  let t2284 = @drule.match_mp(@metric.thm("HOMOTOPIC_WITH_IMP_PROPERTY"))
  let t2288 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x2285 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2284(x2285))
  }), t2286), t2287])
  let t2306 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t2288), t2289), t2290), @tactics.conj_tac), t2305)
  thm_store.set("HOMOTOPIC_LINEAR_POSITIVE_SEMIDEFINITE_MAPS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], homotopic_with((f : (Cart[Real, N]) -> Cart[Real, N]) => linear(f) && positive_semidefinite(matrix(f)), (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (linear(f) && linear(g) && positive_semidefinite(matrix(f)) && positive_semidefinite(matrix(g)))"), t2306))
}

///|
/// HOMOTOPIC_LINEAR_POSITIVE_DEFINITE_MAPS
fn step_327() -> Unit raise {
  let t2333 = @simp.asm_rewrite_tac(@list.List([]))
  let t2332 = @tactics.match_mp_tac(@determinants.thm("POSITIVE_DEFINITE_CMUL"))
  let t2331 = @tactics.match_mp_tac(@determinants.thm("POSITIVE_DEFINITE_ADD"))
  let t2330 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @vectors.thm("MATRIX_CMUL_LZERO"), @vectors.thm("MATRIX_ADD_LID"), @vectors.thm("MATRIX_CMUL_LID")]))
  let t2329 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(1)"))
  let t2328 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @vectors.thm("MATRIX_CMUL_LZERO"), @vectors.thm("MATRIX_ADD_RID"), @vectors.thm("MATRIX_CMUL_LID")]))
  let t2327 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t2326 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t2325 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE_ADD"), @vectors.thm("MATRIX_ADD"), @vectors.thm("LINEAR_COMPOSE_CMUL"), @vectors.thm("MATRIX_CMUL")]))
  let t2334 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @equal.gsym(@vectors.thm("FORALL_DROP")), @vectors.thm("DROP_VEC")])), t2325), t2326), @tactics.strip_tac), t2327), t2328), t2329), t2330), t2331), @tactics.conj_tac), t2332), t2333), @calc_rat.asm_real_arith_tac)
  let t2324 = @simp.asm_simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t2323 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2322 = @simp.gen_rewrite_tac(fn(x2319 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2320 = @equal.land_conv(x2319)
    fn(x2321 : @kernel.Term) -> @kernel.Thm raise {
      s2320(x2321)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2318 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_DROP"), @topology.thm("CONTINUOUS_ON_SUB"), @vectors.thm("LINEAR_FSTCART"), @class.thm("ETA_AX"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("LINEAR_CONTINUOUS_ON")]))
  let t2317 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_MUL"))
  let t2335 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_ADD")), @tactics.conj_tac), t2317), t2318), t2322), t2323), t2324), t2334])
  let t2316 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("DROP_VEC"), @sets.thm("SUBSET_UNIV"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_SUB_REFL"), @vectors.thm("VECTOR_ADD_LID"), @vectors.thm("VECTOR_ADD_RID")]))
  let t2315 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => op_pct(real_of_num(1) - drop(fstcart(z)), (f : (Cart[Real, N]) -> Cart[Real, N])(sndcart(z))) + op_pct(drop(fstcart(z)), (g : (Cart[Real, N]) -> Cart[Real, N])(sndcart(z)))"))
  let t2313 = @simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t2312 = @simp.simp_tac(@list.List([]))
  let t2310 = @drule.match_mp(@metric.thm("HOMOTOPIC_WITH_IMP_PROPERTY"))
  let t2314 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x2311 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2310(x2311))
  }), t2312), t2313])
  let t2336 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t2314), t2315), t2316), @tactics.conj_tac), t2335)
  thm_store.set("HOMOTOPIC_LINEAR_POSITIVE_DEFINITE_MAPS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], homotopic_with((f : (Cart[Real, N]) -> Cart[Real, N]) => linear(f) && positive_definite(matrix(f)), (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (linear(f) && linear(g) && positive_definite(matrix(f)) && positive_definite(matrix(g)))"), t2336))
}

///|
/// HOMOTOPIC_RESTRICTED_LINEAR_MAPS
fn step_328() -> Unit raise {
  let t2416 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_SGN_EQ"), @topology.thm("DET_POSITIVE_DEFINITE"), @realax.thm("real_gt")]))
  let t2415 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(x : Real) == real_of_num(1) && (y : Real) == real_of_num(1) → (a : Real) * x == (b : Real) * y → a == b")))
  let t2414 = @simp.asm_rewrite_tac(@list.List([@determinants.thm("DET_MUL"), @real.thm("REAL_SGN_MUL")]))
  let t2413 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_COMPOSE"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR")]))
  let t2412 = @tactics.undisch_then(@term_syntax.parse_term("real_sgn(det(matrix((g : (Cart[Real, N]) -> Cart[Real, N])))) == (b : Real)"), fn(x2411 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2411))
  })
  let t2407 = @tactics.undisch_tac(@term_syntax.parse_term("real_sgn(det(matrix((f : (Cart[Real, N]) -> Cart[Real, N])))) == (b : Real)"))
  let t2405 = @simp.asm_simp_tac(@list.List([@determinants.thm("ORTHOGONAL_MATRIX_MATRIX")]))
  let t2404 = @tactics.match_mp_tac(@determinants.thm("DET_ORTHOGONAL_MATRIX"))
  let t2406 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == real_of_num(1) || a == -real_of_num(1)) && ((b : Real) == real_of_num(1) || b == -real_of_num(1)) → abs(a) == abs(b)"))), @tactics.conj_tac), t2404), t2405)])
  let t2403 = @simp.once_rewrite_tac(@list.List([@real.thm("REAL_EQ_SGN_ABS")]))
  let t2402 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV")]))
  let t2417 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_SPECIAL_ORTHOGONAL_TRANSFORMATIONS")])), t2402), t2403), @tactics.conj_tac), t2406), t2407), t2412), t2413), t2414), t2415), t2416)
  let t2418 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_LINEAR_POSITIVE_DEFINITE_MAPS")]))
  let t2401 = @simp.asm_simp_tac(@list.List([@real.thm("real_sgn"), @topology.thm("DET_POSITIVE_DEFINITE")]))
  let t2400 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2399 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE"), @vectors.thm("MATRIX_COMPOSE"), @determinants.thm("DET_MUL"), @real.thm("REAL_SGN_MUL"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_LINEAR")]))
  let t2419 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_then(@term_syntax.parse_term("real_sgn(det(matrix((f : (Cart[Real, N]) -> Cart[Real, N])))) == (b : Real)"), fn(x2398 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2398))
  }), t2399), t2400), @tactics.ap_term_tac), t2401), t2418, t2417])
  let t2394 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2393 = @simp.simp_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t2392 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, N]) -> Bool)"))
  let t2391 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Cart[Real, N]) -> Cart[Real, N]) => orthogonal_transformation(h) && det(matrix(h)) == det(matrix((fu : (Cart[Real, N]) -> Cart[Real, N])))"))
  let t2390 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Cart[Real, N]) -> Cart[Real, N]) => linear(h) && positive_definite(matrix(h))"))
  let t2389 = @tactics.match_mp_tac(@paths.thm("HOMOTOPIC_WITH_COMPOSE"))
  let t2388 = @simp.asm_rewrite_tac(@list.List([]))
  let t2386 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_WORKS")]))
  let t2385 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ASSOC")]))
  let t2384 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF")]))
  let t2383 = @simp.simp_tac(@list.List([@equal.gsym(@determinants.thm("ORTHOGONAL_MATRIX_TRANSFORMATION")), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR"), @vectors.thm("MATRIX_OF_MATRIX_VECTOR_MUL")]))
  let t2382 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ M : Cart[Cart[Real, N], _], (P : (Cart[Cart[Real, N], _]) -> Bool)(M) → (Q : ((Cart[Real, N]) -> Cart[Real, _]) -> Bool)((x : Cart[Real, N]) => matrix_vector_mul(M, x))) → (∃ M : Cart[Cart[Real, N], _], P(M)) → (∃ f : (Cart[Real, N]) -> Cart[Real, _], Q(f))"))), @tactics.gen_tac))
  let t2381 = @simp.asm_rewrite_tac(@list.List([]))
  let t2380 = @simp.gen_rewrite_tac(fn(x2379 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2375 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2369 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2370 = @equal.land_conv(x2369)
        fn(x2371 : @kernel.Term) -> @kernel.Thm raise {
          s2370(x2371)
        }
      })((fn(x2372 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2373 = @equal.land_conv(x2372)
        fn(x2374 : @kernel.Term) -> @kernel.Thm raise {
          s2373(x2374)
        }
      })(x2375))
    })((fn(x2376 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2377 = @equal.rand_conv(x2376)
      fn(x2378 : @kernel.Term) -> @kernel.Thm raise {
        s2377(x2378)
      }
    })(x2379))
  }, @list.List([@equal.gsym(@real.thm("REAL_SGN_EQ"))]))
  let t2368 = @simp.rewrite_tac(@list.List([@determinants.thm("INVERTIBLE_DET_NZ")]))
  let t2367 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("matrix((g : (Cart[Real, N]) -> Cart[Real, N]))"), @topology.thm("RIGHT_POLAR_DECOMPOSITION_INVERTIBLE")))
  let t2387 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("matrix((f : (Cart[Real, N]) -> Cart[Real, N]))"), @topology.thm("RIGHT_POLAR_DECOMPOSITION_INVERTIBLE"))), t2367])), t2368), t2380), t2381), t2382), t2383), @tactics.strip_tac), t2384), t2385), t2386), @tactics.all_tac])
  let t2366 = @tactics.subgoal_then(@term_syntax.parse_term("(∃ fu : (Cart[Real, N]) -> Cart[Real, N], ∃ fp : (Cart[Real, N]) -> Cart[Real, N], linear(fu) && linear(fp) && orthogonal_transformation(fu) && positive_definite(matrix(fp)) && (f : (Cart[Real, N]) -> Cart[Real, N]) == o(fu, fp)) && (∃ gu : (Cart[Real, N]) -> Cart[Real, N], ∃ gp : (Cart[Real, N]) -> Cart[Real, N], linear(gu) && linear(gp) && orthogonal_transformation(gu) && positive_definite(matrix(gp)) && (g : (Cart[Real, N]) -> Cart[Real, N]) == o(gu, gp))"), @tactics.strip_assume_tac)
  let t2364 = @simp.asm_simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t2363 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2362 = @simp.gen_rewrite_tac(fn(x2359 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2360 = @equal.land_conv(x2359)
    fn(x2361 : @kernel.Term) -> @kernel.Thm raise {
      s2360(x2361)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2358 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("LINEAR_FSTCART"), @class.thm("ETA_AX"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("LINEAR_CONTINUOUS_ON")]))
  let t2357 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_MUL"))
  let t2356 = @simp.asm_rewrite_tac(@list.List([@determinants.thm("DET_CMUL"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t2355 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE_CMUL"), @vectors.thm("MATRIX_CMUL")]))
  let t2354 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_MUL_LID")]))
  let t2352 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => op_pct(drop(fstcart(z)), (g : (Cart[Real, N]) -> Cart[Real, N])(sndcart(z)))"))
  let t2353 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, N]]) => op_pct(drop(fstcart(z)), (f : (Cart[Real, N]) -> Cart[Real, N])(sndcart(z)))")), t2352])
  let t2351 = @simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t2350 = @simp.gen_rewrite_tac(fn(x2347 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2348 = @equal.land_conv(x2347)
    fn(x2349 : @kernel.Term) -> @kernel.Thm raise {
      s2348(x2349)
    }
  }, @list.List([@metric.thm("HOMOTOPIC_WITH_SYM")]))
  let t2346 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => (vec : (Num) -> Cart[Real, N])(0)"))
  let t2345 = @tactics.match_mp_tac(@metric.thm("HOMOTOPIC_WITH_TRANS"))
  let t2365 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SGN_EQ")])), @tactics.strip_tac), t2345), t2346), t2350), t2351), @tactics.conj_tac), t2353), t2354), t2355), t2356), t2357), t2358), t2362), t2363), t2364), @tactics.all_tac])
  let t2344 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == real_of_num(0)"))
  let t2342 = @simp.simp_tac(@list.List([]))
  let t2340 = @drule.match_mp(@metric.thm("HOMOTOPIC_WITH_IMP_PROPERTY"))
  let t2343 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x2341 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2340(x2341))
  }), t2342), @tactics.all_tac])
  let t2420 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t2343), t2344), t2365), @tactics.strip_tac), t2366), t2387), t2388), t2389), t2390), t2391), t2392), t2393), t2394), t2419)
  thm_store.set("HOMOTOPIC_RESTRICTED_LINEAR_MAPS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], ∀ b : Real, homotopic_with((f : (Cart[Real, N]) -> Cart[Real, N]) => linear(f) && real_sgn(det(matrix(f))) == b, (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (linear(f) && linear(g) && real_sgn(det(matrix(f))) == b && real_sgn(det(matrix(g))) == b)"), t2420))
}

///|
/// HOMOTOPIC_INVERTIBLE_LINEAR_MAPS_ALT
fn step_329() -> Unit raise {
  let t2528 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn")]))
  let t2527 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t2526 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t2525 = @simp.rewrite_tac(@list.List([@topology.thm("SEGMENT_1"), @vectors.thm("LIFT_DROP")]))
  let t2524 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2522 = @term_syntax.parse_term("(b : Real)")
  let t2523 = @tactics.spec_tac(@term_syntax.parse_term("det(matrix((f : (Cart[Real, N]) -> Cart[Real, N])))"), t2522)
  let t2520 = @term_syntax.parse_term("(a : Real)")
  let t2521 = @tactics.spec_tac(@term_syntax.parse_term("det(matrix((x : Cart[Real, N]) => (h : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])(pastecart((t : Cart[Real, Unit]), x))))"), t2520)
  let t2519 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t2518 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → !((f : (_) -> Cart[Real, _])(x) == vec(0))) && (!(P : Bool) → IN(vec(0), (t : (Cart[Real, _]) -> Bool))) → SUBSET(t, IMAGE(f, s)) → P")))
  let t2517 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2513 = @term_syntax.parse_term("(t : Cart[Real, Unit])")
  let t2516 = @tactics.disch_then(fn(x2515 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2514 : @kernel.Thm) => @bool.spec(t2513, x2514))(x2515))
  })
  let t2509 = @simp.rewrite_tac(@list.List([@vectors.thm("ENDS_IN_UNIT_INTERVAL")]))
  let t2505 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)")
  let t2508 = @tactics.disch_then(fn(x2507 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2506 : @kernel.Thm) => @bool.spec(t2505, x2506))(x2507))
  })
  let t2501 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t2500 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @trivia.thm("o_DEF")]))
  let t2499 = @simp.rewrite_tac(@list.List([@equal.gsym(@convex.thm("CONVEX_CONNECTED_1")), @convex.thm("CONVEX_CONTAINS_SEGMENT")]))
  let t2498 = @simp.rewrite_tac(@list.List([@convex.thm("CONNECTED_INTERVAL")]))
  let t2495 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONNECTED_CONTINUOUS_IMAGE")))
  let t2497 = @tactics.disch_then(fn(x2496 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2495(x2496))
  })
  let t2490 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_UNIV")]))
  let t2487 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t2489 = @tactics.first_x_assum(fn(x2488 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t2487(x2488))
  })
  let t2486 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_ON_PASTECART"), @topology.thm("CONTINUOUS_ON_CONST"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t2485 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2484 = @simp.gen_rewrite_tac(fn(x2481 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2482 = @equal.land_conv(x2481)
    fn(x2483 : @kernel.Term) -> @kernel.Thm raise {
      s2482(x2483)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2480 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_COMPONENT_COMPOSE"))
  let t2478 = @term_syntax.parse_term("(j : Num)")
  let t2479 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2478]))
  let t2477 = @simp.simp_tac(@list.List([@vectors.thm("matrix"), @cart.thm("LAMBDA_BETA"), @trivia.thm("o_THM")]))
  let t2491 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_LIFT_DET")), t2477), t2479), @tactics.strip_tac), t2480), t2484), t2485), t2486), t2489), t2490), @tactics.all_tac])
  let t2476 = @tactics.subgoal_then(@term_syntax.parse_term("continuous_on((t : Cart[Real, Unit]) => lift(det(matrix(o((h : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N]), pastecart(t))))), interval([(vec(0), vec(1))]))"), x2473 => @tactics.mp_tac(x2473))
  let t2472 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, Unit])"))
  let t2471 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])"))
  let t2470 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SGN_EQ")]))
  let t2469 = @simp.simp_tac(@list.List([]))
  let t2468 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2467 = @simp.gen_rewrite_tac(fn(x2466 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2460 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2461 = @equal.land_conv(x2460)
      fn(x2462 : @kernel.Term) -> @kernel.Thm raise {
        s2461(x2462)
      }
    })((fn(x2463 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2464 = @equal.once_depth_conv(x2463)
      fn(x2465 : @kernel.Term) -> @kernel.Thm raise {
        s2464(x2465)
      }
    })(x2466))
  }, @list.List([@equal.gsym(@bool.conjunct1(@real.thm("REAL_SGN_EQ")))]))
  let t2459 = @simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t2457 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2456 = @simp.asm_rewrite_tac(@list.List([]))
  let t2455 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("det(matrix((g : (Cart[Real, N]) -> Cart[Real, N])))"), @real.thm("REAL_SGN_CASES")))
  let t2454 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("det(matrix((f : (Cart[Real, N]) -> Cart[Real, N])))"), @real.thm("REAL_SGN_CASES")))
  let t2453 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(@real.thm("REAL_SGN_EQ")))]))
  let t2452 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x2451 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2450 : @kernel.Thm) => @lib.check(fn(x2449 : @kernel.Thm) -> Bool {
      (fn(x2447 : @kernel.Term) -> Bool {
        @basics.is_neg(x2447)
      })((fn(x2448 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x2448)
      })(x2449))
    }, x2450))(x2451))
  }))
  let t2458 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_RESTRICTED_LINEAR_MAPS")])), t2452), t2453), t2454), t2455), @tactics.strip_tac), @tactics.strip_tac), t2456), t2457)])
  let t2442 = @term_syntax.parse_term("homotopic_with((h : (Cart[Real, N]) -> Cart[Real, N]) => linear(h) && real_sgn(det(matrix(h))) == real_sgn(det(matrix((f : (Cart[Real, N]) -> Cart[Real, N])))), (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, (g : (Cart[Real, N]) -> Cart[Real, N]))")
  let t2443 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t2442)
  let t2441 = @simp.asm_rewrite_tac(@list.List([]))
  let t2436 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_LT_REFL")]))
  let t2435 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SGN_0")]))
  let t2434 = @simp.rewrite_tac(@list.List([@determinants.thm("INVERTIBLE_DET_NZ"), @class.thm("DE_MORGAN_THM")]))
  let t2437 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))])), t2434), @tactics.strip_tac), t2435), t2436)
  let t2433 = @simp.simp_tac(@list.List([]))
  let t2431 = @drule.match_mp(@metric.thm("HOMOTOPIC_WITH_IMP_PROPERTY"))
  let t2438 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x2432 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2431(x2432))
  }), t2433), t2437])
  let t2426 = @drule.match_mp(@class.taut(@term_syntax.parse_term("!(p : Bool) → ((q : Bool) → p) && ((r : Bool) → p) → q == r")))
  let t2439 = @tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x2427 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t2426(x2427))
  }), @tactics.conj_tac), t2438)
  let t2425 = @simp.rewrite_tac(@list.List([@determinants.thm("INVERTIBLE_DET_NZ")]))
  let t2440 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(x2422 => @tactics.mp_tac(x2422)), t2425), @tactics.strip_tac), t2439])
  let t2421 = @class.asm_cases_tac(@term_syntax.parse_term("linear((f : (Cart[Real, N]) -> Cart[Real, N])) && linear((g : (Cart[Real, N]) -> Cart[Real, N])) && invertible(matrix(f)) && invertible(matrix(g))"))
  let t2529 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2421), t2440), t2441), t2443), @tactics.conj_tac), t2458), t2459), t2467), @tactics.eq_tac), t2468), t2469), t2470), t2471), @tactics.strip_tac), t2472), @tactics.disch_tac), t2476), t2491), t2497), t2498), t2499), t2500), t2501), t2508), t2509), t2516), t2517), t2518), t2519), t2521), t2523), t2524), t2525), t2526), t2527), t2528), @calc_rat.real_arith_tac)
  thm_store.set("HOMOTOPIC_INVERTIBLE_LINEAR_MAPS_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], homotopic_with((h : (Cart[Real, N]) -> Cart[Real, N]) => linear(h) && invertible(matrix(h)), (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (linear(f) && linear(g) && real_of_num(0) < real_sgn(det(matrix(f))) * real_sgn(det(matrix(g))))"), t2529))
}

///|
/// HOMOTOPIC_INVERTIBLE_LINEAR_MAPS
fn step_330() -> Unit raise {
  let t2531 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SGN_MUL")), @real.thm("REAL_SGN_INEQS")]))
  let t2530 = @simp.rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_INVERTIBLE_LINEAR_MAPS_ALT")]))
  let t2532 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2530), t2531)
  thm_store.set("HOMOTOPIC_INVERTIBLE_LINEAR_MAPS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], homotopic_with((h : (Cart[Real, N]) -> Cart[Real, N]) => linear(h) && invertible(matrix(h)), (subtopology(euclidean, UNIV), subtopology(euclidean, UNIV)), f, g) == (linear(f) && linear(g) && real_of_num(0) < det(matrix(f)) * det(matrix(g)))"), t2532))
}

///|
/// HOMOTOPIC_LINEAR_MAPS_EQ
fn step_331() -> Unit raise {
  let t2579 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t2578 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("I_THM")]))
  let t2574 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t2577 = @tactics.disch_then(fn(x2576 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2575 : @kernel.Thm) => @bool.spec(t2574, x2575))(x2576))
  })
  let t2570 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")]))
  let t2569 = @simp.gen_rewrite_tac(fn(x2568 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2568
  }, @list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t2567 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x2561 => @tactics.assume_tac(x2561), x2564 => @tactics.mp_tac(x2564))))
  let t2560 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Cart[Real, N]) -> Cart[Real, N])"))(x2557 => @tactics.mp_tac(x2557)))
  let t2556 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t2554 = @simp.asm_simp_tac(@list.List([@theorems.thm("IMP_CONJ"), @vectors.thm("MATRIX_INVERTIBLE")]))
  let t2550 = @term_syntax.parse_term("(t : Cart[Real, Unit])")
  let t2553 = @tactics.first_x_assum(fn(x2552 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2551 : @kernel.Thm) => @bool.spec(t2550, x2551))(x2552))
  })
  let t2546 = @simp.rewrite_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_UNIV"), @sets.thm("IN_DELETE")]))
  let t2544 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t2545 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Cart[Real, Unit])"), t2544]))
  let t2580 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_PASTECART")])), t2545), t2546), @tactics.strip_tac), t2553), t2554), t2556), t2560), t2567), t2569), t2570), @tactics.disch_tac), t2577), t2578), t2579)
  let t2543 = @sets.set_tac(@list.List([]))
  let t2542 = @simp.rewrite_tac(@list.List([@cart.thm("SUBSET_PCROSS")]))
  let t2540 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t2581 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x2541 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t2540(x2541))
  }), t2542), t2543), t2580])
  let t2539 = @simp.asm_rewrite_tac(@list.List([]))
  let t2538 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : (Cart[Real, Finite_sum[Unit, N]]) -> Cart[Real, N])"))
  let t2537 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2536 = @simp.asm_rewrite_tac(@list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t2534 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t2535 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t2534]), thm_store.get("HOMOTOPIC_INVERTIBLE_LINEAR_MAPS")))
  let t2533 = @simp.asm_simp_tac(@list.List([@degree.thm("HOMOTOPIC_LINEAR_MAPS_ALT")]))
  let t2582 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t2533), @tactics.strip_tac), t2535), t2536), t2537), t2538), @tactics.strip_tac), t2539), @tactics.conj_tac), t2581)
  thm_store.set("HOMOTOPIC_LINEAR_MAPS_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], linear(f) && linear(g) → homotopic_with((x : (Cart[Real, N]) -> Cart[Real, N]) => true, (subtopology(euclidean, DELETE(UNIV, vec(0))), subtopology(euclidean, DELETE(UNIV, vec(0)))), f, g) == (real_of_num(0) < det(matrix(f)) * det(matrix(g)))"), t2582))
}

///|
/// HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_EQ
fn step_332() -> Unit raise {
  let t2586 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV")]))
  let t2585 = @simp.simp_tac(@list.List([thm_store.get("HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_SPHERE"), @real.thm("REAL_LT_01")]))
  let t2584 = @tactics.exists_tac(@term_syntax.parse_term("(orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)"))
  let t2587 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@paths.thm("HOMOTOPIC_WITH_MONO")), t2584), t2585), t2586)
  let t2583 = @simp.asm_rewrite_tac(@list.List([]))
  let t2588 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@degree.thm("HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_IMP")), t2583), t2587])
  let t2589 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), @tactics.strip_tac), t2588)
  thm_store.set("HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ g : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && orthogonal_transformation(g) → homotopic_with((x : (Cart[Real, N]) -> Cart[Real, N]) => true, (subtopology(euclidean, sphere((vec(0), real_of_num(1)))), subtopology(euclidean, sphere((vec(0), real_of_num(1))))), f, g) == (det(matrix(f)) == det(matrix(g)))"), t2589))
}

///|
/// HOMOTOPIC_ANTIPODAL_IDENTITY_MAP
fn step_333() -> Unit raise {
  let t2593 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2592 = @simp.asm_rewrite_tac(@list.List([]))
  let t2591 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @real.thm("REAL_POW_ONE")]))
  let t2590 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_NEG"), @vectors.thm("LINEAR_ID"), @determinants.thm("DET_NEG"), @vectors.thm("MATRIX_ID"), @determinants.thm("DET_I")]))
  let t2594 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_EQ"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_NEG"), @determinants.thm("ORTHOGONAL_TRANSFORMATION_ID")])), t2590), t2591), @class.cond_cases_tac), t2592), t2593)
  thm_store.set("HOMOTOPIC_ANTIPODAL_IDENTITY_MAP", @tactics.prove(@term_syntax.parse_term("(homotopic_with : (((Cart[Real, N]) -> Cart[Real, N]) -> Bool, (Topology[Cart[Real, N]], Topology[Cart[Real, N]]), (Cart[Real, N]) -> Cart[Real, N], (Cart[Real, N]) -> Cart[Real, N]) -> Bool)((x : (Cart[Real, N]) -> Cart[Real, N]) => true, ((subtopology : (Topology[Cart[Real, N]], (Cart[Real, N]) -> Bool) -> Topology[Cart[Real, N]])((euclidean : Topology[Cart[Real, N]]), (sphere : ((Cart[Real, N], Real), Cart[Real, N]) -> Bool)(((vec : (Num) -> Cart[Real, N])(0), real_of_num(1)))), (subtopology : (Topology[Cart[Real, N]], (Cart[Real, N]) -> Bool) -> Topology[Cart[Real, N]])((euclidean : Topology[Cart[Real, N]]), (sphere : ((Cart[Real, N], Real), Cart[Real, N]) -> Bool)(((vec : (Num) -> Cart[Real, N])(0), real_of_num(1))))), (x : Cart[Real, N]) => -x, (x : Cart[Real, N]) => x) == EVEN((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t2594))
}

///|
/// ctan
fn step_334() -> Unit raise {
  thm_store.set("ctan", @pair.new_definition(@term_syntax.parse_term("(ctan : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == csin(z) / ccos(z)")))
}

///|
/// CTAN_0
fn step_335() -> Unit raise {
  let t2595 = @simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_0"), thm_store.get("CCOS_0"), @complexes.thm("COMPLEX_DIV_1")]))
  thm_store.set("CTAN_0", @tactics.prove(@term_syntax.parse_term("ctan(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t2595))
}

///|
/// CTAN_NEG
fn step_336() -> Unit raise {
  let t2596 = @simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_NEG"), thm_store.get("CCOS_NEG"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LNEG")]))
  thm_store.set("CTAN_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ctan(-z) == -ctan(z)"), t2596))
}

///|
/// CTAN_ADD
fn step_337() -> Unit raise {
  let t2598 = @tactics.conv_tac(@complexes.complex_field)
  let t2597 = @simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_ADD"), thm_store.get("CCOS_ADD")]))
  let t2599 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2597), t2598)
  thm_store.set("CTAN_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(ccos(w) == Cx(real_of_num(0))) && !(ccos(z) == Cx(real_of_num(0))) && !(ccos(w + z) == Cx(real_of_num(0))) → ctan(w + z) == (ctan(w) + ctan(z)) / (Cx(real_of_num(1)) - ctan(w) * ctan(z))"), t2599))
}

///|
/// CTAN_DOUBLE
fn step_338() -> Unit raise {
  let t2611 = @tactics.conv_tac(@complexes.complex_field)
  let t2610 = @tactics.repeat_tac(@tactics.pop_assum(x2607 => @tactics.mp_tac(x2607)))
  let t2606 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_MUL_RINV"), @complexes.thm("COMPLEX_POW_EQ_0"), @complexes.thm("COMPLEX_SUB_REFL"), @complexes.thm("COMPLEX_INV_0"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t2605 = @class.asm_cases_tac(@term_syntax.parse_term("pow(csin((z : Cart[Real, 2])), 2) == pow(ccos(z), 2)"))
  let t2604 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @complexes.thm("COMPLEX_POW_INV")]))
  let t2603 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_0"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t2601 = @term_syntax.parse_term("ccos((z : Cart[Real, 2])) == Cx(real_of_num(0))")
  let t2602 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("csin((z : Cart[Real, 2])) == Cx(real_of_num(0))"), t2601]))
  let t2600 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_MUL")]))
  let t2612 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_DOUBLE"), thm_store.get("CCOS_DOUBLE")]))), t2600), t2602), t2603), t2604), t2605), t2606), t2610), t2611)
  thm_store.set("CTAN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ctan(Cx(real_of_num(2)) * z) == Cx(real_of_num(2)) * ctan(z) / (Cx(real_of_num(1)) - pow(ctan(z), 2))"), t2612))
}

///|
/// CCOT_DOUBLE
fn step_339() -> Unit raise {
  let t2621 = @tactics.conv_tac(@complexes.complex_field)
  let t2620 = @tactics.repeat_tac(@tactics.pop_assum(x2617 => @tactics.mp_tac(x2617)))
  let t2616 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_0"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t2614 = @term_syntax.parse_term("ccos((z : Cart[Real, 2])) == Cx(real_of_num(0))")
  let t2615 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("csin((z : Cart[Real, 2])) == Cx(real_of_num(0))"), t2614]))
  let t2613 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_MUL")]))
  let t2622 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_DOUBLE"), thm_store.get("CCOS_DOUBLE")]))), t2613), t2615), t2616), t2620), t2621)
  thm_store.set("CCOT_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], inv(ctan(Cx(real_of_num(2)) * z)) == (inv(ctan(z)) - ctan(z)) / Cx(real_of_num(2))"), t2622))
}

///|
/// CTAN_CCOT_DOUBLE
fn step_340() -> Unit raise {
  let t2623 = @tactics.conv_tac(@complexes.complex_ring)
  let t2624 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), thm_store.get("CCOT_DOUBLE")])), t2623)
  thm_store.set("CTAN_CCOT_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ctan(z) == Cx(real_of_num(1)) / ctan(z) - Cx(real_of_num(2)) / ctan(Cx(real_of_num(2)) * z)"), t2624))
}

///|
/// CTAN_SUB
fn step_341() -> Unit raise {
  let t2625 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RNEG"), @complexes.thm("COMPLEX_NEG_NEG")]))
  let t2626 = @tactics.then_tac(@simp.simp_tac(@list.List([@complexes.thm("complex_sub"), thm_store.get("CTAN_ADD"), thm_store.get("CCOS_NEG"), thm_store.get("CTAN_NEG")])), t2625)
  thm_store.set("CTAN_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(ccos(w) == Cx(real_of_num(0))) && !(ccos(z) == Cx(real_of_num(0))) && !(ccos(w - z) == Cx(real_of_num(0))) → ctan(w - z) == (ctan(w) - ctan(z)) / (Cx(real_of_num(1)) + ctan(w) * ctan(z))"), t2626))
}

///|
/// COMPLEX_ADD_CTAN
fn step_342() -> Unit raise {
  let t2627 = @tactics.conv_tac(@complexes.complex_field)
  let t2628 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_ADD")])), t2627)
  thm_store.set("COMPLEX_ADD_CTAN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(ccos(w) == Cx(real_of_num(0))) && !(ccos(z) == Cx(real_of_num(0))) → ctan(w) + ctan(z) == csin(w + z) / (ccos(w) * ccos(z))"), t2628))
}

///|
/// COMPLEX_SUB_CTAN
fn step_343() -> Unit raise {
  let t2629 = @tactics.conv_tac(@complexes.complex_field)
  let t2630 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("CSIN_SUB")])), t2629)
  thm_store.set("COMPLEX_SUB_CTAN", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(ccos(w) == Cx(real_of_num(0))) && !(ccos(z) == Cx(real_of_num(0))) → ctan(w) - ctan(z) == csin(w - z) / (ccos(w) * ccos(z))"), t2630))
}

///|
/// CTAN_CEXP
fn step_344() -> Unit raise {
  let t2637 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t2636 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LNEG")]))
  let t2635 = @simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((e : Cart[Real, 2]) == Cx(real_of_num(0))) → (x : Cart[Real, 2]) * (inv(e) * (inv(Cx(real_of_num(2))) * (inv(ii) * ((y : Cart[Real, 2]) * (e * Cx(real_of_num(2))))))) == -ii * (x * y)"))]))
  let t2634 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC")), @complexes.thm("COMPLEX_INV_INV")]))
  let t2633 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_MUL")]))
  let t2632 = @simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((c : Cart[Real, 2]) == Cx(real_of_num(0))) → c - inv(c) == (pow(c, 2) - Cx(real_of_num(1))) / c && c + inv(c) == (pow(c, 2) + Cx(real_of_num(1))) / c"))]))
  let t2631 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG"), thm_store.get("CEXP_NEG")]))
  let t2638 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ctan"), thm_store.get("csin"), thm_store.get("ccos")]))), t2631), t2632), t2633), t2634), t2635), t2636), t2637)
  thm_store.set("CTAN_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ctan(z) == -ii * ((cexp(Cx(real_of_num(2)) * (ii * z)) - Cx(real_of_num(1))) / (cexp(Cx(real_of_num(2)) * (ii * z)) + Cx(real_of_num(1))))"), t2638))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CTAN
fn step_345() -> Unit raise {
  let t2653 = @tactics.conv_tac(@complexes.complex_field)
  let t2652 = @tactics.pop_assum(x2649 => @tactics.mp_tac(x2649))
  let t2648 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("CSIN_CIRCLE")))
  let t2647 = @simp.rewrite_tac(@list.List([thm_store.get("ctan")]))
  let t2646 = @simp.gen_rewrite_tac(fn(x2645 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2639 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2640 = @equal.rator_conv(x2639)
      fn(x2641 : @kernel.Term) -> @kernel.Thm raise {
        s2640(x2641)
      }
    })((fn(x2642 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2643 = @equal.land_conv(x2642)
      fn(x2644 : @kernel.Term) -> @kernel.Thm raise {
        s2643(x2644)
      }
    })(x2645))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t2654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2646), t2647), @canal.complex_diff_tac), t2648), t2652), t2653)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CTAN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(ccos(z) == Cx(real_of_num(0))) → has_complex_derivative(ctan, inv(pow(ccos(z), 2)), at(z))"), t2654))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CTAN
fn step_346() -> Unit raise {
  let t2655 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CTAN")]))
  let t2656 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t2655)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CTAN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(ccos(z) == Cx(real_of_num(0))) → complex_differentiable(ctan, at(z))"), t2656))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CTAN
fn step_347() -> Unit raise {
  let t2657 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CTAN")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CTAN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], !(ccos(z) == Cx(real_of_num(0))) → complex_differentiable(ctan, within(at(z), s))"), t2657))
}

///|
/// Multivariate/transcendentals.ml:3182
fn step_348() -> Unit raise {
  let t2658 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CTAN"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t2658)))
}

///|
/// CONTINUOUS_AT_CTAN
fn step_349() -> Unit raise {
  let t2659 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CTAN"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CTAN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(ccos(z) == Cx(real_of_num(0))) → continuous(ctan, at(z))"), t2659))
}

///|
/// CONTINUOUS_WITHIN_CTAN
fn step_350() -> Unit raise {
  let t2660 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CTAN")]))
  thm_store.set("CONTINUOUS_WITHIN_CTAN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], !(ccos(z) == Cx(real_of_num(0))) → continuous(ctan, within(at(z), s))"), t2660))
}

///|
/// CONTINUOUS_ON_CTAN
fn step_351() -> Unit raise {
  let t2661 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CTAN")]))
  thm_store.set("CONTINUOUS_ON_CTAN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) → !(ccos(z) == Cx(real_of_num(0)))) → continuous_on(ctan, s)"), t2661))
}

///|
/// HOLOMORPHIC_ON_CTAN
fn step_352() -> Unit raise {
  let t2662 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CTAN")]))
  let t2663 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t2662)
  thm_store.set("HOLOMORPHIC_ON_CTAN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) → !(ccos(z) == Cx(real_of_num(0)))) → holomorphic_on(ctan, s)"), t2663))
}

///|
/// tan_def
fn step_353() -> Unit raise {
  thm_store.set("tan_def", @pair.new_definition(@term_syntax.parse_term("(tan : (Real) -> Real)((x : Real)) == Re(ctan(Cx(x)))")))
}

///|
/// CNJ_CTAN
fn step_354() -> Unit raise {
  let t2664 = @simp.rewrite_tac(@list.List([thm_store.get("ctan"), @complexes.thm("CNJ_DIV"), thm_store.get("CNJ_CSIN"), thm_store.get("CNJ_CCOS")]))
  thm_store.set("CNJ_CTAN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cnj(ctan(z)) == ctan(cnj(z))"), t2664))
}

///|
/// REAL_TAN
fn step_355() -> Unit raise {
  let t2665 = @simp.simp_tac(@list.List([@complexes.thm("REAL_CNJ"), thm_store.get("CNJ_CTAN")]))
  thm_store.set("REAL_TAN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) → real(ctan(z))"), t2665))
}

///|
/// CX_TAN
fn step_356() -> Unit raise {
  let t2666 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), @complexes.thm("REAL_CX"), thm_store.get("REAL_TAN")]))
  let t2667 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("tan_def")])), t2666)
  thm_store.set("CX_TAN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(tan(x)) == ctan(Cx(x))"), t2667))
}

///|
/// tan
fn step_357() -> Unit raise {
  let t2668 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_DIV"), thm_store.get("CX_TAN"), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), thm_store.get("ctan")]))
  thm_store.set("tan", @tactics.prove(@term_syntax.parse_term("∀ x : Real, tan(x) == sin(x) / cos(x)"), t2668))
}

///|
/// TAN_0
fn step_358() -> Unit raise {
  let t2669 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_TAN"), thm_store.get("CTAN_0")]))
  thm_store.set("TAN_0", @tactics.prove(@term_syntax.parse_term("tan(real_of_num(0)) == real_of_num(0)"), t2669))
}

///|
/// TAN_PI
fn step_359() -> Unit raise {
  let t2670 = @simp.rewrite_tac(@list.List([thm_store.get("tan"), thm_store.get("SIN_PI"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  thm_store.set("TAN_PI", @tactics.prove(@term_syntax.parse_term("tan(pi) == real_of_num(0)"), t2670))
}

///|
/// TAN_NPI
fn step_360() -> Unit raise {
  let t2671 = @simp.rewrite_tac(@list.List([thm_store.get("tan"), thm_store.get("SIN_NPI"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  thm_store.set("TAN_NPI", @tactics.prove(@term_syntax.parse_term("∀ n : Num, tan(real_of_num(n) * pi) == real_of_num(0)"), t2671))
}

///|
/// TAN_NEG
fn step_361() -> Unit raise {
  let t2672 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_TAN"), @complexes.thm("CX_NEG"), thm_store.get("CTAN_NEG")]))
  thm_store.set("TAN_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, tan(-x) == -tan(x)"), t2672))
}

///|
/// TAN_PERIODIC_PI
fn step_362() -> Unit raise {
  let t2673 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), @real.thm("REAL_INV_NEG"), @calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t2674 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("tan"), thm_store.get("SIN_PERIODIC_PI"), thm_store.get("COS_PERIODIC_PI"), @realax.thm("real_div")])), t2673)
  thm_store.set("TAN_PERIODIC_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, tan(x + pi) == tan(x)"), t2674))
}

///|
/// TAN_PERIODIC_NPI
fn step_363() -> Unit raise {
  let t2677 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_ADD_ASSOC"), thm_store.get("TAN_PERIODIC_PI")]))
  let t2676 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @real.thm("REAL_ADD_RDISTRIB"), @realax.thm("REAL_MUL_LID")]))
  let t2675 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t2678 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t2675), t2676), t2677)
  thm_store.set("TAN_PERIODIC_NPI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, tan(x + real_of_num(n) * pi) == tan(x)"), t2678))
}

///|
/// TAN_ADD
fn step_364() -> Unit raise {
  let t2679 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_TAN"), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), thm_store.get("CTAN_ADD"), @complexes.thm("CX_DIV"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL")]))
  thm_store.set("TAN_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(cos(x) == real_of_num(0)) && !(cos(y) == real_of_num(0)) && !(cos(x + y) == real_of_num(0)) → tan(x + y) == (tan(x) + tan(y)) / (real_of_num(1) - tan(x) * tan(y))"), t2679))
}

///|
/// TAN_SUB
fn step_365() -> Unit raise {
  let t2680 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_TAN"), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_ADD"), thm_store.get("CTAN_SUB"), @complexes.thm("CX_DIV"), @complexes.thm("CX_ADD"), @complexes.thm("CX_SUB"), @complexes.thm("CX_MUL")]))
  thm_store.set("TAN_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(cos(x) == real_of_num(0)) && !(cos(y) == real_of_num(0)) && !(cos(x - y) == real_of_num(0)) → tan(x - y) == (tan(x) - tan(y)) / (real_of_num(1) + tan(x) * tan(y))"), t2680))
}

///|
/// TAN_DOUBLE
fn step_366() -> Unit raise {
  let t2681 = @simp.rewrite_tac(@list.List([thm_store.get("CTAN_DOUBLE")]))
  let t2682 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_DIV"), @complexes.thm("CX_MUL"), @complexes.thm("CX_SUB"), @complexes.thm("CX_POW"), thm_store.get("CX_TAN")])), t2681)
  thm_store.set("TAN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, tan(real_of_num(2) * x) == real_of_num(2) * tan(x) / (real_of_num(1) - pow(tan(x), 2))"), t2682))
}

///|
/// COT_DOUBLE
fn step_367() -> Unit raise {
  let t2683 = @simp.rewrite_tac(@list.List([thm_store.get("CCOT_DOUBLE")]))
  let t2684 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), @complexes.thm("CX_INV"), @complexes.thm("CX_DIV"), @complexes.thm("CX_MUL"), @complexes.thm("CX_SUB"), @complexes.thm("CX_POW"), thm_store.get("CX_TAN")])), t2683)
  thm_store.set("COT_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Real, inv(tan(real_of_num(2) * z)) == (inv(tan(z)) - tan(z)) / real_of_num(2)"), t2684))
}

///|
/// TAN_COT_DOUBLE
fn step_368() -> Unit raise {
  let t2685 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2686 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div"), thm_store.get("COT_DOUBLE")])), t2685)
  thm_store.set("TAN_COT_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ z : Real, tan(z) == real_of_num(1) / tan(z) - real_of_num(2) / tan(real_of_num(2) * z)"), t2686))
}

///|
/// REAL_ADD_TAN
fn step_369() -> Unit raise {
  let t2687 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_ADD_CTAN")]))
  let t2688 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_TAN"), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_MUL"), @complexes.thm("CX_ADD"), @complexes.thm("CX_DIV")])), t2687)
  thm_store.set("REAL_ADD_TAN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(cos(x) == real_of_num(0)) && !(cos(y) == real_of_num(0)) → tan(x) + tan(y) == sin(x + y) / (cos(x) * cos(y))"), t2688))
}

///|
/// REAL_SUB_TAN
fn step_370() -> Unit raise {
  let t2689 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_SUB_CTAN")]))
  let t2690 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ")), thm_store.get("CX_TAN"), thm_store.get("CX_SIN"), thm_store.get("CX_COS"), @complexes.thm("CX_MUL"), @complexes.thm("CX_SUB"), @complexes.thm("CX_DIV")])), t2689)
  thm_store.set("REAL_SUB_TAN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(cos(x) == real_of_num(0)) && !(cos(y) == real_of_num(0)) → tan(x) - tan(y) == sin(x - y) / (cos(x) * cos(y))"), t2690))
}

///|
/// TAN_PI4
fn step_371() -> Unit raise {
  let t2698 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@floor.thm("REAL_ABS_INTEGER_LEMMA")))
  let t2700 = @tactics.disch_then(fn(x2699 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t2698(x2699))
  })
  let t2694 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t2693 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t2692 = @simp.rewrite_tac(@list.List([thm_store.get("COS_EQ_0"), thm_store.get("PI_NZ"), @calc_rat.real_field(@term_syntax.parse_term("((p : Real) / real_of_num(4) == ((n : Real) + real_of_num(1) / real_of_num(2)) * p) == (p == real_of_num(0) || n == -real_of_num(1) / real_of_num(4))"))]))
  let t2691 = @tactics.match_mp_tac(@real.thm("REAL_DIV_REFL"))
  let t2701 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("tan"), thm_store.get("SIN_COS"), @calc_rat.real_arith(@term_syntax.parse_term("(p : Real) / real_of_num(2) - p / real_of_num(4) == p / real_of_num(4)"))])), t2691), t2692), t2693), t2694), t2700), @calc_rat.real_arith_tac)
  thm_store.set("TAN_PI4", @tactics.prove(@term_syntax.parse_term("tan(pi / real_of_num(4)) == real_of_num(1)"), t2701))
}

///|
/// TAN_POS_PI2
fn step_372() -> Unit raise {
  let t2704 = @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))
  let t2705 = @list.List([@tactics.match_mp_tac(thm_store.get("SIN_POS_PI")), t2704])
  let t2703 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2702 = @simp.rewrite_tac(@list.List([thm_store.get("tan")]))
  let t2706 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2702), t2703), @tactics.conj_tac), t2705), @calc_rat.asm_real_arith_tac)
  thm_store.set("TAN_POS_PI2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x && x < pi / real_of_num(2) → real_of_num(0) < tan(x)"), t2706))
}

///|
/// TAN_POS_PI2_LE
fn step_373() -> Unit raise {
  let t2707 = @meson.meson_tac(@list.List([thm_store.get("TAN_0"), thm_store.get("TAN_POS_PI2")]))
  let t2708 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t2707)
  thm_store.set("TAN_POS_PI2_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x < pi / real_of_num(2) → real_of_num(0) <= tan(x)"), t2708))
}

///|
/// COS_TAN
fn step_374() -> Unit raise {
  let t2718 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_CIRCLE"), thm_store.get("COS_POS_PI"), @real.thm("REAL_BOUNDS_LT"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_LT_MUL")]))
  let t2719 = @tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(real_of_num(1) + x == real_of_num(0))"))), t2718)
  let t2717 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_CIRCLE"), thm_store.get("COS_POS_PI"), @real.thm("REAL_BOUNDS_LT")]))
  let t2716 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("pow((s : Real), 2) + pow((c : Real), 2) == real_of_num(1) && real_of_num(0) < c → pow(c, 2) * (real_of_num(1) + pow(s / c, 2)) == real_of_num(1)")))
  let t2720 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("tan")])), t2716), t2717), t2719])
  let t2715 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t2714 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("tan((x : Real))"), @realarith.thm("REAL_LE_SQUARE"))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2713 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + pow(tan((x : Real)), 2)"), x2710 => @tactics.assume_tac(x2710))
  let t2709 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("pow(sqrt((s : Real)), 2) == s && pow((c : Real), 2) * s == real_of_num(1) && !(real_of_num(1) + c * sqrt(s) == real_of_num(0)) → c == real_of_num(1) / sqrt(s)")))
  let t2721 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2709), t2713), t2714), t2715), @tactics.conj_tac), t2720)
  thm_store.set("COS_TAN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi / real_of_num(2) → cos(x) == real_of_num(1) / sqrt(real_of_num(1) + pow(tan(x), 2))"), t2721))
}

///|
/// SIN_TAN
fn step_375() -> Unit raise {
  let t2724 = @simp.asm_simp_tac(@list.List([thm_store.get("tan"), @real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("COS_POS_PI"), @real.thm("REAL_BOUNDS_LT")]))
  let t2723 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("COS_TAN"))]))
  let t2722 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) == a * (real_of_num(1) / b)"))]))
  let t2725 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2722), t2723), t2724)
  thm_store.set("SIN_TAN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi / real_of_num(2) → sin(x) == tan(x) / sqrt(real_of_num(1) + pow(tan(x), 2))"), t2725))
}

///|
/// SIN_MONO_LT
fn step_376() -> Unit raise {
  let t2729 = @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))
  let t2730 = @list.List([@tactics.match_mp_tac(thm_store.get("SIN_POS_PI")), t2729])
  let t2728 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2727 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_SUB_SIN"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(2) * (x : Real)) == (real_of_num(0) < x)"))]))
  let t2726 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_SUB_LT"))]))
  let t2731 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2726), t2727), t2728), @tactics.conj_tac), t2730), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) <= x && x < y && y <= pi / real_of_num(2) → sin(x) < sin(y)"), t2731))
}

///|
/// SIN_MONO_LE
fn step_377() -> Unit raise {
  let t2732 = @meson.meson_tac(@list.List([thm_store.get("SIN_MONO_LT"), @realarith.thm("REAL_LE_LT")]))
  thm_store.set("SIN_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) <= x && x <= y && y <= pi / real_of_num(2) → sin(x) <= sin(y)"), t2732))
}

///|
/// SIN_MONO_LT_EQ
fn step_378() -> Unit raise {
  let t2733 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("SIN_MONO_LT"), thm_store.get("SIN_MONO_LE")]))
  thm_store.set("SIN_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) <= x && x <= pi / real_of_num(2) && -(pi / real_of_num(2)) <= y && y <= pi / real_of_num(2) → (sin(x) < sin(y)) == (x < y)"), t2733))
}

///|
/// SIN_MONO_LE_EQ
fn step_379() -> Unit raise {
  let t2734 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("SIN_MONO_LT"), thm_store.get("SIN_MONO_LE")]))
  thm_store.set("SIN_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) <= x && x <= pi / real_of_num(2) && -(pi / real_of_num(2)) <= y && y <= pi / real_of_num(2) → (sin(x) <= sin(y)) == (x <= y)"), t2734))
}

///|
/// SIN_INJ_PI
fn step_380() -> Unit raise {
  let t2735 = @meson.meson_tac(@list.List([thm_store.get("SIN_MONO_LE_EQ")]))
  let t2736 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))])), t2735)
  thm_store.set("SIN_INJ_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) <= x && x <= pi / real_of_num(2) && -(pi / real_of_num(2)) <= y && y <= pi / real_of_num(2) && sin(x) == sin(y) → x == y"), t2736))
}

///|
/// COS_MONO_LT
fn step_381() -> Unit raise {
  let t2740 = @tactics.match_mp_tac(thm_store.get("SIN_POS_PI"))
  let t2739 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2738 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_SUB_COS"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(2) * (x : Real)) == (real_of_num(0) < x)"))]))
  let t2737 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_SUB_LT"))]))
  let t2741 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2737), t2738), t2739), @tactics.conj_tac), t2740), @calc_rat.asm_real_arith_tac)
  thm_store.set("COS_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x < y && y <= pi → cos(y) < cos(x)"), t2741))
}

///|
/// COS_MONO_LE
fn step_382() -> Unit raise {
  let t2742 = @meson.meson_tac(@list.List([thm_store.get("COS_MONO_LT"), @realarith.thm("REAL_LE_LT")]))
  thm_store.set("COS_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x <= y && y <= pi → cos(y) <= cos(x)"), t2742))
}

///|
/// COS_MONO_LT_EQ
fn step_383() -> Unit raise {
  let t2743 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("COS_MONO_LT"), thm_store.get("COS_MONO_LE")]))
  thm_store.set("COS_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x <= pi && real_of_num(0) <= y && y <= pi → (cos(x) < cos(y)) == (y < x)"), t2743))
}

///|
/// COS_MONO_LE_EQ
fn step_384() -> Unit raise {
  let t2744 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("COS_MONO_LT"), thm_store.get("COS_MONO_LE")]))
  thm_store.set("COS_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x <= pi && real_of_num(0) <= y && y <= pi → (cos(x) <= cos(y)) == (y <= x)"), t2744))
}

///|
/// COS_INJ_PI
fn step_385() -> Unit raise {
  let t2745 = @meson.meson_tac(@list.List([thm_store.get("COS_MONO_LE_EQ")]))
  let t2746 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))])), t2745)
  thm_store.set("COS_INJ_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x <= pi && real_of_num(0) <= y && y <= pi && cos(x) == cos(y) → x == y"), t2746))
}

///|
/// REAL_ABS_COS_MONO_LE_EQ
fn step_386() -> Unit raise {
  let t2757 = @tactics.match_mp_tac(thm_store.get("COS_MONO_LE_EQ"))
  let t2756 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs")]))
  let t2755 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2754 = @simp.rewrite_tac(@list.List([@real.thm("REAL_BOUNDS_LE")]))
  let t2752 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= cos((x : Real)) → abs(cos(x)) == cos(x)"))
  let t2753 = @simp.simp_tac(@list.List([@simp.rewrite_rule(@list.List([@real.thm("REAL_BOUNDS_LE")]))(thm_store.get("COS_POS_PI_LE")), t2752]))
  let t2751 = @term_syntax.parse_term("(y : Real)")
  let t2758 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x2747 : @kernel.Term) -> @tactics.Tactic raise {
    let t = x2747
    let t2750 = @tactics.x_gen_tac(t)
    let t2749 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG"), thm_store.get("COS_NEG")]))
    @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([@realarith.thm("REAL_LE_NEGTOTAL")]), @term_syntax.parse_term("(∀ x : Real, (P : (Real) -> Bool)(-x) == P(x)) && (∀ x : Real, real_of_num(0) <= x → P(x)) → (∀ x : Real, P(x))"))), t2749), t2750), @tactics.disch_tac)
  }, @list.List([@term_syntax.parse_term("(x : Real)"), t2751])), t2753), t2754), t2755), t2756), t2757), @calc_rat.asm_real_arith_tac)
  thm_store.set("REAL_ABS_COS_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x) <= pi / real_of_num(2) && abs(y) <= pi / real_of_num(2) → (abs(cos(x)) <= abs(cos(y))) == (abs(y) <= abs(x))"), t2758))
}

///|
/// TAN_MONO_LT
fn step_387() -> Unit raise {
  let t2764 = @tactics.match_mp_tac(thm_store.get("SIN_POS_PI"))
  let t2763 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL")]))
  let t2762 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2765 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ"), thm_store.get("REAL_SUB_TAN")])), t2762), t2763), t2764)
  let t2766 = @list.List([@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))), t2765])
  let t2761 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < cos((x : Real)) && real_of_num(0) < cos((y : Real))"), @tactics.strip_assume_tac)
  let t2760 = @simp.gen_rewrite_tac(fn(x2759 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2759
  }, @list.List([@equal.gsym(@realarith.thm("REAL_SUB_LT"))]))
  let t2767 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2760), t2761), t2766), @calc_rat.asm_real_arith_tac)
  thm_store.set("TAN_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) < x && x < y && y < pi / real_of_num(2) → tan(x) < tan(y)"), t2767))
}

///|
/// TAN_MONO_LE
fn step_388() -> Unit raise {
  let t2768 = @meson.meson_tac(@list.List([thm_store.get("TAN_MONO_LT")]))
  let t2769 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t2768)
  thm_store.set("TAN_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) < x && x <= y && y < pi / real_of_num(2) → tan(x) <= tan(y)"), t2769))
}

///|
/// TAN_MONO_LT_EQ
fn step_389() -> Unit raise {
  let t2770 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("TAN_MONO_LT"), thm_store.get("TAN_MONO_LE")]))
  thm_store.set("TAN_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) < x && x < pi / real_of_num(2) && -(pi / real_of_num(2)) < y && y < pi / real_of_num(2) → (tan(x) < tan(y)) == (x < y)"), t2770))
}

///|
/// TAN_MONO_LE_EQ
fn step_390() -> Unit raise {
  let t2771 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("TAN_MONO_LT"), thm_store.get("TAN_MONO_LE")]))
  thm_store.set("TAN_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -(pi / real_of_num(2)) < x && x < pi / real_of_num(2) && -(pi / real_of_num(2)) < y && y < pi / real_of_num(2) → (tan(x) <= tan(y)) == (x <= y)"), t2771))
}

///|
/// TAN_BOUND_PI2
fn step_391() -> Unit raise {
  let t2779 = @tactics.pop_assum(x2776 => @tactics.mp_tac(x2776))
  let t2775 = @tactics.match_mp_tac(thm_store.get("TAN_MONO_LT"))
  let t2773 = @calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) < (a : Real)) == (-a < x && x < a)"))
  let t2774 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("TAN_NEG")), t2773]))
  let t2772 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("TAN_PI4"))]))
  let t2780 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2772), t2774), @tactics.conj_tac), t2775), t2779), @calc_rat.real_arith_tac)
  thm_store.set("TAN_BOUND_PI2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi / real_of_num(4) → abs(tan(x)) < real_of_num(1)"), t2780))
}

///|
/// TAN_COT
fn step_392() -> Unit raise {
  let t2781 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("tan"), thm_store.get("SIN_SUB"), thm_store.get("COS_SUB"), thm_store.get("SIN_PI2"), thm_store.get("COS_PI2"), @real.thm("REAL_INV_DIV")])), @tactics.gen_tac), @tactics.binop_tac), @calc_rat.real_arith_tac)
  thm_store.set("TAN_COT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, tan(pi / real_of_num(2) - x) == inv(tan(x))"), t2781))
}

///|
/// REAL_ABS_SIN_BOUND_LT
fn step_393() -> Unit raise {
  let t2804 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2803 = @tactics.match_mp_tac(@real.thm("REAL_POW_MONO_INV"))
  let t2802 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT")]))
  let t2800 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) && x <= (y : Real) → x / real_of_num(24) < y / real_of_num(6)")))
  let t2801 = @list.List([@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (y : Real) && (x : Real) <= pow(y, 1) → x / real_of_num(6) < y"))), t2800])
  let t2799 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t2798 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (x : Real) && (e : Real) < a → abs((s : Real) - (x + -real_of_num(1) * a)) <= e → abs(s) < x")))
  let t2791 = @equal.gsym(@complexes.thm("CX_ADD"))
  let t2792 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t2793 = @equal.gsym(@complexes.thm("CX_DIV"))
  let t2794 = @equal.gsym(@complexes.thm("CX_POW"))
  let t2795 = @equal.gsym(@complexes.thm("CX_NEG"))
  let t2796 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t2797 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_SIN")), t2796, t2795, t2794, t2793, t2792, t2791, @realax.thm("REAL_MUL_LID"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t2790 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), thm_store.get("REAL_EXP_0"), @complexes.thm("COMPLEX_POW_1"), @complexes.thm("complex_pow"), @complexes.thm("COMPLEX_DIV_1")]))
  let t2789 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2788 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @vectors.thm("VSUM_CLAUSES_NUMSEG"), @complexes.thm("IM_CX")]))
  let t2786 = @term_syntax.parse_term("Cx((x : Real))")
  let t2787 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("1"), t2786]), thm_store.get("TAYLOR_CSIN")))
  let t2785 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_BOUND")]))
  let t2784 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((s : Real)) <= real_of_num(1) && ((x : Real) <= real_of_num(1) → abs(s) < x) → abs(s) < x")))
  let t2783 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (x : Real) → a < abs(x)")))
  let t2782 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2805 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([thm_store.get("SIN_NEG"), @calc_int.thm("REAL_ABS_NEG"), @real.thm("REAL_LT_NEGTOTAL")]), @term_syntax.parse_term("(∀ x : Real, real_of_num(0) < x → abs(sin(x)) < abs(x)) → (∀ x : Real, !(x == real_of_num(0)) → abs(sin(x)) < abs(x))"))), t2782), t2783), t2784), t2785), @tactics.disch_tac), t2787), t2788), t2789), t2790), t2797), t2798), t2799), @tactics.conj_tac), t2801), t2802), t2803), t2804), @calc_rat.asm_real_arith_tac)
  thm_store.set("REAL_ABS_SIN_BOUND_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → abs(sin(x)) < abs(x)"), t2805))
}

///|
/// REAL_ABS_SIN_BOUND_LE
fn step_394() -> Unit raise {
  let t2806 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_ABS_SIN_BOUND_LT"), @realarith.thm("REAL_LT_IMP_LE"), thm_store.get("SIN_0"), @realax.thm("REAL_LE_REFL")]))
  let t2807 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))), t2806)
  thm_store.set("REAL_ABS_SIN_BOUND_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(sin(x)) <= abs(x)"), t2807))
}

///|
/// SIN_PI6_STRADDLE
fn step_395() -> Unit raise {
  let t2839 = @simp.simp_tac(@list.List([thm_store.get("SIN_PI"), @realarith.thm("REAL_LT_REFL"), thm_store.get("PI_POS"), @realarith.thm("REAL_NOT_LT")]))
  let t2836 = @term_syntax.parse_term("pi")
  let t2840 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2838 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x2837 : @kernel.Thm) => @bool.spec(t2836, x2837))(x2838))
  }), t2839), @calc_rat.asm_real_arith_tac)
  let t2832 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2831 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT2"), @calc_num.thm("ARITH_EQ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t2830 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num(7) / real_of_num(5), 2)"))
  let t2829 = @tactics.match_mp_tac(@realarith.thm("REAL_LT_TRANS"))
  let t2828 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ")]))
  let t2827 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) + pow((x : Real), 3) / real_of_num(2) < x) == (x * pow(x, 2) < x * real_of_num(2))"))]))
  let t2826 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t2825 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(e : Real) + (d : Real) < (a : Real) → abs((s : Real) - a) <= d → e < s")))
  let t2824 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM"), thm_store.get("REAL_EXP_0")]))
  let t2822 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t2823 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID"), @equal.gsym(thm_store.get("CX_SIN")), t2822]))
  let t2821 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_DIV_1"), @complexes.thm("COMPLEX_POW_1"), @complexes.thm("complex_pow")]))
  let t2820 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2819 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_SING_NUMSEG")]))
  let t2817 = @term_syntax.parse_term("Cx((x : Real))")
  let t2818 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("0"), t2817]), thm_store.get("TAYLOR_CSIN")))
  let t2841 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2818), t2819), t2820), t2821), t2823), t2824), t2825), t2826), t2827), t2828), t2829), t2830), t2831), t2832), t2840])
  let t2816 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x && x < real_of_num(7) / real_of_num(5) → real_of_num(0) < sin(x)"), x2813 => @tactics.mp_tac(x2813))
  let t2812 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_PI6")]))
  let t2810 = @term_syntax.parse_term("pi / real_of_num(6)")
  let t2811 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real) / real_of_num(6)"), t2810]), thm_store.get("SIN_MONO_LE_EQ")))
  let t2808 = @term_syntax.parse_term("(b : Real) / real_of_num(6)")
  let t2809 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("pi / real_of_num(6)"), t2808]), thm_store.get("SIN_MONO_LE_EQ")))
  let t2842 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t2809), t2811), t2812), t2816), t2841)
  thm_store.set("SIN_PI6_STRADDLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) <= a && a <= b && b <= real_of_num(4) && sin(a / real_of_num(6)) <= real_of_num(1) / real_of_num(2) && real_of_num(1) / real_of_num(2) <= sin(b / real_of_num(6)) → a <= pi && pi <= b"), t2842))
}

///|
/// PI_APPROX_32
fn step_396() -> Unit raise {
  let t2863 = @tactics.conv_tac(@equal.once_depth_conv(@misc.horner_sum_conv))
  let t2862 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t2861 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2860 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t2859 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @equal.gsym(@real.thm("REAL_POW_MUL")), @realax.thm("real_div")]))
  let t2858 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @real.thm("REAL_POW_1"), @equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t2857 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2856 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2855 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX"), @calc_int.thm("REAL_ABS_NUM"), thm_store.get("REAL_EXP_0")]))
  let t2849 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t2850 = @equal.gsym(thm_store.get("CX_SIN"))
  let t2851 = @equal.gsym(@complexes.thm("CX_NEG"))
  let t2852 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t2853 = @equal.gsym(@complexes.thm("CX_DIV"))
  let t2854 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @equal.gsym(@complexes.thm("CX_POW")), t2853, t2852, t2851, @complexes.thm("VSUM_CX"), @iterate.thm("FINITE_NUMSEG"), t2850, t2849]))
  let t2846 = @term_syntax.parse_term("Cx(real_of_num(6746518853) / real_of_num(12884901888))")
  let t2847 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("5"), t2846]), thm_store.get("TAYLOR_CSIN")))
  let t2845 = @term_syntax.parse_term("Cx(real_of_num(1686629713) / real_of_num(3221225472))")
  let t2848 = @list.List([@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("5"), t2845]), thm_store.get("TAYLOR_CSIN"))), t2847])
  let t2844 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2843 = @tactics.match_mp_tac(thm_store.get("SIN_PI6_STRADDLE"))
  let t2864 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real) - (a : Real)) <= (e : Real)) == (a - e <= x && x <= a + e)"))])), t2843), t2844), @tactics.conj_tac), t2848), t2854), t2855), t2856), t2857), t2858), t2859), t2860), t2861), t2862), t2863), @calc_rat.real_arith_tac)
  thm_store.set("PI_APPROX_32", @tactics.prove(@term_syntax.parse_term("abs(pi - real_of_num(13493037705) / real_of_num(4294967296)) <= inv(pow(real_of_num(2), 32))"), t2864))
}

///|
/// PI2_BOUNDS
fn step_397() -> Unit raise {
  let t2865 = @tactics.then_tac(@tactics.mp_tac(thm_store.get("PI_APPROX_32")), @calc_rat.real_arith_tac)
  thm_store.set("PI2_BOUNDS", @tactics.prove(@term_syntax.parse_term("real_of_num(0) < pi / real_of_num(2) && pi / real_of_num(2) < real_of_num(2)"), t2865))
}

///|
/// clog
fn step_398() -> Unit raise {
  thm_store.set("clog", @pair.new_definition(@term_syntax.parse_term("(clog : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == select((w : Cart[Real, 2]) => cexp(w) == z && -pi < Im(w) && Im(w) <= pi)")))
}

///|
/// EXISTS_COMPLEX'
fn step_399() -> Unit raise {
  let t2866 = @meson.meson_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("COMPLEX")]))
  thm_store.set("EXISTS_COMPLEX'", @tactics.prove(@term_syntax.parse_term("∀ P : (Real, Real) -> Bool, (∃ z : Cart[Real, 2], P(Re(z), Im(z))) == (∃ x : Real, ∃ y : Real, P(x, y))"), t2866))
}

///|
/// CLOG_WORKS
fn step_400() -> Unit raise {
  let t2882 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), @complexes.thm("COMPLEX_NORM_NZ"), @complexes.thm("COMPLEX_DIV_LMUL"), @complexes.thm("COMPLEX_NORM_ZERO"), @complexes.thm("CX_INJ")]))
  let t2881 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x2880 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst_all_tac(@equal.sym(x2880))
  }))
  let t2876 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM"), thm_store.get("CEXP_COMPLEX")]))
  let t2875 = @tactics.exists_tac(@term_syntax.parse_term("complex((log(norm((z : Cart[Real, 2]))), (y : Real)))"))
  let t2874 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(y : Real)"))(@tactics.strip_assume_tac))
  let t2873 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("SINCOS_PRINCIPAL_VALUE")))
  let t2872 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Real)"))(@tactics.strip_assume_tac))
  let t2870 = @simp.asm_simp_tac(@list.List([@vectors.thm("REAL_ABS_NORM"), @real.thm("REAL_DIV_REFL"), @complexes.thm("COMPLEX_NORM_ZERO")]))
  let t2871 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX")])), t2870), @tactics.all_tac])
  let t2869 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2]) / Cx(norm(z))"), thm_store.get("COMPLEX_UNIMODULAR_POLAR")))
  let t2868 = @tactics.conv_tac(@class.select_conv)
  let t2867 = @simp.rewrite_tac(@list.List([thm_store.get("clog")]))
  let t2883 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t2867), t2868), t2869), @tactics.ants_tac), t2871), t2872), t2873), t2874), t2875), t2876), t2881), t2882)
  thm_store.set("CLOG_WORKS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → cexp(clog(z)) == z && -pi < Im(clog(z)) && Im(clog(z)) <= pi"), t2883))
}

///|
/// CEXP_CLOG
fn step_401() -> Unit raise {
  let t2884 = @simp.simp_tac(@list.List([thm_store.get("CLOG_WORKS")]))
  thm_store.set("CEXP_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → cexp(clog(z)) == z"), t2884))
}

///|
/// CLOG_CEXP
fn step_402() -> Unit raise {
  let t2909 = @meson.asm_meson_tac(@list.List([@floor.thm("REAL_ABS_INTEGER_LEMMA"), @realarith.thm("REAL_NOT_LT")]))
  let t2908 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_LT_RMUL_EQ"), thm_store.get("PI_POS"), thm_store.get("REAL_ABS_PI")]))
  let t2907 = @tactics.subgoal_then(@term_syntax.parse_term("abs((n : Real) * pi) < real_of_num(1) * pi"), x2904 => @tactics.mp_tac(x2904))
  let t2903 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_RID"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t2902 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO")]))
  let t2901 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Real) == real_of_num(0)"))
  let t2900 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2899 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t2897 = @tactics.conjuncts_then2(x2891 => @tactics.assume_tac(x2891), x2894 => @tactics.subst1_tac(x2894))
  let t2898 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(t2897))
  let t2890 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t2889 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EQ")]))
  let t2888 = @simp.asm_simp_tac(@list.List([]))
  let t2887 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t2886 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t2885 = @simp.rewrite_tac(@list.List([thm_store.get("clog")]))
  let t2910 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2885), t2886), t2887), @tactics.eq_tac), t2888), t2889), t2890), t2898), t2899), t2900), t2901), t2902), t2903), t2907), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2908), t2909)
  thm_store.set("CLOG_CEXP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], -pi < Im(z) && Im(z) <= pi → clog(cexp(z)) == z"), t2910))
}

///|
/// CLOG_EQ
fn step_403() -> Unit raise {
  let t2911 = @meson.meson_tac(@list.List([thm_store.get("CEXP_CLOG")]))
  thm_store.set("CLOG_EQ", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → (clog(w) == clog(z)) == (w == z)"), t2911))
}

///|
/// CLOG_UNIQUE
fn step_404() -> Unit raise {
  let t2912 = @meson.meson_tac(@list.List([thm_store.get("CLOG_CEXP")]))
  thm_store.set("CLOG_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], -pi < Im(z) && Im(z) <= pi && cexp(z) == w → clog(w) == z"), t2912))
}

///|
/// RE_CLOG
fn step_405() -> Unit raise {
  let t2928 = @simp.rewrite_tac(@list.List([thm_store.get("LOG_EXP")]))
  let t2927 = @tactics.disch_then(fn(x2926 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x2926))
  })
  let t2922 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP")]))
  let t2919 = @drule.match_mp(thm_store.get("CEXP_CLOG"))
  let t2916 = @term_syntax.parse_term("(norm : (Cart[Real, 2]) -> Real)")
  let t2921 = @tactics.first_x_assum(fn(x2920 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2918 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x2917 : @kernel.Thm) => @equal.ap_term(t2916, x2917))(x2918))
    })(t2919(x2920))
  })
  let t2929 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2921), t2922), t2927), t2928)
  thm_store.set("RE_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → Re(clog(z)) == log(norm(z))"), t2929))
}

///|
/// EXISTS_COMPLEX_ROOT
fn step_406() -> Unit raise {
  let t2933 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_DIV_LMUL"), @complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), thm_store.get("CEXP_CLOG")]))
  let t2932 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N"))]))
  let t2934 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("cexp(clog((a : Cart[Real, 2])) / Cx(real_of_num((n : Num))))")), t2932), t2933)
  let t2931 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_ZERO")]))
  let t2935 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("Cx(real_of_num(0))")), t2931), t2934])
  let t2930 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t2936 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2930), t2935)
  thm_store.set("EXISTS_COMPLEX_ROOT", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ n : Num, !(n == 0) → (∃ z : Cart[Real, 2], pow(z, n) == a)"), t2936))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CLOG
fn step_407() -> Unit raise {
  let t2974 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP"), thm_store.get("CEXP_CLOG")]))
  let t2973 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Re(clog((z : Cart[Real, 2])))"), thm_store.get("REAL_EXP_POS_LT")))
  let t2972 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("IM_NEG"), @complexes.thm("IM_CX"), @complexes.thm("RE_NEG"), @complexes.thm("RE_CX")]))
  let t2971 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_RID"), @complexes.thm("CX_NEG"), @complexes.thm("COMPLEX_MUL_RNEG")]))
  let t2970 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EULER"), thm_store.get("COS_PI"), thm_store.get("SIN_PI"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t2969 = @tactics.disch_then(fn(x2956 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2956
    let t2968 = @tactics.assume_tac(th)
    let t2967 = @tactics.pop_assum(x2964 => @tactics.mp_tac(x2964))
    let t2962 = @drule.match_mp(thm_store.get("CEXP_CLOG"))
    @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x2963 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x2961 : @kernel.Thm) -> @tactics.Tactic raise {
        @tactics.subst_all_tac(@equal.sym(x2961))
      })(t2962(x2963))
    }), t2967), t2968)
  })
  let t2975 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @realarith.thm("REAL_LT_LE")])), t2969), t2970), t2971), t2972), t2973), @calc_rat.real_arith_tac)
  let t2976 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS")]))
  let t2955 = @simp.rewrite_tac(@list.List([@canal.thm("OPEN_HALFSPACE_IM_LT"), @canal.thm("OPEN_HALFSPACE_IM_GT")]))
  let t2954 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) < (w : Real)) == (w > -x)"))]))
  let t2953 = @tactics.match_mp_tac(@topology.thm("OPEN_INTER"))
  let t2977 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (p : (_) -> Bool)(x) && (q : (_) -> Bool)(x)} == INTER({(x : _) | p(x)}, {(x : _) | q(x)})"))])), t2953), t2954), t2955), t2976, t2975, t2974])
  let t2952 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2951 = @simp.asm_simp_tac(@list.List([thm_store.get("CONTINUOUS_ON_CEXP"), thm_store.get("CEXP_CLOG"), thm_store.get("CLOG_CEXP"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t2949 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t2948 = @tactics.pop_assum(x2945 => @tactics.mp_tac(x2945))
  let t2950 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(x2942 => @tactics.subst_all_tac(x2942)), t2948), t2949), @tactics.all_tac])
  let t2941 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t2940 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2939 = @tactics.exists_tac(@term_syntax.parse_term("{(w : Cart[Real, 2]) | -pi < Im(w) && Im(w) < pi}"))
  let t2938 = @tactics.exists_tac(@term_syntax.parse_term("cexp"))
  let t2937 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_INVERSE_STRONG_X"))
  let t2978 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2937), t2938), t2939), t2940), t2941), t2950), t2951), t2952), t2977)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → has_complex_derivative(clog, inv(z), at(z))"), t2978))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CLOG
fn step_408() -> Unit raise {
  let t2979 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CLOG")]))
  let t2980 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t2979)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → complex_differentiable(clog, at(z))"), t2980))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CLOG
fn step_409() -> Unit raise {
  let t2981 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CLOG")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CLOG", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → complex_differentiable(clog, within(at(z), s))"), t2981))
}

///|
/// Multivariate/transcendentals.ml:3642
fn step_410() -> Unit raise {
  let t2982 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CLOG"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t2982)))
}

///|
/// CONTINUOUS_AT_CLOG
fn step_411() -> Unit raise {
  let t2983 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CLOG"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → continuous(clog, at(z))"), t2983))
}

///|
/// CONTINUOUS_WITHIN_CLOG
fn step_412() -> Unit raise {
  let t2984 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CLOG")]))
  thm_store.set("CONTINUOUS_WITHIN_CLOG", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → continuous(clog, within(at(z), s))"), t2984))
}

///|
/// CONTINUOUS_ON_CLOG
fn step_413() -> Unit raise {
  let t2985 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CLOG")]))
  thm_store.set("CONTINUOUS_ON_CLOG", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → continuous_on(clog, s)"), t2985))
}

///|
/// HOLOMORPHIC_ON_CLOG
fn step_414() -> Unit raise {
  let t2986 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CLOG")]))
  let t2987 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t2986)
  thm_store.set("HOLOMORPHIC_ON_CLOG", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → holomorphic_on(clog, s)"), t2987))
}

///|
/// CX_LOG
fn step_415() -> Unit raise {
  let t3002 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t3001 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX")]))
  let t3000 = @tactics.match_mp_tac(thm_store.get("CLOG_CEXP"))
  let t2999 = @tactics.conv_tac(@equal.sym_conv)
  let t2998 = @simp.rewrite_tac(@list.List([thm_store.get("CX_EXP")]))
  let t2997 = @tactics.first_assum(fn(x2988 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2988
    @simp.gen_rewrite_tac(fn(x2996 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2990 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2991 = @equal.rand_conv(x2990)
        fn(x2992 : @kernel.Term) -> @kernel.Thm raise {
          s2991(x2992)
        }
      })((fn(x2993 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2994 = @equal.once_depth_conv(x2993)
        fn(x2995 : @kernel.Term) -> @kernel.Thm raise {
          s2994(x2995)
        }
      })(x2996))
    }, @list.List([@equal.sym(@drule.match_mp(thm_store.get("EXP_LOG"))(th))]))
  })
  let t3003 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2997), t2998), t2999), t3000), t3001), t3002), @calc_rat.real_arith_tac)
  thm_store.set("CX_LOG", @tactics.prove(@term_syntax.parse_term("∀ z : Real, real_of_num(0) < z → Cx(log(z)) == clog(Cx(z))"), t3003))
}

///|
/// RE_CLOG_POS_LT
fn step_416() -> Unit raise {
  let t3051 = @simp.rewrite_tac(@list.List([thm_store.get("COS_ADD"), thm_store.get("COS_SUB"), thm_store.get("COS_PI"), thm_store.get("SIN_PI")]))
  let t3050 = @tactics.repeat_tac(@tactics.pop_assum(x3047 => @tactics.mp_tac(x3047)))
  let t3043 = @drule.match_mp(thm_store.get("COS_POS_PI_LE"))
  let t3045 = @tactics.first_assum(fn(x3044 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3043(x3044))
  })
  let t3038 = @drule.match_mp(thm_store.get("COS_POS_PI"))
  let t3046 = @tactics.orelse_tac(@tactics.first_assum(fn(x3039 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3038(x3039))
  }), t3045)
  let t3034 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(x3031 => @tactics.assume_tac(x3031)))
  let t3028 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("-(p : Real) < (x : Real) && x <= p → -(p / real_of_num(2)) < x && x < p / real_of_num(2) || -(p / real_of_num(2)) <= p + x && p + x <= p / real_of_num(2) || -(p / real_of_num(2)) <= x - p && x - p <= p / real_of_num(2)")))
  let t3030 = @tactics.disch_then(fn(x3029 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3028(x3029))
  })
  let t3023 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3024 = @tactics.spec_tac(@term_syntax.parse_term("clog((z : Cart[Real, 2]))"), t3023)
  let t3022 = @simp.simp_tac(@list.List([thm_store.get("RE_CEXP"), @real.thm("REAL_LT_MUL_EQ"), thm_store.get("REAL_EXP_POS_LT")]))
  let t3021 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3009 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3009
    @simp.gen_rewrite_tac(fn(x3017 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3011 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3012 = @equal.rand_conv(x3011)
        fn(x3013 : @kernel.Term) -> @kernel.Thm raise {
          s3012(x3013)
        }
      })((fn(x3014 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3015 = @equal.once_depth_conv(x3014)
        fn(x3016 : @kernel.Term) -> @kernel.Thm raise {
          s3015(x3016)
        }
      })(x3017))
    }, @list.List([@equal.sym(th)]))
  }, x3018 => @tactics.mp_tac(x3018)))
  let t3007 = @drule.match_mp(thm_store.get("CLOG_WORKS"))
  let t3052 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3008 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3007(x3008))
  })), t3021), t3022), t3024), @tactics.gen_tac), t3030), t3034), t3046), t3050), t3051), @calc_rat.real_arith_tac)
  thm_store.set("RE_CLOG_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (abs(Im(clog(z))) < pi / real_of_num(2)) == (real_of_num(0) < Re(z))"), t3052))
}

///|
/// RE_CLOG_POS_LE
fn step_417() -> Unit raise {
  let t3100 = @simp.rewrite_tac(@list.List([thm_store.get("COS_ADD"), thm_store.get("COS_SUB"), thm_store.get("COS_PI"), thm_store.get("SIN_PI")]))
  let t3099 = @tactics.repeat_tac(@tactics.pop_assum(x3096 => @tactics.mp_tac(x3096)))
  let t3092 = @drule.match_mp(thm_store.get("COS_POS_PI_LE"))
  let t3094 = @tactics.first_assum(fn(x3093 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3092(x3093))
  })
  let t3087 = @drule.match_mp(thm_store.get("COS_POS_PI"))
  let t3095 = @tactics.orelse_tac(@tactics.first_assum(fn(x3088 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3087(x3088))
  }), t3094)
  let t3083 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(x3080 => @tactics.assume_tac(x3080)))
  let t3077 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("-(p : Real) < (x : Real) && x <= p → -(p / real_of_num(2)) <= x && x <= p / real_of_num(2) || -(p / real_of_num(2)) < p + x && p + x < p / real_of_num(2) || -(p / real_of_num(2)) < x - p && x - p < p / real_of_num(2)")))
  let t3079 = @tactics.disch_then(fn(x3078 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3077(x3078))
  })
  let t3072 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3073 = @tactics.spec_tac(@term_syntax.parse_term("clog((z : Cart[Real, 2]))"), t3072)
  let t3071 = @simp.simp_tac(@list.List([thm_store.get("RE_CEXP"), @real.thm("REAL_LE_MUL_EQ"), thm_store.get("REAL_EXP_POS_LT")]))
  let t3070 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3058 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3058
    @simp.gen_rewrite_tac(fn(x3066 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3060 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3061 = @equal.rand_conv(x3060)
        fn(x3062 : @kernel.Term) -> @kernel.Thm raise {
          s3061(x3062)
        }
      })((fn(x3063 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3064 = @equal.once_depth_conv(x3063)
        fn(x3065 : @kernel.Term) -> @kernel.Thm raise {
          s3064(x3065)
        }
      })(x3066))
    }, @list.List([@equal.sym(th)]))
  }, x3067 => @tactics.mp_tac(x3067)))
  let t3056 = @drule.match_mp(thm_store.get("CLOG_WORKS"))
  let t3101 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3057 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3056(x3057))
  })), t3070), t3071), t3073), @tactics.gen_tac), t3079), t3083), t3095), t3099), t3100), @calc_rat.real_arith_tac)
  thm_store.set("RE_CLOG_POS_LE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (abs(Im(clog(z))) <= pi / real_of_num(2)) == (real_of_num(0) <= Re(z))"), t3101))
}

///|
/// IM_CLOG_POS_LT
fn step_418() -> Unit raise {
  let t3149 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_ADD"), thm_store.get("SIN_SUB"), thm_store.get("COS_PI"), thm_store.get("SIN_PI")]))
  let t3148 = @tactics.repeat_tac(@tactics.pop_assum(x3145 => @tactics.mp_tac(x3145)))
  let t3141 = @drule.match_mp(thm_store.get("SIN_POS_PI_LE"))
  let t3143 = @tactics.first_assum(fn(x3142 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3141(x3142))
  })
  let t3136 = @drule.match_mp(thm_store.get("SIN_POS_PI"))
  let t3144 = @tactics.orelse_tac(@tactics.first_assum(fn(x3137 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3136(x3137))
  }), t3143)
  let t3132 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(x3129 => @tactics.assume_tac(x3129)))
  let t3126 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("-(p : Real) < (x : Real) && x <= p → real_of_num(0) < x && x < p || real_of_num(0) <= x + p && x + p <= p || real_of_num(0) <= x - p && x - p <= p")))
  let t3128 = @tactics.disch_then(fn(x3127 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3126(x3127))
  })
  let t3121 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3122 = @tactics.spec_tac(@term_syntax.parse_term("clog((z : Cart[Real, 2]))"), t3121)
  let t3120 = @simp.simp_tac(@list.List([thm_store.get("IM_CEXP"), @real.thm("REAL_LT_MUL_EQ"), thm_store.get("REAL_EXP_POS_LT")]))
  let t3119 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3107 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3107
    @simp.gen_rewrite_tac(fn(x3115 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3110 = @equal.rand_conv(x3109)
        fn(x3111 : @kernel.Term) -> @kernel.Thm raise {
          s3110(x3111)
        }
      })((fn(x3112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3113 = @equal.once_depth_conv(x3112)
        fn(x3114 : @kernel.Term) -> @kernel.Thm raise {
          s3113(x3114)
        }
      })(x3115))
    }, @list.List([@equal.sym(th)]))
  }, x3116 => @tactics.mp_tac(x3116)))
  let t3105 = @drule.match_mp(thm_store.get("CLOG_WORKS"))
  let t3150 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3106 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3105(x3106))
  })), t3119), t3120), t3122), @tactics.gen_tac), t3128), t3132), t3144), t3148), t3149), @calc_rat.real_arith_tac)
  thm_store.set("IM_CLOG_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (real_of_num(0) < Im(clog(z)) && Im(clog(z)) < pi) == (real_of_num(0) < Im(z))"), t3150))
}

///|
/// IM_CLOG_POS_LE
fn step_419() -> Unit raise {
  let t3198 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_ADD"), thm_store.get("SIN_SUB"), thm_store.get("COS_PI"), thm_store.get("SIN_PI")]))
  let t3197 = @tactics.repeat_tac(@tactics.pop_assum(x3194 => @tactics.mp_tac(x3194)))
  let t3190 = @drule.match_mp(thm_store.get("SIN_POS_PI_LE"))
  let t3192 = @tactics.first_assum(fn(x3191 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3190(x3191))
  })
  let t3185 = @drule.match_mp(thm_store.get("SIN_POS_PI"))
  let t3193 = @tactics.orelse_tac(@tactics.first_assum(fn(x3186 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3185(x3186))
  }), t3192)
  let t3181 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(x3178 => @tactics.assume_tac(x3178)))
  let t3175 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("-(p : Real) < (x : Real) && x <= p → real_of_num(0) <= x && x <= p || real_of_num(0) < x + p && x + p < p || real_of_num(0) < p - x && p - x < p")))
  let t3177 = @tactics.disch_then(fn(x3176 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3175(x3176))
  })
  let t3170 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t3171 = @tactics.spec_tac(@term_syntax.parse_term("clog((z : Cart[Real, 2]))"), t3170)
  let t3169 = @simp.simp_tac(@list.List([thm_store.get("IM_CEXP"), @real.thm("REAL_LE_MUL_EQ"), thm_store.get("REAL_EXP_POS_LT")]))
  let t3168 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3156 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3156
    @simp.gen_rewrite_tac(fn(x3164 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3158 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3159 = @equal.rand_conv(x3158)
        fn(x3160 : @kernel.Term) -> @kernel.Thm raise {
          s3159(x3160)
        }
      })((fn(x3161 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3162 = @equal.once_depth_conv(x3161)
        fn(x3163 : @kernel.Term) -> @kernel.Thm raise {
          s3162(x3163)
        }
      })(x3164))
    }, @list.List([@equal.sym(th)]))
  }, x3165 => @tactics.mp_tac(x3165)))
  let t3154 = @drule.match_mp(thm_store.get("CLOG_WORKS"))
  let t3199 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3155 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3154(x3155))
  })), t3168), t3169), t3171), @tactics.gen_tac), t3177), t3181), t3193), t3197), t3198), @calc_rat.real_arith_tac)
  thm_store.set("IM_CLOG_POS_LE", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (real_of_num(0) <= Im(clog(z))) == (real_of_num(0) <= Im(z))"), t3199))
}

///|
/// RE_CLOG_POS_LT_IMP
fn step_420() -> Unit raise {
  let t3200 = @simp.asm_simp_tac(@list.List([thm_store.get("RE_CLOG_POS_LT"), @complexes.thm("RE_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t3201 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t3200)
  thm_store.set("RE_CLOG_POS_LT_IMP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) → abs(Im(clog(z))) < pi / real_of_num(2)"), t3201))
}

///|
/// IM_CLOG_POS_LT_IMP
fn step_421() -> Unit raise {
  let t3202 = @simp.asm_simp_tac(@list.List([thm_store.get("IM_CLOG_POS_LT"), @complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t3203 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t3202)
  thm_store.set("IM_CLOG_POS_LT_IMP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Im(z) → real_of_num(0) < Im(clog(z)) && Im(clog(z)) < pi"), t3203))
}

///|
/// IM_CLOG_EQ_0
fn step_422() -> Unit raise {
  let t3215 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t3212 = @equal.gsym(thm_store.get("IM_CLOG_POS_LT"))
  let t3213 = @equal.gsym(thm_store.get("IM_CLOG_POS_LE"))
  let t3214 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("RE_CLOG_POS_LT")), t3213, t3212]))
  let t3211 = @simp.gen_rewrite_tac(fn(x3210 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3204 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3205 = @equal.rand_conv(x3204)
      fn(x3206 : @kernel.Term) -> @kernel.Thm raise {
        s3205(x3206)
      }
    })((fn(x3207 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3208 = @equal.once_depth_conv(x3207)
      fn(x3209 : @kernel.Term) -> @kernel.Thm raise {
        s3208(x3209)
      }
    })(x3210))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("((z : Real) == real_of_num(0)) == (real_of_num(0) <= z && !(real_of_num(0) < z))"))]))
  let t3216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3211), t3214), t3215), @calc_rat.real_arith_tac)
  thm_store.set("IM_CLOG_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (Im(clog(z)) == real_of_num(0)) == (real_of_num(0) < Re(z) && Im(z) == real_of_num(0))"), t3216))
}

///|
/// IM_CLOG_EQ_PI
fn step_423() -> Unit raise {
  let t3217 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("PI_POS"), thm_store.get("RE_CLOG_POS_LE"), thm_store.get("IM_CLOG_POS_LE"), thm_store.get("IM_CLOG_POS_LT"), thm_store.get("CLOG_WORKS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < pi → ((x : Real) == pi) == ((real_of_num(0) <= x && x <= pi) && !(abs(x) <= pi / real_of_num(2)) && !(real_of_num(0) < x && x < pi))"))])), @calc_rat.real_arith_tac)
  thm_store.set("IM_CLOG_EQ_PI", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (Im(clog(z)) == pi) == (Re(z) < real_of_num(0) && Im(z) == real_of_num(0))"), t3217))
}

///|
/// CNJ_CLOG
fn step_424() -> Unit raise {
  let t3223 = @simp.asm_simp_tac(@list.List([thm_store.get("IM_CLOG_EQ_PI"), @complexes.thm("CNJ_EQ_CX"), thm_store.get("CLOG_WORKS")]))
  let t3222 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) < (x : Real) && x <= p) && (-p < (y : Real) && y <= p) && !(x == p && y == p) → abs(-x - y) < real_of_num(2) * p")))
  let t3221 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_CLOG"), @complexes.thm("CNJ_EQ_CX"), @complexes.thm("IM_CNJ")]))
  let t3220 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CNJ_CEXP"))]))
  let t3219 = @tactics.match_mp_tac(thm_store.get("COMPLEX_EQ_CEXP"))
  let t3218 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t3224 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t3218), @tactics.disch_tac), t3219), t3220), t3221), t3222), t3223), @calc_rat.asm_real_arith_tac)
  thm_store.set("CNJ_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → cnj(clog(z)) == clog(cnj(z))"), t3224))
}

///|
/// CLOG_INV
fn step_425() -> Unit raise {
  let t3233 = @simp.asm_rewrite_tac(@list.List([]))
  let t3232 = @class.asm_cases_tac(@term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0)"))
  let t3231 = @tactics.undisch_tac(@term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0) → real_of_num(0) < Re(z)"))
  let t3230 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @complexes.thm("COMPLEX_INV_EQ_0"), thm_store.get("IM_CLOG_EQ_PI")]))
  let t3229 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("-pi < (x : Real) && x <= pi && -pi < (y : Real) && y <= pi && !(x == pi && y == pi) → abs(x + y) < real_of_num(2) * pi")))
  let t3228 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_NEG"), @real.thm("REAL_SUB_RNEG")]))
  let t3227 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_CLOG"), thm_store.get("CEXP_NEG"), @complexes.thm("COMPLEX_INV_EQ_0")]))
  let t3226 = @tactics.match_mp_tac(thm_store.get("COMPLEX_EQ_CEXP"))
  let t3225 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t3234 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t3225), @tactics.strip_tac), t3226), t3227), t3228), t3229), t3230), t3231), t3232), t3233), @calc_rat.real_arith_tac)
  thm_store.set("CLOG_INV", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → clog(inv(z)) == -clog(z)"), t3234))
}

///|
/// CLOG_1
fn step_426() -> Unit raise {
  let t3237 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t3236 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX")]))
  let t3235 = @tactics.match_mp_tac(thm_store.get("CLOG_CEXP"))
  let t3238 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_0"))])), t3235), t3236), t3237), @calc_rat.real_arith_tac)
  thm_store.set("CLOG_1", @tactics.prove(@term_syntax.parse_term("clog(Cx(real_of_num(1))) == Cx(real_of_num(0))"), t3238))
}

///|
/// CLOG_NEG_1
fn step_427() -> Unit raise {
  let t3243 = @calc_rat.real_arith(@term_syntax.parse_term("-pi < (x : Real) && x <= pi → abs(x - pi) < real_of_num(2) * pi"))
  let t3244 = @simp.simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @complexes.complex_ring(@term_syntax.parse_term("!(Cx(-real_of_num(1)) == Cx(real_of_num(0)))")), t3243]))
  let t3242 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI"), thm_store.get("SIN_PI"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t3240 = @equal.gsym(thm_store.get("CX_SIN"))
  let t3241 = @simp.simp_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_COS")), t3240, @complexes.thm("IM_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t3239 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_NEG"))]))
  let t3245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("COMPLEX_EQ_CEXP")), t3239), t3241), t3242), t3244)
  thm_store.set("CLOG_NEG_1", @tactics.prove(@term_syntax.parse_term("clog(-Cx(real_of_num(1))) == ii * Cx(pi)"), t3245))
}

///|
/// CLOG_II
fn step_428() -> Unit raise {
  let t3249 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t3250 = @list.List([@tactics.then_tac(@tactics.mp_tac(thm_store.get("PI_POS")), @calc_rat.real_arith_tac), t3249])
  let t3248 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI2"), thm_store.get("SIN_PI2")]))
  let t3246 = @equal.gsym(thm_store.get("CX_SIN"))
  let t3247 = @simp.simp_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_COS")), t3246, @complexes.thm("IM_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t3251 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ii * Cx(pi / real_of_num(2))"), thm_store.get("CLOG_CEXP"))), t3247), t3248), @tactics.ants_tac), t3250)
  thm_store.set("CLOG_II", @tactics.prove(@term_syntax.parse_term("clog(ii) == ii * Cx(pi / real_of_num(2))"), t3251))
}

///|
/// CLOG_NEG_II
fn step_429() -> Unit raise {
  let t3260 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG")]))
  let t3259 = @simp.simp_tac(@list.List([thm_store.get("CLOG_INV"), @complexes.thm("RE_II"), @complexes.thm("IM_II"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH"), thm_store.get("CLOG_II")]))
  let t3261 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x3258 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3252 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3253 = @equal.land_conv(x3252)
      fn(x3254 : @kernel.Term) -> @kernel.Thm raise {
        s3253(x3254)
      }
    })((fn(x3255 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3256 = @equal.rand_conv(x3255)
      fn(x3257 : @kernel.Term) -> @kernel.Thm raise {
        s3256(x3257)
      }
    })(x3258))
  }, @list.List([@complexes.complex_field(@term_syntax.parse_term("-ii == inv(ii)"))])), t3259), t3260)
  thm_store.set("CLOG_NEG_II", @tactics.prove(@term_syntax.parse_term("clog(-ii) == -ii * Cx(pi / real_of_num(2))"), t3261))
}

///|
/// CSQRT_CEXP_CLOG
fn step_430() -> Unit raise {
  let t3274 = @tactics.then_tac(@tactics.disj2_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("COS_PI2"), thm_store.get("SIN_PI2"), @realarith.thm("REAL_POS")])))
  let t3275 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))), @calc_rat.asm_real_arith_tac), t3274])
  let t3271 = @simp.rewrite_rule(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t3273 = @tactics.first_x_assum(fn(x3272 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.disj_cases_tac(t3271(x3272))
  })
  let t3268 = @drule.match_mp(thm_store.get("CLOG_WORKS"))
  let t3270 = @tactics.first_assum(fn(x3269 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3267 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.strip_assume_tac(@bool.conjunct2(x3267))
    })(t3268(x3269))
  })
  let t3266 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), thm_store.get("REAL_EXP_NZ"), @complexes.thm("IM_DIV_CX")]))
  let t3265 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_MUL_EQ"), thm_store.get("REAL_EXP_POS_LT"), @real.thm("REAL_LE_MUL_EQ")]))
  let t3264 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_DIV_LMUL"), @complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH"), thm_store.get("CEXP_CLOG")]))
  let t3263 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), thm_store.get("RE_CEXP"), thm_store.get("IM_CEXP")]))
  let t3262 = @tactics.match_mp_tac(@complexes.thm("CSQRT_UNIQUE"))
  let t3276 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3262), t3263), t3264), t3265), t3266), t3270), t3273), t3275)
  thm_store.set("CSQRT_CEXP_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → csqrt(z) == cexp(clog(z) / Cx(real_of_num(2)))"), t3276))
}

///|
/// CNJ_CSQRT
fn step_431() -> Unit raise {
  let t3286 = @simp.asm_simp_tac(@list.List([thm_store.get("CSQRT_CEXP_CLOG"), thm_store.get("CNJ_CEXP"), thm_store.get("CNJ_CLOG"), @complexes.thm("CNJ_DIV"), @complexes.thm("CNJ_EQ_CX"), @complexes.thm("CNJ_CX")]))
  let t3287 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL")])), t3286)
  let t3285 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t3288 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(x3282 => @tactics.mp_tac(x3282))), t3285), @calc_rat.real_arith_tac), t3287])
  let t3281 = @tactics.subgoal_then(@term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0) → real_of_num(0) < Re(z)"), x3278 => @tactics.assume_tac(x3278))
  let t3277 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CSQRT_0"), @complexes.thm("CNJ_CX")]))
  let t3289 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t3277), @tactics.disch_tac), t3281), t3288)
  thm_store.set("CNJ_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) <= Re(z)) → cnj(csqrt(z)) == csqrt(cnj(z))"), t3289))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CSQRT
fn step_432() -> Unit raise {
  let t3307 = @tactics.conv_tac(@complexes.complex_field)
  let t3306 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @complexes.thm("CSQRT")))
  let t3305 = @tactics.undisch_tac(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0)))"))
  let t3308 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@canal.complex_diff_tac, @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CSQRT_CEXP_CLOG"))]))), t3305), t3306), t3307)
  let t3304 = @tactics.repeat_tac(@tactics.pop_assum(x3301 => @tactics.mp_tac(x3301)))
  let t3300 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t3299 = @tactics.match_mp_tac(thm_store.get("CSQRT_CEXP_CLOG"))
  let t3298 = @tactics.conv_tac(@equal.sym_conv)
  let t3309 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3298), t3299), t3300), t3304), @vectors.norm_arith_tac), t3308])
  let t3297 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ")]))
  let t3295 = @term_syntax.parse_term("norm((z : Cart[Real, 2]))")
  let t3296 = @tactics.map_every(x3292 => @tactics.exists_tac(x3292), @list.List([@term_syntax.parse_term("(z : Cart[Real, 2]) => cexp(clog(z) / Cx(real_of_num(2)))"), t3295]))
  let t3291 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_TRANSFORM_AT"))
  let t3290 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_CX"), @complexes.thm("RE_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t3310 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t3290), @tactics.disch_tac), t3291), t3296), t3297), @tactics.conj_tac), t3309)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → has_complex_derivative(csqrt, inv(Cx(real_of_num(2)) * csqrt(z)), at(z))"), t3310))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CSQRT
fn step_433() -> Unit raise {
  let t3311 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CSQRT")]))
  let t3312 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t3311)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → complex_differentiable(csqrt, at(z))"), t3312))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CSQRT
fn step_434() -> Unit raise {
  let t3313 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CSQRT")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → complex_differentiable(csqrt, within(at(z), s))"), t3313))
}

///|
/// Multivariate/transcendentals.ml:3901
fn step_435() -> Unit raise {
  let t3314 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CSQRT"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t3314)))
}

///|
/// CONTINUOUS_AT_CSQRT
fn step_436() -> Unit raise {
  let t3315 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CSQRT"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → continuous(csqrt, at(z))"), t3315))
}

///|
/// CONTINUOUS_WITHIN_CSQRT
fn step_437() -> Unit raise {
  let t3316 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CSQRT")]))
  thm_store.set("CONTINUOUS_WITHIN_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → continuous(csqrt, within(at(z), s))"), t3316))
}

///|
/// CONTINUOUS_ON_CSQRT
fn step_438() -> Unit raise {
  let t3317 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CSQRT")]))
  thm_store.set("CONTINUOUS_ON_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → continuous_on(csqrt, s)"), t3317))
}

///|
/// HOLOMORPHIC_ON_CSQRT
fn step_439() -> Unit raise {
  let t3318 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CSQRT")]))
  let t3319 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t3318)
  thm_store.set("HOLOMORPHIC_ON_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → holomorphic_on(csqrt, s)"), t3319))
}

///|
/// CONTINUOUS_WITHIN_CSQRT_POSREAL
fn step_440() -> Unit raise {
  let t3348 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LT"))
  let t3346 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @real.thm("SQRT_POS_LE")]))
  let t3347 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("POW_2_SQRT"), @realarith.thm("REAL_LT_IMP_LE")])), t3346])
  let t3345 = @tactics.subgoal_then(@term_syntax.parse_term("(e : Real) == sqrt(pow(e, 2))"), x3342 => @tactics.subst1_tac(x3342))
  let t3341 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3340 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT")]))
  let t3339 = @tactics.exists_tac(@term_syntax.parse_term("pow((e : Real), 2)"))
  let t3338 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t3337 = @simp.simp_tac(@list.List([@vectors.thm("dist"), @equal.gsym(@complexes.thm("CX_SUB")), @complexes.thm("COMPLEX_NORM_CX"), @real.thm("SQRT_0"), @real.thm("REAL_SUB_RZERO")]))
  let t3336 = @simp.simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_SQRT")), @realax.thm("REAL_LE_REFL")]))
  let t3335 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("IMP_CONJ"), @complexes.thm("FORALL_REAL"), @complexes.thm("RE_CX")]))
  let t3334 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_within")]))
  let t3333 = @list.List([@simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")])), @tactics.all_tac])
  let t3349 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"), x3330 => @tactics.subst_all_tac(x3330)), t3333), t3334), t3335), t3336), t3337), t3338), @tactics.strip_tac), t3339), t3340), t3341), t3345), t3347), t3348), @calc_rat.asm_real_arith_tac)
  let t3329 = @simp.simp_tac(@list.List([@canal.thm("CLOSED_REAL_SET"), @topology.thm("CLOSED_INTER"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_RE_GE"))]))
  let t3328 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))]))
  let t3350 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_CLOSED_NONTRIVIAL")), t3328), t3329), @calc_rat.asm_real_arith_tac), t3349])
  let t3327 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= real_of_num(0)) == (x < real_of_num(0) || x == real_of_num(0))"))]))
  let t3326 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @realarith.thm("REAL_NOT_LT")]))
  let t3325 = @tactics.pop_assum(x3322 => @tactics.mp_tac(x3322))
  let t3321 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("CONTINUOUS_WITHIN_CSQRT")])), @tactics.all_tac])
  let t3320 = @class.asm_cases_tac(@term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0) → real_of_num(0) < Re(z)"))
  let t3351 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3320), t3321), t3325), t3326), t3327), @tactics.strip_tac), t3350)
  thm_store.set("CONTINUOUS_WITHIN_CSQRT_POSREAL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], continuous(csqrt, within(at(z), {(w : Cart[Real, 2]) | real(w) && real_of_num(0) <= Re(w)}))"), t3351))
}

///|
/// Multivariate/transcendentals.ml:3952
fn step_441() -> Unit {
  @printer.parse_as_infix("cpow", (24L, "left"))
}

///|
/// cpow
fn step_442() -> Unit raise {
  thm_store.set("cpow", @pair.new_definition(@term_syntax.parse_term("(cpow : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])((w : Cart[Real, 2]), (z : Cart[Real, 2])) == (if w == Cx(real_of_num(0)) { Cx(real_of_num(0)) } else { cexp(z * clog(w)) })")))
}

///|
/// CPOW_0
fn step_443() -> Unit raise {
  let t3352 = @simp.rewrite_tac(@list.List([thm_store.get("cpow")]))
  thm_store.set("CPOW_0", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cpow(Cx(real_of_num(0)), z) == Cx(real_of_num(0))"), t3352))
}

///|
/// CPOW_N
fn step_444() -> Unit raise {
  let t3353 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_N"), thm_store.get("CEXP_CLOG")]))
  let t3354 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("cpow")]))), @class.cond_cases_tac), t3353)
  thm_store.set("CPOW_N", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cpow(z, Cx(real_of_num((n : Num)))) == (if z == Cx(real_of_num(0)) { Cx(real_of_num(0)) } else { pow(z, n) })"), t3354))
}

///|
/// CPOW_1
fn step_445() -> Unit raise {
  let t3355 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_0"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t3356 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cpow"), @complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ"), thm_store.get("CLOG_1")])), t3355)
  thm_store.set("CPOW_1", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], cpow(Cx(real_of_num(1)), z) == Cx(real_of_num(1))"), t3356))
}

///|
/// CPOW_ADD
fn step_446() -> Unit raise {
  let t3360 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_RDISTRIB"), thm_store.get("CEXP_ADD")]))
  let t3359 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RZERO")]))
  let t3358 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t3357 = @simp.rewrite_tac(@list.List([thm_store.get("cpow")]))
  let t3361 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3357), t3358), t3359), t3360)
  thm_store.set("CPOW_ADD", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z1 : Cart[Real, 2], ∀ z2 : Cart[Real, 2], cpow(w, z1 + z2) == cpow(w, z1) * cpow(w, z2)"), t3361))
}

///|
/// CPOW_SUC
fn step_447() -> Unit raise {
  let t3364 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_1"), @complexes.thm("COMPLEX_MUL_SYM")]))
  let t3363 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t3362 = @simp.rewrite_tac(@list.List([thm_store.get("CPOW_ADD"), thm_store.get("CPOW_N")]))
  let t3365 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3362), @class.cond_cases_tac), t3363), t3364)
  thm_store.set("CPOW_SUC", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cpow(w, z + Cx(real_of_num(1))) == w * cpow(w, z)"), t3365))
}

///|
/// CPOW_NEG
fn step_448() -> Unit raise {
  let t3369 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG"), thm_store.get("CEXP_NEG")]))
  let t3368 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_INV_0")]))
  let t3367 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t3366 = @simp.rewrite_tac(@list.List([thm_store.get("cpow")]))
  let t3370 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3366), t3367), t3368), t3369)
  thm_store.set("CPOW_NEG", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], cpow(w, -z) == inv(cpow(w, z))"), t3370))
}

///|
/// CPOW_SUB
fn step_449() -> Unit raise {
  let t3371 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub"), @complexes.thm("complex_div"), thm_store.get("CPOW_ADD"), thm_store.get("CPOW_NEG")]))
  thm_store.set("CPOW_SUB", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z1 : Cart[Real, 2], ∀ z2 : Cart[Real, 2], cpow(w, z1 - z2) == cpow(w, z1) / cpow(w, z2)"), t3371))
}

///|
/// CEXP_MUL_CPOW
fn step_450() -> Unit raise {
  let t3372 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))
  let t3373 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("cpow"), thm_store.get("CEXP_NZ"), thm_store.get("CLOG_CEXP")])), t3372)
  thm_store.set("CEXP_MUL_CPOW", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], -pi < Im(w) && Im(w) <= pi → cexp(w * z) == cpow(cexp(w), z)"), t3373))
}

///|
/// CPOW_EQ_0
fn step_451() -> Unit raise {
  let t3375 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CEXP_NZ")]))
  let t3374 = @simp.rewrite_tac(@list.List([thm_store.get("cpow")]))
  let t3376 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3374), @class.cond_cases_tac), t3375)
  thm_store.set("CPOW_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], (cpow(w, z) == Cx(real_of_num(0))) == (w == Cx(real_of_num(0)))"), t3376))
}

///|
/// NORM_CPOW_REAL
fn step_452() -> Unit raise {
  let t3387 = @simp.asm_simp_tac(@list.List([thm_store.get("NORM_CEXP"), @equal.gsym(thm_store.get("CX_LOG")), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_CX")]))
  let t3386 = @simp.asm_simp_tac(@list.List([thm_store.get("cpow"), @complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3385 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@complexes.thm("RE_CX")])))
  let t3382 = @simp.gen_rewrite_rule(fn(x3381 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3381
  }, @list.List([@complexes.thm("REAL")]))
  let t3384 = @tactics.first_x_assum(fn(x3383 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3380 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.subst_all_tac(@equal.sym(x3380))
    })(t3382(x3383))
  })
  let t3388 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3384), t3385), t3386), t3387)
  thm_store.set("NORM_CPOW_REAL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real_of_num(0) < Re(w) → norm(cpow(w, z)) == exp(Re(z) * log(Re(w)))"), t3388))
}

///|
/// CPOW_REAL_REAL
fn step_453() -> Unit raise {
  let t3399 = @simp.asm_simp_tac(@list.List([thm_store.get("NORM_CEXP"), @equal.gsym(thm_store.get("CX_LOG")), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_CX"), thm_store.get("CX_EXP"), @complexes.thm("CX_MUL")]))
  let t3398 = @simp.asm_simp_tac(@list.List([thm_store.get("cpow"), @complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3397 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@complexes.thm("RE_CX")])))
  let t3394 = @simp.gen_rewrite_rule(fn(x3393 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3393
  }, @list.List([@complexes.thm("REAL")]))
  let t3396 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3395 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3392 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.subst_all_tac(@equal.sym(x3392))
    })(t3394(x3395))
  }))
  let t3400 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3396), t3397), t3398), t3399)
  thm_store.set("CPOW_REAL_REAL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real(z) && real_of_num(0) < Re(w) → cpow(w, z) == Cx(exp(Re(z) * log(Re(w))))"), t3400))
}

///|
/// NORM_CPOW_REAL_MONO
fn step_454() -> Unit raise {
  let t3401 = @simp.simp_tac(@list.List([thm_store.get("REAL_EXP_MONO_LE"), @real.thm("REAL_LE_RMUL_EQ"), thm_store.get("LOG_POS_LT")]))
  let t3402 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("NORM_CPOW_REAL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < (x : Real) → real_of_num(0) < x"))])), t3401)
  thm_store.set("NORM_CPOW_REAL_MONO", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z1 : Cart[Real, 2], ∀ z2 : Cart[Real, 2], real(w) && real_of_num(1) < Re(w) → (norm(cpow(w, z1)) <= norm(cpow(w, z2))) == (Re(z1) <= Re(z2))"), t3402))
}

///|
/// CPOW_MUL_REAL
fn step_455() -> Unit raise {
  let t3425 = @simp.asm_simp_tac(@list.List([thm_store.get("LOG_MUL")]))
  let t3422 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t3423 = @equal.gsym(@complexes.thm("CX_ADD"))
  let t3424 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CX_LOG")), t3423, t3422, @real.thm("REAL_LT_MUL")]))
  let t3420 = @equal.gsym(@complexes.thm("COMPLEX_ADD_LDISTRIB"))
  let t3421 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_ADD")), t3420]))
  let t3419 = @simp.asm_simp_tac(@list.List([thm_store.get("cpow"), @complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ")]))
  let t3418 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_MUL_RZERO"), thm_store.get("CPOW_0")]))
  let t3417 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3416 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (x == real_of_num(0) || real_of_num(0) < x)"))]))
  let t3415 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t3414 = @tactics.repeat_tac(@tactics.pop_assum(x3411 => @tactics.mp_tac(x3411)))
  let t3408 = @simp.gen_rewrite_rule(fn(x3407 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3407
  }, @list.List([@complexes.thm("REAL")]))
  let t3410 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3409 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3406 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.subst_all_tac(@equal.sym(x3406))
    })(t3408(x3409))
  }))
  let t3426 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3410), t3414), t3415), t3416), t3417), t3418), t3419), t3421), t3424), t3425)
  thm_store.set("CPOW_MUL_REAL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], real(x) && real(y) && real_of_num(0) <= Re(x) && real_of_num(0) <= Re(y) → cpow(x * y, z) == cpow(x, z) * cpow(y, z)"), t3426))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CPOW
fn step_456() -> Unit raise {
  let t3445 = @tactics.conv_tac(@complexes.complex_field)
  let t3444 = @tactics.repeat_tac(@tactics.pop_assum(x3441 => @tactics.mp_tac(x3441)))
  let t3440 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_CLOG"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t3446 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@canal.complex_diff_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("CEXP_SUB"), @complexes.thm("COMPLEX_SUB_RDISTRIB")]))), t3440), t3444), t3445)
  let t3439 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG"), @realarith.thm("REAL_LT_REFL")]))
  let t3438 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t3447 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t3438), t3439), t3446])
  let t3437 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ")]))
  let t3435 = @term_syntax.parse_term("norm((z : Cart[Real, 2]))")
  let t3436 = @tactics.map_every(x3432 => @tactics.exists_tac(x3432), @list.List([@term_syntax.parse_term("(z : Cart[Real, 2]) => cexp((s : Cart[Real, 2]) * clog(z))"), t3435]))
  let t3431 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_TRANSFORM_AT"))
  let t3430 = @simp.asm_rewrite_tac(@list.List([thm_store.get("cpow")]))
  let t3429 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3428 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_CX"), @complexes.thm("RE_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t3427 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t3448 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3427), t3428), t3429), t3430), t3431), t3436), t3437), @tactics.conj_tac), t3447)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CPOW", @tactics.prove(@term_syntax.parse_term("∀ s : Cart[Real, 2], ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → real_of_num(0) < Re(z)) → has_complex_derivative((z : Cart[Real, 2]) => cpow(z, s), s * cpow(z, s - Cx(real_of_num(1))), at(z))"), t3448))
}

///|
/// Multivariate/transcendentals.ml:4058
fn step_457() -> Unit raise {
  let t3449 = @bool.spec(@term_syntax.parse_term("(s : Cart[Real, 2])"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CPOW"))
  let t3450 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(t3449)
  let t3451 = @bool.gen(@term_syntax.parse_term("(s : Cart[Real, 2])"), t3450)
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t3451)))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CPOW_RIGHT
fn step_458() -> Unit raise {
  let t3453 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t3452 = @simp.asm_rewrite_tac(@list.List([thm_store.get("cpow")]))
  let t3454 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3452), @canal.complex_diff_tac), t3453)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CPOW_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) → has_complex_derivative((z : Cart[Real, 2]) => cpow(w, z), clog(w) * cpow(w, z), at(z))"), t3454))
}

///|
/// Multivariate/transcendentals.ml:4070
fn step_459() -> Unit raise {
  let t3455 = @bool.spec(@term_syntax.parse_term("(s : Cart[Real, 2])"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CPOW_RIGHT"))
  let t3456 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(t3455)
  let t3457 = @bool.gen(@term_syntax.parse_term("(s : Cart[Real, 2])"), t3456)
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t3457)))
}

///|
/// COMPLEX_DIFFERENTIABLE_CPOW_RIGHT
fn step_460() -> Unit raise {
  let t3459 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CPOW_RIGHT")]))
  let t3460 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t3459)
  let t3461 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("cpow"), @canal.thm("COMPLEX_DIFFERENTIABLE_CONST")])), t3460])
  let t3458 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t3462 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3458), t3461)
  thm_store.set("COMPLEX_DIFFERENTIABLE_CPOW_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], complex_differentiable((z : Cart[Real, 2]) => cpow(w, z), at(z))"), t3462))
}

///|
/// HOLOMORPHIC_ON_CPOW_RIGHT
fn step_461() -> Unit raise {
  let t3474 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_DIFFERENTIABLE_CPOW_RIGHT"), @canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN")]))
  let t3473 = @simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on"), @equal.gsym(@canal.thm("complex_differentiable"))]))
  let t3472 = @simp.gen_rewrite_tac(fn(x3469 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3470 = @equal.land_conv(x3469)
    fn(x3471 : @kernel.Term) -> @kernel.Thm raise {
      s3470(x3471)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t3468 = @simp.asm_rewrite_tac(@list.List([]))
  let t3467 = @tactics.match_mp_tac(@canal.thm("HOLOMORPHIC_ON_COMPOSE"))
  let t3466 = @simp.gen_rewrite_tac(fn(x3463 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3464 = @equal.land_conv(x3463)
    fn(x3465 : @kernel.Term) -> @kernel.Thm raise {
      s3464(x3465)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t3475 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3466), t3467), t3468), t3472), t3473), t3474)
  thm_store.set("HOLOMORPHIC_ON_CPOW_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ s : (Cart[Real, 2]) -> Bool, holomorphic_on(f, s) → holomorphic_on((z : Cart[Real, 2]) => cpow(w, f(z)), s)"), t3475))
}

///|
/// CONTINUOUS_ON_CPOW_RIGHT
fn step_462() -> Unit raise {
  let t3488 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_DIFFERENTIABLE_CPOW_RIGHT"), @canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN")]))
  let t3487 = @simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on"), @equal.gsym(@canal.thm("complex_differentiable"))]))
  let t3486 = @tactics.match_mp_tac(@canal.thm("HOLOMORPHIC_ON_IMP_CONTINUOUS_ON"))
  let t3485 = @simp.gen_rewrite_tac(fn(x3482 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3483 = @equal.land_conv(x3482)
    fn(x3484 : @kernel.Term) -> @kernel.Thm raise {
      s3483(x3484)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t3481 = @simp.asm_rewrite_tac(@list.List([]))
  let t3480 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t3479 = @simp.gen_rewrite_tac(fn(x3476 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3477 = @equal.land_conv(x3476)
    fn(x3478 : @kernel.Term) -> @kernel.Thm raise {
      s3477(x3478)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t3489 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3479), t3480), t3481), t3485), t3486), t3487), t3488)
  thm_store.set("CONTINUOUS_ON_CPOW_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ f : (Cart[Real, _]) -> Cart[Real, 2], ∀ s : (Cart[Real, _]) -> Bool, continuous_on(f, s) → continuous_on((z : Cart[Real, _]) => cpow(w, f(z)), s)"), t3489))
}

///|
/// CLOG_MUL
fn step_463() -> Unit raise {
  let t3506 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t3505 = @tactics.repeat_tac(@tactics.pop_assum(x3502 => @tactics.mp_tac(x3502)))
  let t3499 = @drule.match_mp(thm_store.get("CLOG_WORKS"))
  let t3501 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x3500 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t3499(x3500))
  }))
  let t3495 = @tactics.try_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @tactics.conv_tac(@complexes.complex_field)])))
  let t3494 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3492 = @equal.gsym(thm_store.get("CX_COS"))
  let t3493 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_ADD"), thm_store.get("CEXP_SUB"), thm_store.get("CEXP_EULER"), thm_store.get("CEXP_CLOG"), @theorems.thm("CONJ_ASSOC"), @equal.gsym(thm_store.get("CX_SIN")), t3492, thm_store.get("COS_NPI"), thm_store.get("SIN_NPI")]))
  let t3491 = @tactics.match_mp_tac(thm_store.get("CLOG_UNIQUE"))
  let t3490 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t3507 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3490), t3491), t3493), t3494), t3495), t3501), t3505), t3506), @calc_rat.real_arith_tac)
  thm_store.set("CLOG_MUL", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → clog(w * z) == (if Im(clog(w) + clog(z)) <= -pi { clog(w) + clog(z) + ii * Cx(real_of_num(2) * pi) } else { if Im(clog(w) + clog(z)) > pi { clog(w) + clog(z) - ii * Cx(real_of_num(2) * pi) } else { clog(w) + clog(z) } })"), t3507))
}

///|
/// CLOG_MUL_SIMPLE
fn step_464() -> Unit raise {
  let t3508 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("CLOG_MUL"), @complexes.thm("IM_ADD")])), @calc_rat.real_arith_tac)
  thm_store.set("CLOG_MUL_SIMPLE", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) && -pi < Im(clog(w)) + Im(clog(z)) && Im(clog(w)) + Im(clog(z)) <= pi → clog(w * z) == clog(w) + clog(z)"), t3508))
}

///|
/// CLOG_MUL_CX
fn step_465() -> Unit raise {
  let t3512 = @simp.asm_simp_tac(@list.List([@complexes.thm("IM_CX"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), thm_store.get("CLOG_WORKS")]))
  let t3511 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ"), @equal.gsym(thm_store.get("CX_LOG"))]))
  let t3510 = @tactics.match_mp_tac(thm_store.get("CLOG_MUL_SIMPLE"))
  let t3509 = @simp.asm_simp_tac(@list.List([thm_store.get("CX_LOG")]))
  let t3513 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3509), t3510), t3511), t3512)
  thm_store.set("CLOG_MUL_CX", @tactics.prove(@term_syntax.parse_term("(∀ x : Real, ∀ z : Cart[Real, 2], real_of_num(0) < x && !(z == Cx(real_of_num(0))) → clog(Cx(x) * z) == Cx(log(x)) + clog(z)) && (∀ x : Real, ∀ z : Cart[Real, 2], real_of_num(0) < x && !(z == Cx(real_of_num(0))) → clog(z * Cx(x)) == clog(z) + Cx(log(x)))"), t3513))
}

///|
/// CLOG_MUL_POS
fn step_466() -> Unit raise {
  let t3518 = @simp.asm_simp_tac(@list.List([thm_store.get("RE_CLOG_POS_LT")]))
  let t3517 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < pi / real_of_num(2) && abs((y : Real)) < pi / real_of_num(2) → -pi < x + y && x + y <= pi")))
  let t3516 = @list.List([@meson.asm_meson_tac(@list.List([@complexes.thm("RE_CX"), @realarith.thm("REAL_LT_REFL")])), @tactics.strip_tac])
  let t3515 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) && (p && q → (r : Bool)) → p && q && r")))
  let t3514 = @tactics.match_mp_tac(thm_store.get("CLOG_MUL_SIMPLE"))
  let t3519 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3514), t3515), @tactics.conj_tac), t3516), t3517), t3518)
  thm_store.set("CLOG_MUL_POS", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real_of_num(0) < Re(w) && real_of_num(0) < Re(z) → clog(w * z) == clog(w) + clog(z)"), t3519))
}

///|
/// CLOG_DIV_POS
fn step_467() -> Unit raise {
  let t3520 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub")]))
  let t3521 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@complexes.thm("complex_div"), thm_store.get("CLOG_MUL_POS"), thm_store.get("CLOG_INV"), @complexes.thm("RE_COMPLEX_INV_GT_0")])), t3520)
  thm_store.set("CLOG_DIV_POS", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real_of_num(0) < Re(w) && real_of_num(0) < Re(z) → clog(w / z) == clog(w) - clog(z)"), t3521))
}

///|
/// CLOG_NEG
fn step_468() -> Unit raise {
  let t3537 = @tactics.conv_tac(@complexes.complex_ring)
  let t3536 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL")]))
  let t3535 = @simp.asm_rewrite_tac(@list.List([]))
  let t3534 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < Im(clog((z : Cart[Real, 2])))"))
  let t3533 = @simp.asm_rewrite_tac(@list.List([thm_store.get("PI_POS")]))
  let t3532 = @class.asm_cases_tac(@term_syntax.parse_term("Im(clog((z : Cart[Real, 2]))) == pi"))
  let t3531 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!((a : Bool) && !(b : Bool)) && !b) == (!a && !b)"))]))
  let t3530 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (p : Real) → (x < p) == !(x == p)"))]))
  let t3529 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("IM_CLOG_POS_LT"))]))
  let t3528 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(Im((z : Cart[Real, 2])) <= real_of_num(0)) == !(real_of_num(0) < Im(z))"))]))
  let t3527 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("IM_CLOG_EQ_PI"))]))
  let t3526 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((p : Real) + (x : Real) > p) == (real_of_num(0) < x)"))]))
  let t3525 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @calc_rat.real_arith(@term_syntax.parse_term("-(p : Real) < (x : Real) && x <= p → !(p + x <= -p)"))]))
  let t3524 = @simp.rewrite_tac(@list.List([thm_store.get("CLOG_NEG_1"), @complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t3523 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_MUL"), @complexes.complex_ring(@term_syntax.parse_term("!(-Cx(real_of_num(1)) == Cx(real_of_num(0)))"))]))
  let t3522 = @tactics.subst1_tac(@complexes.simple_complex_arith(@term_syntax.parse_term("-(z : Cart[Real, 2]) == -Cx(real_of_num(1)) * z")))
  let t3538 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3522), t3523), t3524), t3525), t3526), t3527), t3528), t3529), t3530), t3531), t3532), t3533), t3534), t3535), t3536), t3537)
  thm_store.set("CLOG_NEG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → clog(-z) == (if Im(z) <= real_of_num(0) && !(Re(z) < real_of_num(0) && Im(z) == real_of_num(0)) { clog(z) + ii * Cx(pi) } else { clog(z) - ii * Cx(pi) })"), t3538))
}

///|
/// CLOG_MUL_II
fn step_469() -> Unit raise {
  let t3547 = @tactics.conv_tac(@complexes.complex_ring)
  let t3548 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL"), @complexes.thm("CX_DIV")])), t3547)
  let t3549 = @list.List([@tactics.then_tac(@tactics.mp_tac(thm_store.get("PI_POS")), @calc_rat.real_arith_tac), t3548])
  let t3546 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(p : Bool) == !(q : Bool) && (x : _) == (a : _) && (y : _) == (b : _) → (if p { x } else { y }) == (if q { b } else { a })")))
  let t3544 = @equal.gsym(thm_store.get("IM_CLOG_POS_LE"))
  let t3545 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("RE_CLOG_POS_LE")), t3544]))
  let t3543 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(Im((z : Cart[Real, 2])) < real_of_num(0)) == !(real_of_num(0) <= Im(z))"))]))
  let t3542 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((p : Real) / real_of_num(2) + (x : Real) > p) == (p / real_of_num(2) < x)"))]))
  let t3541 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @calc_rat.real_arith(@term_syntax.parse_term("-(p : Real) < (x : Real) && x <= p → !(p / real_of_num(2) + x <= -p)"))]))
  let t3540 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t3539 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_MUL"), @complexes.thm("II_NZ"), thm_store.get("CLOG_II")]))
  let t3550 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3539), t3540), t3541), t3542), t3543), t3545), t3546), @tactics.conj_tac), t3549)
  thm_store.set("CLOG_MUL_II", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → clog(ii * z) == (if real_of_num(0) <= Re(z) || Im(z) < real_of_num(0) { clog(z) + ii * Cx(pi / real_of_num(2)) } else { clog(z) - ii * Cx(real_of_num(3) * (pi / real_of_num(2))) })"), t3550))
}

///|
/// unwinding
fn step_470() -> Unit raise {
  thm_store.set("unwinding", @pair.new_definition(@term_syntax.parse_term("(unwinding : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == (z - clog(cexp(z))) / (Cx(real_of_num(2) * pi) * ii)")))
}

///|
/// UNWINDING_2PI
fn step_471() -> Unit raise {
  let t3553 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t3552 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("CX_INJ"), @complexes.thm("II_NZ")]))
  let t3551 = @tactics.match_mp_tac(@complexes.thm("COMPLEX_DIV_LMUL"))
  let t3554 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("unwinding"), @complexes.thm("COMPLEX_MUL_ASSOC")])), t3551), t3552), t3553), @calc_rat.real_arith_tac)
  thm_store.set("UNWINDING_2PI", @tactics.prove(@term_syntax.parse_term("Cx(real_of_num(2) * pi) * (ii * unwinding((z : Cart[Real, 2]))) == z - clog(cexp(z))"), t3554))
}

///|
/// CLOG_MUL_UNWINDING
fn step_472() -> Unit raise {
  let t3555 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_ADD"), thm_store.get("CEXP_CLOG")]))
  let t3556 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("UNWINDING_2PI"), @complexes.complex_ring(@term_syntax.parse_term("(w : Cart[Real, 2]) + ((z : Cart[Real, 2]) - (w + z - (c : Cart[Real, 2]))) == c"))])), t3555)
  thm_store.set("CLOG_MUL_UNWINDING", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], !(w == Cx(real_of_num(0))) && !(z == Cx(real_of_num(0))) → clog(w * z) == clog(w) + (clog(z) - Cx(real_of_num(2) * pi) * (ii * unwinding(clog(w) + clog(z))))"), t3556))
}

///|
/// catn
fn step_473() -> Unit raise {
  thm_store.set("catn", @pair.new_definition(@term_syntax.parse_term("(catn : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == ii / Cx(real_of_num(2)) * clog((Cx(real_of_num(1)) - ii * z) / (Cx(real_of_num(1)) + ii * z))")))
}

///|
/// CATN_0
fn step_474() -> Unit raise {
  let t3557 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_DIV_1"), thm_store.get("CLOG_1"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t3558 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("catn"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("COMPLEX_ADD_RID")])), t3557)
  thm_store.set("CATN_0", @tactics.prove(@term_syntax.parse_term("catn(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t3558))
}

///|
/// IM_COMPLEX_DIV_LEMMA
fn step_475() -> Unit raise {
  let t3559 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("IM"), @complexes.thm("RE"), @complexes.thm("IM_CNJ"), @complexes.thm("RE_CNJ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_II"), @complexes.thm("IM_II"), @complexes.thm("RE_SUB"), @complexes.thm("RE_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("IM_ADD")]))
  let t3560 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("IM_COMPLEX_DIV_EQ_0")])), t3559), @calc_rat.real_arith_tac)
  thm_store.set("IM_COMPLEX_DIV_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im((Cx(real_of_num(1)) - ii * z) / (Cx(real_of_num(1)) + ii * z)) == real_of_num(0)) == (Re(z) == real_of_num(0))"), t3560))
}

///|
/// RE_COMPLEX_DIV_LEMMA
fn step_476() -> Unit raise {
  let t3562 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("IM"), @complexes.thm("RE"), @complexes.thm("IM_CNJ"), @complexes.thm("RE_CNJ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_II"), @complexes.thm("IM_II"), @complexes.thm("RE_SUB"), @complexes.thm("RE_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("IM_ADD")]))
  let t3561 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POW_2")), @complexes.thm("COMPLEX_SQNORM")]))
  let t3563 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("RE_COMPLEX_DIV_GT_0"), @vectors.thm("NORM_LT_SQUARE"), @real.thm("REAL_LT_01")])), t3561), t3562), @calc_rat.real_arith_tac)
  thm_store.set("RE_COMPLEX_DIV_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (real_of_num(0) < Re((Cx(real_of_num(1)) - ii * z) / (Cx(real_of_num(1)) + ii * z))) == (norm(z) < real_of_num(1))"), t3563))
}

///|
/// CTAN_CATN
fn step_477() -> Unit raise {
  let t3588 = @tactics.conv_tac(@complexes.complex_field)
  let t3587 = @tactics.undisch_tac(@term_syntax.parse_term("!(pow((z : Cart[Real, 2]), 2) == -Cx(real_of_num(1)))"))
  let t3586 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_CLOG"), @complexes.complex_field(@term_syntax.parse_term("!(pow((z : Cart[Real, 2]), 2) == -Cx(real_of_num(1))) → !((Cx(real_of_num(1)) - ii * z) / (Cx(real_of_num(1)) + ii * z) == Cx(real_of_num(0)))"))]))
  let t3584 = @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (Cx(real_of_num(1)) / Cx(real_of_num(2)) * (z : Cart[Real, 2])) == z"))
  let t3585 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), thm_store.get("CEXP_SUB"), t3584]))
  let t3583 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) && !(pow(z, 2) == -Cx(real_of_num(1))) → (inv(z) - z) / (Cx(real_of_num(2)) * ii) / ((inv(z) + z) / Cx(real_of_num(2))) == inv(ii) * ((Cx(real_of_num(1)) - pow(z, 2)) / (Cx(real_of_num(1)) + pow(z, 2)))"))]))
  let t3582 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("--Cx(real_of_num(1)) / Cx(real_of_num(2)) == Cx(real_of_num(1)) / Cx(real_of_num(2))"))]))
  let t3580 = @tactics.conv_tac(@complexes.complex_field)
  let t3579 = @tactics.pop_assum(x3576 => @tactics.mp_tac(x3576))
  let t3573 = @complexes.complex_field(@term_syntax.parse_term("pow(ii, 2) == -Cx(real_of_num(1)) && !(pow((z : Cart[Real, 2]), 2) == -Cx(real_of_num(1))) → !(Cx(real_of_num(1)) - ii * z == Cx(real_of_num(0))) && !(Cx(real_of_num(1)) + ii * z == Cx(real_of_num(0)))"))
  let t3574 = @complexes.complex_field(@term_syntax.parse_term("!((w : Cart[Real, 2]) == Cx(real_of_num(0))) → ((x : Cart[Real, 2]) / w == (y : Cart[Real, 2])) == (x == y * w)"))
  let t3575 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_CLOG"), @complexes.thm("COMPLEX_POW_II_2"), @complexes.complex_field(@term_syntax.parse_term("!((w : Cart[Real, 2]) == Cx(real_of_num(0))) && !((z : Cart[Real, 2]) == Cx(real_of_num(0))) → !(w / z == Cx(real_of_num(0)))")), t3574, t3573]))
  let t3572 = @complexes.complex_ring(@term_syntax.parse_term("Cx(real_of_num(2)) * (Cx(real_of_num(1)) / Cx(real_of_num(2)) * (z : Cart[Real, 2])) == z"))
  let t3581 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), thm_store.get("CEXP_SUB"), t3572])), t3575), t3579), t3580), @tactics.all_tac])
  let t3571 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(cexp(Cx(real_of_num(1)) / Cx(real_of_num(2)) * clog((Cx(real_of_num(1)) - ii * (z : Cart[Real, 2])) / (Cx(real_of_num(1)) + ii * z))), 2) == -Cx(real_of_num(1)))"), x3568 => @tactics.assume_tac(x3568))
  let t3567 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("-Cx(real_of_num(1)) / Cx(real_of_num(2)) * (x : Cart[Real, 2]) == -(Cx(real_of_num(1)) / Cx(real_of_num(2)) * x)")), thm_store.get("CEXP_NEG")]))
  let t3566 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_II_2"), @equal.gsym(@complexes.thm("COMPLEX_POW_2"))]))
  let t3564 = @complexes.complex_ring(@term_syntax.parse_term("(i : Cart[Real, 2]) * (i / Cx(real_of_num(2)) * (z : Cart[Real, 2])) == i * i / Cx(real_of_num(2)) * z"))
  let t3565 = @simp.rewrite_tac(@list.List([thm_store.get("catn"), thm_store.get("ctan"), thm_store.get("csin"), thm_store.get("ccos"), @complexes.complex_ring(@term_syntax.parse_term("-(i : Cart[Real, 2]) * (i / Cx(real_of_num(2)) * (z : Cart[Real, 2])) == -(i * i) / Cx(real_of_num(2)) * z")), t3564]))
  let t3589 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3565), t3566), t3567), t3571), t3581), t3582), t3583), t3585), t3586), t3587), t3588)
  thm_store.set("CTAN_CATN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(pow(z, 2) == -Cx(real_of_num(1))) → ctan(catn(z)) == z"), t3589))
}

///|
/// CATN_CTAN
fn step_478() -> Unit raise {
  let t3622 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_CX"), @complexes.thm("IM_NEG"), @complexes.thm("IM_MUL_II")]))
  let t3621 = @tactics.match_mp_tac(thm_store.get("CLOG_CEXP"))
  let t3619 = @equal.gsym(thm_store.get("CEXP_NEG"))
  let t3620 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), t3619]))
  let t3623 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("CEXP_NEG"), thm_store.get("CEXP_NZ"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.complex_field(@term_syntax.parse_term("!((w : Cart[Real, 2]) == Cx(real_of_num(0))) && !(pow(w, 2) == -Cx(real_of_num(1))) → (Cx(real_of_num(1)) - (w - inv(w)) / (w + inv(w))) / (Cx(real_of_num(1)) + (w - inv(w)) / (w + inv(w))) == pow(inv(w), 2)"))])), t3620), t3621), t3622), @calc_rat.asm_real_arith_tac)
  let t3618 = @simp.asm_rewrite_tac(@list.List([]))
  let t3617 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Real)"), @floor.thm("REAL_ABS_INTEGER_LEMMA")))
  let t3616 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), thm_store.get("PI_NZ")]))
  let t3615 = @simp.simp_tac(@list.List([@realax.thm("real_ge"), @realax.thm("REAL_MUL_ASSOC"), @real.thm("REAL_LE_RMUL_EQ"), thm_store.get("PI_POS")]))
  let t3614 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), thm_store.get("REAL_ABS_PI"), @calc_int.thm("REAL_ABS_NUM")]))
  let t3613 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((z : Real)) < (p : Real) / real_of_num(2) && ((w : Real) == real_of_num(0) || abs(w) >= real_of_num(2) * p) → !(real_of_num(2) * z == p + w)")))
  let t3612 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_ADD"), @complexes.thm("RE_CX"), @complexes.thm("IM_II"), @realarith.thm("REAL_MUL_RID")]))
  let t3608 = @term_syntax.parse_term("Im")
  let t3611 = @tactics.first_x_assum(fn(x3610 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3609 : @kernel.Thm) => @equal.ap_term(t3608, x3609))(x3610))
  })
  let t3604 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac))
  let t3603 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), thm_store.get("CEXP_EQ")]))
  let t3601 = @tactics.conv_tac(@complexes.complex_ring)
  let t3600 = @equal.gsym(thm_store.get("CX_COS"))
  let t3602 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_SIN")), t3600, thm_store.get("SIN_PI"), thm_store.get("COS_PI")])), t3601), @tactics.all_tac])
  let t3624 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("-Cx(real_of_num(1)) == cexp(ii * Cx(pi))"), x3597 => @tactics.subst1_tac(x3597)), t3602), t3603), t3604), t3611), t3612), t3613), t3614), t3615), t3616), t3617), t3618), @calc_rat.real_arith_tac), t3623])
  let t3596 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(cexp(ii * (z : Cart[Real, 2])), 2) == -Cx(real_of_num(1)))"), x3593 => @tactics.assume_tac(x3593))
  let t3592 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(ii / Cx(real_of_num(2)) * (x : Cart[Real, 2]) == (y : Cart[Real, 2])) == (x == Cx(real_of_num(2)) * -(ii * y))"))]))
  let t3591 = @simp.asm_simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("ii * ((a : Cart[Real, 2]) / (Cx(real_of_num(2)) * ii) / ((b : Cart[Real, 2]) / Cx(real_of_num(2)))) == a / b"))]))
  let t3590 = @simp.rewrite_tac(@list.List([thm_store.get("catn"), thm_store.get("ctan"), thm_store.get("csin"), thm_store.get("ccos")]))
  let t3625 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3590), t3591), t3592), t3596), t3624)
  thm_store.set("CATN_CTAN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) < pi / real_of_num(2) → catn(ctan(z)) == z"), t3625))
}

///|
/// RE_CATN_BOUNDS
fn step_479() -> Unit raise {
  let t3679 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CX_LOG")), @complexes.thm("IM_CX"), thm_store.get("PI_NZ")]))
  let t3680 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_DIV")), @calc_rat.asm_real_arith_tac), t3679])
  let t3678 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (real_of_num(1) + Im((z : Cart[Real, 2]))) / (real_of_num(1) - Im(z))"), x3675 => @tactics.assume_tac(x3675))
  let t3672 = @equal.gsym(@complexes.thm("CX_DIV"))
  let t3673 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t3674 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), t3673, t3672]))
  let t3671 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_RNEG"), @equal.gsym(@complexes.thm("complex_sub"))]))
  let t3670 = @tactics.undisch_tac(@term_syntax.parse_term("Im(clog((Cx(real_of_num(1)) - -Cx(Im((z : Cart[Real, 2])))) / (Cx(real_of_num(1)) + -Cx(Im(z))))) == pi"))
  let t3669 = @list.List([@simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0")])), @tactics.all_tac])
  let t3668 = @tactics.subgoal_then(@term_syntax.parse_term("ii * (z : Cart[Real, 2]) == -Cx(Im(z))"), x3665 => @tactics.subst_all_tac(x3665))
  let t3664 = @simp.asm_rewrite_tac(@list.List([]))
  let t3663 = @tactics.undisch_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2])) == real_of_num(0) → abs(Im(z)) < real_of_num(1)"))
  let t3662 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_ADD_RID"), thm_store.get("IM_COMPLEX_DIV_LEMMA")]))
  let t3658 = @term_syntax.parse_term("Im")
  let t3661 = @tactics.disch_then(fn(x3660 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3659 : @kernel.Thm) => @equal.ap_term(t3658, x3659))(x3660))
  })
  let t3654 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_EXP"))]))
  let t3653 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_CLOG"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == ii) && !(z == -ii) → !((Cx(real_of_num(1)) - ii * z) / (Cx(real_of_num(1)) + ii * z) == Cx(real_of_num(0)))"))]))
  let t3652 = @simp.rewrite_tac(@list.List([thm_store.get("CX_EXP")]))
  let t3651 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((x : Cart[Real, 2]) == (y : Cart[Real, 2]) * (-Cx(real_of_num(1)) + (z : Cart[Real, 2]) * Cx(real_of_num(0)))) == (x + y == Cx(real_of_num(0)))"))]))
  let t3650 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_PI"), thm_store.get("COS_PI"), @complexes.thm("CX_NEG")]))
  let t3649 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("clog((Cx(real_of_num(1)) - ii * (z : Cart[Real, 2])) / (Cx(real_of_num(1)) + ii * z))"), thm_store.get("EULER")))
  let t3647 = @tactics.conv_tac(@complexes.complex_field)
  let t3646 = @tactics.repeat_tac(@tactics.pop_assum(x3643 => @tactics.mp_tac(x3643)))
  let t3648 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("!((Cx(real_of_num(1)) - ii * (z : Cart[Real, 2])) / (Cx(real_of_num(1)) + ii * z) == Cx(real_of_num(0)))"), fn(x3641 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x3641
    @meson.meson_tac(@list.List([th_1, thm_store.get("CLOG_WORKS")]))
  }), t3646), t3647), @tactics.all_tac])
  let t3640 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_div"))]))
  let t3638 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_II"), @complexes.thm("IM_II"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG")]))
  let t3639 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.disch_then(fn(x3632 : @kernel.Thm) -> @tactics.Tactic {
    let th = x3632
    let t3637 = @tactics.subst1_tac(th)
    @tactics.then_tac(@tactics.pop_assum(x3634 => @tactics.mp_tac(x3634)), t3637)
  })), t3638), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3631 = @tactics.subgoal_then(@term_syntax.parse_term("!((z : Cart[Real, 2]) == ii) && !(z == -ii)"), @tactics.strip_assume_tac)
  let t3630 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) < (x : Real) && x <= p) && !(x == p) → abs(x) < p")))
  let t3629 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < (p : Real) → abs(-(inv(real_of_num(2)) * x)) < p / real_of_num(2)")))
  let t3628 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_CX")]))
  let t3627 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3626 = @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))
  let t3681 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("catn"), @complexes.thm("complex_div"), @equal.gsym(@complexes.thm("CX_INV")), t3626])), t3627), t3628), t3629), t3630), t3631), t3639), t3640), @tactics.conj_tac), t3648), @tactics.disch_tac), t3649), t3650), t3651), t3652), t3653), t3654), t3661), t3662), @tactics.disch_tac), t3663), t3664), @tactics.disch_tac), t3668), t3669), t3670), t3671), t3674), t3678), t3680)
  thm_store.set("RE_CATN_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → abs(Re(catn(z))) < pi / real_of_num(2)"), t3681))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CATN
fn step_480() -> Unit raise {
  let t3708 = @tactics.conv_tac(@complexes.complex_field)
  let t3709 = @tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(x3705 => @tactics.mp_tac(x3705))), t3708)
  let t3704 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID"), @real.thm("POW_2_SQRT_ABS")]))
  let t3703 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3702 = @simp.simp_tac(@list.List([@complexes.thm("complex_norm")]))
  let t3710 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("IM_COMPLEX_DIV_LEMMA"), thm_store.get("RE_COMPLEX_DIV_LEMMA")])), t3702), t3703), t3704), t3709])
  let t3701 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3700 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("RE_ADD"), @complexes.thm("IM_SUB"), @complexes.thm("IM_ADD"), @complexes.thm("RE_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_II")]))
  let t3699 = @simp.rewrite_tac(@list.List([thm_store.get("catn")]))
  let t3698 = @simp.gen_rewrite_tac(fn(x3697 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3691 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3692 = @equal.rator_conv(x3691)
      fn(x3693 : @kernel.Term) -> @kernel.Thm raise {
        s3692(x3693)
      }
    })((fn(x3694 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3695 = @equal.land_conv(x3694)
      fn(x3696 : @kernel.Term) -> @kernel.Thm raise {
        s3695(x3696)
      }
    })(x3697))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t3689 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_II"), @complexes.thm("IM_II"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG")]))
  let t3690 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.disch_then(fn(x3683 : @kernel.Thm) -> @tactics.Tactic {
    let th = x3683
    let t3688 = @tactics.subst1_tac(th)
    @tactics.then_tac(@tactics.pop_assum(x3685 => @tactics.mp_tac(x3685)), t3688)
  })), t3689), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3682 = @tactics.subgoal_then(@term_syntax.parse_term("!((z : Cart[Real, 2]) == ii) && !(z == -ii)"), @tactics.strip_assume_tac)
  let t3711 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3682), t3690), t3698), t3699), @canal.complex_diff_tac), t3700), t3701), @tactics.conj_tac), t3710)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CATN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → has_complex_derivative(catn, inv(Cx(real_of_num(1)) + pow(z, 2)), at(z))"), t3711))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CATN
fn step_481() -> Unit raise {
  let t3712 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CATN")]))
  let t3713 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t3712)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CATN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → complex_differentiable(catn, at(z))"), t3713))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CATN
fn step_482() -> Unit raise {
  let t3714 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CATN")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CATN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → complex_differentiable(catn, within(at(z), s))"), t3714))
}

///|
/// Multivariate/transcendentals.ml:4388
fn step_483() -> Unit raise {
  let t3715 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CATN"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t3715)))
}

///|
/// CONTINUOUS_AT_CATN
fn step_484() -> Unit raise {
  let t3716 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CATN"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CATN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → continuous(catn, at(z))"), t3716))
}

///|
/// CONTINUOUS_WITHIN_CATN
fn step_485() -> Unit raise {
  let t3717 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CATN")]))
  thm_store.set("CONTINUOUS_WITHIN_CATN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → continuous(catn, within(at(z), s))"), t3717))
}

///|
/// CONTINUOUS_ON_CATN
fn step_486() -> Unit raise {
  let t3718 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CATN")]))
  thm_store.set("CONTINUOUS_ON_CATN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → continuous_on(catn, s)"), t3718))
}

///|
/// HOLOMORPHIC_ON_CATN
fn step_487() -> Unit raise {
  let t3719 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CATN")]))
  let t3720 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t3719)
  thm_store.set("HOLOMORPHIC_ON_CATN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Re(z) == real_of_num(0) → abs(Im(z)) < real_of_num(1)) → holomorphic_on(catn, s)"), t3720))
}

///|
/// atn
fn step_488() -> Unit raise {
  thm_store.set("atn", @pair.new_definition(@term_syntax.parse_term("(atn : (Real) -> Real)((x : Real)) == Re(catn(Cx(x)))")))
}

///|
/// CX_ATN
fn step_489() -> Unit raise {
  let t3741 = @tactics.conv_tac(@complexes.complex_ring)
  let t3740 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_SUB"), @complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_II"), @complexes.thm("CNJ_CX")]))
  let t3739 = @tactics.match_mp_tac(@meson.meson(@list.List([@complexes.thm("COMPLEX_NORM_CNJ")]), @term_syntax.parse_term("cnj((a : Cart[Real, 2])) == (b : Cart[Real, 2]) → norm(a) == norm(b)")))
  let t3738 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_ZERO")]))
  let t3737 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((b : Real) == real_of_num(0)) && (a : Real) == b → a / b == real_of_num(1)")))
  let t3736 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_div")), @complexes.thm("COMPLEX_NORM_DIV")]))
  let t3735 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_SUB"), thm_store.get("CEXP_CLOG"), @complexes.complex_field(@term_syntax.parse_term("!((a : Cart[Real, 2]) == Cx(real_of_num(0))) && !((b : Cart[Real, 2]) == Cx(real_of_num(0))) → !(a * inv(b) == Cx(real_of_num(0)))"))]))
  let t3733 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3732 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("RE_SUB"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t3729 = @term_syntax.parse_term("Re")
  let t3734 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.disch_then(fn(x3731 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3730 : @kernel.Thm) => @equal.ap_term(t3729, x3730))(x3731))
  })), t3732), t3733), @tactics.all_tac])
  let t3725 = @tactics.subgoal_then(@term_syntax.parse_term("!(Cx(real_of_num(1)) - ii * Cx((x : Real)) == Cx(real_of_num(0))) && !(Cx(real_of_num(1)) + ii * Cx(x) == Cx(real_of_num(0)))"), @tactics.strip_assume_tac)
  let t3724 = @tactics.match_mp_tac(thm_store.get("NORM_CEXP_IMAGINARY"))
  let t3723 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @calc_rat.real_arith(@term_syntax.parse_term("(inv(real_of_num(2)) * (x : Real) == real_of_num(0)) == (x == real_of_num(0))"))]))
  let t3721 = @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))
  let t3722 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("IM_MUL_II"), @equal.gsym(@complexes.thm("CX_INV")), t3721]))
  let t3742 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("atn"), thm_store.get("catn"), @equal.gsym(@complexes.thm("REAL")), @complexes.thm("real")]))), t3722), t3723), t3724), t3725), t3734), t3735), t3736), t3737), t3738), t3739), t3740), t3741)
  thm_store.set("CX_ATN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, Cx(atn(x)) == catn(Cx(x))"), t3742))
}

///|
/// ATN_TAN
fn step_490() -> Unit raise {
  let t3759 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_II"), @complexes.thm("IM_CX"), @complexes.thm("IM_NEG")]))
  let t3755 = @term_syntax.parse_term("Im")
  let t3758 = @tactics.disch_then(fn(x3757 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3756 : @kernel.Thm) => @equal.ap_term(t3755, x3756))(x3757))
  })
  let t3751 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("!((z : Cart[Real, 2]) == ii) && !(z == -ii) → !(pow(z, 2) == -Cx(real_of_num(1)))")))
  let t3750 = @tactics.match_mp_tac(thm_store.get("CTAN_CATN"))
  let t3749 = @simp.gen_rewrite_tac(fn(x3746 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3747 = @equal.rand_conv(x3746)
    fn(x3748 : @kernel.Term) -> @kernel.Thm raise {
      s3747(x3748)
    }
  }, @list.List([@equal.gsym(@complexes.thm("RE_CX"))]))
  let t3745 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_ATN")), @complexes.thm("RE_CX")])), @tactics.all_tac])
  let t3744 = @tactics.exists_tac(@term_syntax.parse_term("Re(ctan(catn(Cx((y : Real)))))"))
  let t3743 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3760 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("tan_def"), thm_store.get("atn")]))), t3743), t3744), @tactics.conj_tac), t3745), t3749), @tactics.ap_term_tac), t3750), t3751), @tactics.conj_tac), t3758), t3759), @calc_rat.real_arith_tac)
  thm_store.set("ATN_TAN", @tactics.prove(@term_syntax.parse_term("∀ y : Real, tan(atn(y)) == y"), t3760))
}

///|
/// ATN_BOUND
fn step_491() -> Unit raise {
  let t3763 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3762 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX")]))
  let t3761 = @tactics.match_mp_tac(thm_store.get("RE_CATN_BOUNDS"))
  let t3764 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("atn")]))), t3761), t3762), t3763)
  thm_store.set("ATN_BOUND", @tactics.prove(@term_syntax.parse_term("∀ y : Real, abs(atn(y)) < pi / real_of_num(2)"), t3764))
}

///|
/// ATN_BOUNDS
fn step_492() -> Unit raise {
  let t3765 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t3766 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("ATN_BOUND")), t3765), @calc_rat.real_arith_tac)
  thm_store.set("ATN_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -(pi / real_of_num(2)) < atn(y) && atn(y) < pi / real_of_num(2)"), t3766))
}

///|
/// TAN_ATN
fn step_493() -> Unit raise {
  let t3776 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX")]))
  let t3775 = @tactics.match_mp_tac(thm_store.get("CATN_CTAN"))
  let t3774 = @simp.gen_rewrite_tac(fn(x3771 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3772 = @equal.rand_conv(x3771)
    fn(x3773 : @kernel.Term) -> @kernel.Thm raise {
      s3772(x3773)
    }
  }, @list.List([@equal.gsym(@complexes.thm("RE_CX"))]))
  let t3770 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_TAN")), @complexes.thm("RE_CX")])), @tactics.all_tac])
  let t3769 = @tactics.exists_tac(@term_syntax.parse_term("Re(catn(ctan(Cx((x : Real)))))"))
  let t3768 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3767 = @simp.rewrite_tac(@list.List([thm_store.get("tan_def"), thm_store.get("atn")]))
  let t3777 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3767), t3768), t3769), @tactics.conj_tac), t3770), t3774), @tactics.ap_term_tac), t3775), t3776), @calc_rat.asm_real_arith_tac)
  thm_store.set("TAN_ATN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -(pi / real_of_num(2)) < x && x < pi / real_of_num(2) → atn(tan(x)) == x"), t3777))
}

///|
/// ATN_0
fn step_494() -> Unit raise {
  let t3786 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t3785 = @tactics.match_mp_tac(thm_store.get("TAN_ATN"))
  let t3787 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x3784 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3778 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3779 = @equal.land_conv(x3778)
      fn(x3780 : @kernel.Term) -> @kernel.Thm raise {
        s3779(x3780)
      }
    })((fn(x3781 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3782 = @equal.rand_conv(x3781)
      fn(x3783 : @kernel.Term) -> @kernel.Thm raise {
        s3782(x3783)
      }
    })(x3784))
  }, @list.List([@equal.sym(thm_store.get("TAN_0"))])), t3785), t3786), @calc_rat.real_arith_tac)
  thm_store.set("ATN_0", @tactics.prove(@term_syntax.parse_term("atn(real_of_num(0)) == real_of_num(0)"), t3787))
}

///|
/// ATN_1
fn step_495() -> Unit raise {
  let t3794 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t3793 = @tactics.match_mp_tac(thm_store.get("TAN_ATN"))
  let t3792 = @tactics.disch_then(fn(x3791 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3791))
  })
  let t3795 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.ap_term(@term_syntax.parse_term("atn"), thm_store.get("TAN_PI4"))), t3792), t3793), t3794), @calc_rat.real_arith_tac)
  thm_store.set("ATN_1", @tactics.prove(@term_syntax.parse_term("atn(real_of_num(1)) == pi / real_of_num(4)"), t3795))
}

///|
/// ATN_NEG
fn step_496() -> Unit raise {
  let t3803 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("ATN_BOUNDS")))
  let t3802 = @tactics.match_mp_tac(thm_store.get("TAN_ATN"))
  let t3801 = @tactics.disch_then(fn(x3800 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3800))
  })
  let t3796 = @simp.rewrite_tac(@list.List([thm_store.get("ATN_TAN")]))
  let t3804 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("atn((x : Real))"), thm_store.get("TAN_NEG")))), t3796), t3801), t3802), t3803), @calc_rat.real_arith_tac)
  thm_store.set("ATN_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, atn(-x) == -atn(x)"), t3804))
}

///|
/// ATN_MONO_LT
fn step_497() -> Unit raise {
  let t3815 = @simp.simp_tac(@list.List([thm_store.get("TAN_MONO_LE"), thm_store.get("ATN_BOUNDS")]))
  let t3814 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t3813 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t3812 = @simp.gen_rewrite_tac(fn(x3811 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3805 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3806 = @equal.land_conv(x3805)
      fn(x3807 : @kernel.Term) -> @kernel.Thm raise {
        s3806(x3807)
      }
    })((fn(x3808 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3809 = @equal.binop_conv(x3808)
      fn(x3810 : @kernel.Term) -> @kernel.Thm raise {
        s3809(x3810)
      }
    })(x3811))
  }, @list.List([@equal.gsym(thm_store.get("ATN_TAN"))]))
  let t3816 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3812), t3813), t3814), t3815)
  thm_store.set("ATN_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → atn(x) < atn(y)"), t3816))
}

///|
/// ATN_MONO_LT_EQ
fn step_498() -> Unit raise {
  let t3817 = @meson.meson_tac(@list.List([@real.thm("REAL_NOT_LE"), @realarith.thm("REAL_LE_LT"), thm_store.get("ATN_MONO_LT")]))
  thm_store.set("ATN_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (atn(x) < atn(y)) == (x < y)"), t3817))
}

///|
/// ATN_MONO_LE_EQ
fn step_499() -> Unit raise {
  let t3818 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), thm_store.get("ATN_MONO_LT_EQ")]))
  thm_store.set("ATN_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (atn(x) <= atn(y)) == (x <= y)"), t3818))
}

///|
/// ATN_INJ
fn step_500() -> Unit raise {
  let t3819 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM")), thm_store.get("ATN_MONO_LE_EQ")]))
  thm_store.set("ATN_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (atn(x) == atn(y)) == (x == y)"), t3819))
}

///|
/// ATN_POS_LT
fn step_501() -> Unit raise {
  let t3820 = @meson.meson_tac(@list.List([thm_store.get("ATN_0"), thm_store.get("ATN_MONO_LT_EQ")]))
  thm_store.set("ATN_POS_LT", @tactics.prove(@term_syntax.parse_term("(real_of_num(0) < atn((x : Real))) == (real_of_num(0) < x)"), t3820))
}

///|
/// ATN_POS_LE
fn step_502() -> Unit raise {
  let t3821 = @meson.meson_tac(@list.List([thm_store.get("ATN_0"), thm_store.get("ATN_MONO_LE_EQ")]))
  thm_store.set("ATN_POS_LE", @tactics.prove(@term_syntax.parse_term("(real_of_num(0) <= atn((x : Real))) == (real_of_num(0) <= x)"), t3821))
}

///|
/// ATN_LT_PI4_POS
fn step_503() -> Unit raise {
  let t3822 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("ATN_1")), thm_store.get("ATN_MONO_LT")]))
  thm_store.set("ATN_LT_PI4_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, x < real_of_num(1) → atn(x) < pi / real_of_num(4)"), t3822))
}

///|
/// ATN_LT_PI4_NEG
fn step_504() -> Unit raise {
  let t3823 = @equal.gsym(thm_store.get("ATN_NEG"))
  let t3824 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("ATN_1")), t3823, thm_store.get("ATN_MONO_LT")]))
  thm_store.set("ATN_LT_PI4_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) < x → -(pi / real_of_num(4)) < atn(x)"), t3824))
}

///|
/// ATN_LT_PI4
fn step_505() -> Unit raise {
  let t3834 = @simp.simp_tac(@list.List([thm_store.get("ATN_MONO_LT")]))
  let t3833 = @simp.gen_rewrite_tac(fn(x3832 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3826 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3827 = @equal.rand_conv(x3826)
      fn(x3828 : @kernel.Term) -> @kernel.Thm raise {
        s3827(x3828)
      }
    })((fn(x3829 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3830 = @equal.once_depth_conv(x3829)
      fn(x3831 : @kernel.Term) -> @kernel.Thm raise {
        s3830(x3831)
      }
    })(x3832))
  }, @list.List([@equal.gsym(thm_store.get("ATN_0"))]))
  let t3825 = @simp.simp_tac(@list.List([thm_store.get("ATN_LT_PI4_POS"), thm_store.get("ATN_LT_PI4_NEG"), thm_store.get("ATN_0")]))
  let t3835 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real) → real_of_num(0) < (y : Real)) && (x < real_of_num(0) → y < real_of_num(0)) && (x == real_of_num(0) → y == real_of_num(0)) && (x < (a : Real) → y < (b : Real)) && (-a < x → -b < y) → abs(x) < a → abs(y) < b")))), t3825), @tactics.conj_tac), t3833), t3834)
  thm_store.set("ATN_LT_PI4", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → abs(atn(x)) < pi / real_of_num(4)"), t3835))
}

///|
/// ATN_LE_PI4
fn step_506() -> Unit raise {
  let t3847 = @simp.simp_tac(@list.List([@realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE"), thm_store.get("PI_POS")]))
  let t3846 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM"), @calc_int.thm("REAL_ABS_NEG")]))
  let t3845 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ATN_1"), thm_store.get("ATN_NEG")]))
  let t3841 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (a : Real) → x == a || x == -a")))
  let t3842 = @tactics.disj_cases_then(x3838 => @tactics.subst1_tac(x3838))
  let t3844 = @tactics.first_assum(fn(x3843 : @kernel.Thm) -> @tactics.Tactic raise {
    t3842(t3841(x3843))
  })
  let t3837 = @simp.asm_simp_tac(@list.List([thm_store.get("ATN_LT_PI4")]))
  let t3836 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3848 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t3836), t3837), @tactics.disj2_tac), t3844), t3845), t3846), t3847)
  thm_store.set("ATN_LE_PI4", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) <= real_of_num(1) → abs(atn(x)) <= pi / real_of_num(4)"), t3848))
}

///|
/// COS_ATN_NZ
fn step_507() -> Unit raise {
  let t3850 = @simp.rewrite_tac(@list.List([thm_store.get("ATN_BOUNDS")]))
  let t3849 = @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))
  let t3851 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_LT_IMP_NZ"))), t3849), t3850)
  thm_store.set("COS_ATN_NZ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, !(cos(atn(x)) == real_of_num(0))"), t3851))
}

///|
/// TAN_SEC
fn step_508() -> Unit raise {
  let t3854 = @tactics.conv_tac(@calc_rat.real_field)
  let t3853 = @simp.rewrite_tac(@list.List([thm_store.get("tan")]))
  let t3852 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t3855 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("SIN_CIRCLE")), t3852), t3853), t3854)
  thm_store.set("TAN_SEC", @tactics.prove(@term_syntax.parse_term("∀ x : Real, !(cos(x) == real_of_num(0)) → real_of_num(1) + pow(tan(x), 2) == pow(inv(cos(x)), 2)"), t3855))
}

///|
/// COS_ATN
fn step_509() -> Unit raise {
  let t3856 = @simp.simp_tac(@list.List([thm_store.get("COS_TAN"), thm_store.get("ATN_BOUND"), thm_store.get("ATN_TAN")]))
  thm_store.set("COS_ATN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(atn(x)) == real_of_num(1) / sqrt(real_of_num(1) + pow(x, 2))"), t3856))
}

///|
/// SIN_ATN
fn step_510() -> Unit raise {
  let t3857 = @simp.simp_tac(@list.List([thm_store.get("SIN_TAN"), thm_store.get("ATN_BOUND"), thm_store.get("ATN_TAN")]))
  thm_store.set("SIN_ATN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(atn(x)) == x / sqrt(real_of_num(1) + pow(x, 2))"), t3857))
}

///|
/// ATN_ABS
fn step_511() -> Unit raise {
  let t3858 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ATN_NEG")]))
  let t3859 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realax.thm("real_abs"), thm_store.get("ATN_POS_LE")]))), @class.cond_cases_tac), t3858)
  thm_store.set("ATN_ABS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, atn(abs(x)) == abs(atn(x))"), t3859))
}

///|
/// ATN_ADD
fn step_512() -> Unit raise {
  let t3881 = @tactics.match_mp_tac(thm_store.get("TAN_ATN"))
  let t3880 = @tactics.conv_tac(@equal.sym_conv)
  let t3882 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3879 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3879))
  }), t3880), t3881), @calc_rat.asm_real_arith_tac)
  let t3875 = @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))
  let t3874 = @tactics.match_mp_tac(@real.thm("REAL_LT_IMP_NZ"))
  let t3883 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COS_ATN_NZ")])), t3874), t3875), @calc_rat.asm_real_arith_tac), t3882])
  let t3867 = @drule.part_match(fn(x3866 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x3866))
  }, thm_store.get("TAN_ADD"))
  let t3862 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([thm_store.get("ATN_TAN")]))])
  let t3860 = @term_syntax.parse_term("atn((tan(atn((x : Real))) + tan(atn((y : Real)))) / (real_of_num(1) - tan(atn(x)) * tan(atn(y))))")
  let t3861 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3860)
  let t3884 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3861), @tactics.conj_tac), t3862), fn(x3873 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x3872 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x3870 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x3869 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x3868 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t3867(x3868))
          })(@kernel.rand(x3869))
        })(@kernel.rand(x3870))
      })((fn(x3871 : @tactics.Goal) -> @kernel.Term {
        x3871.1
      })(x3872))
    })(x3873)(x3873)
  }), @tactics.ants_tac), t3883)
  thm_store.set("ATN_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(atn(x) + atn(y)) < pi / real_of_num(2) → atn(x) + atn(y) == atn((x + y) / (real_of_num(1) - x * y))"), t3884))
}

///|
/// ATN_INV
fn step_513() -> Unit raise {
  let t3892 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("ATN_BOUNDS")))
  let t3891 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ATN_POS_LT")]))
  let t3890 = @simp.rewrite_tac(@list.List([thm_store.get("ATN_BOUNDS"), @calc_rat.real_arith(@term_syntax.parse_term("(-((p : Real) / real_of_num(2)) < p / real_of_num(2) - (x : Real) && p / real_of_num(2) - x < p / real_of_num(2)) == (real_of_num(0) < x && x < p)"))]))
  let t3889 = @tactics.match_mp_tac(thm_store.get("TAN_ATN"))
  let t3887 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("TAN_COT"))]))
  let t3888 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("ATN_TAN")])), t3887])
  let t3885 = @term_syntax.parse_term("atn(inv(tan(atn((x : Real)))))")
  let t3886 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t3885)
  let t3893 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3886), @tactics.conj_tac), t3888), t3889), t3890), t3891), t3892), @calc_rat.asm_real_arith_tac)
  thm_store.set("ATN_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → atn(inv(x)) == pi / real_of_num(2) - atn(x)"), t3893))
}

///|
/// ATN_ADD_SMALL
fn step_514() -> Unit raise {
  let t3900 = @calc_rat.real_arith(@term_syntax.parse_term("inv((x : Real)) == real_of_num(1) / x"))
  let t3901 = @calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → real_of_num(0) < abs(x)"))
  let t3902 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("ATN_INV")), t3901, thm_store.get("ATN_MONO_LT_EQ"), t3900, @real.thm("REAL_LT_RDIV_EQ")]))
  let t3899 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ATN_ABS"))]))
  let t3898 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < (p : Real) - abs((y : Real)) || abs(y) < p - abs(x) → abs(x + y) < p")))
  let t3897 = @tactics.match_mp_tac(thm_store.get("ATN_ADD"))
  let t3896 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_DIV_1"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), thm_store.get("ATN_0")]))
  let t3894 = @term_syntax.parse_term("(y : Real) == real_of_num(0)")
  let t3895 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("(x : Real) == real_of_num(0)"), t3894]))
  let t3903 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3895), t3896), t3897), t3898), t3899), t3902), @calc_rat.asm_real_arith_tac)
  thm_store.set("ATN_ADD_SMALL", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x * y) < real_of_num(1) → atn(x) + atn(y) == atn((x + y) / (real_of_num(1) - x * y))"), t3903))
}

///|
/// MACHIN, MACHIN_EULER, MACHIN_GAUSS
fn step_515() -> Unit raise {
  let t3914 = @simp.rewrite_tac(@list.List([thm_store.get("ATN_1")]))
  let t3913 = @tactics.conv_tac(@equal.depth_conv(fn(x3911 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x3911
    let th1 = @drule.part_match(fn(x3912 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x3912))
    }, thm_store.get("ATN_ADD_SMALL"))(tm_1)
    let th2 = @bool.mp(th1, @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(@equal.lhand(@kernel.concl(th1)))))
    @equal.conv_rule(@equal.rand_conv(@equal.rand_conv(@calc_rat.real_rat_reduce_conv)), th2)
  }))
  let t3910 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), @realax.thm("REAL_ADD_LID")]))
  let t3909 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @real.thm("REAL_ADD_RDISTRIB")]))
  let t3907 = @equal.gsym(thm_store.get("ATN_NEG"))
  let t3908 = @simp.rewrite_tac(@list.List([@realax.thm("real_sub"), @equal.gsym(@calc_int.thm("REAL_MUL_RNEG")), t3907]))
  let t3906 = @tactics.conv_tac(@equal.once_depth_conv(fn(x3905 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x3905
    if @basics.is_binop(@term_syntax.parse_term("real_mul"), tm) {
      @equal.land_conv(@equal.rand_conv(@equal.top_depth_conv(@calc_num.num_conv)))(tm)
    } else {
      raise Failure("")
    }
  }))
  let t3915 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t3906), t3908), t3909), t3910), t3913), t3914)
  let t3916 = (@term_syntax.parse_term("real_of_num(4) * atn(real_of_num(1) / real_of_num(5)) - atn(real_of_num(1) / real_of_num(239)) == pi / real_of_num(4) && real_of_num(5) * atn(real_of_num(1) / real_of_num(7)) + real_of_num(2) * atn(real_of_num(3) / real_of_num(79)) == pi / real_of_num(4) && real_of_num(12) * atn(real_of_num(1) / real_of_num(18)) + (real_of_num(8) * atn(real_of_num(1) / real_of_num(57)) - real_of_num(5) * atn(real_of_num(1) / real_of_num(239))) == pi / real_of_num(4)"), t3915)
  match @bool.conjuncts_rule((fn(x3904 : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
    @tactics.prove(x3904.0, x3904.1)
  })(t3916)) {
    More(machin, tail=More(machin_euler, tail=More(machin_gauss, tail=Empty))) => {
      thm_store.set("MACHIN", machin)
      thm_store.set("MACHIN_EULER", machin_euler)
      thm_store.set("MACHIN_GAUSS", machin_gauss)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:4608:4")
  }
}

///|
/// ATN_ABS_LE_X
fn step_516() -> Unit raise {
  let t3946 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @realax.thm("REAL_MUL_LID")]))
  let t3945 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_ATN")), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("REAL_CX"), thm_store.get("ATN_0")]))
  let t3941 = @term_syntax.parse_term("Cx((x : Real))")
  let t3942 = @list.List([@term_syntax.parse_term("Cx(real_of_num(0))"), t3941])
  let t3947 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3944 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x3943 : @kernel.Thm) => @bool.specl(t3942, x3943))(x3944))
  }), t3945), t3946)
  let t3936 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Re((z : Cart[Real, 2]))"), @realarith.thm("REAL_LE_SQUARE")))
  let t3935 = @tactics.match_mp_tac(@real.thm("REAL_INV_LE_1"))
  let t3934 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV")]))
  let t3931 = @equal.gsym(@complexes.thm("CX_INV"))
  let t3932 = @equal.gsym(@complexes.thm("CX_ADD"))
  let t3933 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_POW")), t3932, t3931, @complexes.thm("COMPLEX_NORM_CX")]))
  let t3930 = @tactics.disch_then(fn(x3929 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x3929))
  })
  let t3937 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexes.thm("REAL")]))), t3930), t3933), t3934), t3935), t3936), @calc_rat.real_arith_tac)
  let t3925 = @simp.asm_rewrite_tac(@list.List([]))
  let t3924 = @tactics.match_mp_tac(thm_store.get("HAS_COMPLEX_DERIVATIVE_CATN"))
  let t3923 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"))
  let t3922 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3948 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("real")])), t3922), t3923), t3924), t3925), @calc_rat.real_arith_tac), t3937])), t3947])
  let t3921 = @simp.rewrite_tac(@list.List([@complexes.thm("CONVEX_REAL"), @sets.thm("IN")]))
  let t3917 = @term_syntax.parse_term("real_of_num(1)")
  let t3918 = @term_syntax.parse_term("real")
  let t3919 = @term_syntax.parse_term("(z : Cart[Real, 2]) => inv(Cx(real_of_num(1)) + pow(z, 2))")
  let t3920 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("catn"), t3919, t3918, t3917]), @canal.thm("COMPLEX_MVT")))
  let t3949 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3920), t3921), @tactics.ants_tac), t3948)
  thm_store.set("ATN_ABS_LE_X", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(atn(x)) <= abs(x)"), t3949))
}

///|
/// ATN_LE_X
fn step_517() -> Unit raise {
  let t3950 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t3951 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("ATN_ABS_LE_X")), t3950), @calc_rat.real_arith_tac)
  thm_store.set("ATN_LE_X", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → atn(x) <= x"), t3951))
}

///|
/// TAN_ABS_GE_X
fn step_518() -> Unit raise {
  let t3961 = @tactics.pop_assum(x3958 => @tactics.mp_tac(x3958))
  let t3957 = @tactics.match_mp_tac(thm_store.get("TAN_ATN"))
  let t3956 = @tactics.conv_tac(@equal.sym_conv)
  let t3955 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t3954 = @simp.rewrite_tac(@list.List([thm_store.get("ATN_ABS_LE_X")]))
  let t3953 = @tactics.exists_tac(@term_syntax.parse_term("abs(atn(tan((x : Real))))"))
  let t3952 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t3962 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3952), t3953), t3954), t3955), @tactics.ap_term_tac), t3956), t3957), t3961), @calc_rat.real_arith_tac)
  thm_store.set("TAN_ABS_GE_X", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < pi / real_of_num(2) → abs(x) <= abs(tan(x))"), t3962))
}

///|
/// TAN_TOTAL
fn step_519() -> Unit raise {
  let t3963 = @meson.meson_tac(@list.List([thm_store.get("TAN_ATN"), thm_store.get("ATN_TAN"), thm_store.get("ATN_BOUNDS")]))
  thm_store.set("TAN_TOTAL", @tactics.prove(@term_syntax.parse_term("∀ y : Real, existsunique((x : Real) => -(pi / real_of_num(2)) < x && x < pi / real_of_num(2) && tan(x) == y)"), t3963))
}

///|
/// TAN_TOTAL_POS
fn step_520() -> Unit raise {
  let t3964 = @meson.meson_tac(@list.List([thm_store.get("ATN_TAN"), thm_store.get("ATN_BOUNDS"), thm_store.get("ATN_POS_LE")]))
  thm_store.set("TAN_TOTAL_POS", @tactics.prove(@term_syntax.parse_term("∀ y : Real, real_of_num(0) <= y → (∃ x : Real, real_of_num(0) <= x && x < pi / real_of_num(2) && tan(x) == y)"), t3964))
}

///|
/// TAN_TOTAL_LEMMA
fn step_521() -> Unit raise {
  let t3970 = @tactics.pop_assum(x3967 => @tactics.mp_tac(x3967))
  let t3966 = @simp.rewrite_tac(@list.List([thm_store.get("ATN_TAN"), thm_store.get("ATN_BOUNDS"), thm_store.get("ATN_POS_LT")]))
  let t3965 = @tactics.exists_tac(@term_syntax.parse_term("atn((y : Real) + real_of_num(1))"))
  let t3971 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3965), t3966), t3970), @calc_rat.real_arith_tac)
  thm_store.set("TAN_TOTAL_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ y : Real, real_of_num(0) < y → (∃ x : Real, real_of_num(0) < x && x < pi / real_of_num(2) && y < tan(x))"), t3971))
}

///|
/// RE_POW_2
fn step_522() -> Unit raise {
  let t3972 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_2"), @complexes.thm("complex_mul"), @complexes.thm("RE")])), @calc_rat.real_arith_tac)
  thm_store.set("RE_POW_2", @tactics.prove(@term_syntax.parse_term("Re(pow((z : Cart[Real, 2]), 2)) == pow(Re(z), 2) - pow(Im(z), 2)"), t3972))
}

///|
/// IM_POW_2
fn step_523() -> Unit raise {
  let t3973 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_2"), @complexes.thm("complex_mul"), @complexes.thm("IM")])), @calc_rat.real_arith_tac)
  thm_store.set("IM_POW_2", @tactics.prove(@term_syntax.parse_term("Im(pow((z : Cart[Real, 2]), 2)) == real_of_num(2) * (Re(z) * Im(z))"), t3973))
}

///|
/// casn
fn step_524() -> Unit raise {
  thm_store.set("casn", @pair.new_definition(@term_syntax.parse_term("(casn : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == -ii * clog(ii * z + csqrt(Cx(real_of_num(1)) - pow(z, 2)))")))
}

///|
/// CASN_BODY_LEMMA
fn step_525() -> Unit raise {
  let t3974 = @tactics.conv_tac(@complexes.complex_field)
  let t3975 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)"), @complexes.thm("CSQRT")))), t3974)
  thm_store.set("CASN_BODY_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(ii * z + csqrt(Cx(real_of_num(1)) - pow(z, 2)) == Cx(real_of_num(0)))"), t3975))
}

///|
/// CSIN_CASN
fn step_526() -> Unit raise {
  let t3982 = @tactics.conv_tac(@complexes.complex_field)
  let t3981 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)"), @complexes.thm("CSQRT")))
  let t3980 = @simp.asm_simp_tac(@list.List([thm_store.get("CASN_BODY_LEMMA"), thm_store.get("CEXP_CLOG"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → ((z - inv(z)) / (Cx(real_of_num(2)) * ii) == (c : Cart[Real, 2])) == (pow(z, 2) - Cx(real_of_num(1)) == Cx(real_of_num(2)) * (ii * (c * z)))"))]))
  let t3979 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_NEG")]))
  let t3978 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_NEG"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t3977 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_II_2"), @equal.gsym(@complexes.thm("COMPLEX_POW_2"))]))
  let t3976 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC"), @complexes.thm("COMPLEX_NEG_NEG")]))
  let t3983 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("casn"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_RNEG")]))), t3976), t3977), t3978), t3979), t3980), t3981), t3982)
  thm_store.set("CSIN_CASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], csin(casn(z)) == z"), t3983))
}

///|
/// CASN_CSIN
fn step_527() -> Unit raise {
  let t4030 = @tactics.pop_assum(x4027 => @tactics.mp_tac(x4027))
  let t4026 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t4025 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_II")]))
  let t4024 = @tactics.match_mp_tac(thm_store.get("CLOG_CEXP"))
  let t4023 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(-(ii * (w : Cart[Real, 2])) == (z : Cart[Real, 2])) == (w == ii * z)"))]))
  let t4022 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("ii * (((a : Cart[Real, 2]) - (b : Cart[Real, 2])) / (Cx(real_of_num(2)) * ii)) + (a + b) / Cx(real_of_num(2)) == a"))]))
  let t4018 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI2"), thm_store.get("COS_NEG")]))
  let t4014 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == (p : Real) → x == p || x == -p")))
  let t4015 = @tactics.disj_cases_then(x4011 => @tactics.subst1_tac(x4011))
  let t4017 = @tactics.first_x_assum(fn(x4016 : @kernel.Thm) -> @tactics.Tactic raise {
    t4015(t4014(x4016))
  })
  let t4010 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_LE_REFL"), @realarith.thm("REAL_ENTIRE")]))
  let t4009 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_NEG"), thm_store.get("REAL_EXP_0"), @real.thm("REAL_INV_1"), @real.thm("REAL_SUB_REFL")]))
  let t4019 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_PI2"), thm_store.get("COS_PI2")]))), t4009), t4010), t4017), t4018), @calc_rat.real_arith_tac)
  let t4008 = @tactics.pop_assum(x4005 => @tactics.mp_tac(x4005))
  let t4004 = @tactics.match_mp_tac(thm_store.get("COS_POS_PI"))
  let t4003 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_ADD"), thm_store.get("REAL_EXP_POS_LT")]))
  let t4020 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))), t4003), t4004), t4008), @calc_rat.real_arith_tac), t4019])
  let t4002 = @tactics.first_x_assum(@tactics.disj_cases_then(@tactics.strip_assume_tac))
  let t4000 = @equal.gsym(@real.thm("REAL_SUB_RDISTRIB"))
  let t4001 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ADD_RDISTRIB")), t4000]))
  let t3999 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @equal.gsym(@realax.thm("real_sub"))]))
  let t3998 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_NEG"), thm_store.get("COS_NEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t3997 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_II"), @complexes.thm("RE_NEG"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_NEG")]))
  let t3996 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), thm_store.get("RE_CEXP"), thm_store.get("IM_CEXP")]))
  let t3995 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (r : Real) * inv(real_of_num(2)) || r * inv(real_of_num(2)) == real_of_num(0) && real_of_num(0) <= (i : Real) * inv(real_of_num(2))) == (real_of_num(0) < r || r == real_of_num(0) && real_of_num(0) <= i)"))]))
  let t3994 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @equal.gsym(@complexes.thm("CX_INV")), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX")]))
  let t3993 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_NEG"))]))
  let t4021 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@complexes.thm("POW_2_CSQRT")), t3993), t3994), t3995), t3996), t3997), t3998), t3999), t4001), t4002), t4020), @tactics.all_tac])
  let t3992 = @tactics.subgoal_then(@term_syntax.parse_term("csqrt(pow((cexp(ii * (z : Cart[Real, 2])) + inv(cexp(ii * z))) / Cx(real_of_num(2)), 2)) == (cexp(ii * z) + inv(cexp(ii * z))) / Cx(real_of_num(2))"), x3989 => @tactics.subst1_tac(x3989))
  let t3988 = @simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → Cx(real_of_num(1)) - pow((z - inv(z)) / (Cx(real_of_num(2)) * ii), 2) == pow((z + inv(z)) / Cx(real_of_num(2)), 2)"))]))
  let t3987 = @simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("casn"), @complexes.thm("COMPLEX_MUL_LNEG"), thm_store.get("CEXP_NEG")]))
  let t4031 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(x3984 => @tactics.assume_tac(x3984)))), t3987), t3988), t3992), t4021), t4022), t4023), t4024), t4025), t4026), t4030), @calc_rat.real_arith_tac)
  thm_store.set("CASN_CSIN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) < pi / real_of_num(2) || abs(Re(z)) == pi / real_of_num(2) && Im(z) == real_of_num(0) → casn(csin(z)) == z"), t4031))
}

///|
/// CASN_UNIQUE
fn step_528() -> Unit raise {
  let t4032 = @meson.meson_tac(@list.List([thm_store.get("CASN_CSIN")]))
  thm_store.set("CASN_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], csin(z) == w && (abs(Re(z)) < pi / real_of_num(2) || abs(Re(z)) == pi / real_of_num(2) && Im(z) == real_of_num(0)) → casn(w) == z"), t4032))
}

///|
/// CASN_0
fn step_529() -> Unit raise {
  let t4033 = @simp.rewrite_tac(@list.List([thm_store.get("casn"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_POW_2"), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("CSQRT_1"), thm_store.get("CLOG_1"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  thm_store.set("CASN_0", @tactics.prove(@term_syntax.parse_term("casn(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t4033))
}

///|
/// CASN_1
fn step_530() -> Unit raise {
  let t4038 = @tactics.conv_tac(@complexes.complex_ring)
  let t4037 = @simp.rewrite_tac(@list.List([thm_store.get("CLOG_II")]))
  let t4036 = @simp.rewrite_tac(@list.List([@complexes.thm("CSQRT_0"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t4035 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4034 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t4039 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("casn"), @equal.gsym(@complexes.thm("CX_POW")), t4034])), t4035), t4036), t4037), t4038)
  thm_store.set("CASN_1", @tactics.prove(@term_syntax.parse_term("casn(Cx(real_of_num(1))) == Cx(pi / real_of_num(2))"), t4039))
}

///|
/// CASN_NEG_1
fn step_531() -> Unit raise {
  let t4046 = @tactics.conv_tac(@complexes.complex_ring)
  let t4045 = @simp.rewrite_tac(@list.List([thm_store.get("CLOG_NEG_II")]))
  let t4044 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("COMPLEX_MUL_RNEG")]))
  let t4043 = @simp.rewrite_tac(@list.List([@complexes.thm("CSQRT_0"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t4042 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4040 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t4041 = @equal.gsym(@complexes.thm("CX_POW"))
  let t4047 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("casn"), @equal.gsym(@complexes.thm("CX_NEG")), t4041, t4040])), t4042), t4043), t4044), t4045), t4046)
  thm_store.set("CASN_NEG_1", @tactics.prove(@term_syntax.parse_term("casn(-Cx(real_of_num(1))) == -Cx(pi / real_of_num(2))"), t4047))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CASN
fn step_532() -> Unit raise {
  let t4126 = @simp.gen_rewrite_rule(fn(x4125 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4125
  }, @list.List([@equal.gsym(@real.thm("REAL_LT_SQUARE"))]))
  let t4128 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x4127 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4126(x4127))
  }))
  let t4121 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), thm_store.get("RE_POW_2"), thm_store.get("IM_POW_2")]))
  let t4120 = @tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT"))
  let t4119 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_norm")]))
  let t4118 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < ((n : Real) + (real_of_num(1) - ((b : Real) - a))) / real_of_num(2)) == (a + b - real_of_num(1) < n)"))]))
  let t4117 = @tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT"))
  let t4116 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < -(x : Real) + (y : Real)) == (x < y)"))]))
  let t4114 = @tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT"))
  let t4113 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM"), @realax.thm("REAL_ADD_LID"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < -(x : Real) + (y : Real)) == (x < y)"))]))
  let t4112 = @simp.simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_POS")]))
  let t4111 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (real_of_num(0) - (x : Real)) == real_of_num(1) + x"))]))
  let t4115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t4111), t4112), t4113), t4114), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4110 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM")]))
  let t4109 = @class.asm_cases_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2])) == real_of_num(0)"))
  let t4108 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(real_of_num(0) - real_of_num(2) * ((x : Real) * (y : Real)) == real_of_num(0)) == (x == real_of_num(0) || y == real_of_num(0))"))]))
  let t4107 = @simp.rewrite_tac(@list.List([@complexes.thm("csqrt"), @complexes.thm("IM_SUB"), @complexes.thm("RE_SUB"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX"), thm_store.get("IM_POW_2"), thm_store.get("RE_POW_2")]))
  let t4104 = @equal.gsym(@real.thm("REAL_LT_SQUARE_ABS"))
  let t4105 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(1) - (pow((z : Real), 2) - real_of_num(0))) == (pow(z, 2) < pow(real_of_num(1), 2))")), t4104]))
  let t4103 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LT"))
  let t4102 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @calc_int.thm("REAL_ABS_NUM"), @complexes.thm("RE"), @realax.thm("REAL_ADD_LID")]))
  let t4100 = @equal.gsym(@real.thm("REAL_LE_SQUARE_ABS"))
  let t4101 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= real_of_num(1) - (pow((z : Real), 2) - real_of_num(0))) == (pow(z, 2) <= pow(real_of_num(1), 2))")), t4100]))
  let t4099 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4098 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_SUB"), @complexes.thm("RE_SUB"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX"), thm_store.get("IM_POW_2"), thm_store.get("RE_POW_2"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_REFL")]))
  let t4097 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("csqrt")]))
  let t4106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  }), t4097), t4098), t4099), t4101), t4102), t4103), t4105), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t4095 = @class.asm_cases_tac(@term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0)"))
  let t4094 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_ADD"), @complexes.thm("RE_MUL_II")]))
  let t4093 = @tactics.match_mp_tac(thm_store.get("CONTINUOUS_AT_CLOG"))
  let t4091 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_POS"), @calc_int.thm("REAL_ABS_NUM"), @calc_num.thm("ARITH")]))
  let t4090 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t4089 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW2_ABS"))]))
  let t4088 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(1) - (x : Real) * x) == (pow(x, 2) < pow(real_of_num(1), 2))"))]))
  let t4087 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < real_of_num(1) + x"))]))
  let t4086 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (real_of_num(0) - (x : Real)) == real_of_num(1) + x"))]))
  let t4085 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(real_of_num(0) - real_of_num(2) * ((x : Real) * (y : Real)) == real_of_num(0)) == (x == real_of_num(0) || y == real_of_num(0))"))]))
  let t4084 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), thm_store.get("RE_POW_2"), thm_store.get("IM_POW_2")]))
  let t4083 = @tactics.match_mp_tac(thm_store.get("CONTINUOUS_AT_CSQRT"))
  let t4082 = @simp.simp_tac(@list.List([@canal.thm("CONTINUOUS_COMPLEX_POW"), @topology.thm("CONTINUOUS_SUB"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("CONTINUOUS_AT_ID")]))
  let t4081 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t4080 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4079 = @simp.simp_tac(@list.List([@canal.thm("CONTINUOUS_COMPLEX_MUL"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("CONTINUOUS_AT_ID")]))
  let t4092 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD")), t4079), t4080), t4081), t4082), t4083), t4084), t4085), @tactics.strip_tac), t4086), t4087), t4088), t4089), t4090), t4091), @tactics.all_tac])
  let t4078 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t4077 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4076 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t4075 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_COMPLEX_MUL"))
  let t4074 = @simp.rewrite_tac(@list.List([thm_store.get("casn")]))
  let t4073 = @simp.gen_rewrite_tac(fn(x4070 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4071 = @equal.land_conv(x4070)
    fn(x4072 : @kernel.Term) -> @kernel.Thm raise {
      s4071(x4072)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t4068 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG")]))
  let t4067 = @tactics.pop_assum(x4064 => @tactics.mp_tac(x4064))
  let t4063 = @tactics.disch_then(@tactics.disj_cases_then(x4060 => @tactics.subst_all_tac(x4060)))
  let t4059 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(pow((z : Cart[Real, 2]), 2) == Cx(real_of_num(1))) == (z == Cx(real_of_num(1)) || z == -Cx(real_of_num(1)))"))]))
  let t4058 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_CASN"), thm_store.get("CSIN_CIRCLE")]))
  let t4056 = @drule.match_mp(@complexes.complex_ring(@term_syntax.parse_term("ccos((z : Cart[Real, 2])) == Cx(real_of_num(0)) → pow(csin(z), 2) + pow(ccos(z), 2) == Cx(real_of_num(1)) → pow(csin(z), 2) == Cx(real_of_num(1))")))
  let t4069 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x4057 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4056(x4057))
  }), t4058), t4059), t4063), t4067), t4068), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4052 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("CENTRE_IN_BALL"), @real.thm("REAL_LT_01")]))
  let t4051 = @tactics.exists_tac(@term_syntax.parse_term("ball(((z : Cart[Real, 2]), real_of_num(1)))"))
  let t4050 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_CASN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CSIN"), thm_store.get("CONTINUOUS_AT_CSIN")]))
  let t4049 = @tactics.exists_tac(@term_syntax.parse_term("csin"))
  let t4048 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_INVERSE_BASIC"))
  let t4129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4048), t4049), t4050), t4051), t4052), @tactics.conj_tac), t4069), t4073), t4074), t4075), t4076), t4077), t4078), @tactics.conj_tac), t4092), t4093), t4094), t4095), t4106), t4107), t4108), t4109), t4110), t4115), @tactics.disch_tac), t4116), t4117), t4118), t4119), t4120), t4121), t4128), @calc_rat.real_arith_tac)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → has_complex_derivative(casn, inv(ccos(casn(z))), at(z))"), t4129))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CASN
fn step_533() -> Unit raise {
  let t4130 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CASN")]))
  let t4131 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t4130)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → complex_differentiable(casn, at(z))"), t4131))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CASN
fn step_534() -> Unit raise {
  let t4132 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CASN")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CASN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → complex_differentiable(casn, within(at(z), s))"), t4132))
}

///|
/// Multivariate/transcendentals.ml:4866
fn step_535() -> Unit raise {
  let t4133 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CASN"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t4133)))
}

///|
/// CONTINUOUS_AT_CASN
fn step_536() -> Unit raise {
  let t4134 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CASN"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → continuous(casn, at(z))"), t4134))
}

///|
/// CONTINUOUS_WITHIN_CASN
fn step_537() -> Unit raise {
  let t4135 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CASN")]))
  thm_store.set("CONTINUOUS_WITHIN_CASN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → continuous(casn, within(at(z), s))"), t4135))
}

///|
/// CONTINUOUS_ON_CASN
fn step_538() -> Unit raise {
  let t4136 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CASN")]))
  thm_store.set("CONTINUOUS_ON_CASN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → continuous_on(casn, s)"), t4136))
}

///|
/// HOLOMORPHIC_ON_CASN
fn step_539() -> Unit raise {
  let t4137 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CASN")]))
  let t4138 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t4137)
  thm_store.set("HOLOMORPHIC_ON_CASN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → holomorphic_on(casn, s)"), t4138))
}

///|
/// cacs
fn step_540() -> Unit raise {
  thm_store.set("cacs", @pair.new_definition(@term_syntax.parse_term("(cacs : (Cart[Real, 2]) -> Cart[Real, 2])((z : Cart[Real, 2])) == -ii * clog(z + ii * csqrt(Cx(real_of_num(1)) - pow(z, 2)))")))
}

///|
/// CACS_BODY_LEMMA
fn step_541() -> Unit raise {
  let t4139 = @tactics.conv_tac(@complexes.complex_field)
  let t4140 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)"), @complexes.thm("CSQRT")))), t4139)
  thm_store.set("CACS_BODY_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z + ii * csqrt(Cx(real_of_num(1)) - pow(z, 2)) == Cx(real_of_num(0)))"), t4140))
}

///|
/// CCOS_CACS
fn step_542() -> Unit raise {
  let t4147 = @tactics.conv_tac(@complexes.complex_field)
  let t4146 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)"), @complexes.thm("CSQRT")))
  let t4145 = @simp.asm_simp_tac(@list.List([thm_store.get("CACS_BODY_LEMMA"), thm_store.get("CEXP_CLOG"), @complexes.thm("COMPLEX_POW_II_2"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → ((z + inv(z)) / Cx(real_of_num(2)) == (c : Cart[Real, 2])) == (pow(z, 2) + Cx(real_of_num(1)) == Cx(real_of_num(2)) * (c * z))"))]))
  let t4144 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_NEG")]))
  let t4143 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_NEG"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t4142 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_II_2"), @equal.gsym(@complexes.thm("COMPLEX_POW_2"))]))
  let t4141 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC"), @complexes.thm("COMPLEX_NEG_NEG")]))
  let t4148 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("cacs"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_RNEG")]))), t4141), t4142), t4143), t4144), t4145), t4146), t4147)
  thm_store.set("CCOS_CACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ccos(cacs(z)) == z"), t4148))
}

///|
/// CACS_CCOS
fn step_543() -> Unit raise {
  let t4180 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t4179 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_MUL_II")]))
  let t4178 = @tactics.match_mp_tac(thm_store.get("CLOG_CEXP"))
  let t4177 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("(-(ii * (w : Cart[Real, 2])) == (z : Cart[Real, 2])) == (w == ii * z)"))]))
  let t4176 = @simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("((e : Cart[Real, 2]) + (e' : Cart[Real, 2])) / Cx(real_of_num(2)) + ii * (-ii * ((e - e') / Cx(real_of_num(2)))) == e"))]))
  let t4174 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NEG_SUB"), @realarith.thm("REAL_SUB_LE"), thm_store.get("REAL_EXP_MONO_LE")]))
  let t4173 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_MUL_RNEG")]))
  let t4172 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_PI"), @calc_int.thm("REAL_MUL_RZERO"), thm_store.get("COS_PI"), thm_store.get("SIN_0"), thm_store.get("COS_0")]))
  let t4171 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_POS_PI")]))
  let t4170 = @tactics.pop_assum(@tactics.repeat_tcl(@tactics.disj_cases_then)(@tactics.strip_assume_tac))
  let t4169 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_ADD"), thm_store.get("REAL_EXP_POS_LT"), @real.thm("REAL_LT_MUL_EQ")]))
  let t4167 = @equal.gsym(@real.thm("REAL_SUB_RDISTRIB"))
  let t4168 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ADD_RDISTRIB")), t4167]))
  let t4166 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @equal.gsym(@realax.thm("real_sub")), @real.thm("REAL_SUB_RNEG"), @realarith.thm("REAL_NEG_SUB")]))
  let t4165 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_NEG"), thm_store.get("COS_NEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t4164 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_II"), @complexes.thm("RE_NEG"), @complexes.thm("IM_MUL_II"), @complexes.thm("IM_NEG")]))
  let t4163 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), thm_store.get("RE_CEXP"), thm_store.get("IM_CEXP")]))
  let t4162 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (r : Real) * inv(real_of_num(2)) || r * inv(real_of_num(2)) == real_of_num(0) && real_of_num(0) <= -((i : Real) * inv(real_of_num(2)))) == (real_of_num(0) < r || r == real_of_num(0) && real_of_num(0) <= -i)"))]))
  let t4161 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG"), @real.thm("REAL_NEG_EQ_0")]))
  let t4160 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @equal.gsym(@complexes.thm("CX_INV")), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_SUB"), @complexes.thm("IM_SUB")]))
  let t4159 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_NEG"))]))
  let t4158 = @tactics.match_mp_tac(@complexes.thm("POW_2_CSQRT"))
  let t4175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("-pow((x : Cart[Real, 2]), 2) == pow(-ii * x, 2)"))])), t4158), t4159), t4160), t4161), t4162), t4163), t4164), t4165), t4166), t4168), t4169), t4170), t4171), @tactics.disj2_tac), t4172), t4173), t4174), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t4157 = @tactics.subgoal_then(@term_syntax.parse_term("csqrt(-pow((cexp(ii * (z : Cart[Real, 2])) - inv(cexp(ii * z))) / Cx(real_of_num(2)), 2)) == -ii * ((cexp(ii * z) - inv(cexp(ii * z))) / Cx(real_of_num(2)))"), x4154 => @tactics.subst1_tac(x4154))
  let t4153 = @simp.simp_tac(@list.List([thm_store.get("CEXP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → Cx(real_of_num(1)) - pow((z + inv(z)) / Cx(real_of_num(2)), 2) == -pow((z - inv(z)) / Cx(real_of_num(2)), 2)"))]))
  let t4152 = @simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("cacs"), @complexes.thm("COMPLEX_MUL_LNEG"), thm_store.get("CEXP_NEG")]))
  let t4181 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(x4149 => @tactics.assume_tac(x4149)))), t4152), t4153), t4157), t4175), t4176), t4177), t4178), t4179), t4180), @calc_rat.asm_real_arith_tac)
  thm_store.set("CACS_CCOS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) && Re(z) < pi || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) || Re(z) == pi && Im(z) <= real_of_num(0) → cacs(ccos(z)) == z"), t4181))
}

///|
/// CACS_UNIQUE
fn step_544() -> Unit raise {
  let t4182 = @meson.meson_tac(@list.List([thm_store.get("CACS_CCOS")]))
  thm_store.set("CACS_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], ccos(z) == w && (real_of_num(0) < Re(z) && Re(z) < pi || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) || Re(z) == pi && Im(z) <= real_of_num(0)) → cacs(w) == z"), t4182))
}

///|
/// CACS_0
fn step_545() -> Unit raise {
  let t4184 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t4183 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @equal.gsym(thm_store.get("CX_COS")), thm_store.get("COS_PI2")]))
  let t4185 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CACS_UNIQUE")), t4183), t4184), @calc_rat.real_arith_tac)
  thm_store.set("CACS_0", @tactics.prove(@term_syntax.parse_term("cacs(Cx(real_of_num(0))) == Cx(pi / real_of_num(2))"), t4185))
}

///|
/// CACS_1
fn step_546() -> Unit raise {
  let t4186 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @equal.gsym(thm_store.get("CX_COS")), thm_store.get("COS_0"), @realax.thm("REAL_LE_REFL")]))
  let t4187 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CACS_UNIQUE")), t4186)
  thm_store.set("CACS_1", @tactics.prove(@term_syntax.parse_term("cacs(Cx(real_of_num(1))) == Cx(real_of_num(0))"), t4187))
}

///|
/// CACS_NEG_1
fn step_547() -> Unit raise {
  let t4188 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @equal.gsym(thm_store.get("CX_COS")), thm_store.get("COS_PI"), @complexes.thm("CX_NEG"), @realax.thm("REAL_LE_REFL")]))
  let t4189 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CACS_UNIQUE")), t4188)
  thm_store.set("CACS_NEG_1", @tactics.prove(@term_syntax.parse_term("cacs(-Cx(real_of_num(1))) == Cx(pi)"), t4189))
}

///|
/// HAS_COMPLEX_DERIVATIVE_CACS
fn step_548() -> Unit raise {
  let t4325 = @simp.gen_rewrite_rule(fn(x4324 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4324
  }, @list.List([@equal.gsym(@real.thm("REAL_LT_SQUARE"))]))
  let t4327 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x4326 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4325(x4326))
  }))
  let t4320 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("RE_CX"), thm_store.get("RE_POW_2"), @complexes.thm("IM_SUB"), @complexes.thm("IM_CX"), thm_store.get("IM_POW_2")]))
  let t4319 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @simp.rewrite_rule(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))(@realarith.thm("REAL_LE_SQUARE")), @realarith.thm("REAL_LE_ADD")]))
  let t4315 = @term_syntax.parse_term("(x : Real) => pow(x, 2)")
  let t4318 = @tactics.disch_then(fn(x4317 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4316 : @kernel.Thm) => @equal.ap_term(t4315, x4316))(x4317))
  })
  let t4311 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_norm")]))
  let t4310 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == ((n : Real) + (real_of_num(1) - ((b : Real) - a))) / real_of_num(2)) == (a + b - real_of_num(1) == n)"))]))
  let t4309 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2"), @calc_int.thm("REAL_POW_NEG"), @calc_num.thm("ARITH"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4305 = @drule.match_mp(@real.thm("REAL_LT_MUL"))
  let t4307 = @tactics.disch_then(fn(x4306 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4305(x4306))
  })
  let t4301 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t4298 = @simp.gen_rewrite_rule(fn(x4297 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4297
  }, @list.List([@equal.gsym(@real.thm("REAL_LT_SQUARE"))]))
  let t4300 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x4299 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4298(x4299))
  }))
  let t4293 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), thm_store.get("RE_POW_2"), thm_store.get("IM_POW_2")]))
  let t4292 = @tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT"))
  let t4291 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_norm")]))
  let t4308 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < ((x : Real) + ((y : Real) - (z : Real))) / real_of_num(2)) == (z - y < x)"))])), t4291), t4292), t4293), t4300), t4301), t4307), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4290 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (norm(Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)) + (real_of_num(1) - (pow(Re(z), 2) - pow(Im(z), 2)))) / real_of_num(2)"), x4287 => @tactics.assume_tac(x4287))
  let t4283 = @term_syntax.parse_term("(x : Real) => pow(x, 2)")
  let t4286 = @tactics.disch_then(fn(x4285 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4284 : @kernel.Thm) => @equal.ap_term(t4283, x4284))(x4285))
  })
  let t4277 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) == real_of_num(0) → a == -b")))
  let t4279 = @tactics.disch_then(fn(x4278 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4277(x4278))
  })
  let t4272 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @calc_int.thm("REAL_POW_NEG"), @calc_num.thm("ARITH"), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_POS")]))
  let t4268 = @term_syntax.parse_term("(x : Real) => pow(x, 2)")
  let t4271 = @tactics.disch_then(fn(x4270 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4269 : @kernel.Thm) => @equal.ap_term(t4268, x4269))(x4270))
  })
  let t4262 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) == real_of_num(0) → a == -b")))
  let t4264 = @tactics.disch_then(fn(x4263 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4262(x4263))
  })
  let t4258 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4257 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM"), @realax.thm("REAL_ADD_LID")]))
  let t4256 = @simp.simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_POS")]))
  let t4255 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (real_of_num(0) - (x : Real)) == real_of_num(1) + x"))]))
  let t4273 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t4255), t4256), t4257), t4258), t4264), t4271), t4272), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4254 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM")]))
  let t4253 = @class.asm_cases_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2])) == real_of_num(0)"))
  let t4252 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(real_of_num(0) - real_of_num(2) * ((x : Real) * (y : Real)) == real_of_num(0)) == (x == real_of_num(0) || y == real_of_num(0))"))]))
  let t4251 = @simp.rewrite_tac(@list.List([@complexes.thm("csqrt"), @complexes.thm("IM_SUB"), @complexes.thm("RE_SUB"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX"), thm_store.get("IM_POW_2"), thm_store.get("RE_POW_2")]))
  let t4249 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_SUB_LT"), @misc.thm("ABS_SQUARE_LT_1")]))
  let t4248 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LT"))
  let t4247 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → x == real_of_num(0) → real_of_num(0) < (y : Real)")))
  let t4246 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_sub")), @complexes.thm("IM"), @realarith.thm("REAL_SUB_LT"), @real.thm("REAL_SUB_RZERO")]))
  let t4245 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @calc_int.thm("REAL_ABS_NUM"), @complexes.thm("RE"), @realax.thm("REAL_ADD_LID")]))
  let t4243 = @equal.gsym(@real.thm("REAL_LE_SQUARE_ABS"))
  let t4244 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= real_of_num(1) - (pow((z : Real), 2) - real_of_num(0))) == (pow(z, 2) <= pow(real_of_num(1), 2))")), t4243]))
  let t4242 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4241 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_SUB"), @complexes.thm("RE_SUB"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX"), thm_store.get("IM_POW_2"), thm_store.get("RE_POW_2"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("REAL_SUB_REFL")]))
  let t4250 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@complexes.thm("csqrt")])), t4241), t4242), t4244), t4245), t4246), t4247), t4248), t4249), @tactics.all_tac])
  let t4240 = @class.asm_cases_tac(@term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0)"))
  let t4239 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_ADD"), @complexes.thm("RE_MUL_II")]))
  let t4238 = @tactics.match_mp_tac(thm_store.get("CONTINUOUS_AT_CLOG"))
  let t4236 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_POS"), @calc_int.thm("REAL_ABS_NUM"), @calc_num.thm("ARITH")]))
  let t4235 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t4234 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW2_ABS"))]))
  let t4233 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(1) - (x : Real) * x) == (pow(x, 2) < pow(real_of_num(1), 2))"))]))
  let t4232 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < real_of_num(1) + x"))]))
  let t4231 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (real_of_num(0) - (x : Real)) == real_of_num(1) + x"))]))
  let t4230 = @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("(real_of_num(0) - real_of_num(2) * ((x : Real) * (y : Real)) == real_of_num(0)) == (x == real_of_num(0) || y == real_of_num(0))"))]))
  let t4229 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), thm_store.get("RE_POW_2"), thm_store.get("IM_POW_2")]))
  let t4228 = @tactics.match_mp_tac(thm_store.get("CONTINUOUS_AT_CSQRT"))
  let t4227 = @simp.simp_tac(@list.List([@canal.thm("CONTINUOUS_COMPLEX_POW"), @topology.thm("CONTINUOUS_SUB"), @topology.thm("CONTINUOUS_CONST"), @topology.thm("CONTINUOUS_AT_ID")]))
  let t4226 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t4225 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4224 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t4223 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_COMPLEX_MUL"))
  let t4222 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_AT_ID")]))
  let t4237 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD")), t4222), t4223), t4224), t4225), t4226), t4227), t4228), t4229), t4230), @tactics.strip_tac), t4231), t4232), t4233), t4234), t4235), t4236), @tactics.all_tac])
  let t4221 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t4220 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t4219 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t4218 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_COMPLEX_MUL"))
  let t4217 = @simp.rewrite_tac(@list.List([thm_store.get("cacs")]))
  let t4216 = @simp.gen_rewrite_tac(fn(x4213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4214 = @equal.land_conv(x4213)
    fn(x4215 : @kernel.Term) -> @kernel.Thm raise {
      s4214(x4215)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t4211 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_NEG"), @complexes.thm("IM_NEG")]))
  let t4210 = @tactics.pop_assum(x4207 => @tactics.mp_tac(x4207))
  let t4206 = @tactics.disch_then(@tactics.disj_cases_then(x4203 => @tactics.subst_all_tac(x4203)))
  let t4202 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(pow((z : Cart[Real, 2]), 2) == Cx(real_of_num(1))) == (z == Cx(real_of_num(1)) || z == -Cx(real_of_num(1)))"))]))
  let t4201 = @simp.rewrite_tac(@list.List([thm_store.get("CCOS_CACS"), thm_store.get("CSIN_CIRCLE")]))
  let t4199 = @drule.match_mp(@complexes.complex_ring(@term_syntax.parse_term("-csin((z : Cart[Real, 2])) == Cx(real_of_num(0)) → pow(csin(z), 2) + pow(ccos(z), 2) == Cx(real_of_num(1)) → pow(ccos(z), 2) == Cx(real_of_num(1))")))
  let t4212 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x4200 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4199(x4200))
  }), t4201), t4202), t4206), t4210), t4211), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4195 = @simp.rewrite_tac(@list.List([@topology.thm("OPEN_BALL"), @topology.thm("CENTRE_IN_BALL"), @real.thm("REAL_LT_01")]))
  let t4194 = @tactics.exists_tac(@term_syntax.parse_term("ball(((z : Cart[Real, 2]), real_of_num(1)))"))
  let t4193 = @simp.rewrite_tac(@list.List([thm_store.get("CCOS_CACS"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CCOS"), thm_store.get("CONTINUOUS_AT_CCOS")]))
  let t4192 = @tactics.exists_tac(@term_syntax.parse_term("ccos"))
  let t4191 = @tactics.match_mp_tac(@canal.thm("HAS_COMPLEX_DERIVATIVE_INVERSE_BASIC"))
  let t4190 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_INV")]))
  let t4328 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4190), t4191), t4192), t4193), t4194), t4195), @tactics.conj_tac), t4212), t4216), t4217), t4218), t4219), t4220), t4221), @tactics.conj_tac), t4237), t4238), t4239), t4240), t4250), t4251), t4252), t4253), t4254), t4273), t4279), t4286), t4290), t4308), t4309), t4310), t4311), t4318), t4319), t4320), t4327), @calc_rat.real_arith_tac)
  thm_store.set("HAS_COMPLEX_DERIVATIVE_CACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → has_complex_derivative(cacs, -inv(csin(cacs(z))), at(z))"), t4328))
}

///|
/// COMPLEX_DIFFERENTIABLE_AT_CACS
fn step_549() -> Unit raise {
  let t4329 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CACS")]))
  let t4330 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("complex_differentiable")])), t4329)
  thm_store.set("COMPLEX_DIFFERENTIABLE_AT_CACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → complex_differentiable(cacs, at(z))"), t4330))
}

///|
/// COMPLEX_DIFFERENTIABLE_WITHIN_CACS
fn step_550() -> Unit raise {
  let t4331 = @meson.meson_tac(@list.List([@canal.thm("COMPLEX_DIFFERENTIABLE_AT_WITHIN"), thm_store.get("COMPLEX_DIFFERENTIABLE_AT_CACS")]))
  thm_store.set("COMPLEX_DIFFERENTIABLE_WITHIN_CACS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → complex_differentiable(cacs, within(at(z), s))"), t4331))
}

///|
/// Multivariate/transcendentals.ml:5084
fn step_551() -> Unit raise {
  let t4332 = @drule.match_mp(@canal.thm("HAS_COMPLEX_DERIVATIVE_CHAIN"))(thm_store.get("HAS_COMPLEX_DERIVATIVE_CACS"))
  @canal.add_complex_differentiation_theorems(@bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@theorems.thm("FORALL_AND_THM")]))(t4332)))
}

///|
/// CONTINUOUS_AT_CACS
fn step_552() -> Unit raise {
  let t4333 = @meson.meson_tac(@list.List([thm_store.get("HAS_COMPLEX_DERIVATIVE_CACS"), @canal.thm("HAS_COMPLEX_DERIVATIVE_IMP_CONTINUOUS_AT")]))
  thm_store.set("CONTINUOUS_AT_CACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → continuous(cacs, at(z))"), t4333))
}

///|
/// CONTINUOUS_WITHIN_CACS
fn step_553() -> Unit raise {
  let t4334 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_WITHIN"), thm_store.get("CONTINUOUS_AT_CACS")]))
  thm_store.set("CONTINUOUS_WITHIN_CACS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ z : Cart[Real, 2], (Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → continuous(cacs, within(at(z), s))"), t4334))
}

///|
/// CONTINUOUS_ON_CACS
fn step_554() -> Unit raise {
  let t4335 = @meson.meson_tac(@list.List([@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"), thm_store.get("CONTINUOUS_AT_CACS")]))
  thm_store.set("CONTINUOUS_ON_CACS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → continuous_on(cacs, s)"), t4335))
}

///|
/// HOLOMORPHIC_ON_CACS
fn step_555() -> Unit raise {
  let t4336 = @meson.meson_tac(@list.List([@canal.thm("HAS_COMPLEX_DERIVATIVE_AT_WITHIN"), thm_store.get("HAS_COMPLEX_DERIVATIVE_CACS")]))
  let t4337 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("holomorphic_on")])), t4336)
  thm_store.set("HOLOMORPHIC_ON_CACS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && Im(z) == real_of_num(0) → abs(Re(z)) < real_of_num(1)) → holomorphic_on(cacs, s)"), t4337))
}

///|
/// CASN_RANGE_LEMMA
fn step_556() -> Unit raise {
  let t4372 = @simp.gen_rewrite_rule(fn(x4371 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4371
  }, @list.List([@equal.gsym(@real.thm("REAL_LT_SQUARE"))]))
  let t4374 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x4373 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4372(x4373))
  }))
  let t4367 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("RE"), @complexes.thm("IM")]))
  let t4366 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4365 = @tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT"))
  let t4364 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_norm")]))
  let t4363 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < ((n : Real) + (real_of_num(1) - ((b : Real) - a))) / real_of_num(2)) == (a + b - real_of_num(1) < n)"))]))
  let t4375 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT")), t4363), t4364), t4365), t4366), t4367), t4374), @calc_rat.real_arith_tac)
  let t4362 = @tactics.try_tac(@tactics.match_mp_tac(@real.thm("SQRT_POS_LT")))
  let t4361 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE")]))
  let t4359 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")])), @tactics.strip_tac)
  let t4358 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS"), @calc_int.thm("REAL_ABS_NUM"), @calc_num.thm("ARITH")]))
  let t4357 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t4360 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW2_ABS"))])), t4357), t4358), t4359])
  let t4376 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("pow(Re((z : Cart[Real, 2])), 2) < pow(real_of_num(1), 2)"), x4354 => @tactics.mp_tac(x4354)), t4360), @class.cond_cases_tac), t4361), t4362), @calc_rat.asm_real_arith_tac)
  let t4353 = @tactics.match_mp_tac(@real.thm("REAL_LT_RSQRT"))
  let t4352 = @simp.simp_tac(@list.List([@realarith.thm("REAL_LE_ADD"), @realarith.thm("REAL_POS"), @realarith.thm("REAL_LE_SQUARE"), @complexes.thm("RE")]))
  let t4377 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (real_of_num(0) - (z : Real)) == real_of_num(1) + z"))])), t4352), t4353), @calc_rat.real_arith_tac), t4376, t4375])
  let t4351 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4350 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @real.thm("SQRT_1")]))
  let t4349 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4348 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_LZERO"), @real.thm("REAL_SUB_RZERO")]))
  let t4346 = @term_syntax.parse_term("Im((z : Cart[Real, 2])) == real_of_num(0)")
  let t4347 = @tactics.map_every(@class.asm_cases_tac, @list.List([@term_syntax.parse_term("Re((z : Cart[Real, 2])) == real_of_num(0)"), t4346]))
  let t4345 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NEG_SUB"), @realarith.thm("REAL_ENTIRE"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH")]))
  let t4344 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_LZERO"), @real.thm("REAL_NEG_EQ_0"), @calc_int.thm("REAL_ABS_NEG")]))
  let t4343 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) * (i : Real) + i * r == real_of_num(2) * (r * i)"))]))
  let t4342 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_mul"))]))
  let t4341 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_mul"), @complexes.thm("RE"), @complexes.thm("IM")]))
  let t4340 = @simp.rewrite_tac(@list.List([@complexes.thm("csqrt"), @complexes.thm("IM_SUB"), @complexes.thm("RE_SUB"), @complexes.thm("COMPLEX_POW_2"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4339 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < -(i : Real) + (r : Real)) == (i < r)"))]))
  let t4338 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("RE_MUL_II")]))
  let t4378 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4338), t4339), t4340), t4341), t4342), t4343), t4344), t4345), t4347), t4348), t4349), t4350), t4351), t4377)
  thm_store.set("CASN_RANGE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) < real_of_num(1) → real_of_num(0) < Re(ii * z + csqrt(Cx(real_of_num(1)) - pow(z, 2)))"), t4378))
}

///|
/// CACS_RANGE_LEMMA
fn step_557() -> Unit raise {
  let t4380 = @simp.asm_simp_tac(@list.List([@complexes.thm("IM_NEG"), @complexes.thm("RE_NEG"), @complexes.thm("IM_ADD"), @complexes.thm("RE_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_MUL_II"), @complexes.thm("COMPLEX_POW_NEG"), @calc_num.thm("ARITH"), @calc_int.thm("REAL_ABS_NEG")]))
  let t4379 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(z : Cart[Real, 2])"), thm_store.get("CASN_RANGE_LEMMA")))
  let t4381 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4379), t4380), @calc_rat.real_arith_tac)
  thm_store.set("CACS_RANGE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) < real_of_num(1) → real_of_num(0) < Im(z + ii * csqrt(Cx(real_of_num(1)) - pow(z, 2)))"), t4381))
}

///|
/// RE_CASN
fn step_558() -> Unit raise {
  let t4382 = @simp.rewrite_tac(@list.List([thm_store.get("casn"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_NEG"), @complexes.thm("RE_MUL_II"), @calc_int.thm("REAL_NEG_NEG")]))
  thm_store.set("RE_CASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(casn(z)) == Im(clog(ii * z + csqrt(Cx(real_of_num(1)) - pow(z, 2))))"), t4382))
}

///|
/// RE_CACS
fn step_559() -> Unit raise {
  let t4383 = @simp.rewrite_tac(@list.List([thm_store.get("cacs"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("RE_NEG"), @complexes.thm("RE_MUL_II"), @calc_int.thm("REAL_NEG_NEG")]))
  thm_store.set("RE_CACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], Re(cacs(z)) == Im(clog(z + ii * csqrt(Cx(real_of_num(1)) - pow(z, 2))))"), t4383))
}

///|
/// CASN_BOUNDS
fn step_560() -> Unit raise {
  let t4386 = @simp.asm_simp_tac(@list.List([thm_store.get("CASN_RANGE_LEMMA")]))
  let t4385 = @tactics.match_mp_tac(thm_store.get("RE_CLOG_POS_LT_IMP"))
  let t4384 = @simp.rewrite_tac(@list.List([thm_store.get("RE_CASN")]))
  let t4387 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4384), t4385), t4386)
  thm_store.set("CASN_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) < real_of_num(1) → abs(Re(casn(z))) < pi / real_of_num(2)"), t4387))
}

///|
/// CACS_BOUNDS
fn step_561() -> Unit raise {
  let t4390 = @simp.asm_simp_tac(@list.List([thm_store.get("CACS_RANGE_LEMMA")]))
  let t4389 = @tactics.match_mp_tac(thm_store.get("IM_CLOG_POS_LT_IMP"))
  let t4388 = @simp.rewrite_tac(@list.List([thm_store.get("RE_CACS")]))
  let t4391 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4388), t4389), t4390)
  thm_store.set("CACS_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(z)) < real_of_num(1) → real_of_num(0) < Re(cacs(z)) && Re(cacs(z)) < pi"), t4391))
}

///|
/// RE_CACS_BOUNDS
fn step_562() -> Unit raise {
  let t4392 = @simp.simp_tac(@list.List([thm_store.get("CLOG_WORKS"), thm_store.get("CACS_BODY_LEMMA")]))
  let t4393 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RE_CACS")])), t4392)
  thm_store.set("RE_CACS_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], -pi < Re(cacs(z)) && Re(cacs(z)) <= pi"), t4393))
}

///|
/// RE_CACS_BOUND
fn step_563() -> Unit raise {
  let t4394 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t4395 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("RE_CACS_BOUNDS")), t4394), @calc_rat.real_arith_tac)
  thm_store.set("RE_CACS_BOUND", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(cacs(z))) <= pi"), t4395))
}

///|
/// RE_CASN_BOUNDS
fn step_564() -> Unit raise {
  let t4396 = @simp.simp_tac(@list.List([thm_store.get("CLOG_WORKS"), thm_store.get("CASN_BODY_LEMMA")]))
  let t4397 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RE_CASN")])), t4396)
  thm_store.set("RE_CASN_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], -pi < Re(casn(z)) && Re(casn(z)) <= pi"), t4397))
}

///|
/// RE_CASN_BOUND
fn step_565() -> Unit raise {
  let t4398 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t4399 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("RE_CASN_BOUNDS")), t4398), @calc_rat.real_arith_tac)
  thm_store.set("RE_CASN_BOUND", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], abs(Re(casn(z))) <= pi"), t4399))
}

///|
/// CCOS_CASN_NZ
fn step_566() -> Unit raise {
  let t4409 = @tactics.conv_tac(@complexes.complex_ring)
  let t4408 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)"), @complexes.thm("CSQRT")))
  let t4407 = @tactics.repeat_tac(@tactics.pop_assum(x4404 => @tactics.mp_tac(x4404)))
  let t4403 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("!(pow((x : Cart[Real, 2]), 2) + pow((y : Cart[Real, 2]), 2) == Cx(real_of_num(0))) → !(ii * x == y)")))
  let t4402 = @simp.simp_tac(@list.List([@complexes.thm("CSQRT"), @complexes.complex_field(@term_syntax.parse_term("pow((s : Cart[Real, 2]), 2) == Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2) → (pow(ii * z + s, 2) == -Cx(real_of_num(1))) == (ii * (s * z) == Cx(real_of_num(1)) - pow(z, 2))"))]))
  let t4401 = @simp.simp_tac(@list.List([thm_store.get("CEXP_CLOG"), thm_store.get("CASN_BODY_LEMMA"), @complexes.complex_field(@term_syntax.parse_term("!((x : Cart[Real, 2]) == Cx(real_of_num(0))) → ((x + inv(x)) / Cx(real_of_num(2)) == Cx(real_of_num(0))) == (pow(x, 2) == -Cx(real_of_num(1)))"))]))
  let t4400 = @complexes.complex_ring(@term_syntax.parse_term("-ii * (-ii * (z : Cart[Real, 2])) == -z"))
  let t4410 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccos"), thm_store.get("casn"), thm_store.get("CEXP_NEG"), @complexes.complex_ring(@term_syntax.parse_term("ii * (-ii * (z : Cart[Real, 2])) == z")), t4400])), t4401), t4402), @tactics.gen_tac), @tactics.strip_tac), t4403), t4407), t4408), t4409)
  thm_store.set("CCOS_CASN_NZ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(pow(z, 2) == Cx(real_of_num(1))) → !(ccos(casn(z)) == Cx(real_of_num(0)))"), t4410))
}

///|
/// CSIN_CACS_NZ
fn step_567() -> Unit raise {
  let t4420 = @tactics.conv_tac(@complexes.complex_ring)
  let t4419 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2)"), @complexes.thm("CSQRT")))
  let t4418 = @tactics.repeat_tac(@tactics.pop_assum(x4415 => @tactics.mp_tac(x4415)))
  let t4414 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("!(pow((x : Cart[Real, 2]), 2) + pow((y : Cart[Real, 2]), 2) == Cx(real_of_num(0))) → !(ii * x == y)")))
  let t4413 = @simp.simp_tac(@list.List([@complexes.thm("CSQRT"), @complexes.complex_field(@term_syntax.parse_term("pow((s : Cart[Real, 2]), 2) == Cx(real_of_num(1)) - pow((z : Cart[Real, 2]), 2) → (pow(z + ii * s, 2) == Cx(real_of_num(1))) == (ii * (s * z) == Cx(real_of_num(1)) - pow(z, 2))"))]))
  let t4412 = @simp.simp_tac(@list.List([thm_store.get("CEXP_CLOG"), thm_store.get("CACS_BODY_LEMMA"), @complexes.complex_field(@term_syntax.parse_term("!((x : Cart[Real, 2]) == Cx(real_of_num(0))) → ((x - inv(x)) / (Cx(real_of_num(2)) * ii) == Cx(real_of_num(0))) == (pow(x, 2) == Cx(real_of_num(1)))"))]))
  let t4411 = @complexes.complex_ring(@term_syntax.parse_term("-ii * (-ii * (z : Cart[Real, 2])) == -z"))
  let t4421 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csin"), thm_store.get("cacs"), thm_store.get("CEXP_NEG"), @complexes.complex_ring(@term_syntax.parse_term("ii * (-ii * (z : Cart[Real, 2])) == z")), t4411])), t4412), t4413), @tactics.gen_tac), @tactics.strip_tac), t4414), t4418), t4419), t4420)
  thm_store.set("CSIN_CACS_NZ", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(pow(z, 2) == Cx(real_of_num(1))) → !(csin(cacs(z)) == Cx(real_of_num(0)))"), t4421))
}

///|
/// CCOS_CSIN_CSQRT
fn step_568() -> Unit raise {
  let t4437 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) == real_of_num(0)) == (x == real_of_num(0))")), @real.thm("REAL_LT_RDIV_EQ"), @realax.thm("REAL_ADD_LID"), @realarith.thm("REAL_SUB_LT"), @real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @calc_int.thm("REAL_MUL_LZERO"), @realarith.thm("REAL_SUB_0"), thm_store.get("REAL_EXP_MONO_LT"), @real.thm("REAL_LT_SUB_RADD"), thm_store.get("REAL_EXP_INJ")]))
  let t4436 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_POS_LE")]))
  let t4433 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (y : Real) <= real_of_num(0) → real_of_num(0) <= -x * y")))
  let t4435 = @tactics.first_assum(fn(x4434 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t4433(x4434))
  })
  let t4429 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t4428 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL_EQ"), @misc.thm("REAL_HALF"), @realarith.thm("REAL_LT_ADD"), thm_store.get("REAL_EXP_POS_LT")]))
  let t4427 = @simp.rewrite_tac(@list.List([thm_store.get("RE_CCOS"), thm_store.get("IM_CCOS")]))
  let t4426 = @simp.rewrite_tac(@list.List([thm_store.get("CSIN_CIRCLE")]))
  let t4425 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_SYM")]))
  let t4424 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ_SUB_LADD")]))
  let t4423 = @tactics.match_mp_tac(@complexes.thm("CSQRT_UNIQUE"))
  let t4422 = @tactics.conv_tac(@equal.sym_conv)
  let t4438 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4422), t4423), t4424), t4425), t4426), t4427), t4428), @tactics.disj2_tac), t4429), t4435), t4436), t4437), @calc_rat.real_arith_tac)
  thm_store.set("CCOS_CSIN_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < cos(Re(z)) || cos(Re(z)) == real_of_num(0) && Im(z) * sin(Re(z)) <= real_of_num(0) → ccos(z) == csqrt(Cx(real_of_num(1)) - pow(csin(z), 2))"), t4438))
}

///|
/// CSIN_CCOS_CSQRT
fn step_569() -> Unit raise {
  let t4452 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) == real_of_num(0)) == (x == real_of_num(0))")), @real.thm("REAL_LT_RDIV_EQ"), @realax.thm("REAL_ADD_LID"), @realarith.thm("REAL_SUB_LT"), @real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @calc_int.thm("REAL_MUL_LZERO"), @realarith.thm("REAL_SUB_0"), thm_store.get("REAL_EXP_MONO_LT"), @real.thm("REAL_LT_SUB_RADD"), thm_store.get("REAL_EXP_INJ")]))
  let t4451 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_POS_LE")]))
  let t4450 = @tactics.repeat_tac(@tactics.pop_assum(x4447 => @tactics.mp_tac(x4447)))
  let t4446 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t4445 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL_EQ"), @misc.thm("REAL_HALF"), @realarith.thm("REAL_LT_ADD"), thm_store.get("REAL_EXP_POS_LT")]))
  let t4444 = @simp.rewrite_tac(@list.List([thm_store.get("RE_CSIN"), thm_store.get("IM_CSIN")]))
  let t4443 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@complexes.thm("COMPLEX_ADD_SYM")]))(thm_store.get("CSIN_CIRCLE"))]))
  let t4442 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_SYM")]))
  let t4441 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ_SUB_LADD")]))
  let t4440 = @tactics.match_mp_tac(@complexes.thm("CSQRT_UNIQUE"))
  let t4439 = @tactics.conv_tac(@equal.sym_conv)
  let t4453 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4439), t4440), t4441), t4442), t4443), t4444), t4445), @tactics.disj2_tac), t4446), t4450), t4451), t4452), @calc_rat.real_arith_tac)
  thm_store.set("CSIN_CCOS_CSQRT", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < sin(Re(z)) || sin(Re(z)) == real_of_num(0) && real_of_num(0) <= Im(z) * cos(Re(z)) → csin(z) == csqrt(Cx(real_of_num(1)) - pow(ccos(z), 2))"), t4453))
}

///|
/// CASN_CACS_SQRT_POS
fn step_570() -> Unit raise {
  let t4458 = @tactics.conv_tac(@complexes.complex_ring)
  let t4457 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CSQRT")]))
  let t4456 = @tactics.match_mp_tac(@complexes.thm("CSQRT_UNIQUE"))
  let t4455 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("(w : Cart[Real, 2]) == (z : Cart[Real, 2]) → ii * z + (s : Cart[Real, 2]) == s + ii * w")))
  let t4454 = @simp.rewrite_tac(@list.List([thm_store.get("casn"), thm_store.get("cacs")]))
  let t4459 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4454), @tactics.ap_term_tac), @tactics.ap_term_tac), t4455), t4456), t4457), t4458)
  thm_store.set("CASN_CACS_SQRT_POS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) → casn(z) == cacs(csqrt(Cx(real_of_num(1)) - pow(z, 2)))"), t4459))
}

///|
/// CACS_CASN_SQRT_POS
fn step_571() -> Unit raise {
  let t4464 = @tactics.conv_tac(@complexes.complex_ring)
  let t4463 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("CSQRT")]))
  let t4462 = @tactics.match_mp_tac(@complexes.thm("CSQRT_UNIQUE"))
  let t4461 = @tactics.match_mp_tac(@complexes.complex_ring(@term_syntax.parse_term("(w : Cart[Real, 2]) == (z : Cart[Real, 2]) → z + ii * (s : Cart[Real, 2]) == ii * s + w")))
  let t4460 = @simp.rewrite_tac(@list.List([thm_store.get("casn"), thm_store.get("cacs")]))
  let t4465 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4460), @tactics.ap_term_tac), @tactics.ap_term_tac), t4461), t4462), t4463), t4464)
  thm_store.set("CACS_CASN_SQRT_POS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) → cacs(z) == casn(csqrt(Cx(real_of_num(1)) - pow(z, 2)))"), t4465))
}

///|
/// CSIN_CACS
fn step_572() -> Unit raise {
  let t4471 = @simp.asm_rewrite_tac(@list.List([]))
  let t4470 = @tactics.match_mp_tac(thm_store.get("CACS_CASN_SQRT_POS"))
  let t4469 = @simp.gen_rewrite_tac(fn(x4466 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4467 = @equal.rand_conv(x4466)
    fn(x4468 : @kernel.Term) -> @kernel.Thm raise {
      s4467(x4468)
    }
  }, @list.List([@equal.gsym(thm_store.get("CSIN_CASN"))]))
  let t4472 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4469), @tactics.ap_term_tac), t4470), t4471)
  thm_store.set("CSIN_CACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) → csin(cacs(z)) == csqrt(Cx(real_of_num(1)) - pow(z, 2))"), t4472))
}

///|
/// CCOS_CASN
fn step_573() -> Unit raise {
  let t4478 = @simp.asm_rewrite_tac(@list.List([]))
  let t4477 = @tactics.match_mp_tac(thm_store.get("CASN_CACS_SQRT_POS"))
  let t4476 = @simp.gen_rewrite_tac(fn(x4473 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4474 = @equal.rand_conv(x4473)
    fn(x4475 : @kernel.Term) -> @kernel.Thm raise {
      s4474(x4475)
    }
  }, @list.List([@equal.gsym(thm_store.get("CCOS_CACS"))]))
  let t4479 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4476), @tactics.ap_term_tac), t4477), t4478)
  thm_store.set("CCOS_CASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Re(z) || Re(z) == real_of_num(0) && real_of_num(0) <= Im(z) → ccos(casn(z)) == csqrt(Cx(real_of_num(1)) - pow(z, 2))"), t4479))
}

///|
/// asn
fn step_574() -> Unit raise {
  thm_store.set("asn", @pair.new_definition(@term_syntax.parse_term("(asn : (Real) -> Real)((x : Real)) == Re(casn(Cx(x)))")))
}

///|
/// REAL_ASN
fn step_575() -> Unit raise {
  let t4497 = @equal.gsym(@complexes.thm("CX_SQRT"))
  let t4498 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t4499 = @simp.asm_simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_POW")), t4498, t4497, @realarith.thm("REAL_SUB_LE"), @misc.thm("ABS_SQUARE_LE_1"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_ADD_LID"), @real.thm("SQRT_POW_2")]))
  let t4496 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4495 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_SQUARE_NORM"), @complexes.thm("COMPLEX_SQNORM")]))
  let t4494 = @simp.simp_tac(@list.List([thm_store.get("CEXP_CLOG"), thm_store.get("CASN_BODY_LEMMA"), @vectors.thm("NORM_EQ_SQUARE")]))
  let t4493 = @tactics.match_mp_tac(thm_store.get("NORM_CEXP_IMAGINARY"))
  let t4492 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @real.thm("REAL_NEG_EQ_0")]))
  let t4491 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), thm_store.get("casn"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("IM_NEG"), @complexes.thm("IM_MUL_II")]))
  let t4489 = @term_syntax.parse_term("(x : Real)")
  let t4490 = @tactics.spec_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2]))"), t4489)
  let t4488 = @tactics.disch_then(fn(x4487 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x4487))
  })
  let t4483 = @simp.gen_rewrite_tac(fn(x4480 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4481 = @equal.land_conv(x4480)
    fn(x4482 : @kernel.Term) -> @kernel.Thm raise {
      s4481(x4482)
    }
  }, @list.List([@complexes.thm("REAL")]))
  let t4500 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))), t4483), t4488), t4490), t4491), @tactics.gen_tac), t4492), @tactics.disch_tac), t4493), t4494), t4495), t4496), t4499), @calc_rat.real_arith_tac)
  thm_store.set("REAL_ASN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) && abs(Re(z)) <= real_of_num(1) → real(casn(z))"), t4500))
}

///|
/// CX_ASN
fn step_576() -> Unit raise {
  let t4501 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), @complexes.thm("RE_CX"), @complexes.thm("REAL_CX"), thm_store.get("REAL_ASN")]))
  let t4502 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("asn")])), t4501)
  thm_store.set("CX_ASN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) <= real_of_num(1) → Cx(asn(x)) == casn(Cx(x))"), t4502))
}

///|
/// SIN_ASN
fn step_577() -> Unit raise {
  let t4504 = @simp.simp_tac(@list.List([thm_store.get("CX_ASN"), thm_store.get("CX_SIN"), thm_store.get("CSIN_CASN")]))
  let t4503 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))]))
  let t4505 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) <= (y : Real) && y <= real_of_num(1)) == (abs(y) <= real_of_num(1))"))])), t4503), t4504)
  thm_store.set("SIN_ASN", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -real_of_num(1) <= y && y <= real_of_num(1) → sin(asn(y)) == y"), t4505))
}

///|
/// ASN_SIN
fn step_578() -> Unit raise {
  let t4513 = @tactics.repeat_tac(@tactics.pop_assum(x4510 => @tactics.mp_tac(x4510)))
  let t4509 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t4508 = @tactics.match_mp_tac(thm_store.get("CASN_CSIN"))
  let t4507 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4506 = @simp.simp_tac(@list.List([thm_store.get("CX_ASN"), thm_store.get("SIN_BOUND"), thm_store.get("CX_SIN")]))
  let t4514 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))])), t4506), t4507), t4508), t4509), t4513), @calc_rat.real_arith_tac)
  thm_store.set("ASN_SIN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -(pi / real_of_num(2)) <= x && x <= pi / real_of_num(2) → asn(sin(x)) == x"), t4514))
}

///|
/// ASN_BOUNDS_LT
fn step_579() -> Unit raise {
  let t4516 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX")]))
  let t4515 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((y : Real))"), thm_store.get("CASN_BOUNDS")))
  let t4517 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("asn")]))), t4515), t4516), @calc_rat.real_arith_tac)
  thm_store.set("ASN_BOUNDS_LT", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -real_of_num(1) < y && y < real_of_num(1) → -(pi / real_of_num(2)) < asn(y) && asn(y) < pi / real_of_num(2)"), t4517))
}

///|
/// ASN_0
fn step_580() -> Unit raise {
  let t4518 = @simp.rewrite_tac(@list.List([thm_store.get("asn"), thm_store.get("CASN_0"), @complexes.thm("RE_CX")]))
  thm_store.set("ASN_0", @tactics.prove(@term_syntax.parse_term("asn(real_of_num(0)) == real_of_num(0)"), t4518))
}

///|
/// ASN_1
fn step_581() -> Unit raise {
  let t4519 = @simp.rewrite_tac(@list.List([thm_store.get("asn"), thm_store.get("CASN_1"), @complexes.thm("RE_CX")]))
  thm_store.set("ASN_1", @tactics.prove(@term_syntax.parse_term("asn(real_of_num(1)) == pi / real_of_num(2)"), t4519))
}

///|
/// ASN_NEG_1
fn step_582() -> Unit raise {
  let t4520 = @simp.rewrite_tac(@list.List([thm_store.get("asn"), @complexes.thm("CX_NEG"), thm_store.get("CASN_NEG_1"), @complexes.thm("RE_CX"), @complexes.thm("RE_NEG")]))
  thm_store.set("ASN_NEG_1", @tactics.prove(@term_syntax.parse_term("asn(-real_of_num(1)) == -(pi / real_of_num(2))"), t4520))
}

///|
/// ASN_BOUNDS
fn step_583() -> Unit raise {
  let t4531 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t4530 = @tactics.repeat_tac(@tactics.pop_assum(x4527 => @tactics.mp_tac(x4527)))
  let t4526 = @simp.asm_rewrite_tac(@list.List([]))
  let t4525 = @tactics.map_every(x4522 => @tactics.mp_tac(x4522), @list.List([thm_store.get("ASN_1"), thm_store.get("ASN_NEG_1"), @bool.spec(@term_syntax.parse_term("(y : Real)"), thm_store.get("ASN_BOUNDS_LT"))]))
  let t4521 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4532 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t4521), t4525), t4526), t4530), t4531), @calc_rat.real_arith_tac)
  thm_store.set("ASN_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -real_of_num(1) <= y && y <= real_of_num(1) → -(pi / real_of_num(2)) <= asn(y) && asn(y) <= pi / real_of_num(2)"), t4532))
}

///|
/// ASN_BOUNDS_PI2
fn step_584() -> Unit raise {
  let t4537 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t4536 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("ASN_BOUNDS")))
  let t4535 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_0"), thm_store.get("SIN_ASN"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → -real_of_num(1) <= x"))]))
  let t4533 = @term_syntax.parse_term("asn((x : Real))")
  let t4534 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("real_of_num(0)"), t4533]), thm_store.get("SIN_MONO_LE_EQ")))
  let t4538 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4534), t4535), t4536), t4537), @calc_rat.asm_real_arith_tac)
  thm_store.set("ASN_BOUNDS_PI2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= real_of_num(1) → real_of_num(0) <= asn(x) && asn(x) <= pi / real_of_num(2)"), t4538))
}

///|
/// ASN_NEG
fn step_585() -> Unit raise {
  let t4556 = @simp.asm_simp_tac(@list.List([thm_store.get("ASN_BOUNDS")]))
  let t4555 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= -(x : Real) && -x <= a) == (-a <= x && x <= a)"))]))
  let t4554 = @tactics.match_mp_tac(thm_store.get("ASN_SIN"))
  let t4553 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("SIN_NEG"))]))
  let t4552 = @tactics.first_assum(fn(x4539 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4539
    @simp.gen_rewrite_tac(fn(x4551 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4547 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4541 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4542 = @equal.land_conv(x4541)
          fn(x4543 : @kernel.Term) -> @kernel.Thm raise {
            s4542(x4543)
          }
        })((fn(x4544 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4545 = @equal.rand_conv(x4544)
          fn(x4546 : @kernel.Term) -> @kernel.Thm raise {
            s4545(x4546)
          }
        })(x4547))
      })((fn(x4548 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4549 = @equal.rand_conv(x4548)
        fn(x4550 : @kernel.Term) -> @kernel.Thm raise {
          s4549(x4550)
        }
      })(x4551))
    }, @list.List([@equal.gsym(@drule.match_mp(thm_store.get("SIN_ASN"))(th))]))
  })
  let t4557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4552), t4553), t4554), t4555), t4556)
  thm_store.set("ASN_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → asn(-x) == -asn(x)"), t4557))
}

///|
/// COS_ASN_NZ
fn step_586() -> Unit raise {
  let t4561 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_NEG")), @complexes.thm("CX_INJ")]))
  let t4560 = @simp.simp_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(pow((x : Cart[Real, 2]), 2) == Cx(real_of_num(1))) == (x == Cx(real_of_num(1)) || x == -Cx(real_of_num(1)))"))]))
  let t4559 = @tactics.match_mp_tac(thm_store.get("CCOS_CASN_NZ"))
  let t4558 = @simp.simp_tac(@list.List([thm_store.get("CX_ASN"), thm_store.get("CX_COS"), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) < (x : Real) && x < real_of_num(1) → abs(x) <= real_of_num(1)"))]))
  let t4562 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))])), t4558), @tactics.gen_tac), @tactics.strip_tac), t4559), t4560), t4561), @calc_rat.asm_real_arith_tac)
  thm_store.set("COS_ASN_NZ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) < x && x < real_of_num(1) → !(cos(asn(x)) == real_of_num(0))"), t4562))
}

///|
/// ASN_MONO_LT_EQ
fn step_587() -> Unit raise {
  let t4568 = @tactics.then_tac(@tactics.binop_tac, @tactics.match_mp_tac(thm_store.get("SIN_ASN")))
  let t4567 = @tactics.match_mp_tac(thm_store.get("ASN_BOUNDS"))
  let t4566 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t4565 = @tactics.match_mp_tac(thm_store.get("SIN_MONO_LT_EQ"))
  let t4569 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4565), t4566), @tactics.conj_tac), t4567), t4568])
  let t4564 = @tactics.exists_tac(@term_syntax.parse_term("sin(asn((x : Real))) < sin(asn((y : Real)))"))
  let t4563 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t4570 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4563), t4564), @tactics.conj_tac), t4569), @calc_rat.asm_real_arith_tac)
  thm_store.set("ASN_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x) <= real_of_num(1) && abs(y) <= real_of_num(1) → (asn(x) < asn(y)) == (x < y)"), t4570))
}

///|
/// ASN_MONO_LE_EQ
fn step_588() -> Unit raise {
  let t4572 = @simp.asm_simp_tac(@list.List([thm_store.get("ASN_MONO_LT_EQ")]))
  let t4571 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]))
  let t4573 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4571), t4572)
  thm_store.set("ASN_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x) <= real_of_num(1) && abs(y) <= real_of_num(1) → (asn(x) <= asn(y)) == (x <= y)"), t4573))
}

///|
/// ASN_MONO_LT
fn step_589() -> Unit raise {
  let t4574 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_FORALL")), @tactics.gen_tac))
  let t4575 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("ASN_MONO_LT_EQ")), t4574), @calc_rat.real_arith_tac)
  thm_store.set("ASN_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -real_of_num(1) <= x && x < y && y <= real_of_num(1) → asn(x) < asn(y)"), t4575))
}

///|
/// ASN_MONO_LE
fn step_590() -> Unit raise {
  let t4576 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_FORALL")), @tactics.gen_tac))
  let t4577 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("ASN_MONO_LE_EQ")), t4576), @calc_rat.real_arith_tac)
  thm_store.set("ASN_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -real_of_num(1) <= x && x <= y && y <= real_of_num(1) → asn(x) <= asn(y)"), t4577))
}

///|
/// COS_ASN
fn step_591() -> Unit raise {
  let t4580 = @meson.asm_meson_tac(@list.List([thm_store.get("SIN_ASN"), thm_store.get("SIN_CIRCLE"), @realax.thm("REAL_ADD_SYM")]))
  let t4579 = @simp.asm_simp_tac(@list.List([thm_store.get("ASN_BOUNDS"), thm_store.get("COS_POS_PI_LE"), @real.thm("REAL_EQ_SUB_RADD")]))
  let t4578 = @tactics.match_mp_tac(@equal.gsym(@real.thm("SQRT_UNIQUE")))
  let t4581 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4578), t4579), t4580)
  thm_store.set("COS_ASN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → cos(asn(x)) == sqrt(real_of_num(1) - pow(x, 2))"), t4581))
}

///|
/// acs
fn step_592() -> Unit raise {
  thm_store.set("acs", @pair.new_definition(@term_syntax.parse_term("(acs : (Real) -> Real)((x : Real)) == Re(cacs(Cx(x)))")))
}

///|
/// REAL_ACS
fn step_593() -> Unit raise {
  let t4599 = @equal.gsym(@complexes.thm("CX_SQRT"))
  let t4600 = @equal.gsym(@complexes.thm("CX_SUB"))
  let t4601 = @simp.asm_simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_POW")), t4600, t4599, @realarith.thm("REAL_SUB_LE"), @misc.thm("ABS_SQUARE_LE_1"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_ADD_LID"), @real.thm("SQRT_POW_2")]))
  let t4598 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4597 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_SQUARE_NORM"), @complexes.thm("COMPLEX_SQNORM")]))
  let t4596 = @simp.simp_tac(@list.List([thm_store.get("CEXP_CLOG"), thm_store.get("CACS_BODY_LEMMA"), @vectors.thm("NORM_EQ_SQUARE")]))
  let t4595 = @tactics.match_mp_tac(thm_store.get("NORM_CEXP_IMAGINARY"))
  let t4594 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @real.thm("REAL_NEG_EQ_0")]))
  let t4593 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), thm_store.get("cacs"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("IM_NEG"), @complexes.thm("IM_MUL_II")]))
  let t4591 = @term_syntax.parse_term("(x : Real)")
  let t4592 = @tactics.spec_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2]))"), t4591)
  let t4590 = @tactics.disch_then(fn(x4589 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x4589))
  })
  let t4585 = @simp.gen_rewrite_tac(fn(x4582 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4583 = @equal.land_conv(x4582)
    fn(x4584 : @kernel.Term) -> @kernel.Thm raise {
      s4583(x4584)
    }
  }, @list.List([@complexes.thm("REAL")]))
  let t4602 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))), t4585), t4590), t4592), t4593), @tactics.gen_tac), t4594), @tactics.disch_tac), t4595), t4596), t4597), t4598), t4601), @calc_rat.real_arith_tac)
  thm_store.set("REAL_ACS", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real(z) && abs(Re(z)) <= real_of_num(1) → real(cacs(z))"), t4602))
}

///|
/// CX_ACS
fn step_594() -> Unit raise {
  let t4603 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), @complexes.thm("RE_CX"), @complexes.thm("REAL_CX"), thm_store.get("REAL_ACS")]))
  let t4604 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("acs")])), t4603)
  thm_store.set("CX_ACS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) <= real_of_num(1) → Cx(acs(x)) == cacs(Cx(x))"), t4604))
}

///|
/// COS_ACS
fn step_595() -> Unit raise {
  let t4606 = @simp.simp_tac(@list.List([thm_store.get("CX_ACS"), thm_store.get("CX_COS"), thm_store.get("CCOS_CACS")]))
  let t4605 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))]))
  let t4607 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) <= (y : Real) && y <= real_of_num(1)) == (abs(y) <= real_of_num(1))"))])), t4605), t4606)
  thm_store.set("COS_ACS", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -real_of_num(1) <= y && y <= real_of_num(1) → cos(acs(y)) == y"), t4607))
}

///|
/// ACS_COS
fn step_596() -> Unit raise {
  let t4611 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_CX"), @complexes.thm("RE_CX")]))
  let t4610 = @tactics.match_mp_tac(thm_store.get("CACS_CCOS"))
  let t4609 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4608 = @simp.simp_tac(@list.List([thm_store.get("CX_ACS"), thm_store.get("COS_BOUND"), thm_store.get("CX_COS")]))
  let t4612 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))])), t4608), t4609), t4610), t4611), @calc_rat.asm_real_arith_tac)
  thm_store.set("ACS_COS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= pi → acs(cos(x)) == x"), t4612))
}

///|
/// ACS_BOUNDS_LT
fn step_597() -> Unit raise {
  let t4614 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX")]))
  let t4613 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((y : Real))"), thm_store.get("CACS_BOUNDS")))
  let t4615 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("acs")]))), t4613), t4614), @calc_rat.real_arith_tac)
  thm_store.set("ACS_BOUNDS_LT", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -real_of_num(1) < y && y < real_of_num(1) → real_of_num(0) < acs(y) && acs(y) < pi"), t4615))
}

///|
/// ACS_0
fn step_598() -> Unit raise {
  let t4616 = @simp.rewrite_tac(@list.List([thm_store.get("acs"), thm_store.get("CACS_0"), @complexes.thm("RE_CX")]))
  thm_store.set("ACS_0", @tactics.prove(@term_syntax.parse_term("acs(real_of_num(0)) == pi / real_of_num(2)"), t4616))
}

///|
/// ACS_1
fn step_599() -> Unit raise {
  let t4617 = @simp.rewrite_tac(@list.List([thm_store.get("acs"), thm_store.get("CACS_1"), @complexes.thm("RE_CX")]))
  thm_store.set("ACS_1", @tactics.prove(@term_syntax.parse_term("acs(real_of_num(1)) == real_of_num(0)"), t4617))
}

///|
/// ACS_NEG_1
fn step_600() -> Unit raise {
  let t4618 = @simp.rewrite_tac(@list.List([thm_store.get("acs"), @complexes.thm("CX_NEG"), thm_store.get("CACS_NEG_1"), @complexes.thm("RE_CX"), @complexes.thm("RE_NEG")]))
  thm_store.set("ACS_NEG_1", @tactics.prove(@term_syntax.parse_term("acs(-real_of_num(1)) == pi"), t4618))
}

///|
/// ACS_BOUNDS
fn step_601() -> Unit raise {
  let t4629 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t4628 = @tactics.repeat_tac(@tactics.pop_assum(x4625 => @tactics.mp_tac(x4625)))
  let t4624 = @simp.asm_rewrite_tac(@list.List([]))
  let t4623 = @tactics.map_every(x4620 => @tactics.mp_tac(x4620), @list.List([thm_store.get("ACS_1"), thm_store.get("ACS_NEG_1"), @bool.spec(@term_syntax.parse_term("(y : Real)"), thm_store.get("ACS_BOUNDS_LT"))]))
  let t4619 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4630 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t4619), t4623), t4624), t4628), t4629), @calc_rat.real_arith_tac)
  thm_store.set("ACS_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ y : Real, -real_of_num(1) <= y && y <= real_of_num(1) → real_of_num(0) <= acs(y) && acs(y) <= pi"), t4630))
}

///|
/// ACS_NEG
fn step_602() -> Unit raise {
  let t4650 = @simp.asm_simp_tac(@list.List([thm_store.get("ACS_BOUNDS")]))
  let t4649 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (p : Real) - (x : Real) && p - x <= p) == (real_of_num(0) <= x && x <= p)"))]))
  let t4648 = @tactics.match_mp_tac(thm_store.get("ACS_COS"))
  let t4647 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) + (y : Real) == y - x"))]))
  let t4646 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COS_PERIODIC_PI"))]))
  let t4645 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("COS_NEG"))]))
  let t4644 = @tactics.first_assum(fn(x4631 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4631
    @simp.gen_rewrite_tac(fn(x4643 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4639 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4633 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4634 = @equal.land_conv(x4633)
          fn(x4635 : @kernel.Term) -> @kernel.Thm raise {
            s4634(x4635)
          }
        })((fn(x4636 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4637 = @equal.rand_conv(x4636)
          fn(x4638 : @kernel.Term) -> @kernel.Thm raise {
            s4637(x4638)
          }
        })(x4639))
      })((fn(x4640 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4641 = @equal.rand_conv(x4640)
        fn(x4642 : @kernel.Term) -> @kernel.Thm raise {
          s4641(x4642)
        }
      })(x4643))
    }, @list.List([@equal.gsym(@drule.match_mp(thm_store.get("COS_ACS"))(th))]))
  })
  let t4651 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4644), t4645), t4646), t4647), t4648), t4649), t4650)
  thm_store.set("ACS_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → acs(-x) == pi - acs(x)"), t4651))
}

///|
/// SIN_ACS_NZ
fn step_603() -> Unit raise {
  let t4655 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_NEG")), @complexes.thm("CX_INJ")]))
  let t4654 = @simp.simp_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(pow((x : Cart[Real, 2]), 2) == Cx(real_of_num(1))) == (x == Cx(real_of_num(1)) || x == -Cx(real_of_num(1)))"))]))
  let t4653 = @tactics.match_mp_tac(thm_store.get("CSIN_CACS_NZ"))
  let t4652 = @simp.simp_tac(@list.List([thm_store.get("CX_ACS"), thm_store.get("CX_SIN"), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) < (x : Real) && x < real_of_num(1) → abs(x) <= real_of_num(1)"))]))
  let t4656 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))])), t4652), @tactics.gen_tac), @tactics.strip_tac), t4653), t4654), t4655), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_ACS_NZ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) < x && x < real_of_num(1) → !(sin(acs(x)) == real_of_num(0))"), t4656))
}

///|
/// ACS_MONO_LT_EQ
fn step_604() -> Unit raise {
  let t4662 = @tactics.then_tac(@tactics.binop_tac, @tactics.match_mp_tac(thm_store.get("COS_ACS")))
  let t4661 = @tactics.match_mp_tac(thm_store.get("ACS_BOUNDS"))
  let t4660 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t4659 = @tactics.match_mp_tac(thm_store.get("COS_MONO_LT_EQ"))
  let t4663 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4659), t4660), @tactics.conj_tac), t4661), t4662])
  let t4658 = @tactics.exists_tac(@term_syntax.parse_term("cos(acs((y : Real))) < cos(acs((x : Real)))"))
  let t4657 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t4664 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4657), t4658), @tactics.conj_tac), t4663), @calc_rat.asm_real_arith_tac)
  thm_store.set("ACS_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x) <= real_of_num(1) && abs(y) <= real_of_num(1) → (acs(x) < acs(y)) == (y < x)"), t4664))
}

///|
/// ACS_MONO_LE_EQ
fn step_605() -> Unit raise {
  let t4666 = @simp.asm_simp_tac(@list.List([thm_store.get("ACS_MONO_LT_EQ")]))
  let t4665 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]))
  let t4667 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4665), t4666)
  thm_store.set("ACS_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x) <= real_of_num(1) && abs(y) <= real_of_num(1) → (acs(x) <= acs(y)) == (y <= x)"), t4667))
}

///|
/// ACS_MONO_LT
fn step_606() -> Unit raise {
  let t4668 = @term_syntax.parse_term("(x : Real)")
  let t4669 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(y : Real)"), t4668]), thm_store.get("ACS_MONO_LT_EQ")))
  let t4670 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4669), @calc_rat.real_arith_tac)
  thm_store.set("ACS_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -real_of_num(1) <= x && x < y && y <= real_of_num(1) → acs(y) < acs(x)"), t4670))
}

///|
/// ACS_MONO_LE
fn step_607() -> Unit raise {
  let t4671 = @term_syntax.parse_term("(x : Real)")
  let t4672 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(y : Real)"), t4671]), thm_store.get("ACS_MONO_LE_EQ")))
  let t4673 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4672), @calc_rat.real_arith_tac)
  thm_store.set("ACS_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, -real_of_num(1) <= x && x <= y && y <= real_of_num(1) → acs(y) <= acs(x)"), t4673))
}

///|
/// SIN_ACS
fn step_608() -> Unit raise {
  let t4676 = @meson.asm_meson_tac(@list.List([thm_store.get("COS_ACS"), thm_store.get("SIN_CIRCLE")]))
  let t4675 = @simp.asm_simp_tac(@list.List([thm_store.get("ACS_BOUNDS"), thm_store.get("SIN_POS_PI_LE"), @real.thm("REAL_EQ_SUB_RADD")]))
  let t4674 = @tactics.match_mp_tac(@equal.gsym(@real.thm("SQRT_UNIQUE")))
  let t4677 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4674), t4675), t4676)
  thm_store.set("SIN_ACS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → sin(acs(x)) == sqrt(real_of_num(1) - pow(x, 2))"), t4677))
}

///|
/// ACS_INJ
fn step_609() -> Unit raise {
  let t4679 = @simp.asm_simp_tac(@list.List([thm_store.get("ACS_MONO_LE_EQ")]))
  let t4678 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))]))
  let t4680 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4678), t4679), @calc_rat.real_arith_tac)
  thm_store.set("ACS_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x) <= real_of_num(1) && abs(y) <= real_of_num(1) → (acs(x) == acs(y)) == (x == y)"), t4680))
}

///|
/// ACS_ATN
fn step_610() -> Unit raise {
  let t4695 = @calc_rat.real_field(@term_syntax.parse_term("!((y : Real) == real_of_num(0)) && !((z : Real) == real_of_num(0)) → ((x : Real) / (y * z) == real_of_num(0)) == (x == real_of_num(0))"))
  let t4696 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_ACS_NZ"), @equal.gsym(thm_store.get("SIN_COS")), thm_store.get("COS_ATN_NZ"), thm_store.get("REAL_SUB_TAN"), t4695]))
  let t4694 = @simp.gen_rewrite_tac(fn(x4691 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4692 = @equal.land_conv(x4691)
    fn(x4693 : @kernel.Term) -> @kernel.Thm raise {
      s4692(x4693)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_SUB_0"))]))
  let t4689 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_ACS"), thm_store.get("COS_ACS"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_INV_DIV")]))
  let t4688 = @simp.rewrite_tac(@list.List([thm_store.get("tan")]))
  let t4690 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("TAN_COT"), thm_store.get("ATN_TAN")])), t4688), t4689), @tactics.all_tac])
  let t4687 = @tactics.subgoal_then(@term_syntax.parse_term("tan(atn((x : Real) / sqrt(real_of_num(1) - pow(x, 2)))) == tan(pi / real_of_num(2) - acs(x))"), x4684 => @tactics.mp_tac(x4684))
  let t4683 = @simp.asm_simp_tac(@list.List([thm_store.get("ATN_BOUND"), thm_store.get("ACS_BOUNDS"), @realarith.thm("REAL_LT_IMP_LE"), @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < pi / real_of_num(2) && real_of_num(0) <= (y : Real) && y <= pi → -pi < x - (pi / real_of_num(2) - y) && x - (pi / real_of_num(2) - y) < pi"))]))
  let t4682 = @tactics.match_mp_tac(thm_store.get("SIN_EQ_0_PI"))
  let t4681 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (p : Real) - (y : Real)) == (y - (p - x) == real_of_num(0))"))]))
  let t4697 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4681), t4682), t4683), t4687), t4690), t4694), t4696)
  thm_store.set("ACS_ATN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) < x && x < real_of_num(1) → acs(x) == pi / real_of_num(2) - atn(x / sqrt(real_of_num(1) - pow(x, 2)))"), t4697))
}

///|
/// ASN_PLUS_ACS
fn step_611() -> Unit raise {
  let t4704 = @simp.asm_simp_tac(@list.List([thm_store.get("ASN_BOUNDS"), thm_store.get("ACS_BOUNDS"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((x : Real) / real_of_num(2)) == x"))]))
  let t4702 = @calc_rat.real_arith(@term_syntax.parse_term("((p : Real) - (x : Real) <= p) == (real_of_num(0) <= x)"))
  let t4703 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(p : Real) <= p - (x : Real)) == (x <= real_of_num(2) * p)")), t4702]))
  let t4701 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_ASN"), thm_store.get("COS_ACS"), @realax.thm("REAL_MUL_LID")]))
  let t4700 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_PI2"), thm_store.get("COS_PI2"), thm_store.get("SIN_SUB"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_RZERO")]))
  let t4699 = @tactics.match_mp_tac(thm_store.get("SIN_INJ_PI"))
  let t4698 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + (y : Real) == (p : Real)) == (x == p - y)"))]))
  let t4705 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4698), t4699), t4700), t4701), t4703), t4704)
  thm_store.set("ASN_PLUS_ACS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → asn(x) + acs(x) == pi / real_of_num(2)"), t4705))
}

///|
/// ASN_ACS
fn step_612() -> Unit raise {
  let t4706 = @simp.simp_tac(@list.List([@real.thm("REAL_EQ_SUB_LADD"), thm_store.get("ASN_PLUS_ACS")]))
  thm_store.set("ASN_ACS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → asn(x) == pi / real_of_num(2) - acs(x)"), t4706))
}

///|
/// ACS_ASN
fn step_613() -> Unit raise {
  let t4707 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("ASN_ACS")])), @calc_rat.real_arith_tac)
  thm_store.set("ACS_ASN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(1) → acs(x) == pi / real_of_num(2) - asn(x)"), t4707))
}

///|
/// ASN_ATN
fn step_614() -> Unit raise {
  let t4708 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("ASN_ACS"), @realarith.thm("REAL_LT_IMP_LE"), thm_store.get("ACS_ATN")])), @calc_rat.real_arith_tac)
  thm_store.set("ASN_ATN", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) < x && x < real_of_num(1) → asn(x) == atn(x / sqrt(real_of_num(1) - pow(x, 2)))"), t4708))
}

///|
/// ASN_ACS_SQRT_POS
fn step_615() -> Unit raise {
  let t4712 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4711 = @tactics.match_mp_tac(thm_store.get("CASN_CACS_SQRT_POS"))
  let t4710 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_SQRT"), @realarith.thm("REAL_SUB_LE"), @real.thm("REAL_POW_1_LE"), @complexes.thm("CX_SUB"), @complexes.thm("CX_POW")]))
  let t4709 = @simp.rewrite_tac(@list.List([thm_store.get("asn"), thm_store.get("acs")]))
  let t4713 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4709), t4710), @tactics.ap_term_tac), t4711), t4712), @calc_rat.asm_real_arith_tac)
  thm_store.set("ASN_ACS_SQRT_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= real_of_num(1) → asn(x) == acs(sqrt(real_of_num(1) - pow(x, 2)))"), t4713))
}

///|
/// ASN_ACS_SQRT_NEG
fn step_616() -> Unit raise {
  let t4718 = @tactics.match_mp_tac(thm_store.get("ASN_ACS_SQRT_POS"))
  let t4717 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 2) == pow(-x, 2)"))]))
  let t4715 = @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= real_of_num(0) → x <= real_of_num(1)"))
  let t4716 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("ASN_NEG")), t4715]))
  let t4714 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == -(y : Real)) == (-x == y)"))]))
  let t4719 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4714), t4716), t4717), t4718), @calc_rat.asm_real_arith_tac)
  thm_store.set("ASN_ACS_SQRT_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(0) → asn(x) == -acs(sqrt(real_of_num(1) - pow(x, 2)))"), t4719))
}

///|
/// ACS_ASN_SQRT_POS
fn step_617() -> Unit raise {
  let t4723 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4722 = @tactics.match_mp_tac(thm_store.get("CACS_CASN_SQRT_POS"))
  let t4721 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_SQRT"), @realarith.thm("REAL_SUB_LE"), @real.thm("REAL_POW_1_LE"), @complexes.thm("CX_SUB"), @complexes.thm("CX_POW")]))
  let t4720 = @simp.rewrite_tac(@list.List([thm_store.get("asn"), thm_store.get("acs")]))
  let t4724 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4720), t4721), @tactics.ap_term_tac), t4722), t4723), @calc_rat.asm_real_arith_tac)
  thm_store.set("ACS_ASN_SQRT_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x <= real_of_num(1) → acs(x) == asn(sqrt(real_of_num(1) - pow(x, 2)))"), t4724))
}

///|
/// ACS_ASN_SQRT_NEG
fn step_618() -> Unit raise {
  let t4740 = @tactics.match_mp_tac(thm_store.get("ACS_NEG"))
  let t4739 = @simp.gen_rewrite_tac(fn(x4738 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4732 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4733 = @equal.land_conv(x4732)
      fn(x4734 : @kernel.Term) -> @kernel.Thm raise {
        s4733(x4734)
      }
    })((fn(x4735 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4736 = @equal.rand_conv(x4735)
      fn(x4737 : @kernel.Term) -> @kernel.Thm raise {
        s4736(x4737)
      }
    })(x4738))
  }, @list.List([@equal.gsym(@calc_int.thm("REAL_NEG_NEG"))]))
  let t4731 = @tactics.disch_then(fn(x4730 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x4730))
  })
  let t4726 = @list.List([@calc_rat.asm_real_arith_tac, @simp.simp_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @calc_num.thm("ARITH")]))])
  let t4725 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(x : Real)"), thm_store.get("ACS_ASN_SQRT_POS")))
  let t4741 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4725), @tactics.ants_tac), t4726), t4731), t4739), t4740), @calc_rat.asm_real_arith_tac)
  thm_store.set("ACS_ASN_SQRT_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) <= x && x <= real_of_num(0) → acs(x) == pi - asn(sqrt(real_of_num(1) - pow(x, 2)))"), t4741))
}

///|
/// CONTINUOUS_ON_CASN_REAL
fn step_619() -> Unit raise {
  let t4761 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_BOUNDS_LE"), thm_store.get("ASN_BOUNDS")]))
  let t4760 = @simp.asm_simp_tac(@list.List([@complexes.thm("RE_CX"), thm_store.get("ASN_BOUNDS"), @real.thm("REAL_BOUNDS_LE"), @complexes.thm("REAL_CX"), thm_store.get("SIN_ASN"), @equal.gsym(thm_store.get("CX_SIN"))]))
  let t4759 = @tactics.exists_tac(@term_syntax.parse_term("Cx(asn((x : Real)))"))
  let t4758 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4762 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("SUBSET"), @theorems.thm("IMP_CONJ"), @complexes.thm("FORALL_REAL"), @sets.thm("IN_ELIM_THM"), @complexes.thm("RE_CX"), @sets.thm("IN_IMAGE")])), t4758), @tactics.disch_tac), t4759), t4760), t4761)
  let t4755 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4754 = @tactics.match_mp_tac(thm_store.get("CASN_CSIN"))
  let t4753 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4756 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("SUBSET"), @theorems.thm("IMP_CONJ"), @complexes.thm("FORALL_REAL"), @sets.thm("IN_ELIM_THM"), @complexes.thm("RE_CX")])), t4753), t4754), t4755), @calc_rat.asm_real_arith_tac)
  let t4750 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_INTER"), @canal.thm("CLOSED_REAL_SET"), @canal.thm("CLOSED_HALFSPACE_RE_LE"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_RE_GE"))]))
  let t4749 = @equal.gsym(@real.thm("REAL_BOUNDS_LE"))
  let t4751 = @tactics.then_tac(@simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})")), t4749])), t4750)
  let t4748 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @complexes.thm("COMPLEX_NORM_LE_RE_IM")))
  let t4747 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t4746 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG"), @complexes.thm("real")]))
  let t4745 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_CBALL"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @topology.thm("IN_CBALL")]))
  let t4744 = @tactics.exists_tac(@term_syntax.parse_term("cball((Cx(real_of_num(0)), pi / real_of_num(2)))"))
  let t4752 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET")), t4744), t4745), t4746), t4747), t4748), @calc_rat.real_arith_tac), t4751])
  let t4757 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("COMPACT_EQ_BOUNDED_CLOSED")])), @tactics.conj_tac), t4752), t4756])
  let t4743 = @simp.rewrite_tac(@list.List([thm_store.get("CONTINUOUS_ON_CSIN")]))
  let t4763 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_INVERSE")), t4743), @tactics.conj_tac), t4757), t4762])
  let t4742 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(csin, {(z : Cart[Real, 2]) | real(z) && abs(Re(z)) <= pi / real_of_num(2)})"))
  let t4764 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUBSET")), t4742), @tactics.conj_tac), t4763)
  thm_store.set("CONTINUOUS_ON_CASN_REAL", @tactics.prove(@term_syntax.parse_term("continuous_on(casn, {(w : Cart[Real, 2]) | real(w) && abs(Re(w)) <= real_of_num(1)})"), t4764))
}

///|
/// CONTINUOUS_WITHIN_CASN_REAL
fn step_620() -> Unit raise {
  let t4768 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_INTER"), @canal.thm("CLOSED_REAL_SET"), @canal.thm("CLOSED_HALFSPACE_RE_LE"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_RE_GE"))]))
  let t4767 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))]))
  let t4766 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_BOUNDS_LE"))]))
  let t4765 = @simp.asm_rewrite_tac(@list.List([]))
  let t4769 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_CLOSED_NONTRIVIAL")), t4765), t4766), t4767), t4768)
  let t4770 = @list.List([@simp.asm_simp_tac(@list.List([@simp.rewrite_rule(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))(thm_store.get("CONTINUOUS_ON_CASN_REAL"))])), t4769])
  let t4771 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("IN((z : Cart[Real, 2]), {(w : Cart[Real, 2]) | real(w) && abs(Re(w)) <= real_of_num(1)})"))), t4770)
  thm_store.set("CONTINUOUS_WITHIN_CASN_REAL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], continuous(casn, within(at(z), {(w : Cart[Real, 2]) | real(w) && abs(Re(w)) <= real_of_num(1)}))"), t4771))
}

///|
/// CONTINUOUS_ON_CACS_REAL
fn step_621() -> Unit raise {
  let t4789 = @simp.asm_simp_tac(@list.List([@complexes.thm("RE_CX"), thm_store.get("ACS_BOUNDS"), @real.thm("REAL_BOUNDS_LE"), @complexes.thm("REAL_CX"), thm_store.get("COS_ACS"), @equal.gsym(thm_store.get("CX_COS"))]))
  let t4788 = @tactics.exists_tac(@term_syntax.parse_term("Cx(acs((x : Real)))"))
  let t4787 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4790 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("SUBSET"), @theorems.thm("IMP_CONJ"), @complexes.thm("FORALL_REAL"), @sets.thm("IN_ELIM_THM"), @complexes.thm("RE_CX"), @sets.thm("IN_IMAGE")])), t4787), @tactics.disch_tac), t4788), t4789)
  let t4784 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t4783 = @tactics.match_mp_tac(thm_store.get("CACS_CCOS"))
  let t4782 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4785 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("SUBSET"), @theorems.thm("IMP_CONJ"), @complexes.thm("FORALL_REAL"), @sets.thm("IN_ELIM_THM"), @complexes.thm("RE_CX")])), t4782), t4783), t4784), @calc_rat.asm_real_arith_tac)
  let t4779 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_INTER"), @canal.thm("CLOSED_REAL_SET"), @canal.thm("CLOSED_HALFSPACE_RE_LE"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_RE_GE"))]))
  let t4780 = @tactics.then_tac(@simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))])), t4779)
  let t4778 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), @complexes.thm("COMPLEX_NORM_LE_RE_IM")))
  let t4777 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t4776 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_LZERO"), @vectors.thm("NORM_NEG"), @complexes.thm("real")]))
  let t4775 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_CBALL"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @topology.thm("IN_CBALL")]))
  let t4774 = @tactics.exists_tac(@term_syntax.parse_term("cball((Cx(real_of_num(0)), real_of_num(2) * pi))"))
  let t4781 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("BOUNDED_SUBSET")), t4774), t4775), t4776), t4777), t4778), @calc_rat.real_arith_tac), t4780])
  let t4786 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("COMPACT_EQ_BOUNDED_CLOSED")])), @tactics.conj_tac), t4781), t4785])
  let t4773 = @simp.rewrite_tac(@list.List([thm_store.get("CONTINUOUS_ON_CCOS")]))
  let t4791 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_INVERSE")), t4773), @tactics.conj_tac), t4786), t4790])
  let t4772 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(ccos, {(z : Cart[Real, 2]) | real(z) && real_of_num(0) <= Re(z) && Re(z) <= pi})"))
  let t4792 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUBSET")), t4772), @tactics.conj_tac), t4791)
  thm_store.set("CONTINUOUS_ON_CACS_REAL", @tactics.prove(@term_syntax.parse_term("continuous_on(cacs, {(w : Cart[Real, 2]) | real(w) && abs(Re(w)) <= real_of_num(1)})"), t4792))
}

///|
/// CONTINUOUS_WITHIN_CACS_REAL
fn step_622() -> Unit raise {
  let t4796 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_INTER"), @canal.thm("CLOSED_REAL_SET"), @canal.thm("CLOSED_HALFSPACE_RE_LE"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_RE_GE"))]))
  let t4795 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))]))
  let t4794 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_BOUNDS_LE"))]))
  let t4793 = @simp.asm_rewrite_tac(@list.List([]))
  let t4797 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_WITHIN_CLOSED_NONTRIVIAL")), t4793), t4794), t4795), t4796)
  let t4798 = @list.List([@simp.asm_simp_tac(@list.List([@simp.rewrite_rule(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))(thm_store.get("CONTINUOUS_ON_CACS_REAL"))])), t4797])
  let t4799 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("IN((z : Cart[Real, 2]), {(w : Cart[Real, 2]) | real(w) && abs(Re(w)) <= real_of_num(1)})"))), t4798)
  thm_store.set("CONTINUOUS_WITHIN_CACS_REAL", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], continuous(cacs, within(at(z), {(w : Cart[Real, 2]) | real(w) && abs(Re(w)) <= real_of_num(1)}))"), t4799))
}

///|
/// LIM_CX_OVER_CEXP
fn step_623() -> Unit raise {
  let t4822 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), thm_store.get("LOG_EXP"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x")), thm_store.get("REAL_EXP_POS_LT")]))
  let t4823 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LOG_MONO_LT_REV")), t4822), @calc_rat.asm_real_arith_tac)
  let t4824 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @realarith.thm("REAL_POS"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4821 = @simp.asm_rewrite_tac(@list.List([thm_store.get("REAL_EXP_LE_X")]))
  let t4825 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) && real_of_num(1) + x / real_of_num(2) <= (y : Real) → abs(x) / real_of_num(2) < y"))), t4821), t4824, t4823])
  let t4820 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4819 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL2"))
  let t4818 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_ADD"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / (e : Real) < (y : Real) * y) == (x / real_of_num(2) * (real_of_num(2) / e) < y * y)"))]))
  let t4817 = @simp.gen_rewrite_tac(fn(x4816 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4810 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4811 = @equal.rand_conv(x4810)
      fn(x4812 : @kernel.Term) -> @kernel.Thm raise {
        s4811(x4812)
      }
    })((fn(x4813 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4814 = @equal.rand_conv(x4813)
      fn(x4815 : @kernel.Term) -> @kernel.Thm raise {
        s4814(x4815)
      }
    })(x4816))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == x / real_of_num(2) + x / real_of_num(2)"))]))
  let t4809 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_LDIV_EQ"))]))
  let t4808 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4807 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), thm_store.get("REAL_EXP_POS_LT")]))
  let t4806 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), thm_store.get("NORM_CEXP"), @complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("RE_CX")]))
  let t4805 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("COMPLEX_NORM_CX"), @vectors.thm("REAL_ABS_NORM")]))
  let t4804 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MAX_LE")]))
  let t4803 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4802 = @tactics.exists_tac(@term_syntax.parse_term("max(real_of_num(1), real_of_num(1) + real_of_num(2) * log(real_of_num(2) / (e : Real)))"))
  let t4801 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t4800 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_POSINFINITY"), @realax.thm("real_ge")]))
  let t4826 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@canal.thm("LIM_NULL_COMPLEX_NORM")])), t4800), t4801), @tactics.disch_tac), t4802), t4803), t4804), @tactics.strip_tac), t4805), t4806), t4807), t4808), t4809), t4817), t4818), t4819), t4820), t4825)
  thm_store.set("LIM_CX_OVER_CEXP", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((x : Real) => Cx(x) / cexp(Cx(x)), Cx(real_of_num(0)), at_posinfinity)"), t4826))
}

///|
/// LIM_Z_TIMES_CLOG
fn step_624() -> Unit raise {
  let t4867 = @meson.meson_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t4866 = @simp.simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_ABS_BOUNDS"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4865 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_0"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t4864 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_II"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t4863 = @tactics.exists_tac(@term_syntax.parse_term("pi"))
  let t4862 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_ID")]))
  let t4868 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPLEX_RMUL_BOUNDED")), t4862), t4863), t4864), t4865), t4866), t4867)
  let t4861 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t4860 = @simp.gen_rewrite_tac(fn(x4857 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4858 = @equal.land_conv(x4857)
    fn(x4859 : @kernel.Term) -> @kernel.Thm raise {
      s4858(x4859)
    }
  }, @list.List([@equal.gsym(@real.thm("REAL_INV_INV"))]))
  let t4856 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), thm_store.get("REAL_EXP_NEG")]))
  let t4855 = @simp.gen_rewrite_tac(fn(x4854 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x4854
  }, @list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LE"))]))
  let t4853 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4852 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_INV"), @calc_int.thm("REAL_ABS_NEG")]))
  let t4851 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4850 = @simp.asm_simp_tac(@list.List([thm_store.get("LOG_INV"), thm_store.get("EXP_LOG"), @real.thm("REAL_LT_INV_EQ")]))
  let t4846 = @term_syntax.parse_term("log(inv(norm((z : Cart[Real, 2]))))")
  let t4849 = @tactics.first_x_assum(fn(x4848 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4847 : @kernel.Thm) => @bool.spec(t4846, x4847))(x4848))
  })
  let t4842 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t4841 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), thm_store.get("REAL_EXP_POS_LT")]))
  let t4840 = @tactics.exists_tac(@term_syntax.parse_term("inv(exp((b : Real)))"))
  let t4839 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t4836 = @term_syntax.parse_term("(b : Real)")
  let t4838 = @tactics.disch_then((x4837 : @kernel.Thm) => @tactics.x_choose_tac(t4836, x4837))
  let t4835 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX"), thm_store.get("NORM_CEXP"), @complexes.thm("RE_CX")]))
  let t4834 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t4833 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t4832 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t4831 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t4830 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_POSINFINITY"), @topology.thm("LIM_AT"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t4829 = @tactics.mp_tac(thm_store.get("LIM_CX_OVER_CEXP"))
  let t4869 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("RE_CLOG")])), t4829), t4830), t4831), t4832), t4833), t4834), t4835), t4838), t4839), t4840), t4841), t4842), @tactics.strip_tac), t4849), t4850), t4851), t4852), t4853), t4855), t4856), t4860), t4861), @calc_rat.asm_real_arith_tac), t4868])
  let t4828 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPLEX_ADD"))
  let t4827 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_LDISTRIB")]))
  let t4870 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("clog((z : Cart[Real, 2]))"), @complexes.thm("COMPLEX_EXPAND"))])), t4827), t4828), @tactics.conj_tac), t4869)
  thm_store.set("LIM_Z_TIMES_CLOG", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((z : Cart[Real, 2]) => z * clog(z), Cx(real_of_num(0)), at(Cx(real_of_num(0))))"), t4870))
}

///|
/// LIM_LOG_OVER_Z
fn step_625() -> Unit raise {
  let t4893 = @simp.asm_simp_tac(@list.List([thm_store.get("CLOG_WORKS"), @complexes.thm("COMPLEX_INV_EQ_0")]))
  let t4892 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("-pi < (x : Real) && x <= pi && -pi < (y : Real) && y <= pi → real_of_num(1) * abs(x + y) <= real_of_num(2) * pi")))
  let t4891 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_II"), @complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("IM_ADD")]))
  let t4890 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RINV"), @complexes.thm("COMPLEX_ADD_LID"), @complexes.thm("COMPLEX_NORM_MUL")]))
  let t4889 = @simp.asm_simp_tac(@list.List([@complexes.thm("RE_ADD"), thm_store.get("RE_CLOG"), @real.thm("REAL_LT_INV_EQ"), @complexes.thm("COMPLEX_INV_EQ_0"), @complexes.thm("COMPLEX_NORM_INV"), thm_store.get("LOG_INV"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t4888 = @simp.gen_rewrite_tac(fn(x4887 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4881 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4882 = @equal.land_conv(x4881)
      fn(x4883 : @kernel.Term) -> @kernel.Thm raise {
        s4882(x4883)
      }
    })((fn(x4884 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4885 = @equal.rand_conv(x4884)
      fn(x4886 : @kernel.Term) -> @kernel.Thm raise {
        s4885(x4886)
      }
    })(x4887))
  }, @list.List([@complexes.thm("COMPLEX_EXPAND")]))
  let t4880 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t4879 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t4878 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t4877 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t4876 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * pi"))
  let t4875 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_ID")]))
  let t4874 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPLEX_RMUL_BOUNDED"))
  let t4873 = @simp.rewrite_tac(@list.List([thm_store.get("LIM_Z_TIMES_CLOG")]))
  let t4872 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPLEX_SUB"))
  let t4871 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("clog(inv((z : Cart[Real, 2]))) * z == z * (clog(z) + clog(inv(z))) - z * clog(z)"))]))
  let t4894 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@canal.thm("LIM_AT_INFINITY_COMPLEX_0"), @trivia.thm("o_DEF"), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_INV_INV"), thm_store.get("CLOG_INV")])), t4871), t4872), t4873), t4874), t4875), t4876), t4877), t4878), t4879), t4880), @tactics.strip_tac), t4888), t4889), t4890), t4891), t4892), t4893)
  thm_store.set("LIM_LOG_OVER_Z", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((z : Cart[Real, 2]) => clog(z) / z, Cx(real_of_num(0)), at_infinity)"), t4894))
}

///|
/// LIM_LOG_OVER_POWER
fn step_626() -> Unit raise {
  let t4935 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG")]))
  let t4934 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LE"))]))
  let t4933 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_LDIV_EQ"))]))
  let t4932 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((b : Real)) + real_of_num(1) <= (x : Real) * (y : Real) → b <= y * x")))
  let t4931 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4930 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t4929 = @simp.asm_simp_tac(@list.List([@realax.thm("real_abs"), @realax.thm("REAL_LE_MUL"), thm_store.get("LOG_POS"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4925 = @term_syntax.parse_term("Re((s : Cart[Real, 2])) * log((x : Real))")
  let t4928 = @tactics.first_x_assum(fn(x4927 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4926 : @kernel.Thm) => @bool.spec(t4925, x4926))(x4927))
  })
  let t4921 = @simp.asm_rewrite_tac(@list.List([]))
  let t4920 = @tactics.exists_tac(@term_syntax.parse_term("Re((s : Cart[Real, 2]))"))
  let t4919 = @tactics.match_mp_tac(@real.thm("REAL_LT_LCANCEL_IMP"))
  let t4918 = @simp.asm_simp_tac(@list.List([thm_store.get("NORM_CPOW_REAL"), @complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @equal.gsym(thm_store.get("CX_LOG")), @complexes.thm("COMPLEX_NORM_CX"), @realax.thm("real_abs"), thm_store.get("LOG_POS")]))
  let t4917 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real)"), x4914 => @tactics.assume_tac(x4914))
  let t4913 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MAX_LE")]))
  let t4912 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4911 = @tactics.exists_tac(@term_syntax.parse_term("max(real_of_num(1), exp((abs((B : Real)) + real_of_num(1)) / Re((s : Cart[Real, 2]))))"))
  let t4908 = @term_syntax.parse_term("(B : Real)")
  let t4910 = @tactics.disch_then((x4909 : @kernel.Thm) => @tactics.x_choose_tac(t4908, x4909))
  let t4907 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX"), thm_store.get("NORM_CEXP"), @complexes.thm("RE_CX")]))
  let t4906 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_MUL"), @realax.thm("real_ge"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t4902 = @term_syntax.parse_term("Re((s : Cart[Real, 2])) * (e : Real)")
  let t4905 = @tactics.disch_then(fn(x4904 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x4903 : @kernel.Thm) => @bool.spec(t4902, x4903))(x4904))
  })
  let t4898 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([@topology.thm("LIM_AT_POSINFINITY")]))(thm_store.get("LIM_CX_OVER_CEXP")))
  let t4897 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t4896 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t4895 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_POSINFINITY")]))
  let t4936 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4895), t4896), @tactics.disch_tac), t4897), t4898), t4905), t4906), t4907), t4910), t4911), t4912), t4913), @tactics.strip_tac), t4917), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t4918), t4919), t4920), t4921), t4928), t4929), t4930), t4931), t4932), t4933), t4934), t4935)
  thm_store.set("LIM_LOG_OVER_POWER", @tactics.prove(@term_syntax.parse_term("∀ s : Cart[Real, 2], real_of_num(0) < Re(s) → op_minus_minus_gt((x : Real) => clog(Cx(x)) / cpow(Cx(x), s), Cx(real_of_num(0)), at_posinfinity)"), t4936))
}

///|
/// LIM_LOG_OVER_X
fn step_627() -> Unit raise {
  let t4942 = @simp.rewrite_tac(@list.List([]))
  let t4941 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4940 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t4939 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY"), @complexes.thm("CX_INJ")]))
  let t4938 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_TRANSFORM_EVENTUALLY")))
  let t4937 = @simp.rewrite_tac(@list.List([thm_store.get("CPOW_N"), @complexes.thm("RE_CX"), @real.thm("REAL_LT_01"), @complexes.thm("COMPLEX_POW_1")]))
  let t4943 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1))"), thm_store.get("LIM_LOG_OVER_POWER"))), t4937), t4938), t4939), t4940), t4941), @class.cond_cases_tac), t4942), @calc_rat.asm_real_arith_tac)
  thm_store.set("LIM_LOG_OVER_X", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((x : Real) => clog(Cx(x)) / Cx(x), Cx(real_of_num(0)), at_posinfinity)"), t4943))
}

///|
/// LIM_LOG_OVER_POWER_N
fn step_628() -> Unit raise {
  let t4945 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_LOG_OVER_POWER")]))
  let t4944 = @tactics.match_mp_tac(@topology.thm("LIM_POSINFINITY_SEQUENTIALLY"))
  let t4946 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4944), t4945)
  thm_store.set("LIM_LOG_OVER_POWER_N", @tactics.prove(@term_syntax.parse_term("∀ s : Cart[Real, 2], real_of_num(0) < Re(s) → op_minus_minus_gt((n : Num) => clog(Cx(real_of_num(n))) / cpow(Cx(real_of_num(n)), s), Cx(real_of_num(0)), sequentially)"), t4946))
}

///|
/// LIM_LOG_OVER_N
fn step_629() -> Unit raise {
  let t4951 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_POW_1"), @realax.thm("REAL_OF_NUM_EQ"), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t4950 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t4949 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY"), thm_store.get("CPOW_N"), @complexes.thm("CX_INJ")]))
  let t4948 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_TRANSFORM_EVENTUALLY")))
  let t4947 = @simp.simp_tac(@list.List([@complexes.thm("RE_CX"), @real.thm("REAL_LT_01")]))
  let t4952 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1))"), thm_store.get("LIM_LOG_OVER_POWER_N"))), t4947), t4948), t4949), t4950), t4951)
  thm_store.set("LIM_LOG_OVER_N", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((n : Num) => clog(Cx(real_of_num(n))) / Cx(real_of_num(n)), Cx(real_of_num(0)), sequentially)"), t4952))
}

///|
/// LIM_1_OVER_POWER
fn step_630() -> Unit raise {
  let t4974 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_LE"))])))
  let t4973 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LT_NZ")]))
  let t4972 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LE"))]))
  let t4971 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) → x <= abs(y)")))
  let t4970 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CX_LOG")), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LT_NZ"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t4969 = @tactics.subgoal_then(@term_syntax.parse_term("!((n : Num) == 0)"), x4966 => @tactics.assume_tac(x4966))
  let t4965 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t4964 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4963 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_NORM_MUL")]))
  let t4962 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4961 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT")), thm_store.get("REAL_EXP_POS_LT")])), @tactics.all_tac])
  let t4960 = @class.asm_cases_tac(@term_syntax.parse_term("(N : Num) == 0"))
  let t4959 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t4958 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t4957 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("exp(real_of_num(1))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t4956 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t4955 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_LOG_OVER_POWER_N")]))
  let t4954 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => clog(Cx(real_of_num(n))) / cpow(Cx(real_of_num(n)), (s : Cart[Real, 2]))"))
  let t4953 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPARISON_COMPLEX"))
  let t4975 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4953), t4954), t4955), t4956), t4957), t4958), t4959), t4960), t4961), @tactics.disch_tac), t4962), @tactics.disch_tac), t4963), t4964), t4965), t4969), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t4970), t4971), t4972), t4973), t4974), @calc_rat.asm_real_arith_tac)
  thm_store.set("LIM_1_OVER_POWER", @tactics.prove(@term_syntax.parse_term("∀ s : Cart[Real, 2], real_of_num(0) < Re(s) → op_minus_minus_gt((n : Num) => Cx(real_of_num(1)) / cpow(Cx(real_of_num(n)), s), Cx(real_of_num(0)), sequentially)"), t4975))
}

///|
/// LIM_INV_Z_OFFSET
fn step_631() -> Unit raise {
  let t4982 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("!(Cx(real_of_num(1)) + Cx(real_of_num(0)) * (z : Cart[Real, 2]) == Cx(real_of_num(0)))"))]))
  let t4981 = @tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_DIV"))
  let t4980 = @simp.gen_rewrite_tac(fn(x4977 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4978 = @equal.land_conv(x4977)
    fn(x4979 : @kernel.Term) -> @kernel.Thm raise {
      s4978(x4979)
    }
  }, @list.List([@complexes.complex_field(@term_syntax.parse_term("Cx(real_of_num(0)) == Cx(real_of_num(0)) / (Cx(real_of_num(1)) + Cx(real_of_num(0)) * (z : Cart[Real, 2]))"))]))
  let t4976 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_INV_DIV"), @complexes.complex_field(@term_syntax.parse_term("!((w : Cart[Real, 2]) == Cx(real_of_num(0))) → inv(w) + (z : Cart[Real, 2]) == (Cx(real_of_num(1)) + w * z) / w"))]))
  let t4983 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@canal.thm("LIM_AT_INFINITY_COMPLEX_0"), @trivia.thm("o_DEF")]))), t4976), t4980), t4981), t4982), @tactics.conj_tac), @canal.lim_tac)
  thm_store.set("LIM_INV_Z_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], op_minus_minus_gt((w : Cart[Real, 2]) => inv(w + z), Cx(real_of_num(0)), at_infinity)"), t4983))
}

///|
/// LIM_INV_Z
fn step_632() -> Unit raise {
  let t4984 = @simp.rewrite_tac(@list.List([thm_store.get("LIM_INV_Z_OFFSET")]))
  let t4985 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([@complexes.thm("COMPLEX_ADD_RID")]), @term_syntax.parse_term("inv((z : Cart[Real, 2])) == inv(z + Cx(real_of_num(0)))"))])), t4984)
  thm_store.set("LIM_INV_Z", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((z : Cart[Real, 2]) => inv(z), Cx(real_of_num(0)), at_infinity)"), t4985))
}

///|
/// LIM_INV_X_OFFSET
fn step_633() -> Unit raise {
  let t4986 = @simp.rewrite_tac(@list.List([thm_store.get("LIM_INV_Z_OFFSET")]))
  let t4987 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@canal.thm("LIM_INFINITY_POSINFINITY_CX")))), t4986)
  thm_store.set("LIM_INV_X_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], op_minus_minus_gt((x : Real) => inv(Cx(x) + z), Cx(real_of_num(0)), at_posinfinity)"), t4987))
}

///|
/// LIM_INV_X
fn step_634() -> Unit raise {
  let t4988 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@class.thm("ETA_AX")]))(thm_store.get("LIM_INV_Z"))]))
  let t4989 = @tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@canal.thm("LIM_INFINITY_POSINFINITY_CX"))), t4988)
  thm_store.set("LIM_INV_X", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((x : Real) => inv(Cx(x)), Cx(real_of_num(0)), at_posinfinity)"), t4989))
}

///|
/// LIM_INV_N_OFFSET
fn step_635() -> Unit raise {
  let t4990 = @simp.rewrite_tac(@list.List([thm_store.get("LIM_INV_X_OFFSET")]))
  let t4991 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@topology.thm("LIM_POSINFINITY_SEQUENTIALLY"))), t4990)
  thm_store.set("LIM_INV_N_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], op_minus_minus_gt((n : Num) => inv(Cx(real_of_num(n)) + z), Cx(real_of_num(0)), sequentially)"), t4991))
}

///|
/// LIM_1_OVER_N
fn step_636() -> Unit raise {
  let t4996 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_POW_1"), @realax.thm("REAL_OF_NUM_EQ"), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t4995 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t4994 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY"), thm_store.get("CPOW_N"), @complexes.thm("CX_INJ")]))
  let t4993 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("LIM_TRANSFORM_EVENTUALLY")))
  let t4992 = @simp.simp_tac(@list.List([@complexes.thm("RE_CX"), @real.thm("REAL_LT_01")]))
  let t4997 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx(real_of_num(1))"), thm_store.get("LIM_1_OVER_POWER"))), t4992), t4993), t4994), t4995), t4996)
  thm_store.set("LIM_1_OVER_N", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((n : Num) => Cx(real_of_num(1)) / Cx(real_of_num(n)), Cx(real_of_num(0)), sequentially)"), t4997))
}

///|
/// LIM_INV_N
fn step_637() -> Unit raise {
  let t4998 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t4999 = @tactics.then_tac(@tactics.mp_tac(thm_store.get("LIM_1_OVER_N")), t4998)
  thm_store.set("LIM_INV_N", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((n : Num) => inv(Cx(real_of_num(n))), Cx(real_of_num(0)), sequentially)"), t4999))
}

///|
/// LIM_INV_Z_POW_OFFSET
fn step_638() -> Unit raise {
  let t5004 = @simp.rewrite_tac(@list.List([thm_store.get("LIM_INV_Z_OFFSET")]))
  let t5005 = @tactics.then_tac(@tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_POW")), t5004)
  let t5006 = @list.List([@simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_POW_ZERO"), @arith.thm("LE_1")])), t5005])
  let t5003 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(real_of_num(0)) == pow(Cx(real_of_num(0)), (n : Num))"), x5000 => @tactics.subst1_tac(x5000))
  let t5007 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5003), t5006)
  thm_store.set("LIM_INV_Z_POW_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, 1 <= n → op_minus_minus_gt((w : Cart[Real, 2]) => pow(inv(w + z), n), Cx(real_of_num(0)), at_infinity)"), t5007))
}

///|
/// LIM_INV_Z_POW
fn step_639() -> Unit raise {
  let t5012 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@class.thm("ETA_AX")]))(thm_store.get("LIM_INV_Z"))]))
  let t5013 = @tactics.then_tac(@tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_POW")), t5012)
  let t5014 = @list.List([@simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_POW_ZERO"), @arith.thm("LE_1")])), t5013])
  let t5011 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(real_of_num(0)) == pow(Cx(real_of_num(0)), (n : Num))"), x5008 => @tactics.subst1_tac(x5008))
  let t5015 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5011), t5014)
  thm_store.set("LIM_INV_Z_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → op_minus_minus_gt((z : Cart[Real, 2]) => pow(inv(z), n), Cx(real_of_num(0)), at_infinity)"), t5015))
}

///|
/// LIM_INV_X_POW_OFFSET
fn step_640() -> Unit raise {
  let t5017 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_INV_Z_POW_OFFSET")]))
  let t5016 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@canal.thm("LIM_INFINITY_POSINFINITY_CX")))
  let t5018 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5016), t5017)
  thm_store.set("LIM_INV_X_POW_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, 1 <= n → op_minus_minus_gt((x : Real) => pow(inv(Cx(x) + z), n), Cx(real_of_num(0)), at_posinfinity)"), t5018))
}

///|
/// LIM_INV_X_POW
fn step_641() -> Unit raise {
  let t5020 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_INV_Z_POW")]))
  let t5019 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@canal.thm("LIM_INFINITY_POSINFINITY_CX")))
  let t5021 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5019), t5020)
  thm_store.set("LIM_INV_X_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → op_minus_minus_gt((x : Real) => pow(inv(Cx(x)), n), Cx(real_of_num(0)), at_posinfinity)"), t5021))
}

///|
/// LIM_INV_N_POW_OFFSET
fn step_642() -> Unit raise {
  let t5023 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_INV_X_POW_OFFSET")]))
  let t5022 = @tactics.match_mp_tac(@topology.thm("LIM_POSINFINITY_SEQUENTIALLY"))
  let t5024 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5022), t5023)
  thm_store.set("LIM_INV_N_POW_OFFSET", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ m : Num, 1 <= m → op_minus_minus_gt((n : Num) => pow(inv(Cx(real_of_num(n)) + z), m), Cx(real_of_num(0)), sequentially)"), t5024))
}

///|
/// LIM_INV_N_POW
fn step_643() -> Unit raise {
  let t5026 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_INV_X_POW")]))
  let t5025 = @tactics.match_mp_tac(@topology.thm("LIM_POSINFINITY_SEQUENTIALLY"))
  let t5027 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5025), t5026)
  thm_store.set("LIM_INV_N_POW", @tactics.prove(@term_syntax.parse_term("∀ m : Num, 1 <= m → op_minus_minus_gt((n : Num) => pow(inv(Cx(real_of_num(n))), m), Cx(real_of_num(0)), sequentially)"), t5027))
}

///|
/// LIM_1_OVER_LOG
fn step_644() -> Unit raise {
  let t5050 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG")]))
  let t5049 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LT"))]))
  let t5048 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (x : Real) → a < abs(x)")))
  let t5047 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t5046 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV2"))
  let t5045 = @simp.gen_rewrite_tac(fn(x5042 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5043 = @equal.rand_conv(x5042)
    fn(x5044 : @kernel.Term) -> @kernel.Thm raise {
      s5043(x5044)
    }
  }, @list.List([@equal.gsym(@real.thm("REAL_INV_INV"))]))
  let t5041 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CX_LOG")), @complexes.thm("COMPLEX_NORM_CX"), @complexes.thm("COMPLEX_NORM_INV")]))
  let t5038 = @equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))
  let t5039 = @equal.gsym(@realax.thm("REAL_OF_NUM_LE"))
  let t5040 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_LT")), t5039, t5038])))
  let t5037 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (n : Num)"), x5034 => @tactics.assume_tac(x5034))
  let t5033 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("complex_div")]))
  let t5032 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5031 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) + 1"))
  let t5029 = @bool.spec(@term_syntax.parse_term("exp(inv((e : Real)))"), @real.thm("REAL_ARCH_SIMPLE"))
  let t5030 = @tactics.x_choose_tac(@term_syntax.parse_term("(N : Num)"), t5029)
  let t5028 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5051 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("LIM_SEQUENTIALLY")])), t5028), @tactics.disch_tac), t5030), t5031), t5032), @tactics.disch_tac), t5033), t5037), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5040), t5041), t5045), t5046), t5047), t5048), t5049), t5050), @calc_rat.asm_real_arith_tac)
  thm_store.set("LIM_1_OVER_LOG", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((n : Num) => Cx(real_of_num(1)) / clog(Cx(real_of_num(n))), Cx(real_of_num(0)), sequentially)"), t5051))
}

///|
/// LIM_N_TIMES_POWN
fn step_645() -> Unit raise {
  let t5121 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @real.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1")]))
  let t5120 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t5119 = @tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP"))
  let t5118 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_INV2"), @realax.thm("REAL_OF_NUM_LE"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1")]))
  let t5117 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((n : Num)))"))
  let t5116 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5115 = @simp.asm_rewrite_tac(@list.List([]))
  let t5114 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((N2 : Num)))"))
  let t5113 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t5112 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_POW_LT"), @complexes.thm("COMPLEX_NORM_NZ"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_NUM"), @complexes.thm("COMPLEX_NORM_POW")]))
  let t5111 = @simp.gen_rewrite_tac(fn(x5110 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5104 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5105 = @equal.land_conv(x5104)
      fn(x5106 : @kernel.Term) -> @kernel.Thm raise {
        s5105(x5106)
      }
    })((fn(x5107 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5108 = @equal.rand_conv(x5107)
      fn(x5109 : @kernel.Term) -> @kernel.Thm raise {
        s5108(x5109)
      }
    })(x5110))
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t5103 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_INV")]))
  let t5102 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_N"), thm_store.get("EXP_LOG"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1"), @real.thm("REAL_LT_INV_EQ"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t5101 = @simp.gen_rewrite_tac(fn(x5098 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5099 = @equal.land_conv(x5098)
    fn(x5100 : @kernel.Term) -> @kernel.Thm raise {
      s5099(x5100)
    }
  }, @list.List([@equal.gsym(thm_store.get("REAL_EXP_MONO_LT"))]))
  let t5097 = @simp.gen_rewrite_tac(fn(x5096 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5090 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5091 = @equal.land_conv(x5090)
      fn(x5092 : @kernel.Term) -> @kernel.Thm raise {
        s5091(x5092)
      }
    })((fn(x5093 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5094 = @equal.rand_conv(x5093)
      fn(x5095 : @kernel.Term) -> @kernel.Thm raise {
        s5094(x5095)
      }
    })(x5096))
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5089 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1")]))
  let t5088 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) * real_of_num(2) == real_of_num(2) * a / b"))]))
  let t5087 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), @realax.thm("real_abs"), thm_store.get("LOG_POS"), @realax.thm("REAL_OF_NUM_LE")]))
  let t5085 = @equal.gsym(@complexes.thm("CX_DIV"))
  let t5086 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("CX_LOG")), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1"), t5085, @complexes.thm("COMPLEX_NORM_CX"), @real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t5081 = @term_syntax.parse_term("(n : Num)")
  let t5084 = @tactics.first_x_assum(fn(x5083 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5082 : @kernel.Thm) => @bool.spec(t5081, x5082))(x5083))
  })
  let t5077 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5076 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(MAX((a : Num), (b : Num)) <= (c : Num)) == (a <= c && b <= c)"))]))
  let t5075 = @tactics.exists_tac(@term_syntax.parse_term("MAX(1, MAX((N1 : Num), (N2 : Num)))"))
  let t5071 = @simp.gen_rewrite_rule(fn(x5070 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5070
  }, @list.List([@real.thm("REAL_ARCH_INV")]))
  let t5072 = @tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))(@tactics.strip_assume_tac)
  let t5074 = @tactics.first_assum(fn(x5073 : @kernel.Thm) -> @tactics.Tactic raise {
    t5072(t5071(x5073))
  })
  let t5069 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5068 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))(x5065 => @tactics.label_tac("+", x5065)))
  let t5063 = @simp.asm_simp_tac(@list.List([thm_store.get("LOG_POS_LT"), @real.thm("REAL_INV_1_LT"), @complexes.thm("COMPLEX_NORM_NZ"), @misc.thm("REAL_HALF")]))
  let t5059 = @term_syntax.parse_term("log(inv(norm((z : Cart[Real, 2])))) / real_of_num(2)")
  let t5062 = @tactics.disch_then(fn(x5061 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5060 : @kernel.Thm) => @bool.spec(t5059, x5060))(x5061))
  })
  let t5055 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_SEQUENTIALLY"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t5054 = @tactics.mp_tac(thm_store.get("LIM_LOG_OVER_N"))
  let t5053 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_POW_ZERO"), @topology.thm("LIM_CASES_FINITE_SEQUENTIALLY"), @topology.thm("LIM_CONST"), @class.thm("COND_RAND"), @sets.thm("FINITE_SING"), @sets.thm("SING_GSPEC"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t5052 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t5122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5052), t5053), t5054), t5055), t5062), t5063), t5068), t5069), @tactics.disch_tac), t5074), t5075), t5076), t5077), @tactics.strip_tac), t5084), t5086), t5087), t5088), t5089), t5097), t5101), t5102), t5103), t5111), t5112), @tactics.disch_tac), t5113), t5114), t5115), t5116), t5117), t5118), t5119), t5120), t5121), @calc_rat.asm_real_arith_tac)
  thm_store.set("LIM_N_TIMES_POWN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(z) < real_of_num(1) → op_minus_minus_gt((n : Num) => Cx(real_of_num(n)) * pow(z, n), Cx(real_of_num(0)), sequentially)"), t5122))
}

///|
/// LIM_N_OVER_POWN
fn step_646() -> Unit raise {
  let t5123 = @simp.asm_simp_tac(@list.List([@complexes.thm("complex_div"), @equal.gsym(@complexes.thm("COMPLEX_POW_INV")), @complexes.thm("COMPLEX_NORM_INV"), @real.thm("REAL_INV_LT_1"), thm_store.get("LIM_N_TIMES_POWN")]))
  thm_store.set("LIM_N_OVER_POWN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(1) < norm(z) → op_minus_minus_gt((n : Num) => Cx(real_of_num(n)) / pow(z, n), Cx(real_of_num(0)), sequentially)"), t5123))
}

///|
/// LIM_POWN
fn step_647() -> Unit raise {
  let t5133 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE"), @realarith.thm("REAL_SUB_LE"), @realax.thm("REAL_OF_NUM_LE")]))
  let t5132 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t5131 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5130 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= (n : Real) * a) == (real_of_num(0) <= (n - real_of_num(1)) * a)"))]))
  let t5129 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t5128 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t5127 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t5126 = @simp.asm_simp_tac(@list.List([thm_store.get("LIM_N_TIMES_POWN")]))
  let t5125 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => Cx(real_of_num(n)) * pow((z : Cart[Real, 2]), n)"))
  let t5124 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPARISON_COMPLEX"))
  let t5134 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5124), t5125), t5126), t5127), t5128), t5129), t5130), t5131), t5132), t5133)
  thm_store.set("LIM_POWN", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], norm(z) < real_of_num(1) → op_minus_minus_gt((n : Num) => pow(z, n), Cx(real_of_num(0)), sequentially)"), t5134))
}

///|
/// LIM_CSIN_OVER_X
fn step_648() -> Unit raise {
  let t5165 = @meson.meson_tac(@list.List([@realarith.thm("REAL_LET_TRANS"), @complexes.thm("COMPLEX_NORM_GE_RE_IM")]))
  let t5164 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_AT"), @topology.thm("LIM_AT"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_ABS_NUM"), @complexes.thm("COMPLEX_NORM_CX"), @real.thm("REAL_ABS_ABS")]))
  let t5163 = @simp.rewrite_tac(@list.List([thm_store.get("CONTINUOUS_AT_CEXP")]))
  let t5162 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t5161 = @simp.gen_rewrite_tac(fn(x5158 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5159 = @equal.land_conv(x5158)
    fn(x5160 : @kernel.Term) -> @kernel.Thm raise {
      s5159(x5160)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t5166 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@canal.lim_tac, @tactics.try_tac(@tactics.conv_tac(@complexes.complex_ring))), t5161), t5162), t5163), t5164), t5165)
  let t5157 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_POW")]))
  let t5156 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t5155 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t5154 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realax.thm("REAL_LE_TRANS")))
  let t5153 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t5152 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_POW_1"), @complexes.thm("COMPLEX_DIV_1")]))
  let t5151 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t5150 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_SING_NUMSEG")]))
  let t5148 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t5149 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("0"), t5148]), thm_store.get("TAYLOR_CSIN")))
  let t5147 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_abs"))]))
  let t5146 = @simp.rewrite_tac(@list.List([@realax.thm("real_abs"), thm_store.get("REAL_EXP_POS_LE")]))
  let t5145 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_EXP")), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t5144 = @simp.asm_simp_tac(@list.List([@complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → z * ((s : Cart[Real, 2]) / z - Cx(real_of_num(1))) == s - z"))]))
  let t5143 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ"), @equal.gsym(@complexes.thm("COMPLEX_NORM_MUL"))]))
  let t5142 = @tactics.exists_tac(@term_syntax.parse_term("norm((z : Cart[Real, 2]))"))
  let t5141 = @tactics.match_mp_tac(@real.thm("REAL_LE_LCANCEL_IMP"))
  let t5140 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ")]))
  let t5139 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5138 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @vectors.thm("dist"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t5167 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)")), t5138), t5139), t5140), @tactics.strip_tac), t5141), t5142), t5143), t5144), t5145), t5146), t5147), t5149), t5150), t5151), t5152), t5153), t5154), t5155), t5156), t5157), @calc_rat.real_arith_tac), t5166])
  let t5137 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT")]))
  let t5136 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) => cexp(Cx(abs(Im(z)))) * (pow(z, 2) / Cx(real_of_num(2)))"))
  let t5135 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPARISON_COMPLEX"))
  let t5168 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@canal.thm("LIM_NULL_COMPLEX")])), t5135), t5136), t5137), @tactics.conj_tac), t5167)
  thm_store.set("LIM_CSIN_OVER_X", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt((z : Cart[Real, 2]) => csin(z) / z, Cx(real_of_num(1)), at(Cx(real_of_num(0))))"), t5168))
}

///|
/// COMPLEX_ROOT_POLYFUN
fn step_649() -> Unit raise {
  let t5174 = @tactics.conv_tac(@complexes.complex_ring)
  let t5173 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t5172 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @vectors.thm("VSUM_0"), @vectors.thm("VECTOR_ADD_RID")]))
  let t5171 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t5170 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_1"), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) && 1 <= (i : Num) && i <= n - 1 → !(i == n)"))]))
  let t5169 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_LEFT"), @arith.thm("LE_0"), @arith.thm("ADD_CLAUSES")]))
  let t5175 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_RIGHT"), @arith.thm("LE_1"), @arith.thm("LE_0")])), t5169), t5170), t5171), t5172), t5173), t5174)
  thm_store.set("COMPLEX_ROOT_POLYFUN", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], ∀ a : Cart[Real, 2], 1 <= n → (pow(z, n) == a) == (vsum(op_dot_dot(0, n), (i : Num) => (if i == 0 { -a } else { if i == n { Cx(real_of_num(1)) } else { Cx(real_of_num(0)) } }) * pow(z, i)) == Cx(real_of_num(0)))"), t5175))
}

///|
/// COMPLEX_ROOT_UNITY
fn step_650() -> Unit raise {
  let t5181 = @simp.rewrite_tac(@list.List([thm_store.get("COS_NPI"), thm_store.get("SIN_NPI"), @calc_int.thm("REAL_POW_NEG"), @complexes.thm("COMPLEX_MUL_RZERO"), @real.thm("REAL_POW_ONE"), @calc_num.thm("ARITH_EVEN"), @complexes.thm("COMPLEX_ADD_RID"), @complexes.thm("COMPLEX_POW_ONE")]))
  let t5178 = @equal.gsym(thm_store.get("CX_COS"))
  let t5179 = @equal.gsym(thm_store.get("CX_SIN"))
  let t5180 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(@complexes.thm("CX_MUL")), t5179, t5178]))
  let t5177 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_N"), @equal.gsym(@complexes.thm("CX_MUL"))]))
  let t5176 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @complexes.thm("complex_div"), @realax.thm("REAL_OF_NUM_EQ"), @complexes.complex_field(@term_syntax.parse_term("!((n : Cart[Real, 2]) == Cx(real_of_num(0))) → n * ((t : Cart[Real, 2]) * ((p : Cart[Real, 2]) * (ii * ((j : Cart[Real, 2]) * inv(n))))) == j * (ii * (t * p))"))]))
  let t5182 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N")), @complexes.thm("CX_DIV")])), t5176), t5177), t5180), t5181)
  thm_store.set("COMPLEX_ROOT_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ j : Num, !(n == 0) → pow(cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(j) / real_of_num(n))))), n) == Cx(real_of_num(1))"), t5182))
}

///|
/// COMPLEX_ROOT_UNITY_EQ
fn step_651() -> Unit raise {
  let t5190 = @meson.meson_tac(@list.List([@int.thm("int_abstr"), @int.thm("int_rep")]))
  let t5189 = @simp.rewrite_tac(@list.List([@int.thm("int_eq"), @int.thm("int_sub_th"), @int.thm("int_mul_th"), @int.thm("int_of_num_th")]))
  let t5188 = @simp.rewrite_tac(@list.List([@int.thm("int_congruent")]))
  let t5187 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_rat.real_field(@term_syntax.parse_term("!((n : Real) == real_of_num(0)) → ((j : Real) / n - (k : Real) / n == (m : Real)) == (j - k == n * m)"))]))
  let t5186 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_SUB")), @complexes.thm("CX_INJ")]))
  let t5185 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("II_NZ"), @complexes.thm("CX_INJ"), thm_store.get("PI_NZ"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH")]))
  let t5184 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("((t : Cart[Real, 2]) * ((p : Cart[Real, 2]) * (ii * (j : Cart[Real, 2]))) == t * (p * (ii * (k : Cart[Real, 2]))) + t * ((n : Cart[Real, 2]) * p) * ii) == (t * (p * ii) == Cx(real_of_num(0)) || j - k == n)"))]))
  let t5183 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EQ"), @int.thm("num_congruent"), @complexes.thm("CX_MUL")]))
  let t5191 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5183), t5184), t5185), t5186), t5187), t5188), t5189), t5190)
  thm_store.set("COMPLEX_ROOT_UNITY_EQ", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ j : Num, ∀ k : Num, !(n == 0) → (cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(j) / real_of_num(n))))) == cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(k) / real_of_num(n)))))) == op_eq_eq(j, k, mod(n))"), t5191))
}

///|
/// COMPLEX_ROOT_UNITY_EQ_1
fn step_652() -> Unit raise {
  let t5201 = @tactics.conv_tac(@int.number_rule)
  let t5202 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_ROOT_UNITY_EQ")])), t5201)
  let t5200 = @simp.rewrite_tac(@list.List([thm_store.get("COS_NPI"), thm_store.get("SIN_NPI")]))
  let t5197 = @equal.gsym(thm_store.get("CX_COS"))
  let t5198 = @equal.gsym(thm_store.get("CX_SIN"))
  let t5199 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(@complexes.thm("CX_MUL")), t5198, t5197]))
  let t5196 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(t : Cart[Real, 2]) * ((p : Cart[Real, 2]) * ii) == ii * (t * p)"))]))
  let t5203 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @realax.thm("REAL_OF_NUM_EQ"), @complexes.thm("COMPLEX_MUL_RID")])), t5196), t5199), t5200), @complexes.simple_complex_arith_tac), t5202])
  let t5195 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(real_of_num(1)) == cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num((n : Num)) / real_of_num(n)))))"), x5192 => @tactics.subst1_tac(x5192))
  let t5204 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5195), t5203)
  thm_store.set("COMPLEX_ROOT_UNITY_EQ_1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ j : Num, !(n == 0) → (cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(j) / real_of_num(n))))) == Cx(real_of_num(1))) == divides(n, j)"), t5204))
}

///|
/// FINITE_CARD_COMPLEX_ROOTS_UNITY
fn step_653() -> Unit raise {
  let t5215 = @tactics.conv_tac(@complexes.complex_ring)
  let t5214 = @simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_1"), @arith.thm("LE_0"), @arith.thm("LE_REFL")]))
  let t5210 = @term_syntax.parse_term("(n : Num)")
  let t5213 = @tactics.disch_then(fn(x5212 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5211 : @kernel.Thm) => @bool.spec(t5210, x5211))(x5212))
  })
  let t5206 = @tactics.match_mp_tac(@complexes.thm("COMPLEX_POLYFUN_ROOTBOUND"))
  let t5205 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_ROOT_POLYFUN")]))
  let t5216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5205), t5206), t5213), t5214), t5215)
  thm_store.set("FINITE_CARD_COMPLEX_ROOTS_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → FINITE({(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))}) && CARD({(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))}) <= n"), t5216))
}

///|
/// FINITE_COMPLEX_ROOTS_UNITY
fn step_654() -> Unit raise {
  let t5217 = @simp.simp_tac(@list.List([thm_store.get("FINITE_CARD_COMPLEX_ROOTS_UNITY"), @arith.thm("LE_1")]))
  thm_store.set("FINITE_COMPLEX_ROOTS_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → FINITE({(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))})"), t5217))
}

///|
/// FINITE_CARD_COMPLEX_ROOTS_UNITY_EXPLICIT
fn step_655() -> Unit raise {
  let t5232 = @simp.asm_simp_tac(@list.List([@int.thm("INT_LT_LMUL_EQ")]))
  let t5231 = @tactics.disj_cases_tac(@int.int_arith(@term_syntax.parse_term("int_of_num((n : Num)) == int_of_num(0) || int_of_num(0) < int_of_num(n)")))
  let t5230 = @simp.asm_simp_tac(@list.List([@int.thm("INT_ABS_MUL"), @int.thm("INT_ENTIRE"), @int.thm("INT_ABS_NUM"), @int.int_arith(@term_syntax.parse_term("((n : Int) * (x : Int) < n) == (n * x < n * int_of_num(1))"))]))
  let t5229 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_SUB_0"))]))
  let t5223 = @term_syntax.parse_term("(d : Int)")
  let t5228 = @tactics.disch_then(@tactics.conjuncts_then2((x5224 : @kernel.Thm) => @tactics.x_choose_tac(t5223, x5224), x5225 => @tactics.mp_tac(x5225)))
  let t5222 = @simp.rewrite_tac(@list.List([@int.thm("int_congruent")]))
  let t5221 = @tactics.repeat_tac(@tactics.gen_tac)
  let t5220 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((x : Int) < (y : Int) + (n : Int) && y < x + n) == (abs(x - y) < n)"))]))
  let t5219 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_OF_NUM_ADD"))]))
  let t5218 = @equal.gsym(@int.thm("INT_OF_NUM_LT"))
  let t5233 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("num_congruent"), @equal.gsym(@int.thm("INT_OF_NUM_EQ")), t5218])), t5219), t5220), t5221), t5222), t5228), t5229), t5230), t5231), t5232), @int.int_arith_tac)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, ∀ n : Num, op_eq_eq(x, y, mod(n)) && x < y + n && y < x + n → x == y"), t5233)
  let t5242 = @simp.asm_rewrite_tac(@list.List([]))
  let t5241 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t5240 = @tactics.match_mp_tac(lemma)
  let t5239 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5238 = @simp.asm_simp_tac(@list.List([@sets.thm("HAS_SIZE_NUMSEG_LT"), thm_store.get("COMPLEX_ROOT_UNITY_EQ"), @arith.thm("LE_1")]))
  let t5237 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5236 = @tactics.match_mp_tac(@sets.thm("HAS_SIZE_IMAGE_INJ"))
  let t5235 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t5234 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5243 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("HAS_SIZE"))])), t5234), t5235), t5236), t5237), t5238), t5239), t5240), t5241), t5242), @int.asm_arith_tac)
  thm_store.set("FINITE_CARD_COMPLEX_ROOTS_UNITY_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → FINITE({cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(j) / real_of_num(n))))) | j : Num | j < n}) && CARD({cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(j) / real_of_num(n))))) | j : Num | j < n}) == n"), t5243))
}

///|
/// COMPLEX_ROOTS_UNITY
fn step_656() -> Unit raise {
  let t5252 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_ROOT_UNITY"), @arith.thm("LE_1")]))
  let t5251 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t5250 = @simp.gen_rewrite_tac(fn(x5247 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5248 = @equal.land_conv(x5247)
    fn(x5249 : @kernel.Term) -> @kernel.Thm raise {
      s5248(x5249)
    }
  }, @list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t5246 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_CARD_COMPLEX_ROOTS_UNITY"), thm_store.get("FINITE_CARD_COMPLEX_ROOTS_UNITY_EXPLICIT")]))
  let t5245 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET_LE"))
  let t5244 = @tactics.conv_tac(@equal.sym_conv)
  let t5253 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5244), t5245), t5246), t5250), t5251), t5252)
  thm_store.set("COMPLEX_ROOTS_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → {(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))} == {cexp(Cx(real_of_num(2)) * (Cx(pi) * (ii * Cx(real_of_num(j) / real_of_num(n))))) | j : Num | j < n}"), t5253))
}

///|
/// CARD_COMPLEX_ROOTS_UNITY
fn step_657() -> Unit raise {
  let t5254 = @simp.simp_tac(@list.List([thm_store.get("COMPLEX_ROOTS_UNITY"), thm_store.get("FINITE_CARD_COMPLEX_ROOTS_UNITY_EXPLICIT")]))
  thm_store.set("CARD_COMPLEX_ROOTS_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → CARD({(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))}) == n"), t5254))
}

///|
/// HAS_SIZE_COMPLEX_ROOTS_UNITY
fn step_658() -> Unit raise {
  let t5255 = @simp.simp_tac(@list.List([@sets.thm("HAS_SIZE"), thm_store.get("CARD_COMPLEX_ROOTS_UNITY"), thm_store.get("FINITE_COMPLEX_ROOTS_UNITY"), @arith.thm("LE_1")]))
  thm_store.set("HAS_SIZE_COMPLEX_ROOTS_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → HAS_SIZE({(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))}, n)"), t5255))
}

///|
/// COMPLEX_NOT_ROOT_UNITY
fn step_659() -> Unit raise {
  let t5266 = @tactics.conv_tac(@complexes.complex_ring)
  let t5265 = @simp.rewrite_tac(@list.List([thm_store.get("COS_PI"), thm_store.get("SIN_PI")]))
  let t5263 = @equal.gsym(thm_store.get("CX_SIN"))
  let t5264 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @equal.gsym(thm_store.get("CX_COS")), t5263]))
  let t5262 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_DIV"), @arith.thm("LE_1"), @complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @complexes.complex_field(@term_syntax.parse_term("!((n : Cart[Real, 2]) == Cx(real_of_num(0))) → n * ((p : Cart[Real, 2]) * ((i : Cart[Real, 2]) * (Cx(real_of_num(1)) / n))) == i * p"))]))
  let t5261 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_N"))]))
  let t5260 = @simp.expand_tac("u")
  let t5259 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CEXP"), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_II"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), thm_store.get("REAL_EXP_0")]))
  let t5258 = @simp.expand_tac("u")
  let t5257 = @tactics.exists_tac(@term_syntax.parse_term("(u : Cart[Real, 2])"))
  let t5256 = @simp.abbrev_tac(@term_syntax.parse_term("(u : Cart[Real, 2]) == cexp(Cx(pi) * (ii * Cx(real_of_num(1) / real_of_num((n : Num)))))"))
  let t5267 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5256), t5257), @tactics.conj_tac), t5258), t5259), t5260), t5261), t5262), t5264), t5265), t5266)
  thm_store.set("COMPLEX_NOT_ROOT_UNITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → (∃ u : Cart[Real, 2], norm(u) == real_of_num(1) && !(pow(u, n) == Cx(real_of_num(1))))"), t5267))
}

///|
/// ARG_CLOG
fn step_660() -> Unit raise {
  let t5335 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_ADD_RID")]))
  let t5334 = @tactics.disch_then(x5331 => @tactics.subst1_tac(x5331))
  let t5330 = @simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_ADD_RID"), thm_store.get("CLOG_WORKS"), @complexes.thm("COMPLEX_NEG_EQ_0")]))
  let t5328 = @equal.gsym(thm_store.get("CX_LOG"))
  let t5329 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @real.thm("REAL_INV_EQ_0"), @complexes.thm("COMPLEX_NORM_ZERO"), @complexes.thm("COMPLEX_NEG_EQ_0"), @equal.gsym(@complexes.thm("CX_INV")), t5328, @real.thm("REAL_LT_INV_EQ"), @complexes.thm("COMPLEX_NORM_NZ"), @complexes.thm("IM_CX")]))
  let t5321 = @drule.part_match(fn(x5320 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5320))
  }, thm_store.get("CLOG_MUL_SIMPLE"))
  let t5316 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div")]))
  let t5315 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(w : Real) == (z : Real) → -pi + (x : Real) == w → x == z + pi")))
  let t5314 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_NEG"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t5310 = @term_syntax.parse_term("Im")
  let t5313 = @tactics.disch_then(fn(x5312 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5311 : @kernel.Thm) => @equal.ap_term(t5310, x5311))(x5312))
  })
  let t5306 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_RID"), @complexes.simple_complex_arith(@term_syntax.parse_term("inv(-Cx(real_of_num(1))) * ((z : Cart[Real, 2]) / (w : Cart[Real, 2])) == -z / w"))]))
  let t5304 = @equal.gsym(thm_store.get("CX_COS"))
  let t5305 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CX_SIN")), t5304, thm_store.get("SIN_PI"), thm_store.get("COS_PI")]))
  let t5303 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_NEG"), thm_store.get("CEXP_EULER")]))
  let t5302 = @tactics.disch_then(x5299 => @tactics.subst1_tac(x5299))
  let t5298 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_ADDR"), thm_store.get("ARG"), @calc_rat.real_arith(@term_syntax.parse_term("(z : Real) < real_of_num(2) * pi → -pi + z <= pi"))]))
  let t5297 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_ADD"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_NEG")]))
  let t5290 = @drule.part_match(fn(x5289 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x5289))
  }, thm_store.get("CLOG_CEXP"))
  let t5282 = @term_syntax.parse_term("clog")
  let t5285 = @tactics.disch_then(fn(x5284 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5283 : @kernel.Thm) => @equal.ap_term(t5282, x5283))(x5284))
  })
  let t5278 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CEXP_ADD"))]))
  let t5274 = @term_syntax.parse_term("op_star(cexp(-(ii * Cx(pi))))")
  let t5277 = @tactics.disch_then(fn(x5276 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5275 : @kernel.Thm) => @equal.ap_term(t5274, x5275))(x5276))
  })
  let t5270 = @simp.asm_simp_tac(@list.List([@complexes.thm("CX_INJ"), @complexes.thm("COMPLEX_NORM_ZERO"), @complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → ((w : Cart[Real, 2]) == z * (a : Cart[Real, 2])) == (a == w / z)"))]))
  let t5269 = @tactics.mp_tac(@lib.last(@bool.conjuncts_rule(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))))
  let t5268 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("Arg_DEF"), @realarith.thm("REAL_LT_REFL")])), @tactics.all_tac])
  let t5336 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t5268), @tactics.disch_tac), t5269), t5270), t5277), t5278), t5285), fn(x5296 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5295 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5293 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5292 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x5291 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t5290(x5291))
          })(@equal.lhand(x5292))
        })(@equal.lhand(x5293))
      })((fn(x5294 : @tactics.Goal) -> @kernel.Term {
        x5294.1
      })(x5295))
    })(x5296)(x5296)
  }), t5297), t5298), t5302), t5303), t5305), t5306), t5313), t5314), t5315), t5316), fn(x5327 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5326 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5324 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5323 : @kernel.Term) -> @tactics.Tactic raise {
          (fn(x5322 : @kernel.Term) -> @tactics.Tactic raise {
            @tactics.mp_tac(t5321(x5322))
          })(@kernel.rand(x5323))
        })(@equal.lhand(x5324))
      })((fn(x5325 : @tactics.Goal) -> @kernel.Term {
        x5325.1
      })(x5326))
    })(x5327)(x5327)
  }), t5329), t5330), t5334), t5335)
  thm_store.set("ARG_CLOG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Arg(z) → Arg(z) == Im(clog(-z)) + pi"), t5336))
}

///|
/// CONTINUOUS_AT_ARG
fn step_661() -> Unit raise {
  let t5337 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), @complexes.thm("IM_ADD"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let lemma = @tactics.prove(@term_syntax.parse_term("((z : _) => Cx(Im((f : (_) -> Cart[Real, 2])(z)) + pi)) == o(o(Cx, Im), (z : _) => f(z) + ii * Cx(pi))"), t5337)
  let t5365 = @simp.rewrite_tac(@list.List([@complexes.thm("real"), @complexes.thm("IM_NEG"), @complexes.thm("RE_NEG")]))
  let t5364 = @tactics.pop_assum(x5361 => @tactics.mp_tac(x5361))
  let t5360 = @tactics.match_mp_tac(thm_store.get("CONTINUOUS_AT_CLOG"))
  let t5359 = @simp.simp_tac(@list.List([@topology.thm("CONTINUOUS_NEG"), @topology.thm("CONTINUOUS_AT_ID")]))
  let t5358 = @simp.gen_rewrite_tac(fn(x5357 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5351 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5352 = @equal.land_conv(x5351)
      fn(x5353 : @kernel.Term) -> @kernel.Thm raise {
        s5352(x5353)
      }
    })((fn(x5354 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5355 = @equal.land_conv(x5354)
      fn(x5356 : @kernel.Term) -> @kernel.Thm raise {
        s5355(x5356)
      }
    })(x5357))
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t5350 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")]))(@topology.thm("CONTINUOUS_AT_COMPOSE")))
  let t5349 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_CONST")]))
  let t5348 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ADD"))
  let t5347 = @simp.rewrite_tac(@list.List([@canal.thm("CONTINUOUS_AT_CX_IM")]))
  let t5346 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_COMPOSE"))
  let t5366 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("CONTINUOUS_AT")), lemma])), t5346), t5347), t5348), t5349), t5350), t5358), t5359), t5360), t5364), t5365), @calc_rat.real_arith_tac)
  let t5345 = @simp.rewrite_tac(@list.List([@canal.thm("CLOSED_REAL"), @equal.gsym(@realax.thm("real_ge")), @canal.thm("CLOSED_HALFSPACE_RE_GE")]))
  let t5344 = @tactics.match_mp_tac(@topology.thm("CLOSED_INTER"))
  let t5367 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _) | (P : (_) -> Bool)(z) && (Q : (_) -> Bool)(z)} == INTER(P, {(z : _) | Q(z)})"))])), t5344), t5345), t5366])
  let t5343 = @simp.asm_simp_tac(@list.List([@trivia.thm("o_THM"), thm_store.get("ARG_CLOG"), thm_store.get("ARG_LT_NZ"), thm_store.get("ARG_EQ_0")]))
  let t5342 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM"), @equal.gsym(@topology.thm("closed"))]))
  let t5341 = @tactics.exists_tac(@term_syntax.parse_term("DIFF(UNIV, {(z : Cart[Real, 2]) | real(z) && real_of_num(0) <= Re(z)})"))
  let t5340 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) => Cx(Im(clog(-z)) + pi)"))
  let t5339 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_WITHIN_OPEN"))
  let t5338 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_AT")]))
  let t5368 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5338), t5339), t5340), t5341), t5342), t5343), @tactics.conj_tac), t5367)
  thm_store.set("CONTINUOUS_AT_ARG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(real(z) && real_of_num(0) <= Re(z)) → continuous(o(Cx, Arg), at(z))"), t5368))
}

///|
/// CONTINUOUS_ON_ARG
fn step_662() -> Unit raise {
  let t5372 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t5371 = @tactics.match_mp_tac(thm_store.get("CONTINUOUS_AT_ARG"))
  let t5370 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5369 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"))
  let t5373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5369), t5370), t5371), t5372)
  thm_store.set("CONTINUOUS_ON_ARG", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) && real(z) → Re(z) < real_of_num(0)) → continuous_on(o(Cx, Arg), s)"), t5373))
}

///|
/// CONTINUOUS_WITHIN_UPPERHALF_ARG
fn step_663() -> Unit raise {
  let t5447 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(w : Cart[Real, 2])"), thm_store.get("ARG")))
  let t5445 = @simp.gen_rewrite_rule(fn(x5444 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5444
  }, @list.List([@equal.gsym(thm_store.get("ARG_LE_PI"))]))
  let t5448 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x5446 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5445(x5446))
  }), t5447), @calc_rat.real_arith_tac)
  let t5440 = @simp.asm_rewrite_tac(@list.List([thm_store.get("Arg_DEF"), @realarith.thm("REAL_LT_REFL")]))
  let t5449 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < Arg((w : Cart[Real, 2]))"))), t5440), t5448])
  let t5439 = @tactics.match_mp_tac(thm_store.get("ARG_ROTATE2D"))
  let t5438 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(w' : Real) == (p : Real) + (w : Real) → abs(w' - p) < (e : Real) → abs(w - real_of_num(0)) < e")))
  let t5437 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID")]))
  let t5436 = @tactics.disch_then(x5433 => @tactics.subst1_tac(x5433))
  let t5431 = @tactics.mp_tac(thm_store.get("PI_POS"))
  let t5432 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5431), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5429 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t5430 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pi / real_of_num(2)"), t5429]), thm_store.get("ARG_ROTATE2D")))
  let t5428 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ROTATE2D_SUB")), thm_store.get("NORM_ROTATE2D")]))
  let t5424 = @term_syntax.parse_term("rotate2d(pi / real_of_num(2), (w : Cart[Real, 2]))")
  let t5427 = @tactics.first_x_assum(fn(x5426 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5425 : @kernel.Thm) => @bool.spec(t5424, x5425))(x5426))
  })
  let t5420 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("ARG"), @realarith.thm("REAL_LT_LE")])), @tactics.all_tac])
  let t5419 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < Arg((w : Cart[Real, 2]))"), x5416 => @tactics.assume_tac(x5416))
  let t5415 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ABS_NUM")]))
  let t5414 = @class.asm_cases_tac(@term_syntax.parse_term("Arg((w : Cart[Real, 2])) == real_of_num(0)"))
  let t5413 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("ARG_EQ_0"), @complexes.thm("real"), @realarith.thm("REAL_LT_IMP_LE")])), @tactics.all_tac])
  let t5412 = @tactics.subgoal_then(@term_syntax.parse_term("Arg((z : Cart[Real, 2])) == real_of_num(0)"), x5409 => @tactics.assume_tac(x5409))
  let t5408 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t5407 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t5406 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @vectors.thm("dist"), @equal.gsym(@complexes.thm("CX_SUB")), @complexes.thm("COMPLEX_NORM_CX")]))
  let t5405 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t5404 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5403 = @simp.asm_rewrite_tac(@list.List([]))
  let t5402 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t5401 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5400 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5399 = @simp.rewrite_tac(@list.List([@topology.thm("continuous_at"), @topology.thm("continuous_within")]))
  let t5398 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("ROTATE2D_PI2"), @complexes.thm("real"), @complexes.thm("IM_MUL_II")])), @tactics.all_tac])
  let t5397 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("rotate2d(pi / real_of_num(2), (z : Cart[Real, 2]))"), thm_store.get("CONTINUOUS_AT_ARG")))
  let t5396 = @simp.asm_rewrite_tac(@list.List([]))
  let t5394 = @simp.gen_rewrite_tac(fn(x5391 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5392 = @equal.land_conv(x5391)
    fn(x5393 : @kernel.Term) -> @kernel.Thm raise {
      s5392(x5393)
    }
  }, @list.List([@realarith.thm("REAL_LE_LT")]))
  let t5390 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t5395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.undisch_tac(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0)))"))), t5390), t5394])
  let t5389 = @tactics.subgoal_then(@term_syntax.parse_term("!(Re((z : Cart[Real, 2])) == real_of_num(0))"), x5386 => @tactics.assume_tac(x5386))
  let t5380 = @simp.gen_rewrite_rule(fn(x5379 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5379
  }, @list.List([@complexes.thm("real")]))
  let t5385 = @tactics.first_x_assum(@tactics.conjuncts_then2(fn(x5381 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.assume_tac(t5380(x5381))
  }, x5382 => @tactics.mp_tac(x5382)))
  let t5375 = @simp.asm_simp_tac(@list.List([thm_store.get("CONTINUOUS_AT_ARG"), @topology.thm("CONTINUOUS_AT_WITHIN")]))
  let t5374 = @class.asm_cases_tac(@term_syntax.parse_term("real((z : Cart[Real, 2])) && real_of_num(0) <= Re(z)"))
  let t5450 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5374), t5375), t5385), t5389), t5395), t5396), @tactics.disch_tac), t5397), @tactics.ants_tac), t5398), t5399), t5400), t5401), t5402), t5403), t5404), t5405), t5406), @tactics.strip_tac), t5407), t5408), @tactics.strip_tac), t5412), t5413), t5414), t5415), t5419), t5420), t5427), t5428), t5430), @tactics.ants_tac), t5432), t5436), t5437), t5438), t5439), @tactics.conj_tac), t5449)
  thm_store.set("CONTINUOUS_WITHIN_UPPERHALF_ARG", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], !(z == Cx(real_of_num(0))) → continuous(o(Cx, Arg), within(at(z), {(z : Cart[Real, 2]) | real_of_num(0) <= Im(z)}))"), t5450))
}

///|
/// CONTINUOUS_ON_UPPERHALF_ARG
fn step_664() -> Unit raise {
  let t5460 = @sets.set_tac(@list.List([]))
  let t5459 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONTINUOUS_WITHIN_SUBSET")))
  let t5456 = @drule.match_mp(thm_store.get("CONTINUOUS_WITHIN_UPPERHALF_ARG"))
  let t5458 = @tactics.first_assum(fn(x5457 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5456(x5457))
  })
  let t5452 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_SING"), @sets.thm("IN_ELIM_THM")]))
  let t5451 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5461 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")])), t5451), t5452), @tactics.strip_tac), t5458), t5459), t5460)
  thm_store.set("CONTINUOUS_ON_UPPERHALF_ARG", @tactics.prove(@term_syntax.parse_term("continuous_on(o(Cx, Arg), DIFF({(z : Cart[Real, 2]) | real_of_num(0) <= Im(z)}, {Cx(real_of_num(0))}))"), t5461))
}

///|
/// CONTINUOUS_ON_COMPOSE_ARG
fn step_665() -> Unit raise {
  let t5462 = @sets.set_tac(@list.List([@realax.thm("REAL_LE_TOTAL")]))
  let ulemma = @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, UNION(INTER(s, {(z : Cart[Real, 2]) | real_of_num(0) <= Im(z)}), INTER(s, {(z : Cart[Real, 2]) | Im(z) <= real_of_num(0)})) == s"), t5462)
  let t5538 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) - x == x"))]))
  let t5537 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_SUB2"), @real.thm("REAL_SUB_RZERO")]))
  let t5536 = @simp.asm_rewrite_tac(@list.List([]))
  let t5535 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5534 = @equal.gsym(@complexes.thm("real"))
  let t5539 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ARG_EQ_0_PI")), t5534, thm_store.get("ARG_CNJ")])), t5535), t5536), @class.cond_cases_tac), t5537), t5538)
  let t5529 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("cnj((z : Cart[Real, 2]))"), thm_store.get("ARG")))
  let t5528 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5527 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @trivia.thm("o_THM"), @vectors.thm("DROP_VEC")]))
  let t5526 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM")]))
  let t5524 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t5530 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x5525 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5524(x5525))
  }), t5526), t5527), t5528), @tactics.strip_tac), t5529), @calc_rat.real_arith_tac)
  let t5523 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5522 = @simp.simp_tac(@list.List([@sets.thm("IN_SING"), @complexes.thm("CNJ_EQ_0"), @complexes.thm("IM_CNJ"), @real.thm("REAL_NEG_GE0")]))
  let t5521 = @simp.simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF")]))
  let t5520 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t5519 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5518 = @tactics.mp_tac(thm_store.get("CONTINUOUS_ON_UPPERHALF_ARG"))
  let t5517 = @simp.rewrite_tac(@list.List([@canal.thm("CONTINUOUS_ON_CNJ"), @trivia.thm("o_DEF"), @equal.gsym(@canal.thm("CONTINUOUS_ON_CX_LIFT"))]))
  let t5516 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t5515 = @simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")]))
  let t5514 = @simp.gen_rewrite_tac(fn(x5513 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5507 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5508 = @equal.land_conv(x5507)
      fn(x5509 : @kernel.Term) -> @kernel.Thm raise {
        s5508(x5509)
      }
    })((fn(x5510 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5511 = @equal.top_depth_conv(x5510)
      fn(x5512 : @kernel.Term) -> @kernel.Thm raise {
        s5511(x5512)
      }
    })(x5513))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t5506 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t5505 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUB"))
  let t5531 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_SUB")])), t5505), t5506), t5514), t5515), t5516), t5517), t5518), t5519), t5520), t5521), t5522), t5523)
  let t5504 = @simp.simp_tac(@list.List([thm_store.get("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5503 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @trivia.thm("o_THM"), @vectors.thm("DROP_VEC")]))
  let t5502 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM")]))
  let t5500 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t5532 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x5501 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t5500(x5501))
  }), t5502), t5503), t5504)
  let t5499 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t5498 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t5497 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5496 = @tactics.mp_tac(thm_store.get("CONTINUOUS_ON_UPPERHALF_ARG"))
  let t5533 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @equal.gsym(@canal.thm("CONTINUOUS_ON_CX_LIFT"))])), t5496), t5497), t5498), t5499), t5532, t5531, t5530])
  let t5495 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t5494 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_ASSOC"))]))
  let t5493 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @class.thm("ETA_AX")])), @tactics.all_tac])
  let t5492 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Real) -> Cart[Real, N]) == o(o(p, drop), lift)"), x5489 => @tactics.subst1_tac(x5489))
  let t5540 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x5488 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x5482 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5483 = @equal.binop_conv(x5482)
      fn(x5484 : @kernel.Term) -> @kernel.Thm raise {
        s5483(x5484)
      }
    })((fn(x5485 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s5486 = @equal.land_conv(x5485)
      fn(x5487 : @kernel.Term) -> @kernel.Thm raise {
        s5486(x5487)
      }
    })(x5488))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))])), t5492), t5493), t5494), @tactics.conj_tac), t5495), @tactics.conj_tac), t5533), t5539])
  let t5481 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t5479 = @class.taut(@term_syntax.parse_term("!((p : Bool) && !p)"))
  let t5480 = @simp.simp_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @realax.thm("REAL_LE_ANTISYM"), t5479]))
  let t5478 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_SING"), @sets.thm("IN_ELIM_THM")]))
  let t5477 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_IN_CLOSED_INTER"), @canal.thm("CLOSED_HALFSPACE_IM_LE"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_IM_GE"))]))
  let t5476 = @simp.rewrite_tac(@list.List([ulemma]))
  let t5475 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_CASES_LOCAL"))
  let t5541 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x5472 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5473 = @equal.rand_conv(x5472)
    fn(x5474 : @kernel.Term) -> @kernel.Thm raise {
      s5473(x5474)
    }
  }, @list.List([@equal.gsym(ulemma)])), t5475), t5476), t5477), t5478), t5480), t5481), @tactics.conj_tac), t5540)
  let t5471 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARG_EQ_0")]))
  let t5470 = @tactics.subgoal_then(@term_syntax.parse_term("Arg((z : Cart[Real, 2])) == real_of_num(0)"), fn(x5468 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5468
    @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), th]))
  })
  let t5467 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_SUB2")]))
  let t5466 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARG_CNJ")]))
  let t5542 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])")), @tactics.disch_tac), @class.cond_cases_tac), t5466), @class.cond_cases_tac), t5467), t5470), t5471), t5541])
  let t5465 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("IN_SING"), @sets.thm("IN_DIFF")]))
  let t5464 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) => if real_of_num(0) <= Im(z) { (p : (Real) -> Cart[Real, N])(Arg(z)) } else { p(real_of_num(2) * pi - Arg(cnj(z))) }"))
  let t5463 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_EQ"))
  let t5543 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5463), t5464), t5465), @tactics.conj_tac), t5542)
  thm_store.set("CONTINUOUS_ON_COMPOSE_ARG", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, ∀ p : (Real) -> Cart[Real, N], continuous_on(o(p, drop), interval([(vec(0), lift(real_of_num(2) * pi))])) && p(real_of_num(2) * pi) == p(real_of_num(0)) && !IN(Cx(real_of_num(0)), s) → continuous_on((z : Cart[Real, 2]) => p(Arg(z)), s)"), t5543))
}

///|
/// OPEN_ARG_LTT
fn step_666() -> Unit raise {
  let t5554 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_INTER"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM"), @trivia.thm("o_THM"), @complexes.thm("RE_CX"), @equal.gsym(thm_store.get("ARG_EQ_0"))]))
  let t5553 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")]))
  let t5555 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_term_tac), t5553), t5554), @calc_rat.asm_real_arith_tac)
  let t5551 = @simp.rewrite_tac(@list.List([@canal.thm("CLOSED_REAL"), @equal.gsym(@realax.thm("real_ge")), @canal.thm("CLOSED_HALFSPACE_RE_GE")]))
  let t5550 = @tactics.match_mp_tac(@topology.thm("CLOSED_INTER"))
  let t5549 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(z : _) | (P : (_) -> Bool)(z) && (Q : (_) -> Bool)(z)} == INTER(P, {(z : _) | Q(z)})"))]))
  let t5552 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("closed"))])), t5549), t5550), t5551)
  let t5548 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM"), thm_store.get("CONTINUOUS_AT_ARG")]))
  let t5556 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON")), t5548), t5552])), t5555])
  let t5547 = @simp.asm_simp_tac(@list.List([@topology.thm("OPEN_INTER"), @canal.thm("OPEN_HALFSPACE_RE_GT"), @canal.thm("OPEN_HALFSPACE_RE_LT")]))
  let t5544 = @term_syntax.parse_term("INTER({(z : Cart[Real, 2]) | Re(z) > (s : Real)}, {(z : Cart[Real, 2]) | Re(z) < (t : Real)})")
  let t5545 = @term_syntax.parse_term("DIFF(UNIV, {(z : Cart[Real, 2]) | real(z) && real_of_num(0) <= Re(z)})")
  let t5546 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(Cx, Arg)"), t5545, t5544]), @topology.thm("CONTINUOUS_OPEN_PREIMAGE")))
  let t5557 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5546), t5547), @tactics.ants_tac), t5556)
  thm_store.set("OPEN_ARG_LTT", @tactics.prove(@term_syntax.parse_term("∀ s : Real, ∀ t : Real, real_of_num(0) <= s && t <= real_of_num(2) * pi → open({(z : Cart[Real, 2]) | s < Arg(z) && Arg(z) < t})"), t5557))
}

///|
/// OPEN_ARG_GT
fn step_667() -> Unit raise {
  let t5564 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARG"), @realax.thm("REAL_LE_REFL")]))
  let t5563 = @term_syntax.parse_term("real_of_num(2) * pi")
  let t5565 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real)"), t5563]), thm_store.get("OPEN_ARG_LTT"))), t5564)
  let t5562 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5561 = @tactics.mp_tac(thm_store.get("ARG"))
  let t5560 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")]))
  let t5566 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("{(z : Cart[Real, 2]) | (t : Real) < Arg(z)} == UNIV"), fn(x5558 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5558
    @simp.simp_tac(@list.List([th, @topology.thm("OPEN_UNIV")]))
  }), t5560), t5561), t5562), @calc_rat.asm_real_arith_tac), t5565])
  let t5567 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) < real_of_num(0) || real_of_num(0) <= t")))), t5566)
  thm_store.set("OPEN_ARG_GT", @tactics.prove(@term_syntax.parse_term("∀ t : Real, open({(z : Cart[Real, 2]) | t < Arg(z)})"), t5567))
}

///|
/// CLOSED_ARG_LE
fn step_668() -> Unit raise {
  let t5568 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE"), thm_store.get("OPEN_ARG_GT")]))
  let t5569 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("closed"), @sets.thm("DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")])), t5568)
  thm_store.set("CLOSED_ARG_LE", @tactics.prove(@term_syntax.parse_term("∀ t : Real, closed({(z : Cart[Real, 2]) | Arg(z) <= t})"), t5569))
}

///|
/// ARG_ATAN_UPPERHALF
fn step_669() -> Unit raise {
  let t5599 = @tactics.conv_tac(@calc_rat.real_field)
  let t5598 = @tactics.pop_assum(x5595 => @tactics.mp_tac(x5595))
  let t5592 = @simp.gen_rewrite_rule(fn(x5591 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5591
  }, @list.List([@equal.gsym(@complexes.thm("COMPLEX_NORM_NZ"))]))
  let t5594 = @tactics.first_x_assum(fn(x5593 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t5592(x5593))
  })
  let t5587 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t5600 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID"), @real.thm("REAL_SUB_RZERO"), @realax.thm("real_div")])), t5587), t5594), t5598), t5599)
  let t5586 = @tactics.conv_tac(@calc_rat.real_field)
  let t5585 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < Im((z : Cart[Real, 2]))"))
  let t5584 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_DIV"), @complexes.thm("COMPLEX_SQNORM")]))
  let t5583 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @vectors.thm("NORM_POS_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5601 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("SQRT_UNIQUE")), t5583), t5584), t5585), t5586), t5600])
  let t5582 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt(real_of_num(1) + pow(Re((z : Cart[Real, 2])) / Im(z), 2)) == norm(z) / Im(z)"), x5579 => @tactics.subst1_tac(x5579))
  let t5578 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), thm_store.get("SIN_ATN"), thm_store.get("COS_ATN")]))
  let t5577 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("COS_SUB"), thm_store.get("SIN_PI2"), thm_store.get("COS_PI2")]))
  let t5575 = @equal.gsym(thm_store.get("CX_COS"))
  let t5576 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_EULER"), @equal.gsym(thm_store.get("CX_SIN")), t5575]))
  let t5574 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("Re((z : Cart[Real, 2])) / Im(z)"), thm_store.get("ATN_BOUNDS"))), @calc_rat.real_arith_tac)])
  let t5573 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_NZ")]))
  let t5572 = @tactics.exists_tac(@term_syntax.parse_term("norm((z : Cart[Real, 2]))"))
  let t5571 = @tactics.match_mp_tac(thm_store.get("ARG_UNIQUE"))
  let t5570 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t5602 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))), t5570), @tactics.disch_tac), t5571), t5572), t5573), @tactics.conj_tac), t5574), t5576), t5577), t5578), t5582), t5601)
  thm_store.set("ARG_ATAN_UPPERHALF", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], real_of_num(0) < Im(z) → Arg(z) == pi / real_of_num(2) - atn(Re(z) / Im(z))"), t5602))
}

///|
/// root
fn step_670() -> Unit raise {
  thm_store.set("root", @pair.new_definition(@term_syntax.parse_term("(root : (Num, Real) -> Real)((n : Num), (x : Real)) == real_sgn(x) * exp(log(abs(x)) / real_of_num(n))")))
}

///|
/// ROOT_0
fn step_671() -> Unit raise {
  let t5603 = @simp.rewrite_tac(@list.List([thm_store.get("root"), @real.thm("REAL_SGN_0"), @calc_int.thm("REAL_MUL_LZERO")]))
  thm_store.set("ROOT_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, root(n, real_of_num(0)) == real_of_num(0)"), t5603))
}

///|
/// ROOT_1
fn step_672() -> Unit raise {
  let t5604 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn"), thm_store.get("REAL_EXP_0")]))
  let t5605 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("root"), @calc_int.thm("REAL_ABS_NUM"), thm_store.get("LOG_1"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")])), t5604), @calc_rat.real_arith_tac)
  thm_store.set("ROOT_1", @tactics.prove(@term_syntax.parse_term("∀ n : Num, root(n, real_of_num(1)) == real_of_num(1)"), t5605))
}

///|
/// ROOT_2
fn step_673() -> Unit raise {
  let t5615 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < abs((x : Real))) == !(x == real_of_num(0))"))]))
  let t5613 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((x : Real) / real_of_num(2)) == x"))
  let t5614 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_N")), t5613]))
  let t5612 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_MUL_LID")]))
  let t5611 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5610 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < abs((x : Real))) == !(x == real_of_num(0)) && !(abs(x) < real_of_num(0))"))]))
  let t5609 = @simp.simp_tac(@list.List([@real.thm("real_sgn"), thm_store.get("REAL_EXP_POS_LT"), @realarith.thm("REAL_MUL_RID")]))
  let t5608 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SGN_POW_2"), @equal.gsym(@real.thm("REAL_SGN_POW"))]))
  let t5607 = @simp.rewrite_tac(@list.List([thm_store.get("root"), @real.thm("REAL_SGN_MUL"), @real.thm("REAL_POW_MUL"), @real.thm("REAL_SGN_REAL_SGN")]))
  let t5606 = @tactics.match_mp_tac(@real.thm("SQRT_UNIQUE_GEN"))
  let t5616 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.conv_tac(@equal.sym_conv)), t5606), t5607), t5608), t5609), t5610), t5611), t5612), t5614), t5615)
  thm_store.set("ROOT_2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, root(2, x) == sqrt(x)"), t5616))
}

///|
/// ROOT_NEG
fn step_674() -> Unit raise {
  let t5617 = @simp.rewrite_tac(@list.List([thm_store.get("root"), @real.thm("REAL_SGN_NEG"), @calc_int.thm("REAL_ABS_NEG"), @calc_int.thm("REAL_MUL_LNEG")]))
  thm_store.set("ROOT_NEG", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, root(n, -x) == -root(n, x)"), t5617))
}

///|
/// ROOT_WORKS
fn step_675() -> Unit raise {
  let t5625 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), @equal.gsym(@real.thm("REAL_ABS_NZ"))]))
  let t5624 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @real.thm("REAL_POW_ZERO"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t5623 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5621 = @equal.gsym(@realax.thm("real_div"))
  let t5622 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_POS_LT"), @realarith.thm("REAL_MUL_RID"), @equal.gsym(@real.thm("REAL_ABS_NZ")), t5621, @real.thm("REAL_DIV_LMUL"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t5620 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn"), @real.thm("REAL_LT_01"), @realarith.thm("REAL_MUL_RID")]))
  let t5619 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_INV_0"), thm_store.get("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("real_pow"), @real.thm("REAL_SGN_REAL_SGN")]))
  let t5618 = @tactics.repeat_tac(@tactics.gen_tac)
  let t5626 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("root"), @real.thm("REAL_SGN_MUL"), @real.thm("REAL_POW_MUL"), @equal.gsym(thm_store.get("REAL_EXP_N"))])), t5618), @class.cond_cases_tac), t5619), t5620), t5622), t5623), t5624), t5625)
  thm_store.set("ROOT_WORKS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, real_sgn(root(n, x)) == real_sgn(x) && pow(root(n, x), n) == (if n == 0 { real_of_num(1) } else { pow(real_sgn(x), n) * abs(x) })"), t5626))
}

///|
/// REAL_POW_ROOT
fn step_676() -> Unit raise {
  let t5645 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_ZERO"), @real.thm("REAL_POW_ONE")]))
  let t5644 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5646 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("real_sgn"), @realarith.thm("REAL_LT_LE")])), t5644), t5645), @calc_rat.asm_real_arith_tac)
  let t5643 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL"), @real.thm("REAL_POW_ONE")]))
  let t5642 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5641 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn"), @equal.gsym(@real.thm("REAL_ABS_NZ"))]))
  let t5640 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@real.thm("REAL_SGN_POW")]))(@real.thm("REAL_SGN_POW_2"))]))
  let t5639 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t5638 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @real.thm("REAL_SGN_ABS")]))
  let t5637 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@realax.thm("real_pow"))]))
  let t5634 = @simp.gen_rewrite_rule(fn(x5633 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x5633
  }, @list.List([@arith.thm("ODD_EXISTS")]))
  let t5635 = @tactics.choose_then(x5630 => @tactics.subst1_tac(x5630))
  let t5647 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x5636 : @kernel.Thm) -> @tactics.Tactic raise {
    t5635(t5634(x5636))
  }), t5637), t5638), t5639), t5640), t5641), t5642), t5643), @calc_rat.asm_real_arith_tac), t5646])
  let t5629 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ROOT_WORKS")]))
  let t5628 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t5627 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t5648 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5627), t5628), @tactics.strip_tac), t5629), t5647)
  thm_store.set("REAL_POW_ROOT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ODD(n) || !(n == 0) && real_of_num(0) <= x → pow(root(n, x), n) == x"), t5648))
}

///|
/// ROOT_POS_LT
fn step_677() -> Unit raise {
  let t5651 = @simp.asm_rewrite_tac(@list.List([thm_store.get("REAL_EXP_POS_LT"), @real.thm("REAL_SGN_INEQS")]))
  let t5650 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t5649 = @simp.rewrite_tac(@list.List([thm_store.get("root")]))
  let t5652 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5649), t5650), t5651)
  thm_store.set("ROOT_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, real_of_num(0) < x → real_of_num(0) < root(n, x)"), t5652))
}

///|
/// ROOT_POS_LE
fn step_678() -> Unit raise {
  let t5653 = @meson.meson_tac(@list.List([@realarith.thm("REAL_LE_LT"), thm_store.get("ROOT_POS_LT"), thm_store.get("ROOT_0"), @realarith.thm("REAL_LT_REFL")]))
  thm_store.set("ROOT_POS_LE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, real_of_num(0) <= x → real_of_num(0) <= root(n, x)"), t5653))
}

///|
/// ROOT_LT_0
fn step_679() -> Unit raise {
  let t5659 = @simp.rewrite_tac(@list.List([thm_store.get("ROOT_POS_LE")]))
  let t5657 = @equal.gsym(thm_store.get("ROOT_NEG"))
  let t5658 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= real_of_num(0)) == (real_of_num(0) <= -x)")), t5657]))
  let t5656 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t5655 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE"))]))
  let t5654 = @simp.rewrite_tac(@list.List([thm_store.get("ROOT_POS_LT")]))
  let t5660 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t5654), t5655), t5656), t5658), t5659)
  thm_store.set("ROOT_LT_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, (real_of_num(0) < root(n, x)) == (real_of_num(0) < x)"), t5660))
}

///|
/// ROOT_LE_0
fn step_680() -> Unit raise {
  let t5666 = @simp.rewrite_tac(@list.List([thm_store.get("ROOT_POS_LT")]))
  let t5664 = @equal.gsym(thm_store.get("ROOT_NEG"))
  let t5665 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < real_of_num(0)) == (real_of_num(0) < -x)")), t5664]))
  let t5663 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t5662 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]))
  let t5661 = @simp.rewrite_tac(@list.List([thm_store.get("ROOT_POS_LE")]))
  let t5667 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t5661), t5662), t5663), t5665), t5666)
  thm_store.set("ROOT_LE_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, (real_of_num(0) <= root(n, x)) == (real_of_num(0) <= x)"), t5667))
}

///|
/// ROOT_EQ_0
fn step_681() -> Unit raise {
  let t5668 = @simp.rewrite_tac(@list.List([thm_store.get("root"), @realarith.thm("REAL_ENTIRE"), thm_store.get("REAL_EXP_NZ"), @real.thm("REAL_SGN_INEQS")]))
  thm_store.set("ROOT_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, (root(n, x) == real_of_num(0)) == (x == real_of_num(0))"), t5668))
}

///|
/// REAL_ROOT_MUL
fn step_682() -> Unit raise {
  let t5675 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), thm_store.get("REAL_EXP_ADD")]))
  let t5674 = @simp.asm_simp_tac(@list.List([thm_store.get("LOG_MUL"), @equal.gsym(@real.thm("REAL_ABS_NZ")), @realax.thm("real_div")]))
  let t5673 = @simp.rewrite_tac(@list.List([thm_store.get("root"), @real.thm("REAL_SGN_MUL"), @real.thm("REAL_ABS_MUL")]))
  let t5672 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), thm_store.get("ROOT_0")]))
  let t5671 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t5670 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), thm_store.get("ROOT_0")]))
  let t5669 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5676 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5669), t5670), t5671), t5672), t5673), t5674), t5675), @calc_rat.real_arith_tac)
  thm_store.set("REAL_ROOT_MUL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, root(n, x * y) == root(n, x) * root(n, y)"), t5676))
}

///|
/// REAL_ROOT_POW_GEN
fn step_683() -> Unit raise {
  let t5677 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("REAL_ROOT_MUL"), thm_store.get("ROOT_1"), @realax.thm("real_pow")])))
  thm_store.set("REAL_ROOT_POW_GEN", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ x : Real, root(n, pow(x, m)) == pow(root(n, x), m)"), t5677))
}

///|
/// REAL_ROOT_POW
fn step_684() -> Unit raise {
  let t5678 = @simp.simp_tac(@list.List([thm_store.get("REAL_ROOT_POW_GEN"), thm_store.get("REAL_POW_ROOT")]))
  thm_store.set("REAL_ROOT_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ODD(n) || !(n == 0) && real_of_num(0) <= x → root(n, pow(x, n)) == x"), t5678))
}

///|
/// ROOT_UNIQUE
fn step_685() -> Unit raise {
  let t5689 = @simp.asm_rewrite_tac(@list.List([]))
  let t5688 = @tactics.match_mp_tac(thm_store.get("REAL_ROOT_POW"))
  let t5687 = @tactics.undisch_then(@term_syntax.parse_term("pow((y : Real), (n : Num)) == (x : Real)"), fn(x5686 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst_all_tac(@equal.sym(x5686))
  })
  let t5682 = @tactics.disch_then(@tactics.conjuncts_then(x5679 => @tactics.assume_tac(x5679)))
  let t5690 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5682), t5687), t5688), t5689)
  thm_store.set("ROOT_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, pow(y, n) == x && (ODD(n) || !(n == 0) && real_of_num(0) <= y) → root(n, x) == y"), t5690))
}

///|
/// REAL_ROOT_INV
fn step_686() -> Unit raise {
  let t5697 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LNEG")]))
  let t5695 = @equal.gsym(@real.thm("REAL_ABS_NZ"))
  let t5696 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("REAL_EXP_NEG")), thm_store.get("LOG_INV"), t5695]))
  let t5694 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_MUL"), @real.thm("REAL_INV_SGN"), @real.thm("REAL_ABS_INV")]))
  let t5693 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SGN_0"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_INV_0")]))
  let t5692 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5691 = @simp.rewrite_tac(@list.List([thm_store.get("root"), @real.thm("REAL_SGN_INV"), @real.thm("REAL_INV_SGN")]))
  let t5698 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5691), t5692), t5693), t5694), t5696), t5697)
  thm_store.set("REAL_ROOT_INV", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, root(n, inv(x)) == inv(root(n, x))"), t5698))
}

///|
/// REAL_ROOT_DIV
fn step_687() -> Unit raise {
  let t5699 = @simp.simp_tac(@list.List([@realax.thm("real_div"), thm_store.get("REAL_ROOT_MUL"), thm_store.get("REAL_ROOT_INV")]))
  thm_store.set("REAL_ROOT_DIV", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, root(n, x / y) == root(n, x) / root(n, y)"), t5699))
}

///|
/// ROOT_MONO_LT
fn step_688() -> Unit raise {
  let t5721 = @simp.rewrite_tac(@list.List([thm_store.get("ROOT_NEG")]))
  let t5717 = @term_syntax.parse_term("-(x : Real)")
  let t5718 = @list.List([@term_syntax.parse_term("-(y : Real)"), t5717])
  let t5722 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x5720 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5719 : @kernel.Thm) => @bool.specl(t5718, x5719))(x5720))
  }), t5721), @calc_rat.asm_real_arith_tac)
  let t5713 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE")), thm_store.get("ROOT_LE_0")]))
  let t5712 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t5723 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS")), t5712), t5713), t5722])
  let t5711 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"))
  let t5710 = @simp.asm_simp_tac(@list.List([]))
  let t5709 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5724 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5709), t5710), t5711), t5723)
  let t5708 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_ONE"), @real.thm("REAL_POW_ZERO")]))))
  let t5707 = @simp.asm_rewrite_tac(@list.List([@real.thm("real_sgn")]))
  let t5706 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ROOT_WORKS"), thm_store.get("ROOT_LE_0")]))
  let t5705 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t5704 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2_REV"))
  let t5725 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5704), t5705), t5706), t5707), t5708), @calc_rat.asm_real_arith_tac), t5724])
  let t5703 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x && x < y → root((n : Num), x) < root(n, y)"), x5700 => @tactics.assume_tac(x5700))
  let t5726 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))), @tactics.disch_tac), t5703), t5725)
  thm_store.set("ROOT_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, !(n == 0) && x < y → root(n, x) < root(n, y)"), t5726))
}

///|
/// ROOT_MONO_LE
fn step_689() -> Unit raise {
  let t5729 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LE_LT"), thm_store.get("ROOT_0"), thm_store.get("ROOT_MONO_LT")]))
  let t5728 = @simp.rewrite_tac(@list.List([@real.thm("real_sgn")]))
  let t5730 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("root"), @realax.thm("real_div"), @realax.thm("REAL_INV_0"), @calc_int.thm("REAL_MUL_RZERO"), thm_store.get("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID")])), t5728), @calc_rat.asm_real_arith_tac), t5729])
  let t5727 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t5731 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5727), t5730)
  thm_store.set("ROOT_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, x <= y → root(n, x) <= root(n, y)"), t5731))
}

///|
/// ROOT_MONO_LT_EQ
fn step_690() -> Unit raise {
  let t5732 = @meson.meson_tac(@list.List([thm_store.get("ROOT_MONO_LT"), @realarith.thm("REAL_NOT_LT"), thm_store.get("ROOT_MONO_LE")]))
  thm_store.set("ROOT_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, !(n == 0) → (root(n, x) < root(n, y)) == (x < y)"), t5732))
}

///|
/// ROOT_MONO_LE_EQ
fn step_691() -> Unit raise {
  let t5733 = @meson.meson_tac(@list.List([thm_store.get("ROOT_MONO_LT"), @realarith.thm("REAL_NOT_LT"), thm_store.get("ROOT_MONO_LE")]))
  thm_store.set("ROOT_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, !(n == 0) → (root(n, x) <= root(n, y)) == (x <= y)"), t5733))
}

///|
/// ROOT_INJ
fn step_692() -> Unit raise {
  let t5734 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM")), thm_store.get("ROOT_MONO_LE_EQ")]))
  thm_store.set("ROOT_INJ", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, !(n == 0) → (root(n, x) == root(n, y)) == (x == y)"), t5734))
}

///|
/// REAL_ROOT_LE
fn step_693() -> Unit raise {
  let t5735 = @meson.meson_tac(@list.List([thm_store.get("REAL_ROOT_POW"), @real.thm("REAL_POW_LE"), thm_store.get("ROOT_MONO_LE_EQ")]))
  thm_store.set("REAL_ROOT_LE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, !(n == 0) && real_of_num(0) <= y → (root(n, x) <= y) == (x <= pow(y, n))"), t5735))
}

///|
/// REAL_LE_ROOT
fn step_694() -> Unit raise {
  let t5736 = @meson.meson_tac(@list.List([thm_store.get("REAL_ROOT_POW"), @real.thm("REAL_POW_LE"), thm_store.get("ROOT_MONO_LE_EQ")]))
  thm_store.set("REAL_LE_ROOT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ y : Real, !(n == 0) && real_of_num(0) <= x → (x <= root(n, y)) == (pow(x, n) <= y)"), t5736))
}

///|
/// LOG_ROOT
fn step_695() -> Unit raise {
  let t5738 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("LOG_POW")), thm_store.get("ROOT_POS_LT"), thm_store.get("REAL_POW_ROOT"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5737 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t5739 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("REAL_EQ_RDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1")])), t5737), t5738)
  thm_store.set("LOG_ROOT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, !(n == 0) && real_of_num(0) < x → log(root(n, x)) == log(x) / real_of_num(n)"), t5739))
}

///|
/// ROOT_EXP_LOG
fn step_696() -> Unit raise {
  let t5740 = @simp.simp_tac(@list.List([thm_store.get("root"), @real.thm("real_sgn"), @realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE"), @realax.thm("REAL_MUL_LID")]))
  thm_store.set("ROOT_EXP_LOG", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, !(n == 0) && real_of_num(0) < x → root(n, x) == exp(log(x) / real_of_num(n))"), t5740))
}

///|
/// ROOT_PRODUCT
fn step_697() -> Unit raise {
  let t5742 = @simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), thm_store.get("REAL_ROOT_MUL"), thm_store.get("ROOT_1")]))
  let t5741 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t5743 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t5741), t5742)
  thm_store.set("ROOT_PRODUCT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → root(n, product(s, f)) == product(s, (i : _) => root(n, f(i)))"), t5743))
}

///|
/// SQRT_PRODUCT
fn step_698() -> Unit raise {
  let t5744 = @simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @real.thm("SQRT_MUL"), @real.thm("SQRT_1")]))
  let t5745 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))), t5744)
  thm_store.set("SQRT_PRODUCT", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, FINITE(s) → sqrt(product(s, f)) == product(s, (i : _) => sqrt(f(i)))"), t5745))
}

///|
/// Multivariate/transcendentals.ml:6589
fn step_699() -> Unit {
  @printer.parse_as_infix("rpow", (24L, "left"))
}

///|
/// rpow
fn step_700() -> Unit raise {
  thm_store.set("rpow", @pair.new_definition(@term_syntax.parse_term("(rpow : (Real, Real) -> Real)((x : Real), (y : Real)) == (if real_of_num(0) < x { exp(y * log(x)) } else { if x == real_of_num(0) { if y == real_of_num(0) { real_of_num(1) } else { real_of_num(0) } } else { if (∃ m : Num, ∃ n : Num, ODD(m) && ODD(n) && abs(y) == real_of_num(m) / real_of_num(n)) { -exp(y * log(-x)) } else { exp(y * log(-x)) } } })")))
}

///|
/// RPOW_POW
fn step_701() -> Unit raise {
  let t5771 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_DIV_1"), @calc_num.thm("ARITH_ODD")]))
  let t5770 = @term_syntax.parse_term("1")
  let t5772 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.map_every(x5767 => @tactics.exists_tac(x5767), @list.List([@term_syntax.parse_term("(n : Num)"), t5770]))), t5771)
  let t5766 = @meson.asm_meson_tac(@list.List([@arith.thm("ODD_MULT")]))
  let t5765 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t5764 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_rat.real_field(@term_syntax.parse_term("!((q : Real) == real_of_num(0)) → ((n : Real) == (p : Real) / q) == (q * n == p)"))]))
  let t5763 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(x5757 => @tactics.assume_tac(x5757), x5760 => @tactics.mp_tac(x5760))))
  let t5756 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH_ODD")]))
  let t5755 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == 0"))
  let t5773 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5755), t5756), t5763), t5764), t5765), t5766), t5772])
  let t5754 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t5753 = @tactics.subgoal_then(@term_syntax.parse_term("(∃ p : Num, ∃ q : Num, ODD(p) && ODD(q) && real_of_num((n : Num)) == real_of_num(p) / real_of_num(q)) == ODD(n)"), fn(x5751 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5751
    @simp.simp_tac(@list.List([th, @equal.gsym(@arith.thm("NOT_ODD")), @calc_int.thm("REAL_NEG_NEG"), @class.thm("COND_ID")]))
  })
  let t5750 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @calc_int.thm("REAL_ABS_NUM")]))
  let t5749 = @simp.asm_simp_tac(@list.List([thm_store.get("EXP_LOG"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < (x : Real)) && !(x == real_of_num(0)) → real_of_num(0) < -x"))]))
  let t5748 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_ZERO"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t5747 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_N"), thm_store.get("EXP_LOG")]))
  let t5746 = @simp.rewrite_tac(@list.List([thm_store.get("rpow")]))
  let t5774 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5746), @class.cond_cases_tac), t5747), @class.cond_cases_tac), t5748), t5749), t5750), t5753), @tactics.eq_tac), t5754), t5773)
  thm_store.set("RPOW_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, rpow(x, real_of_num(n)) == pow(x, n)"), t5774))
}

///|
/// RPOW_0
fn step_702() -> Unit raise {
  let t5775 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_POW"), @realax.thm("real_pow")]))
  thm_store.set("RPOW_0", @tactics.prove(@term_syntax.parse_term("∀ x : Real, rpow(x, real_of_num(0)) == real_of_num(1)"), t5775))
}

///|
/// RPOW_NEG
fn step_703() -> Unit raise {
  let t5779 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_INV_NEG")]))
  let t5780 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG")])), @class.cond_cases_tac), t5779)
  let t5781 = @list.List([@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_INV_0"), @real.thm("REAL_INV_1")]))), t5780])
  let t5778 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_NEG_EQ_0")]))
  let t5777 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), thm_store.get("REAL_EXP_NEG")]))
  let t5776 = @simp.rewrite_tac(@list.List([thm_store.get("rpow")]))
  let t5782 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5776), @class.cond_cases_tac), t5777), @class.cond_cases_tac), t5778), t5781)
  thm_store.set("RPOW_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, rpow(x, -y) == inv(rpow(x, y))"), t5782))
}

///|
/// RPOW_ZERO
fn step_704() -> Unit raise {
  let t5783 = @simp.rewrite_tac(@list.List([thm_store.get("rpow"), @realarith.thm("REAL_LT_REFL")]))
  thm_store.set("RPOW_ZERO", @tactics.prove(@term_syntax.parse_term("∀ y : Real, rpow(real_of_num(0), y) == (if y == real_of_num(0) { real_of_num(1) } else { real_of_num(0) })"), t5783))
}

///|
/// RPOW_POS_LT
fn step_705() -> Unit raise {
  let t5784 = @simp.simp_tac(@list.List([thm_store.get("rpow"), thm_store.get("REAL_EXP_POS_LT")]))
  thm_store.set("RPOW_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x → real_of_num(0) < rpow(x, y)"), t5784))
}

///|
/// RPOW_POS_LE
fn step_706() -> Unit raise {
  let t5787 = @simp.asm_simp_tac(@list.List([thm_store.get("RPOW_POS_LT"), @realarith.thm("REAL_LE_LT")]))
  let t5786 = @meson.meson_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t5788 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("RPOW_ZERO")])), t5786), t5787])
  let t5785 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5789 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5785), t5788)
  thm_store.set("RPOW_POS_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) <= x → real_of_num(0) <= rpow(x, y)"), t5789))
}

///|
/// RPOW_LT2
fn step_707() -> Unit raise {
  let t5797 = @tactics.match_mp_tac(thm_store.get("LOG_MONO_LT_IMP"))
  let t5796 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_EXP_MONO_LT"), @real.thm("REAL_LT_LMUL_EQ")]))
  let t5795 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)"))), @calc_rat.asm_real_arith_tac)])
  let t5794 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (x : Real) && real_of_num(0) < (y : Real)"))
  let t5793 = @simp.rewrite_tac(@list.List([thm_store.get("rpow")]))
  let t5792 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5791 = @simp.asm_simp_tac(@list.List([thm_store.get("RPOW_ZERO"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("RPOW_POS_LT")]))
  let t5790 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5798 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5790), t5791), t5792), t5793), t5794), t5795), t5796), t5797), @calc_rat.asm_real_arith_tac)
  thm_store.set("RPOW_LT2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && x < y && real_of_num(0) < z → rpow(x, z) < rpow(y, z)"), t5798))
}

///|
/// RPOW_LE2
fn step_708() -> Unit raise {
  let t5803 = @meson.asm_meson_tac(@list.List([thm_store.get("RPOW_LT2"), @realarith.thm("REAL_LE_LT")]))
  let t5802 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t5801 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == (y : Real)"))
  let t5800 = @simp.asm_rewrite_tac(@list.List([thm_store.get("RPOW_POW"), @realax.thm("real_pow"), @realax.thm("REAL_LE_REFL")]))
  let t5799 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Real) == real_of_num(0)"))
  let t5804 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5799), t5800), t5801), t5802), t5803)
  thm_store.set("RPOW_LE2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && x <= y && real_of_num(0) <= z → rpow(x, z) <= rpow(y, z)"), t5804))
}

///|
/// REAL_ABS_RPOW
fn step_709() -> Unit raise {
  let t5810 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG"), thm_store.get("REAL_ABS_EXP")]))
  let t5809 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_ABS_EXP"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))]))
  let t5808 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_NZ")), @real.thm("REAL_ABS_ZERO")]))
  let t5807 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realarith.thm("REAL_LT_REFL")]))
  let t5806 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5805 = @simp.rewrite_tac(@list.List([thm_store.get("rpow")]))
  let t5811 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5805), t5806), t5807), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t5808), @class.cond_cases_tac), t5809), @class.cond_cases_tac), t5810), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.asm_real_arith_tac)
  thm_store.set("REAL_ABS_RPOW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(rpow(x, y)) == rpow(abs(x), y)"), t5811))
}

///|
/// RPOW_ONE
fn step_710() -> Unit raise {
  let t5812 = @simp.rewrite_tac(@list.List([thm_store.get("rpow"), @real.thm("REAL_LT_01"), thm_store.get("LOG_1"), @calc_int.thm("REAL_MUL_RZERO"), thm_store.get("REAL_EXP_0")]))
  thm_store.set("RPOW_ONE", @tactics.prove(@term_syntax.parse_term("∀ z : Real, rpow(real_of_num(1), z) == real_of_num(1)"), t5812))
}

///|
/// RPOW_RPOW
fn step_711() -> Unit raise {
  let t5818 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t5819 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("rpow"), thm_store.get("REAL_EXP_POS_LT"), thm_store.get("LOG_EXP")])), t5818)
  let t5817 = @simp.asm_rewrite_tac(@list.List([thm_store.get("RPOW_ZERO"), thm_store.get("RPOW_ONE")]))
  let t5816 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t5820 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("RPOW_ZERO"), @realarith.thm("REAL_ENTIRE")])), t5816), t5817), t5819])
  let t5815 = @simp.asm_rewrite_tac(@list.List([]))
  let t5814 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5813 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t5821 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5813), t5814), t5815), t5820)
  thm_store.set("RPOW_RPOW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x → rpow(rpow(x, y), z) == rpow(x, y * z)"), t5821))
}

///|
/// RPOW_LNEG
fn step_712() -> Unit raise {
  let t5831 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG"), @class.thm("COND_ID")]))
  let t5830 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (x : Real)"))
  let t5829 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_NEG_EQ_0")]))
  let t5832 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → (real_of_num(0) < -x) == !(real_of_num(0) < x)"))])), t5829), t5830), t5831)
  let t5828 = @meson.meson_tac(@list.List([@arith.thm("ODD")]))
  let t5827 = @simp.simp_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @real.thm("REAL_INV_EQ_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t5826 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs(real_of_num(0)) == (m : Real) / (n : Real)) == (m * inv(n) == real_of_num(0))"))]))
  let t5825 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), @class.thm("COND_ID")]))
  let t5833 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)")), t5825), t5826), t5827), t5828), t5832])
  let t5824 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_ABS_NUM"), @realarith.thm("REAL_LT_REFL")]))
  let t5823 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5822 = @simp.rewrite_tac(@list.List([thm_store.get("rpow")]))
  let t5834 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5822), t5823), t5824), t5833)
  thm_store.set("RPOW_LNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, rpow(-x, y) == (if (∃ m : Num, ∃ n : Num, ODD(m) && ODD(n) && abs(y) == real_of_num(m) / real_of_num(n)) { -rpow(x, y) } else { rpow(x, y) })"), t5834))
}

///|
/// RPOW_EQ_0
fn step_713() -> Unit raise {
  let t5838 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_NEG_EQ_0"), thm_store.get("REAL_EXP_NZ")]))))
  let t5837 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t5836 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5835 = @simp.rewrite_tac(@list.List([thm_store.get("rpow")]))
  let t5839 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5835), t5836), t5837), t5838), @calc_rat.real_arith_tac)
  thm_store.set("RPOW_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (rpow(x, y) == real_of_num(0)) == (x == real_of_num(0) && !(y == real_of_num(0)))"), t5839))
}

///|
/// RPOW_MUL
fn step_714() -> Unit raise {
  let t5861 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_MUL_LNEG"), @real.thm("REAL_EQ_NEG2")]))
  let t5860 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_LNEG"), @calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_MUL_LNEG")]))
  let t5857 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) || real_of_num(0) <= x && real_of_num(0) <= -y || real_of_num(0) <= -x && real_of_num(0) <= y || real_of_num(0) <= -x && real_of_num(0) <= -y"))
  let t5854 = @term_syntax.parse_term("(z : Real)")
  let t5858 = @tactics.ante_res_then(fn(x5856 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x5855 : @kernel.Thm) => @bool.spec(t5854, x5855))(x5856))
  })
  let t5859 = @tactics.repeat_tcl(@tactics.disj_cases_then)(t5858)(t5857)
  let t5862 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5859), t5860), @class.cond_cases_tac), t5861)
  let t5850 = @simp.simp_tac(@list.List([thm_store.get("rpow"), @real.thm("REAL_LT_MUL"), thm_store.get("LOG_MUL"), @realax.thm("REAL_ADD_LDISTRIB"), thm_store.get("REAL_EXP_ADD")]))
  let t5849 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), thm_store.get("RPOW_ZERO")]))
  let t5848 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t5847 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), thm_store.get("RPOW_ZERO")]))
  let t5846 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5845 = @simp.asm_rewrite_tac(@list.List([thm_store.get("RPOW_POW"), @realax.thm("real_pow"), @realax.thm("REAL_MUL_LID")]))
  let t5844 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Real) == real_of_num(0)"))
  let t5843 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")]))
  let t5863 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5843), t5844), t5845), t5846), t5847), t5848), t5849), t5850), t5862])
  let t5864 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && real_of_num(0) <= y → rpow(x * y, z) == rpow(x, z) * rpow(y, z)"), x5840 => @tactics.assume_tac(x5840)), t5863)
  thm_store.set("RPOW_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, rpow(x * y, z) == rpow(x, z) * rpow(y, z)"), t5864))
}

///|
/// RPOW_INV
fn step_715() -> Unit raise {
  let t5872 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG"), thm_store.get("REAL_EXP_NEG"), @real.thm("REAL_INV_NEG")]))
  let t5870 = @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < (x : Real)) && !(x == real_of_num(0)) → real_of_num(0) < -x"))
  let t5871 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_NEG")), thm_store.get("LOG_INV"), t5870]))
  let t5869 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_INV_1"), @realax.thm("REAL_INV_0")]))))
  let t5868 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_EQ_0")]))
  let t5867 = @simp.rewrite_tac(@list.List([]))
  let t5866 = @simp.simp_tac(@list.List([thm_store.get("LOG_INV"), @calc_int.thm("REAL_MUL_RNEG"), thm_store.get("REAL_EXP_NEG")]))
  let t5865 = @simp.rewrite_tac(@list.List([thm_store.get("rpow"), @real.thm("REAL_LT_INV_EQ")]))
  let t5873 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5865), t5866), @class.cond_cases_tac), t5867), t5868), t5869), t5871), t5872)
  thm_store.set("RPOW_INV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, rpow(inv(x), y) == inv(rpow(x, y))"), t5873))
}

///|
/// REAL_INV_RPOW
fn step_716() -> Unit raise {
  let t5874 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_INV")]))
  thm_store.set("REAL_INV_RPOW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, inv(rpow(x, y)) == rpow(inv(x), y)"), t5874))
}

///|
/// RPOW_DIV
fn step_717() -> Unit raise {
  let t5875 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), thm_store.get("RPOW_MUL"), thm_store.get("RPOW_INV")]))
  thm_store.set("RPOW_DIV", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, rpow(x / y, z) == rpow(x, z) / rpow(y, z)"), t5875))
}

///|
/// RPOW_PRODUCT
fn step_718() -> Unit raise {
  let t5877 = @simp.asm_simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), thm_store.get("RPOW_MUL"), thm_store.get("RPOW_ONE")]))
  let t5876 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t5878 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])), t5876), t5877)
  thm_store.set("RPOW_PRODUCT", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : (A) -> Real, ∀ y : Real, FINITE(s) → rpow(product(s, x), y) == product(s, (i : A) => rpow(x(i), y))"), t5878))
}

///|
/// RPOW_ADD
fn step_719() -> Unit raise {
  let t5879 = @simp.asm_rewrite_tac(@list.List([thm_store.get("rpow"), @real.thm("REAL_ADD_RDISTRIB"), thm_store.get("REAL_EXP_ADD")]))
  let t5880 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5879)
  thm_store.set("RPOW_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) < x → rpow(x, y + z) == rpow(x, y) * rpow(x, z)"), t5880))
}

///|
/// RPOW_SUB
fn step_720() -> Unit raise {
  let t5881 = @simp.simp_tac(@list.List([@realax.thm("real_sub"), thm_store.get("RPOW_ADD"), thm_store.get("RPOW_NEG"), @realax.thm("real_div")]))
  thm_store.set("RPOW_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) < x → rpow(x, y - z) == rpow(x, y) / rpow(x, z)"), t5881))
}

///|
/// RPOW_ADD_ALT
fn step_721() -> Unit raise {
  let t5888 = @simp.asm_rewrite_tac(@list.List([]))
  let t5887 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) + (z : Real) == real_of_num(0)"))
  let t5886 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @realax.thm("REAL_ADD_LID")]))
  let t5885 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t5884 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_ZERO")]))
  let t5883 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LE_LT"), thm_store.get("RPOW_ADD")]))
  let t5882 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5889 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5882), t5883), t5884), t5885), t5886), t5887), t5888), @calc_rat.asm_real_arith_tac)
  thm_store.set("RPOW_ADD_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && (x == real_of_num(0) && y + z == real_of_num(0) → y == real_of_num(0) || z == real_of_num(0)) → rpow(x, y + z) == rpow(x, y) * rpow(x, z)"), t5889))
}

///|
/// RPOW_SUB_ALT
fn step_722() -> Unit raise {
  let t5891 = @tactics.match_mp_tac(thm_store.get("RPOW_ADD_ALT"))
  let t5890 = @simp.rewrite_tac(@list.List([@realax.thm("real_sub"), @realax.thm("real_div"), @equal.gsym(thm_store.get("RPOW_NEG"))]))
  let t5892 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5890), t5891), @calc_rat.asm_real_arith_tac)
  thm_store.set("RPOW_SUB_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && (x == real_of_num(0) && y == z → y == real_of_num(0) || z == real_of_num(0)) → rpow(x, y - z) == rpow(x, y) / rpow(x, z)"), t5892))
}

///|
/// RPOW_SQRT
fn step_723() -> Unit raise {
  let t5897 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_POS_LE"), thm_store.get("RPOW_POS_LE")]))
  let t5898 = @tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → x + y == real_of_num(0) → x == real_of_num(0) && y == real_of_num(0)"))), t5897)
  let t5896 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_POW"), @real.thm("REAL_POW_1")]))
  let t5895 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t5894 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("RPOW_POW")), thm_store.get("RPOW_RPOW")]))
  let t5899 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("SQRT_POW_2")])), t5894), t5895), t5896), t5898])
  let t5893 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("pow((x : Real), 2) == pow((y : Real), 2) && (x + y == real_of_num(0) → x == real_of_num(0) && y == real_of_num(0)) → x == y")))
  let t5900 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5893), @tactics.conj_tac), t5899)
  thm_store.set("RPOW_SQRT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → rpow(x, real_of_num(1) / real_of_num(2)) == sqrt(x)"), t5900))
}

///|
/// RPOW_MONO_LE
fn step_724() -> Unit raise {
  let t5901 = @simp.simp_tac(@list.List([thm_store.get("REAL_EXP_MONO_LE"), thm_store.get("LOG_POS"), @real.thm("REAL_LE_RMUL")]))
  let t5902 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("rpow"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x"))])), t5901)
  thm_store.set("RPOW_MONO_LE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, real_of_num(1) <= x && a <= b → rpow(x, a) <= rpow(x, b)"), t5902))
}

///|
/// RPOW_MONO_LT
fn step_725() -> Unit raise {
  let t5903 = @simp.simp_tac(@list.List([thm_store.get("REAL_EXP_MONO_LT"), thm_store.get("LOG_POS_LT"), @real.thm("REAL_LT_RMUL")]))
  let t5904 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("rpow"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) < (x : Real) → real_of_num(0) < x"))])), t5903)
  thm_store.set("RPOW_MONO_LT", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, real_of_num(1) < x && a < b → rpow(x, a) < rpow(x, b)"), t5904))
}

///|
/// RPOW_MONO_LE_EQ
fn step_726() -> Unit raise {
  let t5905 = @meson.meson_tac(@list.List([thm_store.get("RPOW_MONO_LT"), thm_store.get("RPOW_MONO_LE"), @realarith.thm("REAL_NOT_LT"), @realarith.thm("REAL_LT_IMP_LE")]))
  thm_store.set("RPOW_MONO_LE_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, real_of_num(1) < x → (rpow(x, a) <= rpow(x, b)) == (a <= b)"), t5905))
}

///|
/// RPOW_MONO_LT_EQ
fn step_727() -> Unit raise {
  let t5906 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("REAL_NOT_LE")), thm_store.get("RPOW_MONO_LE_EQ")]))
  thm_store.set("RPOW_MONO_LT_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, real_of_num(1) < x → (rpow(x, a) < rpow(x, b)) == (a < b)"), t5906))
}

///|
/// RPOW_INJ
fn step_728() -> Unit raise {
  let t5917 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_INV_RPOW"), @equal.gsym(@realax.thm("REAL_LE_ANTISYM")), thm_store.get("RPOW_MONO_LE_EQ"), @real.thm("REAL_INV_1_LT")]))
  let t5916 = @list.List([@tactics.all_tac, @simp.gen_rewrite_tac(fn(x5913 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5914 = @equal.land_conv(x5913)
    fn(x5915 : @kernel.Term) -> @kernel.Thm raise {
      s5914(x5915)
    }
  }, @list.List([@equal.gsym(@real.thm("REAL_EQ_INV2"))]))])
  let t5912 = @simp.asm_simp_tac(@list.List([thm_store.get("RPOW_ONE"), @real.thm("REAL_LT_IMP_NE")]))
  let t5910 = @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(1) || real_of_num(1) < x || x < real_of_num(1)"))
  let t5911 = @tactics.repeat_tcl(@tactics.disj_cases_then)(x5907 => @tactics.assume_tac(x5907))(t5910)
  let t5918 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5911), t5912), t5916), t5917)
  thm_store.set("RPOW_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) < x → (rpow(x, y) == rpow(x, z)) == (x == real_of_num(1) || y == z)"), t5918))
}

///|
/// RPOW_LE_1
fn step_729() -> Unit raise {
  let t5919 = @meson.meson_tac(@list.List([thm_store.get("RPOW_0"), thm_store.get("RPOW_MONO_LE")]))
  thm_store.set("RPOW_LE_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(1) <= x && real_of_num(0) <= y → real_of_num(1) <= rpow(x, y)"), t5919))
}

///|
/// RPOW_LT_1
fn step_730() -> Unit raise {
  let t5920 = @meson.meson_tac(@list.List([thm_store.get("RPOW_0"), thm_store.get("RPOW_MONO_LT")]))
  thm_store.set("RPOW_LT_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(1) < x && real_of_num(0) < y → real_of_num(1) < rpow(x, y)"), t5920))
}

///|
/// RPOW_MONO_INV
fn step_731() -> Unit raise {
  let t5928 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_1_LE")]))
  let t5927 = @tactics.match_mp_tac(thm_store.get("RPOW_MONO_LE"))
  let t5926 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), thm_store.get("RPOW_POS_LT"), @equal.gsym(thm_store.get("RPOW_INV"))]))
  let t5925 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t5924 = @simp.gen_rewrite_tac(fn(x5921 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5922 = @equal.binop_conv(x5921)
    fn(x5923 : @kernel.Term) -> @kernel.Thm raise {
      s5922(x5923)
    }
  }, @list.List([@equal.gsym(@real.thm("REAL_INV_INV"))]))
  let t5929 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5924), t5925), t5926), t5927), t5928)
  thm_store.set("RPOW_MONO_INV", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, real_of_num(0) < x && x <= real_of_num(1) && b <= a → rpow(x, a) <= rpow(x, b)"), t5929))
}

///|
/// RPOW_1_LE
fn step_732() -> Unit raise {
  let t5932 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_ONE"), @realax.thm("REAL_LE_REFL")]))
  let t5933 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RPOW_LE2")), @calc_rat.asm_real_arith_tac), t5932])
  let t5931 = @tactics.exists_tac(@term_syntax.parse_term("rpow(real_of_num(1), (a : Real))"))
  let t5930 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5934 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5930), t5931), @tactics.conj_tac), t5933)
  thm_store.set("RPOW_1_LE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Real, real_of_num(0) <= x && x <= real_of_num(1) && real_of_num(0) <= a → rpow(x, a) <= real_of_num(1)"), t5934))
}

///|
/// REAL_ROOT_RPOW
fn step_733() -> Unit raise {
  let t5947 = @tactics.match_mp_tac(thm_store.get("EXP_LOG"))
  let t5946 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) == (y : Real)) == (x == -y)"))]))
  let t5945 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_rat.real_field(@term_syntax.parse_term("!((n : Real) == real_of_num(0)) → n * (real_of_num(1) / n * (x : Real)) == x"))]))
  let t5943 = @equal.gsym(@arith.thm("NOT_ODD"))
  let t5944 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @equal.gsym(thm_store.get("REAL_EXP_N")), t5943]))
  let t5942 = @tactics.match_mp_tac(thm_store.get("ROOT_UNIQUE"))
  let t5941 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@calc_num.thm("ARITH")]))])
  let t5940 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("inv((x : Real)) == real_of_num(1) / x"))]))
  let t5939 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t5948 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("rpow")])), @class.cond_cases_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5939), t5940), @class.cond_cases_tac), t5941), t5942), t5944), t5945), t5946), t5947), @calc_rat.asm_real_arith_tac)
  let t5949 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("ROOT_EXP_LOG"), thm_store.get("rpow"), @realarith.thm("REAL_LT_LE")])), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t5948])
  let t5938 = @simp.asm_rewrite_tac(@list.List([]))
  let t5937 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t5936 = @simp.asm_simp_tac(@list.List([thm_store.get("ROOT_0"), thm_store.get("RPOW_ZERO"), @real.thm("REAL_INV_EQ_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t5935 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5950 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5935), t5936), t5937), t5938), @tactics.strip_tac), t5949)
  thm_store.set("REAL_ROOT_RPOW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, !(n == 0) && (real_of_num(0) <= x || ODD(n)) → root(n, x) == rpow(x, inv(real_of_num(n)))"), t5950))
}

///|
/// LOG_RPOW
fn step_734() -> Unit raise {
  let t5951 = @simp.simp_tac(@list.List([thm_store.get("rpow"), thm_store.get("LOG_EXP")]))
  thm_store.set("LOG_RPOW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x → log(rpow(x, y)) == y * log(x)"), t5951))
}

///|
/// LOG_SQRT
fn step_735() -> Unit raise {
  let t5952 = @tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(thm_store.get("RPOW_SQRT")), thm_store.get("LOG_RPOW"), @realarith.thm("REAL_LT_IMP_LE")])), @calc_rat.real_arith_tac)
  thm_store.set("LOG_SQRT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → log(sqrt(x)) == log(x) / real_of_num(2)"), t5952))
}

///|
/// RPOW_ADD_INTEGER
fn step_736() -> Unit raise {
  let t5975 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL"), @real.thm("REAL_INV_INV")]))
  let t5974 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_SUB"), @int.arith_rule(@term_syntax.parse_term("!((p : Num) <= (q : Num)) → q <= p"))]))
  let t5973 = @simp.rewrite_tac(@list.List([thm_store.get("RPOW_NEG"), thm_store.get("RPOW_POW")]))
  let t5972 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_SUB_CASES")]))
  let t5970 = @equal.gsym(@realax.thm("real_sub"))
  let t5971 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) + (y : Real) == y - x")), t5970]))
  let t5969 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_NEG_ADD")), thm_store.get("RPOW_NEG"), thm_store.get("RPOW_POW"), @realax.thm("REAL_OF_NUM_ADD"), @real.thm("REAL_POW_ADD"), @real.thm("REAL_INV_MUL")]))
  let t5968 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t5966 = @tactics.disch_then(@tactics.disj_cases_then(x5963 => @tactics.subst1_tac(x5963)))
  let t5962 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t5961 = @tactics.disch_then(@tactics.disj_cases_then(x5958 => @tactics.subst1_tac(x5958)))
  let t5957 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t5956 = @simp.rewrite_tac(@list.List([@int.thm("is_int"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t5955 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t5954 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("RPOW_ZERO")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5953 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t5976 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5953), t5954), t5955), t5956), t5957), t5961), t5962), t5966), t5968), t5969), t5971), t5972), @class.cond_cases_tac), t5973), t5974), t5975), @calc_rat.real_arith_tac)
  thm_store.set("RPOW_ADD_INTEGER", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ m : Real, ∀ n : Real, integer(m) && integer(n) && !(x == real_of_num(0) && m + n == real_of_num(0) && !(n == real_of_num(0))) → rpow(x, m + n) == rpow(x, m) * rpow(x, n)"), t5976))
}

///|
/// NORM_CPOW
fn step_737() -> Unit raise {
  let t5980 = @simp.simp_tac(@list.List([@complexes.thm("REAL_NORM"), @realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t5979 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("RE_CX"), @realarith.thm("REAL_LT_REFL")]))
  let t5978 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t5977 = @simp.simp_tac(@list.List([thm_store.get("NORM_CPOW_REAL"), thm_store.get("rpow"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t5981 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5977), t5978), t5979), t5980)
  thm_store.set("NORM_CPOW", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], real(w) && real_of_num(0) < Re(w) → norm(cpow(w, z)) == rpow(norm(w), Re(z))"), t5981))
}

///|
/// REAL_MAX_RPOW
fn step_738() -> Unit raise {
  let t5983 = @simp.simp_tac(@list.List([thm_store.get("RPOW_LE2"), @calc_rat.real_arith(@term_syntax.parse_term("max((x : Real), (y : Real)) == (if x <= y { y } else { x })"))]))
  let t5982 = @list.List([@meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("max((x : Real), (y : Real)) == max(y, x)"))])), @tactics.all_tac])
  let t5984 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_WLOG_LE")), @tactics.conj_tac), t5982), t5983)
  thm_store.set("REAL_MAX_RPOW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && real_of_num(0) <= y && real_of_num(0) <= z → max(rpow(x, z), rpow(y, z)) == rpow(max(x, y), z)"), t5984))
}

///|
/// REAL_MIN_RPOW
fn step_739() -> Unit raise {
  let t5986 = @simp.simp_tac(@list.List([thm_store.get("RPOW_LE2"), @calc_rat.real_arith(@term_syntax.parse_term("min((x : Real), (y : Real)) == (if x <= y { x } else { y })"))]))
  let t5985 = @list.List([@meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("min((x : Real), (y : Real)) == min(y, x)"))])), @tactics.all_tac])
  let t5987 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_WLOG_LE")), @tactics.conj_tac), t5985), t5986)
  thm_store.set("REAL_MIN_RPOW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) <= x && real_of_num(0) <= y && real_of_num(0) <= z → min(rpow(x, z), rpow(y, z)) == rpow(min(x, y), z)"), t5987))
}

///|
/// SUMMABLE_ZETA
fn step_740() -> Unit raise {
  let t6074 = @tactics.match_mp_tac(thm_store.get("RPOW_LE_1"))
  let t6073 = @tactics.match_mp_tac(@real.thm("REAL_INV_LE_1"))
  let t6072 = @simp.simp_tac(@list.List([@real.thm("REAL_POW_LE"), @real.thm("REAL_LE_DIV"), @realarith.thm("REAL_POS"), @realarith.thm("REAL_SUB_LE"), thm_store.get("RPOW_POS_LE"), @real.thm("REAL_LE_INV_EQ")]))
  let t6071 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (x : Real) <= real_of_num(1)) == (real_of_num(0) <= x)")), @real.thm("REAL_LE_INV_EQ")]))
  let t6070 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t6069 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) / (b : Real) <= inv(b)) == (a * inv(b) <= real_of_num(1) * inv(b))"))]))
  let t6075 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), thm_store.get("RPOW_INV")])), t6069), t6070), t6071), t6072), t6073), t6074), @calc_rat.asm_real_arith_tac)
  let t6068 = @tactics.match_mp_tac(thm_store.get("RPOW_LT_1"))
  let t6067 = @tactics.match_mp_tac(@real.thm("REAL_INV_LT_1"))
  let t6066 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t6063 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(1) → real_of_num(1) <= x")))
  let t6065 = @tactics.first_x_assum(fn(x6064 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6063(x6064))
  })
  let t6076 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)"))), t6065), t6066), t6067), t6068), @calc_rat.asm_real_arith_tac), t6075])
  let t6059 = @simp.simp_tac(@list.List([thm_store.get("RPOW_POS_LE"), @realarith.thm("REAL_POS")]))
  let t6058 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t6056 = @bool.conjunct1(@realax.thm("real_pow"))
  let t6057 = @simp.rewrite_tac(@list.List([@bool.conjunct1(@arith.thm("LT")), t6056]))
  let t6055 = @simp.rewrite_tac(@list.List([@misc.thm("SUM_GP")]))
  let t6054 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_POW"), @iterate.thm("SUM_LMUL")]))
  let t6053 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("RPOW_RPOW")), @realarith.thm("REAL_POS"), @realax.thm("real_div"), thm_store.get("RPOW_POW")]))
  let t6077 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")])), t6053), t6054), t6055), t6057), t6058), t6059), @class.cond_cases_tac), t6076)
  let t6050 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t6049 = @tactics.match_mp_tac(thm_store.get("RPOW_MONO_LE"))
  let t6047 = @equal.gsym(thm_store.get("RPOW_ADD"))
  let t6048 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("RPOW_POW")), thm_store.get("RPOW_RPOW"), @realarith.thm("REAL_POS"), t6047, @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t6046 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @equal.gsym(thm_store.get("RPOW_NEG"))]))
  let t6045 = @equal.gsym(@calc_int.thm("REAL_OF_NUM_POW"))
  let t6051 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("SUM_CONST_NUMSEG"), @int.arith_rule(@term_syntax.parse_term("(n : Num) + n + 1 - (n + 1) == n")), t6045, @real.thm("REAL_INV_POW"), @realarith.thm("REAL_POW_2")])), t6046), t6048), t6049), t6050), @calc_rat.asm_real_arith_tac)
  let t6044 = @simp.asm_simp_tac(@list.List([thm_store.get("RPOW_POW"), @calc_int.thm("REAL_OF_NUM_POW"), @realax.thm("REAL_OF_NUM_LE"), @arith.thm("LE_0")]))
  let t6043 = @tactics.match_mp_tac(thm_store.get("RPOW_LE2"))
  let t6042 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), thm_store.get("RPOW_POS_LT")]))
  let t6041 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t6040 = @simp.rewrite_tac(@list.List([]))
  let t6039 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6052 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_LE_NUMSEG")), t6039), t6040), t6041), t6042), t6043), t6044), @int.asm_arith_tac), t6051])
  let t6037 = @term_syntax.parse_term("sum(op_dot_dot(EXP(2, (n : Num)) + 1, EXP(2, n) + EXP(2, n)), (k : Num) => inv(rpow(pow(real_of_num(2), n), (x : Real))))")
  let t6038 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t6037)
  let t6036 = @simp.asm_rewrite_tac(@list.List([]))
  let t6035 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t6034 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t6033 = @tactics.disch_then(x6030 => @tactics.subst1_tac(x6030))
  let t6029 = @list.List([@int.arith_tac, @simp.rewrite_tac(@list.List([@arith.thm("MULT_2"), @arith.thm("EXP")]))])
  let t6025 = @term_syntax.parse_term("EXP(2, (n : Num))")
  let t6026 = @term_syntax.parse_term("EXP(2, (n : Num))")
  let t6027 = @term_syntax.parse_term("1")
  let t6028 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => inv(rpow(real_of_num(k), (x : Real)))"), t6027, t6026, t6025]), @iterate.thm("SUM_ADD_SPLIT")))
  let t6023 = @tactics.match_mp_tac(thm_store.get("RPOW_LE2"))
  let t6024 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EXP"), @iterate.thm("SUM_SING_NUMSEG"), @calc_int.thm("REAL_MUL_LZERO"), thm_store.get("RPOW_0"), thm_store.get("REAL_INV_RPOW"), @real.thm("REAL_DIV_1")])), t6023), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6022 = @term_syntax.parse_term("(n : Num)")
  let t6078 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t6022), @nums.induct_tac), t6024), t6028), @tactics.ants_tac), t6029), t6033), t6034), t6035), t6036), t6038), @tactics.conj_tac), t6052), t6077])
  let t6020 = @term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (k : Num) => rpow(real_of_num(2), (x : Real)) / rpow(real_of_num(2), real_of_num(k) * (x - real_of_num(1))))")
  let t6021 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t6020)
  let t6018 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUBSET_NUMSEG"), @arith.thm("LE_REFL"), @arith.thm("LT_POW2_REFL"), @arith.thm("LT_IMP_LE")]))
  let t6017 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), thm_store.get("RPOW_POS_LE"), @realarith.thm("REAL_POS")]))
  let t6016 = @tactics.match_mp_tac(@iterate.thm("SUM_SUBSET_SIMPLE"))
  let t6019 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("SUM_POS_LE_NUMSEG"), @real.thm("REAL_LE_INV_EQ"), thm_store.get("RPOW_POS_LE"), @realarith.thm("REAL_POS"), @realax.thm("real_abs")])), t6016), t6017), t6018), @tactics.all_tac])
  let t6014 = @term_syntax.parse_term("sum(op_dot_dot(1, EXP(2, (n : Num))), (k : Num) => inv(rpow(real_of_num(k), (x : Real))))")
  let t6015 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t6014)
  let t6013 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t6011 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUBSET_NUMSEG")]))
  let t6010 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), thm_store.get("RPOW_POS_LE"), @realarith.thm("REAL_POS")]))
  let t6009 = @tactics.match_mp_tac(@iterate.thm("SUM_SUBSET_SIMPLE"))
  let t6008 = @term_syntax.parse_term("(j : Num)")
  let t6012 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t6008]))), @tactics.disch_tac), t6009), t6010), t6011), @int.asm_arith_tac)])
  let t6007 = @tactics.exists_tac(@term_syntax.parse_term("rpow(real_of_num(2), (x : Real)) / (real_of_num(1) - rpow(real_of_num(1) / real_of_num(2), x - real_of_num(1)))"))
  let t6006 = @tactics.match_mp_tac(@misc.thm("CONVERGENT_BOUNDED_MONOTONE"))
  let t6005 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @vectors.thm("VSUM_REAL"), @trivia.thm("o_DEF")]))
  let t6004 = @simp.rewrite_tac(@list.List([@topology.thm("sums"), @misc.thm("FROM_INTER_NUMSEG"), @topology.thm("LIM_SEQUENTIALLY"), @vectors.thm("DIST_REAL")]))
  let t6003 = @simp.rewrite_tac(@list.List([@canal.thm("SERIES_CX_LIFT")]))
  let t6002 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ x : Real, (P : (Cart[Real, 2]) -> Bool)(Cx(x))) → (∃ x : Cart[Real, 2], P(x))")))
  let t6001 = @simp.rewrite_tac(@list.List([@topology.thm("summable")]))
  let t6000 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5996 = @term_syntax.parse_term("(x : Real)")
  let t5997 = @tactics.spec_tac(@term_syntax.parse_term("Re((z : Cart[Real, 2]))"), t5996)
  let t5998 = @tactics.then_tac(@tactics.pop_assum(x5993 => @tactics.mp_tac(x5993)), t5997)
  let t5999 = @list.List([@simp.simp_tac(@list.List([@misc.thm("IN_FROM"), thm_store.get("NORM_CPOW_REAL"), @complexes.thm("REAL_CX"), @complexes.thm("RE_CX"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("LE_1"), @complexes.thm("COMPLEX_NORM_INV"), thm_store.get("rpow")])), t5998])
  let t5992 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => Cx(inv(rpow(real_of_num(k), Re((z : Cart[Real, 2])))))"))
  let t5991 = @tactics.match_mp_tac(@topology.thm("SUMMABLE_EQ"))
  let t5990 = @tactics.match_mp_tac(@canal.thm("SERIES_ABSCONV_IMP_CONV"))
  let t5989 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t5988 = @tactics.match_mp_tac(@topology.thm("SUMMABLE_FROM_ELSEWHERE"))
  let t6079 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5988), t5989), t5990), t5991), t5992), @tactics.conj_tac), t5999), t6000), t6001), t6002), t6003), t6004), t6005), t6006), t6007), @tactics.conj_tac), t6012), t6013), t6015), @tactics.conj_tac), t6019), t6021), @tactics.conj_tac), t6078)
  thm_store.set("SUMMABLE_ZETA", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Cart[Real, 2], real_of_num(1) < Re(z) → summable(from(n), (k : Num) => inv(cpow(Cx(real_of_num(k)), z)))"), t6079))
}

///|
/// SUMMABLE_ZETA_INTEGER
fn step_741() -> Unit raise {
  let t6086 = @simp.simp_tac(@list.List([@misc.thm("IN_FROM"), thm_store.get("CPOW_N"), @complexes.thm("CX_INJ"), @realax.thm("REAL_OF_NUM_EQ"), @arith.thm("LE_1")]))
  let t6085 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("SUMMABLE_EQ")))
  let t6084 = @simp.asm_simp_tac(@list.List([@complexes.thm("RE_CX"), @real.thm("REAL_OF_NUM_LT"), @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → 1 < n"))]))
  let t6082 = @term_syntax.parse_term("Cx(real_of_num((m : Num)))")
  let t6083 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("1"), t6082]), thm_store.get("SUMMABLE_ZETA")))
  let t6081 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t6080 = @tactics.match_mp_tac(@topology.thm("SUMMABLE_FROM_ELSEWHERE"))
  let t6087 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6080), t6081), t6083), t6084), t6085), t6086)
  thm_store.set("SUMMABLE_ZETA_INTEGER", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, 2 <= m → summable(from(n), (k : Num) => inv(pow(Cx(real_of_num(k)), m)))"), t6087))
}

///|
/// HOMOTOPIC_CIRCLEMAPS_IMP_HOMOTOPIC_LOOPS
fn step_742() -> Unit raise {
  let t6101 = @simp.simp_tac(@list.List([@canal.thm("CONTINUOUS_ON_CX_DROP"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t6099 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t6100 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL")), t6099))
  let t6098 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL")]))
  let t6097 = @simp.rewrite_tac(@list.List([thm_store.get("CONTINUOUS_ON_CEXP")]))
  let t6096 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t6095 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))(thm_store.get("NORM_CEXP_II"))]))
  let t6094 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_INTEGER_2PI"), @floor.thm("INTEGER_CLOSED")]))
  let t6093 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @trivia.thm("o_THM"), @sets.thm("IN_ELIM_THM")]))
  let t6092 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (pi * (n : Real)) == real_of_num(2) * (n * pi)"))]))
  let t6091 = @simp.rewrite_tac(@list.List([@paths.thm("pathstart"), @paths.thm("pathfinish"), @trivia.thm("o_THM"), @vectors.thm("DROP_VEC")]))
  let t6090 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | norm(z) == real_of_num(1)}"))
  let t6089 = @tactics.match_mp_tac(@paths.thm("HOMOTOPIC_WITH_COMPOSE_CONTINUOUS_RIGHT"))
  let t6088 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6102 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@paths.thm("homotopic_loops"), @topology.thm("sphere"), @vectors.thm("DIST_0")])), t6088), t6089), t6090), t6091), t6092), t6093), t6094), t6095), t6096), t6097), t6098), t6100), t6101)
  thm_store.set("HOMOTOPIC_CIRCLEMAPS_IMP_HOMOTOPIC_LOOPS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, N], ∀ g : (Cart[Real, 2]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, homotopic_with((h : (Cart[Real, 2]) -> Cart[Real, N]) => true, (subtopology(euclidean, sphere((vec(0), real_of_num(1)))), subtopology(euclidean, s)), f, g) → homotopic_loops(s, o(f, o(cexp, (t : Cart[Real, Unit]) => Cx(real_of_num(2) * (pi * drop(t))) * ii)), o(g, o(cexp, (t : Cart[Real, Unit]) => Cx(real_of_num(2) * (pi * drop(t))) * ii)))"), t6102))
}

///|
/// HOMOTOPIC_LOOPS_IMP_HOMOTOPIC_CIRCLEMAPS
fn step_743() -> Unit raise {
  let t6103 = @sets.set_tac(@list.List([@realax.thm("REAL_LE_TOTAL")]))
  let t6104 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_INTER"), @sets.thm("IN_UNION"), @cart.thm("PASTECART_IN_PCROSS")])), t6103)
  let ulemma = @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, Finite_sum[_, 2]]) -> Bool, UNION(INTER(s, PCROSS(UNIV, {(z : Cart[Real, 2]) | real_of_num(0) <= Im(z)})), INTER(s, PCROSS(UNIV, {(z : Cart[Real, 2]) | Im(z) <= real_of_num(0)}))) == s"), t6104)
  let t6238 = @simp.simp_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), thm_store.get("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6237 = @simp.simp_tac(@list.List([@vectors.thm("DROP_VEC"), @real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_LE_RDIV_EQ"), thm_store.get("PI_POS"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(2) * (x : Real)) == (real_of_num(0) < x)"))]))
  let t6236 = @simp.asm_rewrite_tac(@list.List([@cart.thm("PASTECART_IN_PCROSS"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")]))
  let t6233 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET(IMAGE((h : (_) -> _), (s : (_) -> Bool)), (t : (_) -> Bool)) → IN((y : _), s) → IN(h(y), t)")))
  let t6235 = @tactics.first_x_assum(fn(x6234 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6233(x6234))
  })
  let t6232 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6231 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t6239 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_IN_PCROSS"), @sets.thm("IN_ELIM_THM")])), t6231), t6232), t6235), t6236), t6237), t6238)
  let t6224 = @simp.simp_tac(@list.List([thm_store.get("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6223 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_LE_RDIV_EQ"), thm_store.get("PI_POS"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(2) * (x : Real)) == (real_of_num(0) < x)"))]))
  let t6222 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= real_of_num(1) - (x : Real) && real_of_num(1) - x <= real_of_num(1)) == (real_of_num(0) <= x && x <= real_of_num(1))"))]))
  let t6221 = @simp.simp_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_SUB"), @vectors.thm("DROP_VEC"), @vectors.thm("LIFT_DROP")]))
  let t6220 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_INTER"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_ELIM_THM"), @cart.thm("SNDCART_PASTECART"), @cart.thm("FSTCART_PASTECART")]))
  let t6218 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t6225 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x6219 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6218(x6219))
  }), t6220), t6221), t6222), t6223), t6224)
  let t6217 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t6216 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0")]))
  let t6215 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t6214 = @simp.simp_tac(@list.List([@complexes.thm("IM_CNJ"), @real.thm("REAL_NEG_GE0"), @complexes.thm("CNJ_EQ_0")]))
  let t6213 = @simp.simp_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")]))
  let t6211 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6212 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Cart[Real, Unit])"), t6211]))
  let t6210 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_INTER"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_ELIM_THM"), @cart.thm("SNDCART_PASTECART")]))
  let t6209 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t6208 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6207 = @tactics.mp_tac(thm_store.get("CONTINUOUS_ON_UPPERHALF_ARG"))
  let t6206 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @equal.gsym(@canal.thm("CONTINUOUS_ON_CX_LIFT"))]))
  let t6205 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_SNDCART"), @topology.thm("CONTINUOUS_ON_COMPOSE"), @canal.thm("CONTINUOUS_ON_CNJ")]))
  let t6204 = @simp.gen_rewrite_tac(fn(x6203 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6198 = @equal.land_conv(x6197)
      fn(x6199 : @kernel.Term) -> @kernel.Thm raise {
        s6198(x6199)
      }
    })((fn(x6200 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6201 = @equal.land_conv(x6200)
      fn(x6202 : @kernel.Term) -> @kernel.Thm raise {
        s6201(x6202)
      }
    })(x6203))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6196 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t6195 = @simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")]))
  let t6194 = @simp.gen_rewrite_tac(fn(x6193 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6187 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6188 = @equal.land_conv(x6187)
      fn(x6189 : @kernel.Term) -> @kernel.Thm raise {
        s6188(x6189)
      }
    })((fn(x6190 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6191 = @equal.rand_conv(x6190)
      fn(x6192 : @kernel.Term) -> @kernel.Thm raise {
        s6191(x6192)
      }
    })(x6193))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6186 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_VMUL"))
  let t6185 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @simp.rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@vectors.thm("LIFT_CMUL"))]))
  let t6184 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t6183 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUB"))
  let t6182 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART")]))
  let t6226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_PASTECART")), t6182), t6183), t6184), t6185), t6186), t6194), t6195), t6196), t6204), t6205), t6206), t6207), t6208), t6209), t6210), t6212), t6213), t6214), t6215), t6216), t6217)
  let t6181 = @simp.simp_tac(@list.List([thm_store.get("ARG"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6180 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_LE_RDIV_EQ"), thm_store.get("PI_POS"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(2) * (x : Real)) == (real_of_num(0) < x)"))]))
  let t6179 = @simp.simp_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t6178 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_INTER"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_ELIM_THM"), @cart.thm("SNDCART_PASTECART"), @cart.thm("FSTCART_PASTECART")]))
  let t6176 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t6227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x6177 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t6176(x6177))
  }), t6178), t6179), t6180), t6181)
  let t6175 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t6174 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0")]))
  let t6173 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t6172 = @simp.simp_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")]))
  let t6170 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6171 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Cart[Real, Unit])"), t6170]))
  let t6169 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_INTER"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_ELIM_THM"), @cart.thm("SNDCART_PASTECART")]))
  let t6168 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@topology.thm("CONTINUOUS_ON_SUBSET")))
  let t6167 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6166 = @tactics.mp_tac(thm_store.get("CONTINUOUS_ON_UPPERHALF_ARG"))
  let t6165 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @equal.gsym(@canal.thm("CONTINUOUS_ON_CX_LIFT"))]))
  let t6164 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_SNDCART")]))
  let t6163 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t6162 = @simp.rewrite_tac(@list.List([@trivia.thm("o_ASSOC")]))
  let t6161 = @simp.gen_rewrite_tac(fn(x6160 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6154 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6155 = @equal.land_conv(x6154)
      fn(x6156 : @kernel.Term) -> @kernel.Thm raise {
        s6155(x6156)
      }
    })((fn(x6157 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6158 = @equal.rand_conv(x6157)
      fn(x6159 : @kernel.Term) -> @kernel.Thm raise {
        s6158(x6159)
      }
    })(x6160))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6153 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_VMUL"))
  let t6152 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @simp.rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@vectors.thm("LIFT_CMUL"))]))
  let t6151 = @simp.simp_tac(@list.List([@topology.thm("LINEAR_CONTINUOUS_ON"), @vectors.thm("LINEAR_FSTCART")]))
  let t6228 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_PASTECART")), t6151), t6152), t6153), t6161), t6162), t6163), t6164), t6165), t6166), t6167), t6168), t6169), t6171), t6172), t6173), t6174), t6175), t6227, t6226, t6225])
  let t6150 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t6149 = @simp.gen_rewrite_tac(fn(x6148 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6142 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6143 = @equal.binop_conv(x6142)
      fn(x6144 : @kernel.Term) -> @kernel.Thm raise {
        s6143(x6144)
      }
    })((fn(x6145 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6146 = @equal.land_conv(x6145)
      fn(x6147 : @kernel.Term) -> @kernel.Thm raise {
        s6146(x6147)
      }
    })(x6148))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6140 = @simp.asm_simp_tac(@list.List([@vectors.thm("LIFT_NUM")]))
  let t6139 = @simp.simp_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_REFL"), @real.thm("REAL_SUB_RZERO")]))
  let t6138 = @simp.simp_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @real.thm("REAL_DIV_REFL"), @realarith.thm("REAL_ENTIRE"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ"), thm_store.get("PI_NZ")]))
  let t6134 = @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < pi → real_of_num(1) - pi / (real_of_num(2) * pi) == pi / (real_of_num(2) * pi)"))
  let t6135 = @equal.gsym(@vectors.thm("LIFT_SUB"))
  let t6136 = @equal.gsym(@vectors.thm("LIFT_NUM"))
  let t6137 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) - x == x")), @class.thm("COND_ID"), t6136, thm_store.get("PI_POS"), t6135, t6134]))
  let t6133 = @simp.asm_rewrite_tac(@list.List([]))
  let t6132 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6131 = @equal.gsym(@complexes.thm("real"))
  let t6141 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ARG_EQ_0_PI")), t6131, thm_store.get("ARG_CNJ")])), t6132), t6133), t6137), @class.cond_cases_tac), t6138), t6139), t6140)])
  let t6130 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t6128 = @class.taut(@term_syntax.parse_term("!((p : Bool) && !p)"))
  let t6129 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_PASTECART"), @cart.thm("PASTECART_IN_PCROSS"), @sets.thm("IN_INTER"), @sets.thm("IN_DIFF"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @sets.thm("IN_UNIV"), @sets.thm("IN_SING"), @sets.thm("IN_ELIM_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @realax.thm("REAL_LE_ANTISYM"), t6128]))
  let t6127 = @simp.simp_tac(@list.List([@topology.thm("CLOSED_IN_CLOSED_INTER"), @canal.thm("CLOSED_HALFSPACE_IM_LE"), @topology.thm("CLOSED_UNIV"), @topology.thm("CLOSED_PCROSS"), @simp.rewrite_rule(@list.List([@realax.thm("real_ge")]))(@canal.thm("CLOSED_HALFSPACE_IM_GE"))]))
  let t6126 = @simp.rewrite_tac(@list.List([ulemma]))
  let t6125 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_CASES_LOCAL"))
  let t6229 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x6122 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6123 = @equal.rand_conv(x6122)
    fn(x6124 : @kernel.Term) -> @kernel.Thm raise {
      s6123(x6124)
    }
  }, @list.List([@equal.gsym(ulemma)])), t6125), t6126), t6127), t6129), t6130), @tactics.conj_tac), t6141), t6149), @tactics.conj_tac), t6150), @tactics.conj_tac), t6228)
  let t6121 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) - (a - (b : Cart[Real, N])) == b"))]))
  let t6120 = @simp.simp_tac(@list.List([thm_store.get("PI_POS"), @vectors.thm("LIFT_SUB"), @vectors.thm("LIFT_NUM"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < pi → (real_of_num(2) * pi - (z : Real)) / (real_of_num(2) * pi) == real_of_num(1) - z / (real_of_num(2) * pi)"))]))
  let t6119 = @list.List([@meson.asm_meson_tac(@list.List([@complexes.thm("real"), @realax.thm("REAL_LE_REFL")])), @tactics.all_tac])
  let t6118 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARG_CNJ")]))
  let t6117 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6230 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(t : Cart[Real, Unit])"), t6117])), @tactics.strip_tac), @class.cond_cases_tac), t6118), @class.cond_cases_tac), t6119), t6120), t6121), t6229])
  let t6116 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6115 = @simp.rewrite_tac(@list.List([@cart.thm("FORALL_IN_PCROSS"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t6114 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, 2]]) => if real_of_num(0) <= Im(sndcart(z)) { (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, N])(pastecart(fstcart(z), lift(Arg(sndcart(z)) / (real_of_num(2) * pi)))) } else { h(pastecart(fstcart(z), vec(1) - lift(Arg(cnj(sndcart(z))) / (real_of_num(2) * pi)))) }"))
  let t6240 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_EQ")), t6114), t6115), t6116), @tactics.conj_tac), t6230), t6239])
  let t6113 = @simp.asm_rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), @trivia.thm("o_THM")]))
  let t6112 = @tactics.exists_tac(@term_syntax.parse_term("(w : Cart[Real, Finite_sum[Unit, 2]]) => (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, N])(pastecart(fstcart(w), lift(Arg(sndcart(w)) / (real_of_num(2) * pi))))"))
  let t6111 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, N])"))
  let t6110 = @simp.simp_tac(@list.List([@paths.thm("pathstart"), @paths.thm("pathfinish"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @paths.thm("HOMOTOPIC_WITH_EUCLIDEAN_ALT")]))
  let t6109 = @simp.gen_rewrite_tac(fn(x6106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6107 = @equal.land_conv(x6106)
    fn(x6108 : @kernel.Term) -> @kernel.Thm raise {
      s6107(x6108)
    }
  }, @list.List([@paths.thm("HOMOTOPIC_WITH_EUCLIDEAN")]))
  let t6105 = @simp.rewrite_tac(@list.List([@paths.thm("homotopic_loops"), @topology.thm("sphere"), @vectors.thm("DIST_0")]))
  let t6241 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6105), t6109), t6110), t6111), @tactics.strip_tac), t6112), t6113), @tactics.conj_tac), t6240)
  thm_store.set("HOMOTOPIC_LOOPS_IMP_HOMOTOPIC_CIRCLEMAPS", @tactics.prove(@term_syntax.parse_term("∀ p : (Cart[Real, Unit]) -> Cart[Real, N], ∀ q : (Cart[Real, Unit]) -> Cart[Real, N], ∀ s : (Cart[Real, N]) -> Bool, homotopic_loops(s, p, q) → homotopic_with((h : (Cart[Real, 2]) -> Cart[Real, N]) => true, (subtopology(euclidean, sphere((vec(0), real_of_num(1)))), subtopology(euclidean, s)), o(p, (z : Cart[Real, 2]) => lift(Arg(z) / (real_of_num(2) * pi))), o(q, (z : Cart[Real, 2]) => lift(Arg(z) / (real_of_num(2) * pi))))"), t6241))
}

///|
/// SIMPLY_CONNECTED_EQ_HOMOTOPIC_CIRCLEMAPS, SIMPLY_CONNECTED_EQ_CONTRACTIBLE_CIRCLEMAP
fn step_744() -> Unit raise {
  let t6360 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_LE")]))
  let t6359 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_LE_MUL"), @real.thm("REAL_LT_LMUL_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH"), thm_store.get("PI_POS"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_POS"), @realax.thm("REAL_LE_MUL")]))
  let t6358 = @simp.simp_tac(@list.List([@complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < real_of_num(2) * pi) == (a < real_of_num(2) * (pi * real_of_num(1)))"))]))
  let t6357 = @list.List([@tactics.match_mp_tac(thm_store.get("ARG_CEXP")), @tactics.all_tac])
  let t6356 = @tactics.exists_tac(@term_syntax.parse_term("Im(Cx(real_of_num(2) * (pi * (t : Real))) * ii)"))
  let t6355 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t6354 = @simp.simp_tac(@list.List([thm_store.get("PI_POS"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < pi → ((t : Real) == (x : Real) / (real_of_num(2) * pi)) == (x == real_of_num(2) * (pi * t))"))]))
  let t6361 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.ap_term_tac), t6354), t6355), t6356), @tactics.conj_tac), t6357), t6358), t6359), t6360)
  let t6353 = @meson.asm_meson_tac(@list.List([@paths.thm("pathstart"), @paths.thm("pathfinish")]))
  let t6352 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @vectors.thm("LIFT_NUM")]))
  let t6351 = @simp.simp_tac(@list.List([thm_store.get("CEXP_INTEGER_2PI"), @floor.thm("INTEGER_CLOSED"), thm_store.get("ARG_NUM")]))
  let t6362 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (pi * real_of_num(1)) == real_of_num(2) * (real_of_num(1) * pi)"))])), t6351), t6352), t6353), t6361])
  let t6350 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(1)"))
  let t6349 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t6348 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("FORALL_LIFT"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t6347 = @simp.asm_rewrite_tac(@list.List([]))
  let t6346 = @tactics.match_mp_tac(@paths.thm("HOMOTOPIC_LOOPS_EQ"))
  let t6345 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@paths.thm("HOMOTOPIC_LOOPS_TRANS")))
  let t6344 = @simp.asm_rewrite_tac(@list.List([@paths.thm("LINEPATH_REFL")]))
  let t6343 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")]))
  let t6338 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t6342 = @tactics.disch_then(fn(x6341 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x6340 : @kernel.Thm) -> @tactics.Tactic raise {
      @tactics.mp_tac(((x6339 : @kernel.Thm) => @bool.spec(t6338, x6339))(x6340))
    })(@bool.conjunct2(x6341))
  })
  let t6334 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @topology.thm("IN_SPHERE_0"), @trivia.thm("o_DEF")]))
  let t6331 = @drule.match_mp(@paths.thm("HOMOTOPIC_WITH_IMP_SUBSET"))
  let t6333 = @tactics.first_assum(fn(x6332 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6331(x6332))
  })
  let t6325 = @drule.match_mp(thm_store.get("HOMOTOPIC_CIRCLEMAPS_IMP_HOMOTOPIC_LOOPS"))
  let t6327 = @tactics.first_assum(fn(x6326 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6325(x6326))
  })
  let t6321 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t6363 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t6321), @tactics.strip_tac), t6327), t6333), t6334), t6342), t6343), @tactics.strip_tac), t6344), t6345), t6346), t6347), t6348), t6349), @tactics.strip_tac), t6350), t6362)
  let t6320 = @simp.simp_tac(@list.List([@metric.thm("HOMOTOPIC_WITH_REFL"), @topology.thm("CONTINUOUS_MAP_EUCLIDEAN2")]))
  let t6317 = @drule.match_mp(thm_store.get("HOMOTOPIC_LOOPS_IMP_HOMOTOPIC_CIRCLEMAPS"))
  let t6319 = @tactics.disch_then(fn(x6318 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6317(x6318))
  })
  let t6313 = @simp.asm_rewrite_tac(@list.List([]))
  let t6312 = @term_syntax.parse_term("(p : (Cart[Real, Unit]) -> Cart[Real, N])")
  let t6364 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t6312]), @paths.thm("HOMOTOPIC_LOOPS_REFL"))), t6313), t6319), t6320), t6363])
  let t6308 = @term_syntax.parse_term("o((p : (Cart[Real, Unit]) -> Cart[Real, N]), (z : Cart[Real, 2]) => lift(Arg(z) / (real_of_num(2) * pi)))")
  let t6311 = @tactics.first_x_assum(fn(x6310 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6309 : @kernel.Thm) => @bool.spec(t6308, x6309))(x6310))
  })
  let t6304 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Cart[Real, Unit]) -> Cart[Real, N])"))
  let t6365 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([@paths.thm("SIMPLY_CONNECTED_EQ_CONTRACTIBLE_LOOP_SOME")]))), t6304), @tactics.strip_tac), t6311), @tactics.ants_tac), t6364)
  let t6301 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX")]))
  let t6300 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t6299 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6298 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @topology.thm("IN_SPHERE_0")]))
  let t6297 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE"), @topology.thm("IN_SPHERE_0")])))
  let t6296 = @simp.asm_rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t6295 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t6294 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, N])(Cx(real_of_num(1)))"))
  let t6302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, N])")), @tactics.strip_tac), t6294), t6295), t6296), t6297), t6298), t6299), t6300), t6301), @calc_rat.real_arith_tac)
  let t6293 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @paths.thm("LINEPATH_REFL")]))
  let t6290 = @drule.match_mp(thm_store.get("HOMOTOPIC_CIRCLEMAPS_IMP_HOMOTOPIC_LOOPS"))
  let t6292 = @tactics.disch_then(fn(x6291 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6290(x6291))
  })
  let t6286 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t6285 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t6280 = @term_syntax.parse_term("(x : Cart[Real, 2]) => (b : Cart[Real, N])")
  let t6281 = @list.List([@term_syntax.parse_term("(x : Cart[Real, 2]) => (a : Cart[Real, N])"), t6280])
  let t6284 = @tactics.first_x_assum(fn(x6283 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6282 : @kernel.Thm) => @bool.specl(t6281, x6282))(x6283))
  })
  let t6275 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t6276 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t6275]))
  let t6303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@paths.thm("PATH_CONNECTED_EQ_HOMOTOPIC_POINTS")])), t6276), @tactics.strip_tac), t6284), t6285), @tactics.ants_tac), t6286), t6292), t6293), t6302])
  let t6366 = @tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.conj_tac), t6303)
  let t6274 = @meson.asm_meson_tac(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))
  let t6273 = @simp.simp_tac(@list.List([thm_store.get("PI_POS"), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < pi → real_of_num(2) * (pi * ((x : Real) / (real_of_num(2) * pi))) == x"))]))
  let t6272 = @tactics.disch_then(fn(x6271 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x6271))
  })
  let t6270 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t6269 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t6268 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6267 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t6266 = @simp.rewrite_tac(@list.List([@topology.thm("IN_SPHERE_0"), @vectors.thm("LIFT_DROP"), @trivia.thm("o_DEF")]))
  let t6265 = @simp.rewrite_tac(@list.List([@topology.thm("TOPSPACE_EUCLIDEAN_SUBTOPOLOGY")]))
  let t6264 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@metric.thm("HOMOTOPIC_WITH_EQ")))
  let t6261 = @drule.match_mp(thm_store.get("HOMOTOPIC_LOOPS_IMP_HOMOTOPIC_CIRCLEMAPS"))
  let t6263 = @tactics.disch_then(fn(x6262 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(t6261(x6262))
  })
  let t6257 = @simp.asm_simp_tac(@list.List([thm_store.get("HOMOTOPIC_CIRCLEMAPS_IMP_HOMOTOPIC_LOOPS"), @metric.thm("HOMOTOPIC_WITH_REFL"), @topology.thm("CONTINUOUS_MAP_EUCLIDEAN2")]))
  let t6256 = @simp.rewrite_tac(@list.List([@equal.gsym(@paths.thm("HOMOTOPIC_LOOPS_REFL"))]))
  let t6255 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p1 : Bool) && (q1 : Bool) && (r1 : Bool) && (p2 : Bool) && (q2 : Bool) && (r2 : Bool)) == ((p1 && r1 && q1) && p2 && r2 && q2)"))]))
  let t6250 = @term_syntax.parse_term("o((g : (Cart[Real, 2]) -> Cart[Real, N]), o(cexp, (t : Cart[Real, Unit]) => Cx(real_of_num(2) * (pi * drop(t))) * ii))")
  let t6251 = @list.List([@term_syntax.parse_term("o((f : (Cart[Real, 2]) -> Cart[Real, N]), o(cexp, (t : Cart[Real, Unit]) => Cx(real_of_num(2) * (pi * drop(t))) * ii))"), t6250])
  let t6254 = @tactics.first_x_assum(fn(x6253 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6252 : @kernel.Thm) => @bool.specl(t6251, x6252))(x6253))
  })
  let t6245 = @term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, N])")
  let t6246 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, N])"), t6245]))
  let t6367 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@paths.thm("simply_connected")])), @tactics.disch_tac), t6246), @tactics.strip_tac), t6254), t6255), t6256), t6257), t6263), t6264), t6265), t6266), t6267), t6268), @tactics.ap_term_tac), t6269), t6270), t6272), t6273), t6274), t6366, t6365])
  let t6244 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6243 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) && (q → (r : Bool)) && (r → p) → p == q && p == r")))
  let t6368 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])), @tactics.gen_tac), t6243), t6244), t6367)
  let t6369 = (@term_syntax.parse_term("(∀ s : (Cart[Real, N]) -> Bool, simply_connected(s) == (∀ f : (Cart[Real, 2]) -> Cart[Real, N], ∀ g : (Cart[Real, 2]) -> Cart[Real, N], continuous_on(f, sphere((vec(0), real_of_num(1)))) && SUBSET(IMAGE(f, sphere((vec(0), real_of_num(1)))), s) && continuous_on(g, sphere((vec(0), real_of_num(1)))) && SUBSET(IMAGE(g, sphere((vec(0), real_of_num(1)))), s) → homotopic_with((h : (Cart[Real, 2]) -> Cart[Real, N]) => true, (subtopology(euclidean, sphere((vec(0), real_of_num(1)))), subtopology(euclidean, s)), f, g))) && (∀ s : (Cart[Real, N]) -> Bool, simply_connected(s) == (path_connected(s) && (∀ f : (Cart[Real, 2]) -> Cart[Real, N], continuous_on(f, sphere((vec(0), real_of_num(1)))) && SUBSET(IMAGE(f, sphere((vec(0), real_of_num(1)))), s) → (∃ a : Cart[Real, N], homotopic_with((h : (Cart[Real, 2]) -> Cart[Real, N]) => true, (subtopology(euclidean, sphere((vec(0), real_of_num(1)))), subtopology(euclidean, s)), f, (x : Cart[Real, 2]) => a)))))"), t6368)
  let (simply_connected_eq_homotopic_circlemaps, simply_connected_eq_contractible_circlemap) = @bool.conj_pair((fn(x6242 : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
    @tactics.prove(x6242.0, x6242.1)
  })(t6369))
  thm_store.set("SIMPLY_CONNECTED_EQ_HOMOTOPIC_CIRCLEMAPS", simply_connected_eq_homotopic_circlemaps)
  thm_store.set("SIMPLY_CONNECTED_EQ_CONTRACTIBLE_CIRCLEMAP", simply_connected_eq_contractible_circlemap)
}

///|
/// HOMOTOPY_EQUIVALENT_SIMPLE_CONNECTEDNESS
fn step_745() -> Unit raise {
  let t6370 = @simp.rewrite_tac(@list.List([@paths.thm("HOMOTOPY_EQUIVALENT_HOMOTOPIC_TRIVIALITY")]))
  let t6371 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIMPLY_CONNECTED_EQ_HOMOTOPIC_CIRCLEMAPS")])), t6370)
  thm_store.set("HOMOTOPY_EQUIVALENT_SIMPLE_CONNECTEDNESS", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, homotopy_equivalent(s, t) → simply_connected(s) == simply_connected(t)"), t6371))
}

///|
/// HAS_DERIVATIVE_POLAR
fn step_746() -> Unit raise {
  let t6405 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_II"), @calc_int.thm("REAL_MUL_LNEG"), @realax.thm("REAL_MUL_LID")]))
  let t6404 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), thm_store.get("REAL_EXP_0"), @complexes.thm("RE_II"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t6403 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), thm_store.get("RE_CEXP"), thm_store.get("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t6402 = @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(a : Cart[Real, 2]) * ((e : Cart[Real, 2]) * (ii * (z : Cart[Real, 2]))) == a * (ii * (z * e))"))]))
  let t6400 = @equal.gsym(@complexes.thm("RE_DEF"))
  let t6401 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF")), t6400]))
  let t6399 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("SUM_2"), @vectors.thm("VECTOR_2")]))
  let t6398 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t6397 = @simp.rewrite_tac(@list.List([@vectors.thm("matrix_vector_mul")]))
  let t6396 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Cart[Real, 2])"))
  let t6395 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t6394 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t6393 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6392 = @simp.simp_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL"), @canal.thm("LINEAR_CX_RE"), @derivatives.thm("HAS_DERIVATIVE_LINEAR")]))
  let t6386 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6387 = @term_syntax.parse_term("(x : Cart[Real, 2]) => cexp(ii * Cx(Im((z : Cart[Real, 2])))) * (ii * Cx(Im(x)))")
  let t6388 = @term_syntax.parse_term("o(Cx, Re)")
  let t6389 = @term_syntax.parse_term("(z : Cart[Real, 2]) => cexp(ii * Cx(Im(z)))")
  let t6390 = @term_syntax.parse_term("o(Cx, Re)")
  let t6391 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t6390, t6389, t6388, t6387, t6386]), @derivatives.thm("HAS_DERIVATIVE_BILINEAR_AT")))
  let t6384 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.disch_tac)
  let t6383 = @simp.rewrite_tac(@list.List([@canal.thm("LINEAR_CX_IM")]))
  let t6382 = @simp.gen_rewrite_tac(fn(x6379 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6380 = @equal.rand_conv(x6379)
    fn(x6381 : @kernel.Term) -> @kernel.Thm raise {
      s6380(x6381)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6378 = @tactics.match_mp_tac(@complexes.thm("LINEAR_COMPLEX_LMUL"))
  let t6385 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derivatives.thm("HAS_DERIVATIVE_LINEAR")), t6378), t6382), t6383), t6384])
  let t6377 = @simp.rewrite_tac(@list.List([@equal.gsym(@canal.thm("has_complex_derivative")), thm_store.get("HAS_COMPLEX_DERIVATIVE_CEXP")]))
  let t6372 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t6373 = @term_syntax.parse_term("(h : Cart[Real, 2]) => cexp(ii * Cx(Im((z : Cart[Real, 2])))) * h")
  let t6374 = @term_syntax.parse_term("(z : Cart[Real, 2]) => ii * Cx(Im(z))")
  let t6375 = @term_syntax.parse_term("cexp")
  let t6376 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, 2]) => ii * Cx(Im(z))"), t6375, t6374, t6373, t6372]), @derivatives.thm("DIFF_CHAIN_AT")))
  let t6406 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])")), t6376), t6377), @tactics.ants_tac), t6385), t6391), t6392), t6393), t6394), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6395), t6396), t6397), t6398), t6399), t6401), t6402), t6403), t6404), t6405), @calc_rat.real_arith_tac)
  thm_store.set("HAS_DERIVATIVE_POLAR", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], has_derivative((w : Cart[Real, 2]) => Cx(Re(w)) * cexp(ii * Cx(Im(w))), (h : Cart[Real, 2]) => matrix_vector_mul(vector([vector([cos(Im(z)), -Re(z) * sin(Im(z))]), vector([sin(Im(z)), Re(z) * cos(Im(z))])]), h), at(z))"), t6406))
}

///|
/// HAS_ABSOLUTE_INTEGRAL_CHANGE_OF_VARIABLES_POLAR
fn step_747() -> Unit raise {
  let t6476 = @simp.asm_rewrite_tac(@list.List([]))
  let t6475 = @simp.simp_tac(@list.List([@realarith.thm("REAL_LT_LE")]))
  let t6474 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t6472 = @equal.gsym(@complexes.thm("RE_DEF"))
  let t6473 = @simp.simp_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF")), t6472, @sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM"), @class.thm("DE_MORGAN_THM")]))
  let t6471 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @complexes.thm("RE_DEF"), @integration.thm("NEGLIGIBLE_UNION_EQ"), @integration.thm("NEGLIGIBLE_STANDARD_HYPERPLANE")]))
  let t6469 = @tactics.exists_tac(@term_syntax.parse_term("UNION({(z : Cart[Real, 2]) | Re(z) == real_of_num(0)}, UNION({(z : Cart[Real, 2]) | Im(z) == real_of_num(0)}, {(z : Cart[Real, 2]) | Im(z) == real_of_num(2) * pi}))"))
  let t6470 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | Im(z) == real_of_num(0)}")), t6469])
  let t6468 = @tactics.match_mp_tac(@meson.meson(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_SPIKE_EQ"), @integration.thm("INTEGRAL_SPIKE")]), @term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, negligible(s) && (∀ x : Cart[Real, _], IN(x, DIFF((t : (Cart[Real, _]) -> Bool), s)) → (g : (Cart[Real, _]) -> Cart[Real, _])(x) == (f : (Cart[Real, _]) -> Cart[Real, _])(x)) → (absolutely_integrable_on(f, t) && integral(t, f) == (b : Cart[Real, _])) == (absolutely_integrable_on(g, t) && integral(t, g) == b)")))
  let t6466 = @equal.gsym(@integration.thm("INTEGRAL_RESTRICT_UNIV"))
  let t6467 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@integration.thm("ABSOLUTELY_INTEGRABLE_RESTRICT_UNIV")), t6466]))
  let t6465 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) == (p' : Bool) && (q : Bool) == (q' : Bool) → q == p → p' == q'")))
  let t6464 = @simp.rewrite_tac(@list.List([@determinants.thm("DET_2"), @vectors.thm("VECTOR_2"), thm_store.get("SIN_CIRCLE"), @realarith.thm("REAL_MUL_RID"), @calc_rat.real_arith(@term_syntax.parse_term("(c : Real) * ((r : Real) * c) - -r * (s : Real) * s == r * (pow(s, 2) + pow(c, 2))"))]))
  let t6461 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t6477 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x6463 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.mp_tac(((x6462 : @kernel.Thm) => @bool.spec(t6461, x6462))(x6463))
  }), t6464), t6465), @tactics.conj_tac), t6467), t6468), t6470), t6471), t6473), t6474), t6475), @tactics.strip_tac), @class.cond_cases_tac), t6476), @tactics.ap_thm_tac), @tactics.ap_term_tac), @calc_rat.asm_real_arith_tac)
  let t6454 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_EQ")]))
  let t6453 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))]))
  let t6452 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), thm_store.get("NORM_CEXP_II"), @realarith.thm("REAL_MUL_RID")]))
  let t6451 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG_CEXP"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t6450 = @simp.asm_simp_tac(@list.List([thm_store.get("ARG_MUL_CX"), @sets.thm("IN_ELIM_THM")]))
  let t6449 = @tactics.first_x_assum(fn(x6446 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6446
    let t6448 = @tactics.mp_tac(@equal.ap_term(@term_syntax.parse_term("(z : Cart[Real, 2]) => norm(z)"), th))
    @tactics.then_tac(@tactics.mp_tac(@equal.ap_term(@term_syntax.parse_term("Arg"), th)), t6448)
  })
  let t6455 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6449), t6450), t6451), t6452), t6453), t6454)
  let t6456 = @simp.simp_tac(@list.List([thm_store.get("HAS_DERIVATIVE_POLAR"), @derivatives.thm("HAS_DERIVATIVE_AT_WITHIN")]))
  let t6445 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @complexes.thm("RE_DEF"), @convex.thm("CONVEX_HALFSPACE_COMPONENT_LT"), @simp.rewrite_rule(@list.List([@realax.thm("real_gt")]))(@convex.thm("CONVEX_HALFSPACE_COMPONENT_GT"))]))
  let t6444 = @tactics.match_mp_tac(@measure.thm("LEBESGUE_MEASURABLE_CONVEX"))
  let t6443 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("LEBESGUE_MEASURABLE_INTER")), @tactics.conj_tac))
  let t6457 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))])), t6443), t6444), t6445), t6456, t6455])
  let t6478 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6457), t6477])
  let t6439 = @simp.rewrite_tac(@list.List([thm_store.get("ARG_EQ_0"), @complexes.thm("real")]))
  let t6438 = @simp.asm_rewrite_tac(@list.List([]))
  let t6437 = @tactics.disch_then(fn(x6436 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x6436))
  })
  let t6435 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("ARG")))
  let t6434 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))]))
  let t6433 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("IM_CX"), @complexes.thm("RE_CX"), @realarith.thm("REAL_LT_REFL"), @complexes.thm("COMPLEX_NORM_NZ")]))
  let t6432 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t6431 = @tactics.pop_assum(x6428 => @tactics.mp_tac(x6428))
  let t6427 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM")]))
  let t6440 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("complex((norm((z : Cart[Real, 2])), Arg(z)))")), t6427), t6431), t6432), t6433), t6434), t6435), t6437), t6438), t6439), @calc_rat.real_arith_tac)
  let t6426 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_II_PI"), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_NEG"), @complexes.thm("RE_CX")]))
  let t6425 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.disch_then(x6422 => @tactics.subst1_tac(x6422))])
  let t6421 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIN_SUB"), thm_store.get("SIN_PI"), thm_store.get("COS_PI"), @realarith.thm("REAL_SUB_0")]))
  let t6420 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("Im((z : Cart[Real, 2])) - pi"), thm_store.get("SIN_EQ_0_PI")))
  let t6419 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_II"), @realax.thm("REAL_MUL_LID")]))
  let t6441 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@realarith.thm("REAL_ENTIRE"), thm_store.get("REAL_EXP_NZ"), @real.thm("REAL_LT_IMP_NZ")])), t6419), @tactics.disch_tac), t6420), t6421), @tactics.ants_tac), t6425), t6426), @calc_rat.asm_real_arith_tac), t6440])
  let t6418 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t6417 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @complexes.thm("IM_MUL_CX"), thm_store.get("IM_CEXP")]))
  let t6442 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("SUBSET_ANTISYM_EQ")), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")])), t6417), @tactics.conj_tac), t6418), @tactics.strip_tac), t6441), @tactics.all_tac])
  let t6416 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((z : Cart[Real, 2]) => Cx(Re(z)) * cexp(ii * Cx(Im(z))), {(z : Cart[Real, 2]) | real_of_num(0) < Re(z) && real_of_num(0) < Im(z) && Im(z) < real_of_num(2) * pi}) == {(z : Cart[Real, 2]) | Im(z) == real_of_num(0) → Re(z) < real_of_num(0)}"), x6413 => @tactics.subst1_tac(x6413))
  let t6412 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t6411 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_OF_MATRIX_VECTOR_MUL"), @sets.thm("IN_ELIM_THM")]))
  let t6407 = @term_syntax.parse_term("{(z : Cart[Real, 2]) | real_of_num(0) < Re(z) && real_of_num(0) < Im(z) && Im(z) < real_of_num(2) * pi}")
  let t6408 = @term_syntax.parse_term("(z : Cart[Real, 2]) => (h : Cart[Real, 2]) => (matrix_vector_mul : (Cart[Cart[Real, 2], 2], Cart[Real, 2]) -> Cart[Real, 2])((vector : (List[Cart[Real, 2]]) -> Cart[Cart[Real, 2], 2])([(vector : (List[Real]) -> Cart[Real, 2])([cos(Im(z)), -Re(z) * sin(Im(z))]), (vector : (List[Real]) -> Cart[Real, 2])([sin(Im(z)), Re(z) * cos(Im(z))])]), h)")
  let t6409 = @term_syntax.parse_term("(z : Cart[Real, 2]) => Cx(Re(z)) * cexp(ii * Cx(Im(z)))")
  let t6410 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, N])"), t6409, t6408, t6407]), @measure.thm("HAS_ABSOLUTE_INTEGRAL_CHANGE_OF_VARIABLES")))
  let t6479 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6410), t6411), t6412), t6416), t6442), @tactics.ants_tac), t6478)
  thm_store.set("HAS_ABSOLUTE_INTEGRAL_CHANGE_OF_VARIABLES_POLAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, N], ∀ b : Cart[Real, N], (absolutely_integrable_on(f, UNIV) && integral(UNIV, f) == b) == (absolutely_integrable_on((z : Cart[Real, 2]) => op_pct(Re(z), f(Cx(Re(z)) * cexp(ii * Cx(Im(z))))), {(z : Cart[Real, 2]) | real_of_num(0) <= Re(z) && real_of_num(0) <= Im(z) && Im(z) <= real_of_num(2) * pi}) && integral({(z : Cart[Real, 2]) | real_of_num(0) <= Re(z) && real_of_num(0) <= Im(z) && Im(z) <= real_of_num(2) * pi}, (z : Cart[Real, 2]) => op_pct(Re(z), f(Cx(Re(z)) * cexp(ii * Cx(Im(z)))))) == b)"), t6479))
}

///|
/// ABSOLUTELY_INTEGRABLE_CHANGE_OF_VARIABLES_POLAR
fn step_748() -> Unit raise {
  let t6480 = @meson.meson_tac(@list.List([thm_store.get("HAS_ABSOLUTE_INTEGRAL_CHANGE_OF_VARIABLES_POLAR")]))
  thm_store.set("ABSOLUTELY_INTEGRABLE_CHANGE_OF_VARIABLES_POLAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, N], absolutely_integrable_on(f, UNIV) == absolutely_integrable_on((z : Cart[Real, 2]) => op_pct(Re(z), f(Cx(Re(z)) * cexp(ii * Cx(Im(z))))), {(z : Cart[Real, 2]) | real_of_num(0) <= Re(z) && real_of_num(0) <= Im(z) && Im(z) <= real_of_num(2) * pi})"), t6480))
}

///|
/// FUBINI_POLAR
fn step_749() -> Unit raise {
  let t6590 = @simp.asm_rewrite_tac(@list.List([@integration.thm("INTEGRAL_0"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t6589 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= drop((r : Cart[Real, Unit]))"))
  let t6588 = @simp.gen_rewrite_tac(fn(x6587 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6581 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6582 = @equal.land_conv(x6581)
      fn(x6583 : @kernel.Term) -> @kernel.Thm raise {
        s6582(x6583)
      }
    })((fn(x6584 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6585 = @equal.once_depth_conv(x6584)
      fn(x6586 : @kernel.Term) -> @kernel.Thm raise {
        s6585(x6586)
      }
    })(x6587))
  }, @list.List([@equal.gsym(@integration.thm("INTEGRAL_RESTRICT_UNIV"))]))
  let t6580 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6579 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Cart[Real, Unit])"))
  let t6578 = @simp.gen_rewrite_tac(fn(x6577 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6577
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t6591 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x6576 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x6576))
  }), @tactics.ap_term_tac), t6578), t6579), t6580), t6588), t6589), t6590)
  let t6572 = @simp.asm_rewrite_tac(@list.List([@integration.thm("INTEGRAL_0"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t6571 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= drop((r : Cart[Real, Unit]))"))
  let t6570 = @simp.gen_rewrite_tac(fn(x6569 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6563 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6564 = @equal.rand_conv(x6563)
      fn(x6565 : @kernel.Term) -> @kernel.Thm raise {
        s6564(x6565)
      }
    })((fn(x6566 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6567 = @equal.once_depth_conv(x6566)
      fn(x6568 : @kernel.Term) -> @kernel.Thm raise {
        s6567(x6568)
      }
    })(x6569))
  }, @list.List([@equal.gsym(@integration.thm("INTEGRAL_RESTRICT_UNIV"))]))
  let t6562 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6561 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Cart[Real, Unit])"))
  let t6560 = @simp.gen_rewrite_tac(fn(x6559 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6559
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t6592 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t6560), t6561), t6562), t6570), t6571), t6572)
  let t6558 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t6557 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= drop((r : Cart[Real, Unit]))"))
  let t6556 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Cart[Real, Unit])"))
  let t6555 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("DROP_VEC")]))
  let t6593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@integration.thm("NEGLIGIBLE_SUBSET"))), t6555), t6556), t6557), t6558), t6592, t6591])
  let t6554 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_AND")), @tactics.conj_tac))
  let t6553 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM")]))
  let t6552 = @simp.expand_tac("g")
  let t6550 = @simp.rewrite_tac(@list.List([@vectors.thm("drop")]))
  let t6548 = @equal.gsym(@complexes.thm("IM_DEF"))
  let t6549 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("RE_DEF")), t6548, @complexes.thm("RE"), @complexes.thm("IM")]))
  let t6547 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_2"), @calc_num.thm("ARITH")]))
  let t6546 = @simp.simp_tac(@list.List([@cart.thm("pastecart"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_FINITE_SUM")]))
  let t6545 = @simp.expand_tac("h")
  let t6544 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t6551 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6544), @tactics.ap_term_tac), t6545), t6546), t6547), t6549), t6550), @tactics.all_tac])
  let t6543 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, Unit], ∀ y : Cart[Real, Unit], o((g : (Cart[Real, 2]) -> Cart[Real, N]), (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]), pastecart(x, y)) == g(complex((drop(x), drop(y))))"), fn(x6541 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6541
    @simp.rewrite_tac(@list.List([th]))
  })
  let t6538 = @tactics.disch_then(fn(x6537 : @kernel.Thm) -> @tactics.Tactic raise {
    @tactics.subst1_tac(@equal.sym(x6537))
  })
  let t6533 = @simp.asm_rewrite_tac(@list.List([]))
  let t6532 = @simp.gen_rewrite_tac(fn(x6531 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6527 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6521 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6522 = @equal.land_conv(x6521)
        fn(x6523 : @kernel.Term) -> @kernel.Thm raise {
          s6522(x6523)
        }
      })((fn(x6524 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6525 = @equal.rand_conv(x6524)
        fn(x6526 : @kernel.Term) -> @kernel.Thm raise {
          s6525(x6526)
        }
      })(x6527))
    })((fn(x6528 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6529 = @equal.rand_conv(x6528)
      fn(x6530 : @kernel.Term) -> @kernel.Thm raise {
        s6529(x6530)
      }
    })(x6531))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6520 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6519 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTES_ID"), @cart.thm("DIMINDEX_FINITE_SUM"), @cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_2")]))
  let t6517 = @term_syntax.parse_term("(n : Num) => n")
  let t6518 = @term_syntax.parse_term("(UNIV : (Cart[Real, Finite_sum[Unit, Unit]]) -> Bool)")
  let t6539 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, N])"), t6518, t6517]), @integration.thm("INTEGRAL_TWIZZLE_EQ"))), t6519), t6520), t6532), t6533), t6538)
  let t6516 = @simp.asm_rewrite_tac(@list.List([]))
  let t6515 = @simp.gen_rewrite_tac(fn(x6514 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6510 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6504 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6505 = @equal.land_conv(x6504)
        fn(x6506 : @kernel.Term) -> @kernel.Thm raise {
          s6505(x6506)
        }
      })((fn(x6507 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6508 = @equal.rand_conv(x6507)
        fn(x6509 : @kernel.Term) -> @kernel.Thm raise {
          s6508(x6509)
        }
      })(x6510))
    })((fn(x6511 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6512 = @equal.land_conv(x6511)
      fn(x6513 : @kernel.Term) -> @kernel.Thm raise {
        s6512(x6513)
      }
    })(x6514))
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6503 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6502 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTES_ID"), @cart.thm("DIMINDEX_FINITE_SUM"), @cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_2")]))
  let t6500 = @term_syntax.parse_term("(n : Num) => n")
  let t6501 = @term_syntax.parse_term("(UNIV : (Cart[Real, Finite_sum[Unit, Unit]]) -> Bool)")
  let t6540 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, N])"), t6501, t6500]), @integration.thm("ABSOLUTELY_INTEGRABLE_TWIZZLE_EQ"))), t6502), t6503), t6515), t6516), t6539])
  let t6499 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("o((g : (Cart[Real, 2]) -> Cart[Real, N]), (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]))"), @measure.thm("FUBINI_HAS_ABSOLUTE_INTEGRAL")))
  let t6498 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t6497 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]), UNIV) == UNIV && IMAGE((k : (Cart[Real, 2]) -> Cart[Real, Finite_sum[Unit, Unit]]), UNIV) == UNIV"), @tactics.strip_assume_tac)
  let t6495 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_FINITE_SUM"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_1")]))
  let t6496 = @list.List([@tactics.then_tac(@tactics.map_every(x6492 => @simp.expand_tac(x6492), @list.List(["h", "k"])), t6495), @tactics.all_tac])
  let t6491 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Cart[Real, 2], (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2])((k : (Cart[Real, 2]) -> Cart[Real, Finite_sum[Unit, Unit]])(x)) == x) && (∀ y : Cart[Real, Finite_sum[Unit, Unit]], k(h(y)) == y)"), @tactics.strip_assume_tac)
  let t6490 = @simp.abbrev_tac(@term_syntax.parse_term("(k : (Cart[Real, 2]) -> Cart[Real, Finite_sum[Unit, Unit]]) == ((x : Cart[Real, 2]) => lambda((i : Num) => op_dollar(x, i)))"))
  let t6489 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]) == ((x : Cart[Real, Finite_sum[Unit, Unit]]) => lambda((i : Num) => op_dollar(x, i)))"))
  let t6488 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @class.thm("ETA_AX")]))
  let t6487 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, N]) == ((x : Cart[Real, 2]) => if real_of_num(0) <= Re(x) && real_of_num(0) <= Im(x) && Im(x) <= real_of_num(2) * pi { op_pct(Re(x), (f : (Cart[Real, 2]) -> Cart[Real, N])(Cx(Re(x)) * cexp(ii * Cx(Im(x))))) } else { vec(0) })"))
  let t6486 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6484 = @equal.gsym(@integration.thm("INTEGRAL_RESTRICT_UNIV"))
  let t6485 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@integration.thm("ABSOLUTELY_INTEGRABLE_RESTRICT_UNIV")), t6484]))
  let t6483 = @simp.asm_rewrite_tac(@list.List([]))
  let t6481 = @term_syntax.parse_term("integral(UNIV, (f : (Cart[Real, 2]) -> Cart[Real, N]))")
  let t6482 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, 2]) -> Cart[Real, N])"), t6481]), thm_store.get("HAS_ABSOLUTE_INTEGRAL_CHANGE_OF_VARIABLES_POLAR")))
  let t6594 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t6482), t6483), t6485), t6486), t6487), t6488), @tactics.strip_tac), t6489), t6490), t6491), t6496), t6497), t6498), t6499), @tactics.ants_tac), t6540), t6543), t6551), t6552), t6553), t6554), t6593)
  thm_store.set("FUBINI_POLAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, N], absolutely_integrable_on(f, UNIV) → negligible({(r : Cart[Real, Unit]) | real_of_num(0) <= drop(r) && !absolutely_integrable_on((t : Cart[Real, Unit]) => op_pct(drop(r), f(Cx(drop(r)) * cexp(ii * Cx(drop(t))))), interval([(vec(0), lift(real_of_num(2) * pi))]))}) && absolutely_integrable_on((r : Cart[Real, Unit]) => integral(interval([(vec(0), lift(real_of_num(2) * pi))]), (t : Cart[Real, Unit]) => op_pct(drop(r), f(Cx(drop(r)) * cexp(ii * Cx(drop(t)))))), {(r : Cart[Real, Unit]) | real_of_num(0) <= drop(r)}) && integral({(r : Cart[Real, Unit]) | real_of_num(0) <= drop(r)}, (r : Cart[Real, Unit]) => integral(interval([(vec(0), lift(real_of_num(2) * pi))]), (t : Cart[Real, Unit]) => op_pct(drop(r), f(Cx(drop(r)) * cexp(ii * Cx(drop(t))))))) == integral(UNIV, f)"), t6594))
}

///|
/// FUBINI_TONELLI_POLAR
fn step_750() -> Unit raise {
  let t6743 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("LIFT_CMUL"), @realax.thm("real_abs")]))
  let t6742 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_0"), @vectors.thm("LIFT_NUM")]))
  let t6741 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t6740 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, Unit])"))
  let t6739 = @simp.gen_rewrite_tac(fn(x6738 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6738
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t6737 = @simp.gen_rewrite_tac(fn(x6734 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6735 = @equal.rand_conv(x6734)
    fn(x6736 : @kernel.Term) -> @kernel.Thm raise {
      s6735(x6736)
    }
  }, @list.List([@equal.gsym(@integration.thm("INTEGRAL_RESTRICT_UNIV"))]))
  let t6733 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_0"), @vectors.thm("LIFT_NUM"), @integration.thm("INTEGRAL_0")]))
  let t6732 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= drop((r : Cart[Real, Unit]))"))
  let t6731 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6730 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Cart[Real, Unit])"))
  let t6729 = @simp.gen_rewrite_tac(fn(x6728 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6728
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t6744 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t6729), t6730), t6731), t6732), t6733), t6737), @tactics.ap_term_tac), t6739), t6740), t6741), @class.cond_cases_tac), t6742), t6743)
  let t6727 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t6726 = @simp.asm_rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_0")]))
  let t6725 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= drop((r : Cart[Real, Unit]))"))
  let t6724 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6723 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Cart[Real, Unit])"))
  let t6745 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.gen_rewrite_tac(fn(x6722 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6722
  }, @list.List([@sets.thm("EXTENSION")]))), t6723), t6724), t6725), t6726), t6727), t6744])
  let t6720 = @equal.gsym(@integration.thm("INTEGRABLE_RESTRICT_UNIV"))
  let t6721 = @simp.gen_rewrite_tac(fn(x6719 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6713 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6714 = @equal.rand_conv(x6713)
      fn(x6715 : @kernel.Term) -> @kernel.Thm raise {
        s6714(x6715)
      }
    })((fn(x6716 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6717 = @equal.once_depth_conv(x6716)
      fn(x6718 : @kernel.Term) -> @kernel.Thm raise {
        s6717(x6718)
      }
    })(x6719))
  }, @list.List([@equal.gsym(@integration.thm("ABSOLUTELY_INTEGRABLE_RESTRICT_UNIV")), t6720]))
  let t6712 = @simp.rewrite_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM")]))
  let t6711 = @simp.expand_tac("g")
  let t6709 = @simp.rewrite_tac(@list.List([@vectors.thm("drop")]))
  let t6707 = @equal.gsym(@complexes.thm("IM_DEF"))
  let t6708 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("RE_DEF")), t6707, @complexes.thm("RE"), @complexes.thm("IM")]))
  let t6706 = @simp.rewrite_tac(@list.List([@vectors.thm("FORALL_2"), @calc_num.thm("ARITH")]))
  let t6705 = @simp.simp_tac(@list.List([@cart.thm("pastecart"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_FINITE_SUM")]))
  let t6704 = @simp.expand_tac("h")
  let t6703 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t6710 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6703), @tactics.ap_term_tac), t6704), t6705), t6706), t6708), t6709), @tactics.all_tac])
  let t6746 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, Unit], ∀ y : Cart[Real, Unit], o((g : (Cart[Real, 2]) -> Cart[Real, N]), (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]), pastecart(x, y)) == g(complex((drop(x), drop(y))))"), fn(x6701 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x6701
    @simp.rewrite_tac(@list.List([th_1]))
  }), t6710), t6711), t6712), t6721), @tactics.binop_tac), t6745)
  let t6700 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t6699 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTES_ID"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_FINITE_SUM")]))
  let t6698 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_TWIZZLE_EQ"))
  let t6697 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6696 = @simp.expand_tac("h")
  let t6695 = @tactics.conv_tac(@equal.sym_conv)
  let t6694 = @tactics.first_x_assum(fn(x6685 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6685
    @simp.gen_rewrite_tac(fn(x6693 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6687 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6688 = @equal.rand_conv(x6687)
        fn(x6689 : @kernel.Term) -> @kernel.Thm raise {
          s6688(x6689)
        }
      })((fn(x6690 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6691 = @equal.rand_conv(x6690)
        fn(x6692 : @kernel.Term) -> @kernel.Thm raise {
          s6691(x6692)
        }
      })(x6693))
    }, @list.List([@equal.gsym(th)]))
  })
  let t6684 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6683 = @simp.gen_rewrite_tac(fn(x6680 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6681 = @equal.rand_conv(x6680)
    fn(x6682 : @kernel.Term) -> @kernel.Thm raise {
      s6681(x6682)
    }
  }, @list.List([@equal.gsym(@integration.thm("ABSOLUTELY_INTEGRABLE_RESTRICT_UNIV"))]))
  let t6747 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x6677 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6678 = @equal.rand_conv(x6677)
    fn(x6679 : @kernel.Term) -> @kernel.Thm raise {
      s6678(x6679)
    }
  }, @list.List([thm_store.get("ABSOLUTELY_INTEGRABLE_CHANGE_OF_VARIABLES_POLAR")])), t6683), t6684), t6694), t6695), t6696), t6697), t6698), t6699), t6700), t6746])
  let t6676 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t6672 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_DERIVATIVE_POLAR")]))
  let t6671 = @tactics.match_mp_tac(@derivatives.thm("HAS_DERIVATIVE_AT_WITHIN"))
  let t6670 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t6669 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t6668 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t6667 = @simp.rewrite_tac(@list.List([@determinants.thm("DET_2"), @vectors.thm("VECTOR_2"), thm_store.get("SIN_CIRCLE"), @realarith.thm("REAL_MUL_RID"), @calc_rat.real_arith(@term_syntax.parse_term("(c : Real) * ((r : Real) * c) - -r * (s : Real) * s == r * (pow(s, 2) + pow(c, 2))"))]))
  let t6666 = @simp.asm_rewrite_tac(@list.List([@determinants.thm("RANK_EQ_FULL_DET"), @vectors.thm("MATRIX_OF_MATRIX_VECTOR_MUL")]))
  let t6665 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) => (h : Cart[Real, 2]) => (matrix_vector_mul : (Cart[Cart[Real, 2], 2], Cart[Real, 2]) -> Cart[Real, 2])((vector : (List[Cart[Real, 2]]) -> Cart[Cart[Real, 2], 2])([(vector : (List[Real]) -> Cart[Real, 2])([cos(Im(z)), -Re(z) * sin(Im(z))]), (vector : (List[Real]) -> Cart[Real, 2])([sin(Im(z)), Re(z) * cos(Im(z))])]), h)"))
  let t6664 = @tactics.match_mp_tac(@measure.thm("NEGLIGIBLE_DIFFERENTIABLE_PREIMAGE"))
  let t6663 = @tactics.match_mp_tac(@measure.thm("NEGLIGIBLE_IMP_LEBESGUE_MEASURABLE"))
  let t6673 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : (Cart[Real, 2]) -> Bool)")), @tactics.disch_tac), t6663), t6664), t6665), t6666), t6667), t6668), t6669), t6670), @tactics.disch_tac), t6671), t6672)
  let t6662 = @meson.meson_tac(@list.List([]))
  let t6661 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(z : Cart[Real, 2])"), thm_store.get("HAS_DERIVATIVE_POLAR")))
  let t6660 = @simp.rewrite_tac(@list.List([@derivatives.thm("differentiable")]))
  let t6659 = @tactics.disch_then(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t6657 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t6656 = @tactics.match_mp_tac(@derivatives.thm("DIFFERENTIABLE_AT_IMP_DIFFERENTIABLE_ON"))
  let t6674 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derivatives.thm("DIFFERENTIABLE_IMP_CONTINUOUS_ON")), t6656), t6657), t6659), t6660), t6661), t6662), t6673])
  let t6655 = @simp.asm_rewrite_tac(@list.List([@measure.thm("LEBESGUE_MEASURABLE_UNIV"), @sets.thm("SUBSET_UNIV")]))
  let t6654 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, 2]) -> Bool)"))
  let t6653 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_CONTINUOUS_COMPOSE"))
  let t6651 = @simp.gen_rewrite_tac(fn(x6648 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6649 = @equal.land_conv(x6648)
    fn(x6650 : @kernel.Term) -> @kernel.Thm raise {
      s6649(x6650)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t6647 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_DEF"), @vectors.thm("LINEAR_LIFT_COMPONENT")]))
  let t6646 = @tactics.match_mp_tac(@topology.thm("LINEAR_CONTINUOUS_ON"))
  let t6645 = @simp.asm_rewrite_tac(@list.List([]))
  let t6652 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON_LEBESGUE_MEASURABLE_SUBSET")), t6645), t6646), t6647), t6651])
  let t6644 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_MUL"))
  let t6642 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @complexes.thm("RE_DEF"), @convex.thm("CONVEX_HALFSPACE_COMPONENT_LT"), @simp.rewrite_rule(@list.List([@realax.thm("real_gt")]))(@convex.thm("CONVEX_HALFSPACE_COMPONENT_GT"))]))
  let t6641 = @tactics.match_mp_tac(@measure.thm("LEBESGUE_MEASURABLE_CONVEX"))
  let t6640 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("LEBESGUE_MEASURABLE_INTER")), @tactics.conj_tac))
  let t6643 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == INTER({(x : _) | P(x)}, {(x : _) | Q(x)})"))])), t6640), t6641), t6642), @tactics.all_tac])
  let t6639 = @tactics.subgoal_then(@term_syntax.parse_term("lebesgue_measurable({(z : Cart[Real, 2]) | real_of_num(0) < Re(z) && real_of_num(0) < Im(z) && Im(z) < real_of_num(2) * pi})"), x6636 => @tactics.assume_tac(x6636))
  let t6634 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF"), @sets.thm("IN_UNION")]))
  let t6633 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_DEF"), @complexes.thm("RE_DEF"), @integration.thm("NEGLIGIBLE_UNION_EQ"), @integration.thm("NEGLIGIBLE_STANDARD_HYPERPLANE")]))
  let t6632 = @tactics.exists_tac(@term_syntax.parse_term("UNION({(z : Cart[Real, 2]) | Re(z) == real_of_num(0)}, UNION({(z : Cart[Real, 2]) | Im(z) == real_of_num(0)}, {(z : Cart[Real, 2]) | Im(z) == real_of_num(2) * pi}))"))
  let t6635 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("NEGLIGIBLE_SUBSET")), t6632), t6633), t6634), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6631 = @tactics.exists_tac(@term_syntax.parse_term("{(z : Cart[Real, 2]) | real_of_num(0) < Re(z) && real_of_num(0) < Im(z) && Im(z) < real_of_num(2) * pi}"))
  let t6630 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_IMP")]))(@measure.thm("MEASURABLE_ON_SPIKE_SET")))
  let t6629 = @simp.gen_rewrite_tac(fn(x6626 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6627 = @equal.rand_conv(x6626)
    fn(x6628 : @kernel.Term) -> @kernel.Thm raise {
      s6627(x6628)
    }
  }, @list.List([@sets.set_rule(@term_syntax.parse_term("((x : _) => (P : (_) -> Bool)(x)) == {(x : _) | P(x)}"))]))
  let t6625 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@measure.thm("MEASURABLE_ON_UNIV"))]))
  let t6624 = @simp.expand_tac("g")
  let t6622 = @tactics.disch_then(x6619 => @tactics.subst1_tac(x6619))
  let t6618 = @simp.simp_tac(@list.List([@vectors.thm("linear"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_FINITE_SUM"), @cart.thm("DIMINDEX_1"), @calc_num.thm("ARITH"), @cart.thm("CART_EQ"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t6617 = @meson.asm_meson_tac(@list.List([]))
  let t6623 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@simp.expand_tac("h"), t6617])), t6618), t6622])
  let t6616 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_FINITE_SUM"), @cart.thm("DIMINDEX_1"), @calc_num.thm("ARITH")]))
  let t6611 = @drule.part_match(fn(x6610 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x6610))
  }, @measure.thm("MEASURABLE_ON_LINEAR_IMAGE_EQ_GEN"))
  let t6675 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(fn(x6615 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x6614 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x6612 : @kernel.Term) -> @tactics.Tactic raise {
        @tactics.mp_tac(t6611(x6612))
      })((fn(x6613 : @tactics.Goal) -> @kernel.Term {
        x6613.1
      })(x6614))
    })(x6615)(x6615)
  }, t6616), @tactics.ants_tac), t6623), t6624), t6625), t6629), t6630), t6631), @tactics.conj_tac), t6635), t6639), t6643), t6644), @tactics.conj_tac), t6652), t6653), t6654), t6655), @tactics.conj_tac), t6674), @tactics.all_tac])
  let t6606 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("o((g : (Cart[Real, 2]) -> Cart[Real, N]), (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]))"), @measure.thm("FUBINI_TONELLI")))
  let t6605 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t6604 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]), UNIV) == UNIV && IMAGE((k : (Cart[Real, 2]) -> Cart[Real, Finite_sum[Unit, Unit]]), UNIV) == UNIV"), @tactics.strip_assume_tac)
  let t6602 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_FINITE_SUM"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_1")]))
  let t6603 = @list.List([@tactics.then_tac(@tactics.map_every(x6599 => @simp.expand_tac(x6599), @list.List(["h", "k"])), t6602), @tactics.all_tac])
  let t6598 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Cart[Real, 2], (h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2])((k : (Cart[Real, 2]) -> Cart[Real, Finite_sum[Unit, Unit]])(x)) == x) && (∀ y : Cart[Real, Finite_sum[Unit, Unit]], k(h(y)) == y)"), @tactics.strip_assume_tac)
  let t6597 = @simp.abbrev_tac(@term_syntax.parse_term("(k : (Cart[Real, 2]) -> Cart[Real, Finite_sum[Unit, Unit]]) == ((x : Cart[Real, 2]) => lambda((i : Num) => op_dollar(x, i)))"))
  let t6596 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Cart[Real, Finite_sum[Unit, Unit]]) -> Cart[Real, 2]) == ((x : Cart[Real, Finite_sum[Unit, Unit]]) => lambda((i : Num) => op_dollar(x, i)))"))
  let t6595 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Cart[Real, 2]) -> Cart[Real, N]) == ((x : Cart[Real, 2]) => if real_of_num(0) <= Re(x) && real_of_num(0) <= Im(x) && Im(x) <= real_of_num(2) * pi { op_pct(Re(x), (f : (Cart[Real, 2]) -> Cart[Real, N])(Cx(Re(x)) * cexp(ii * Cx(Im(x))))) } else { vec(0) })"))
  let t6748 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t6595), t6596), t6597), t6598), t6603), t6604), t6605), t6606), @tactics.ants_tac), t6675), t6676), @tactics.binop_tac), t6747)
  thm_store.set("FUBINI_TONELLI_POLAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, N], measurable_on(f, UNIV) → absolutely_integrable_on(f, UNIV) == (negligible({(r : Cart[Real, Unit]) | real_of_num(0) <= drop(r) && !absolutely_integrable_on((t : Cart[Real, Unit]) => op_pct(drop(r), f(Cx(drop(r)) * cexp(ii * Cx(drop(t))))), interval([(vec(0), lift(real_of_num(2) * pi))]))}) && integrable_on((r : Cart[Real, Unit]) => integral(interval([(vec(0), lift(real_of_num(2) * pi))]), (t : Cart[Real, Unit]) => op_pct(drop(r), lift(norm(f(Cx(drop(r)) * cexp(ii * Cx(drop(t)))))))), {(r : Cart[Real, Unit]) | real_of_num(0) <= drop(r)}))"), t6748))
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
  step_566()
  step_567()
  step_568()
  step_569()
  step_570()
  step_571()
  step_572()
  step_573()
  step_574()
  step_575()
  step_576()
  step_577()
  step_578()
  step_579()
  step_580()
  step_581()
  step_582()
  step_583()
  step_584()
  step_585()
  step_586()
  step_587()
  step_588()
  step_589()
  step_590()
  step_591()
  step_592()
  step_593()
  step_594()
  step_595()
  step_596()
  step_597()
  step_598()
  step_599()
  step_600()
  step_601()
  step_602()
  step_603()
  step_604()
  step_605()
  step_606()
  step_607()
  step_608()
  step_609()
  step_610()
  step_611()
  step_612()
  step_613()
  step_614()
  step_615()
  step_616()
  step_617()
  step_618()
  step_619()
  step_620()
  step_621()
  step_622()
  step_623()
  step_624()
  step_625()
  step_626()
  step_627()
  step_628()
  step_629()
  step_630()
  step_631()
  step_632()
  step_633()
  step_634()
  step_635()
  step_636()
  step_637()
  step_638()
  step_639()
  step_640()
  step_641()
  step_642()
  step_643()
  step_644()
  step_645()
  step_646()
  step_647()
  step_648()
  step_649()
  step_650()
  step_651()
  step_652()
  step_653()
  step_654()
  step_655()
  step_656()
  step_657()
  step_658()
  step_659()
  step_660()
  step_661()
  step_662()
  step_663()
  step_664()
  step_665()
  step_666()
  step_667()
  step_668()
  step_669()
  step_670()
  step_671()
  step_672()
  step_673()
  step_674()
  step_675()
  step_676()
  step_677()
  step_678()
  step_679()
  step_680()
  step_681()
  step_682()
  step_683()
  step_684()
  step_685()
  step_686()
  step_687()
  step_688()
  step_689()
  step_690()
  step_691()
  step_692()
  step_693()
  step_694()
  step_695()
  step_696()
  step_697()
  step_698()
  step_699()
  step_700()
  step_701()
  step_702()
  step_703()
  step_704()
  step_705()
  step_706()
  step_707()
  step_708()
  step_709()
  step_710()
  step_711()
  step_712()
  step_713()
  step_714()
  step_715()
  step_716()
  step_717()
  step_718()
  step_719()
  step_720()
  step_721()
  step_722()
  step_723()
  step_724()
  step_725()
  step_726()
  step_727()
  step_728()
  step_729()
  step_730()
  step_731()
  step_732()
  step_733()
  step_734()
  step_735()
  step_736()
  step_737()
  step_738()
  step_739()
  step_740()
  step_741()
  step_742()
  step_743()
  step_744()
  step_745()
  step_746()
  step_747()
  step_748()
  step_749()
  step_750()
}
