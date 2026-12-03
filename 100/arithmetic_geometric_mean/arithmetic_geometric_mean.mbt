// Translated from upstream 100/arithmetic_geometric_mean.ml; edit this file directly.

///|
/// 100/arithmetic_geometric_mean.ml:6
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// LEMMA_1
fn step_2() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc()), @real.real_pow_add()]))
  let t6 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_rmul(), @realax.real_mul_assoc(), @realax.real_add_ldistrib()]))
  let t5 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(k : Real) * ((x : Real) * pow(x, (n : Num))) == k * pow(x, n) * x"))]))
  let t4 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @analysis.real_mul_rid()]))
  let t3 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) <= (n : Num) → SUC(n) - k == SUC(n - k)")), @arith.sub_refl()]))
  let t2 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))])
  let t1 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @calc_num.arith_eq(), @arith.add_clauses()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv)), @tactics.gen_tac), @nums.induct_tac), t1), t2), t3), t4), t5), t6), t7), @calc_rat.real_arith_tac)
  lemma_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, pow(x, n + 1) - (real_of_num(n) + real_of_num(1)) * x + real_of_num(n) == pow(x - real_of_num(1), 2) * sum(op_dot_dot(1, n), (k : Num) => real_of_num(k) * pow(x, n - k))"), t8))
}

///|
let lemma_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEMMA_1")

///|
/// `LEMMA_1`
pub fn lemma_1() -> @kernel.Thm {
  lemma_1_c.get()
}

///|
/// LEMMA_2
fn step_3() -> Unit raise {
  let t13 = @simp.asm_simp_tac(@list.List([@analysis.real_le_mul(), @analysis.real_pos(), @real.real_pow_le()]))
  let t12 = @tactics.match_mp_tac(@iterate.sum_pos_le_numseg())
  let t11 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @analysis.real_le_square()]))
  let t10 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t9 = @simp.rewrite_tac(@list.List([lemma_1()]))
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t9), t10), t11), t12), t13)
  lemma_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, real_of_num(0) <= x → real_of_num(0) <= pow(x, n + 1) - (real_of_num(n) + real_of_num(1)) * x + real_of_num(n)"), t14))
}

///|
let lemma_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEMMA_2")

///|
/// `LEMMA_2`
pub fn lemma_2() -> @kernel.Thm {
  lemma_2_c.get()
}

