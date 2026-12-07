// Translated from upstream 100/arithmetic_geometric_mean.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/arithmetic_geometric_mean")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/arithmetic_geometric_mean.ml:6
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// LEMMA_1
fn step_2() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @real.thm("REAL_POW_ADD")]))
  let t6 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("SUM_RMUL"), @realax.thm("REAL_MUL_ASSOC"), @realax.thm("REAL_ADD_LDISTRIB")]))
  let t5 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(k : Real) * ((x : Real) * pow(x, (n : Num))) == k * pow(x, n) * x"))]))
  let t4 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @analysis.thm("REAL_MUL_RID")]))
  let t3 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) <= (n : Num) → SUC(n) - k == SUC(n - k)")), @arith.thm("SUB_REFL")]))
  let t2 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))])
  let t1 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @calc_num.thm("ARITH_EQ"), @arith.thm("ADD_CLAUSES")]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv)), @tactics.gen_tac), @nums.induct_tac), t1), t2), t3), t4), t5), t6), t7), @calc_rat.real_arith_tac)
  thm_store.set("LEMMA_1", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, pow(x, n + 1) - (real_of_num(n) + real_of_num(1)) * x + real_of_num(n) == pow(x - real_of_num(1), 2) * sum(op_dot_dot(1, n), (k : Num) => real_of_num(k) * pow(x, n - k))"), t8))
}

///|
/// LEMMA_2
fn step_3() -> Unit raise {
  let t13 = @simp.asm_simp_tac(@list.List([@analysis.thm("REAL_LE_MUL"), @analysis.thm("REAL_POS"), @real.thm("REAL_POW_LE")]))
  let t12 = @tactics.match_mp_tac(@iterate.thm("SUM_POS_LE_NUMSEG"))
  let t11 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @analysis.thm("REAL_LE_SQUARE")]))
  let t10 = @tactics.match_mp_tac(@analysis.thm("REAL_LE_MUL"))
  let t9 = @simp.rewrite_tac(@list.List([thm_store.get("LEMMA_1")]))
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9), t10), t11), t12), t13)
  thm_store.set("LEMMA_2", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, real_of_num(0) <= x → real_of_num(0) <= pow(x, n + 1) - (real_of_num(n) + real_of_num(1)) * x + real_of_num(n)"), t14))
}

///|
/// LEMMA_3
fn step_4() -> Unit raise {
  let t43 = @tactics.conv_tac(@calc_rat.real_field)
  let t42 = @tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) == real_of_num(0))"))
  let t41 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD")]))
  let t40 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t39 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @real.thm("REAL_POW_LT")]))
  let t38 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real)"), fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s36 = @tactics.assume_tac(x35)
    fn(x37 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s36(x37)
    }
  })
  let t34 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real) - (a : Real) + (b : Real)) == (a - b <= x)")), @real.thm("REAL_POW_DIV")]))
  let t33 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV")]))
  let t31 = @term_syntax.parse_term("(a : Real) / (b : Real)")
  let t32 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num)"), t31]), thm_store.get("LEMMA_2")))
  let t30 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_ZERO"), @arith.thm("LE_1"), @analysis.thm("REAL_MUL_RZERO"), @real.thm("REAL_POW_LE")]))
  let t29 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == real_of_num(0)"))
  let t27 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(p : Num) <= (n : Num) → p <= n + 1"))]))
  let t26 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.match_mp_tac(@iterate.thm("SUM_POS_LE_NUMSEG")), @calc_rat.real_arith_tac]))
  let t25 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t28 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@analysis.expand_tac, @list.List(["a", "b"])), @tactics.conj_tac), t25), t26), t27), @tactics.all_tac])
  let t24 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real)"), @tactics.strip_assume_tac)
  let t22 = @simp.simp_tac(@list.List([@iterate.thm("SUM_ADD_SPLIT"), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1")), @iterate.thm("SUM_SING_NUMSEG")]))
  let t21 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_LMUL"), @realax.thm("REAL_OF_NUM_EQ"), @arith.thm("LE_1"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num((n : Num)) + real_of_num(1) == real_of_num(0))"))]))
  let t23 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@analysis.expand_tac, @list.List(["a", "b"])), t21), t22), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t20 = @tactics.subgoal_then(@term_syntax.parse_term("(x : (Num) -> Real)((n : Num) + 1) == (real_of_num(n) + real_of_num(1)) * (a : Real) - real_of_num(n) * (b : Real)"), fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s18 = @tactics.subst1_tac(x17)
    fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s18(x19)
    }
  })
  let t16 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Real) == sum(op_dot_dot(1, (n : Num)), (x : (Num) -> Real)) / real_of_num(n)"))
  let t15 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == sum(op_dot_dot(1, (n : Num) + 1), (x : (Num) -> Real)) / (real_of_num(n) + real_of_num(1))"))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t15), t16), t20), t23), t24), t28), t29), t30), t32), t33), t34), t38), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t39), t40), @tactics.ap_thm_tac), @tactics.ap_term_tac), t41), t42), t43)
  thm_store.set("LEMMA_3", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n + 1 → real_of_num(0) <= x(i)) → x(n + 1) * pow(sum(op_dot_dot(1, n), x) / real_of_num(n), n) <= pow(sum(op_dot_dot(1, n + 1), x) / (real_of_num(n) + real_of_num(1)), n + 1)"), t44))
}

///|
/// AGM
fn step_5() -> Unit raise {
  let t57 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_REFL"), @arith.thm("LE_1"), @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= n + 1"))]))
  let t56 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t55 = @simp.gen_rewrite_tac(fn(x52 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s53 = @equal.rand_conv(x52)
    fn(x54 : @kernel.Term) -> @kernel.Thm raise {
      s53(x54)
    }
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t50 = @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= n + 1"))
  let t51 = @simp.asm_simp_tac(@list.List([thm_store.get("LEMMA_3"), @equal.gsym(@realax.thm("REAL_OF_NUM_ADD")), @arith.thm("LE_1"), t50]))
  let t49 = @tactics.exists_tac(@term_syntax.parse_term("(x : (Num) -> Real)((n : Num) + 1) * pow(sum(op_dot_dot(1, n), x) / real_of_num(n), n)"))
  let t48 = @tactics.match_mp_tac(@analysis.thm("REAL_LE_TRANS"))
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD1")])), @tactics.strip_tac), t48), t49), t51), t55), t56), t57)
  let t59 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@products.thm("PRODUCT_CLAUSES_NUMSEG"), @calc_num.thm("ARITH"), @iterate.thm("SUM_SING_NUMSEG")])), @calc_rat.real_arith_tac), t58])
  let t47 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t46 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (Num) -> Real)"))
  let t45 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t60 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH"), @products.thm("PRODUCT_CLAUSES_NUMSEG")]))), t45), t46), t47), t59)
  thm_store.set("AGM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n → real_of_num(0) <= a(i)) → product(op_dot_dot(1, n), a) <= pow(sum(op_dot_dot(1, n), a) / real_of_num(n), n)"), t60))
}

///|
/// AGM_ROOT
fn step_6() -> Unit raise {
  let t68 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @analysis.thm("REAL_POS"), @iterate.thm("SUM_POS_LE_NUMSEG")]))
  let t67 = @tactics.match_mp_tac(@transc.thm("POW_ROOT_POS"))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE")), t67), t68)
  let t66 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]))
  let t65 = @tactics.match_mp_tac(@products.thm("PRODUCT_POS_LE"))
  let t64 = @simp.asm_simp_tac(@list.List([thm_store.get("AGM"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t70 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transc.thm("ROOT_MONO_LE")), t64), t65), t66), t69])
  let t63 = @tactics.exists_tac(@term_syntax.parse_term("root(SUC((n : Num)), pow(sum(op_dot_dot(1, SUC(n)), (a : (Num) -> Real)) / real_of_num(SUC(n)), SUC(n)))"))
  let t62 = @tactics.match_mp_tac(@analysis.thm("REAL_LE_TRANS"))
  let t61 = @tactics.repeat_tac(@tactics.strip_tac)
  let t71 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))), t61), t62), t63), @tactics.conj_tac), t70)
  thm_store.set("AGM_ROOT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n → real_of_num(0) <= a(i)) → root(n, product(op_dot_dot(1, n), a)) <= sum(op_dot_dot(1, n), a) / real_of_num(n)"), t71))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
}