///|
/// LEMMA_3
fn step_4() -> Unit raise {
  let t43 = @tactics.conv_tac(@calc_rat.real_field)
  let t42 = @tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) == real_of_num(0))"))
  let t41 = @simp.rewrite_tac(@list.List([@real.real_pow_add()]))
  let t40 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t39 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_pow_lt()]))
  let t38 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real)"), fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s36 = @tactics.assume_tac(x35)
    fn(x37 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s36(x37)
    }
  })
  let t34 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real) - (a : Real) + (b : Real)) == (a - b <= x)")), @real.real_pow_div()]))
  let t33 = @simp.asm_simp_tac(@list.List([@real.real_le_div()]))
  let t31 = @term_syntax.parse_term("(a : Real) / (b : Real)")
  let t32 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num)"), t31]), lemma_2()))
  let t30 = @simp.asm_simp_tac(@list.List([@real.real_pow_zero(), @arith.le_1(), @analysis.real_mul_rzero(), @real.real_pow_le()]))
  let t29 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == real_of_num(0)"))
  let t27 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(p : Num) <= (n : Num) → p <= n + 1"))]))
  let t26 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.match_mp_tac(@iterate.sum_pos_le_numseg()), @calc_rat.real_arith_tac]))
  let t25 = @tactics.match_mp_tac(@real.real_le_div())
  let t28 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@analysis.expand_tac, @list.List(["a", "b"])), @tactics.conj_tac), t25), t26), t27), @tactics.all_tac])
  let t24 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real)"), @tactics.strip_assume_tac)
  let t22 = @simp.simp_tac(@list.List([@iterate.sum_add_split(), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1")), @iterate.sum_sing_numseg()]))
  let t21 = @simp.asm_simp_tac(@list.List([@real.real_div_lmul(), @realax.real_of_num_eq(), @arith.le_1(), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num((n : Num)) + real_of_num(1) == real_of_num(0))"))]))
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
  lemma_3_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n + 1 → real_of_num(0) <= x(i)) → x(n + 1) * pow(sum(op_dot_dot(1, n), x) / real_of_num(n), n) <= pow(sum(op_dot_dot(1, n + 1), x) / (real_of_num(n) + real_of_num(1)), n + 1)"), t44))
}

///|
let lemma_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEMMA_3")

///|
/// `LEMMA_3`
pub fn lemma_3() -> @kernel.Thm {
  lemma_3_c.get()
}

///|
/// AGM
fn step_5() -> Unit raise {
  let t57 = @simp.asm_simp_tac(@list.List([@arith.le_refl(), @arith.le_1(), @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= n + 1"))]))
  let t56 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t55 = @simp.gen_rewrite_tac(fn(x52 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s53 = @equal.rand_conv(x52)
    fn(x54 : @kernel.Term) -> @kernel.Thm raise {
      s53(x54)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t50 = @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= n + 1"))
  let t51 = @simp.asm_simp_tac(@list.List([lemma_3(), @equal.gsym(@realax.real_of_num_add()), @arith.le_1(), t50]))
  let t49 = @tactics.exists_tac(@term_syntax.parse_term("(x : (Num) -> Real)((n : Num) + 1) * pow(sum(op_dot_dot(1, n), x) / real_of_num(n), n)"))
  let t48 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.add1()])), @tactics.strip_tac), t48), t49), t51), t55), t56), t57)
  let t59 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@products.product_clauses_numseg(), @calc_num.arith(), @iterate.sum_sing_numseg()])), @calc_rat.real_arith_tac), t58])
  let t47 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t46 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (Num) -> Real)"))
  let t45 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t60 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@calc_num.arith(), @products.product_clauses_numseg()]))), t45), t46), t47), t59)
  agm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n → real_of_num(0) <= a(i)) → product(op_dot_dot(1, n), a) <= pow(sum(op_dot_dot(1, n), a) / real_of_num(n), n)"), t60))
}

///|
let agm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AGM")

///|
/// `AGM`
pub fn agm() -> @kernel.Thm {
  agm_c.get()
}

///|
/// AGM_ROOT
fn step_6() -> Unit raise {
  let t68 = @simp.asm_simp_tac(@list.List([@real.real_le_div(), @analysis.real_pos(), @iterate.sum_pos_le_numseg()]))
  let t67 = @tactics.match_mp_tac(@transc.pow_root_pos())
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_eq_imp_le()), t67), t68)
  let t66 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg(), @iterate.finite_numseg()]))
  let t65 = @tactics.match_mp_tac(@products.product_pos_le())
  let t64 = @simp.asm_simp_tac(@list.List([agm(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t70 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transc.root_mono_le()), t64), t65), t66), t69])
  let t63 = @tactics.exists_tac(@term_syntax.parse_term("root(SUC((n : Num)), pow(sum(op_dot_dot(1, SUC(n)), (a : (Num) -> Real)) / real_of_num(SUC(n)), SUC(n)))"))
  let t62 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t61 = @tactics.repeat_tac(@tactics.strip_tac)
  let t71 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))), t61), t62), t63), @tactics.conj_tac), t70)
  agm_root_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : (Num) -> Real, 1 <= n && (∀ i : Num, 1 <= i && i <= n → real_of_num(0) <= a(i)) → root(n, product(op_dot_dot(1, n), a)) <= sum(op_dot_dot(1, n), a) / real_of_num(n)"), t71))
}

///|
let agm_root_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AGM_ROOT")

///|
/// `AGM_ROOT`
pub fn agm_root() -> @kernel.Thm {
  agm_root_c.get()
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
