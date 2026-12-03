// Translated from upstream Formal_ineqs/arith/float_theory.hl; edit this file directly.

///|
/// min_exp
fn step_1() -> Unit {
  min_exp_c.set(@arith_options.min_exp().val)
}

///|
let min_exp_c : @lib.Cell[Int64] = @lib.Cell::new("min_exp")

///|
/// `Float_theory.min_exp`
pub fn min_exp() -> Int64 {
  min_exp_c.get()
}

///|
/// min_exp_num_const
fn step_2() -> Unit raise {
  min_exp_num_const_c.set(@kernel.rand(@arith_nat.mk_small_numeral_array(min_exp())))
}

///|
let min_exp_num_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("min_exp_num_const")

///|
/// `Float_theory.min_exp_num_const`
pub fn min_exp_num_const() -> @kernel.Term {
  min_exp_num_const_c.get()
}

///|
/// min_exp_const
fn step_3() -> Unit raise {
  min_exp_const_c.set(@nums.mk_small_numeral(min_exp()))
}

///|
let min_exp_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("min_exp_const")

///|
/// `Float_theory.min_exp_const`
pub fn min_exp_const() -> @kernel.Term {
  min_exp_const_c.get()
}

///|
/// min_exp_def
fn step_4() -> Unit raise {
  min_exp_def_c.set(@pair.new_definition(@basics.mk_eq(@term_syntax.parse_term("(min_exp : Num)"), min_exp_const())))
}

///|
let min_exp_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("min_exp_def")

///|
/// `Float_theory.min_exp_def`
pub fn min_exp_def() -> @kernel.Thm {
  min_exp_def_c.get()
}

///|
/// float_tm
fn step_5() -> Unit raise {
  float_tm_c.set(@term_syntax.parse_term("(float_num : (Bool, Num, Num) -> Real)((s : Bool), (n : Num), (e : Num)) == (if s { -real_of_num(1) } else { real_of_num(1) }) * (real_of_num(num_exp(n, e)) / real_of_num(num_exp(1, min_exp)))"))
}

///|
let float_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("float_tm")

///|
/// `Float_theory.float_tm`
pub fn float_tm() -> @kernel.Term {
  float_tm_c.get()
}

///|
/// float
fn step_6() -> Unit raise {
  float_c.set(@pair.new_definition(float_tm()))
}

///|
let float_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float")

///|
/// `Float_theory.float`
pub fn float() -> @kernel.Thm {
  float_c.get()
}

///|
/// arith_base_def
fn step_7() -> Unit raise {
  let t1 = @nums.mk_small_numeral(@arith_num.arith_base())
  arith_base_def_c.set(@pair.new_definition(@basics.mk_eq(@term_syntax.parse_term("(arith_base : Num)"), t1)))
}

///|
let arith_base_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_base_def")

///|
/// `Float_theory.arith_base_def`
pub fn arith_base_def() -> @kernel.Thm {
  arith_base_def_c.get()
}

///|
/// arith_base_neq0
fn step_8() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([arith_base_def()])), @int.arith_tac)
  arith_base_neq0_c.set(@tactics.prove(@term_syntax.parse_term("!(arith_base == 0)"), t2))
}

///|
let arith_base_neq0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_base_neq0")

///|
/// `Float_theory.arith_base_neq0`
pub fn arith_base_neq0() -> @kernel.Thm {
  arith_base_neq0_c.get()
}

///|
/// float_alt
fn step_9() -> Unit raise {
  let t7 = @simp.simp_tac(@list.List([arith_base_neq0(), @realax.real_of_num_eq(), @real.real_div_pow2()]))
  let t6 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num((n : Num)) * (b : Real) / (c : Real) == real_of_num(n) * (b / c)"))]))
  let t4 = @equal.gsym(@calc_int.real_of_num_pow())
  let t5 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), t4, @realax.real_mul_lid()]))
  let t3 = @simp.rewrite_tac(@list.List([float(), @num_exp_theory.num_exp(), @equal.gsym(arith_base_def())]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3), t5), t6), t7)
  float_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ n : Num, ∀ e : Num, float_num(s, n, e) == (if s { -real_of_num(1) } else { real_of_num(1) }) * (real_of_num(n) * (if min_exp <= e { pow(real_of_num(arith_base), e - min_exp) } else { inv(pow(real_of_num(arith_base), min_exp - e)) }))"), t8))
}

///|
let float_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_alt")

///|
/// `Float_theory.float_alt`
pub fn float_alt() -> @kernel.Thm {
  float_alt_c.get()
}

///|
/// FLOAT_OF_NUM
fn step_10() -> Unit raise {
  let t20 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), @real.real_mul_rinv(), @realarith.real_mul_rid()]))
  let t19 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_eq(), @arith.exp_eq_0()])), @int.arith_tac), @tactics.all_tac])
  let t13 = @term_syntax.parse_term("real_of_num(0)")
  let t11 = @term_syntax.parse_term("min_exp")
  let t12 = @basics.mk_binop(@term_syntax.parse_term("EXP"), @num_exp_theory.base_const(), t11)
  let t14 = @basics.mk_eq(@kernel.mk_comb(@term_syntax.parse_term("real_of_num"), t12), t13)
  let t18 = @tactics.subgoal_then(@kernel.mk_comb(@term_syntax.parse_term("op_tilde"), t14), fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s16 = @tactics.assume_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  })
  let t10 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), @realax.real_mul_lid(), @realax.real_div()]))
  let t21 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([float(), @num_exp_theory.num_exp(), @realax.real_mul_lid()])), t10), t18), t19), t20)
  let t22 = (@term_syntax.parse_term("real_of_num((n : Num)) == float_num(false, n, min_exp)"), t21)
  float_of_num_c.set(@bool.gen_all((fn(x9 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x9.0, x9.1)
  })(t22)))
}

///|
let float_of_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_OF_NUM")

///|
/// `Float_theory.FLOAT_OF_NUM`
pub fn float_of_num() -> @kernel.Thm {
  float_of_num_c.get()
}

///|
/// FLOAT_NEG
fn step_11() -> Unit raise {
  let t23 = @tactics.then_tac(@simp.rewrite_tac(@list.List([float()])), @calc_rat.real_arith_tac)
  float_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ n : Num, ∀ e : Num, -float_num(s, n, e) == float_num(!s, n, e)"), t23))
}

///|
let float_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_NEG")

///|
/// `Float_theory.FLOAT_NEG`
pub fn float_neg() -> @kernel.Thm {
  float_neg_c.get()
}

///|
/// FLOAT_NEG_F
fn step_12() -> Unit raise {
  let t26 = @term_syntax.parse_term("true")
  let t24 = @simp.rewrite_rule(@list.List([]))
  float_neg_f_c.set((fn(x25 : @kernel.Thm) -> @kernel.Thm raise {
    @equal.gsym(t24(x25))
  })(((x27 : @kernel.Thm) => @bool.spec(t26, x27))(float_neg())))
}

///|
let float_neg_f_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_NEG_F")

///|
/// `Float_theory.FLOAT_NEG_F`
pub fn float_neg_f() -> @kernel.Thm {
  float_neg_f_c.get()
}

///|
/// FLOAT_NEG_T
fn step_13() -> Unit raise {
  let t30 = @term_syntax.parse_term("false")
  let t28 = @simp.rewrite_rule(@list.List([]))
  float_neg_t_c.set((fn(x29 : @kernel.Thm) -> @kernel.Thm raise {
    @equal.gsym(t28(x29))
  })(((x31 : @kernel.Thm) => @bool.spec(t30, x31))(float_neg())))
}

///|
let float_neg_t_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_NEG_T")

///|
/// `Float_theory.FLOAT_NEG_T`
pub fn float_neg_t() -> @kernel.Thm {
  float_neg_t_c.get()
}

///|
/// FLOAT_F_POS
fn step_14() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([@realarith.real_pos(), @real.real_le_inv_eq()]))
  let t33 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t32 = @simp.rewrite_tac(@list.List([float(), @realax.real_mul_lid(), @realax.real_div()]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t32), t33), t34)
  float_f_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e : Num, real_of_num(0) <= float_num(false, n, e)"), t35))
}

///|
let float_f_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_POS")

///|
/// `Float_theory.FLOAT_F_POS`
pub fn float_f_pos() -> @kernel.Thm {
  float_f_pos_c.get()
}

///|
/// FLOAT_T_NEG
fn step_15() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@realarith.real_pos(), @real.real_le_inv_eq()]))
  let t38 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t37 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) * ((a : Real) * (b : Real)) <= real_of_num(0)) == (real_of_num(0) <= a * b)"))]))
  let t36 = @simp.rewrite_tac(@list.List([float(), @realax.real_div()]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t36), t37), t38), t39)
  float_t_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e : Num, float_num(true, n, e) <= real_of_num(0)"), t40))
}

///|
let float_t_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_NEG")

///|
/// `Float_theory.FLOAT_T_NEG`
pub fn float_t_neg() -> @kernel.Thm {
  float_t_neg_c.get()
}

///|
/// FLOAT_EQ_0
fn step_16() -> Unit raise {
  let t49 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_eq(), @num_exp_theory.num_exp_eq_0()]))
  let t50 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.disj2_tac), @tactics.disj1_tac), t49)
  let t46 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_inv_eq_0(), @realax.real_of_num_eq(), @num_exp_theory.num_exp_eq_0()])), @int.arith_tac)
  let t47 = @simp.rewrite_tac(@list.List([@realax.real_of_num_eq(), @num_exp_theory.num_exp_eq_0()]))
  let t48 = @list.List([@tactics.then_tac(@class.cond_cases_tac, @calc_rat.real_arith_tac), t47, t46])
  let t51 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s44 = @tactics.mp_tac(x43)
    fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s44(x45)
    }
  })), t48), t50])
  let t42 = @simp.rewrite_tac(@list.List([@realarith.real_entire()]))
  let t41 = @simp.rewrite_tac(@list.List([float(), @realax.real_div()]))
  let t52 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t41), t42), @tactics.eq_tac), t51)
  float_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ n : Num, ∀ e : Num, (float_num(s, n, e) == real_of_num(0)) == (n == 0)"), t52))
}

///|
let float_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_EQ_0")

///|
/// `Float_theory.FLOAT_EQ_0`
pub fn float_eq_0() -> @kernel.Thm {
  float_eq_0_c.get()
}

///|
/// FLOAT_F_bound
fn step_17() -> Unit raise {
  let t55 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le(), @real.real_le_inv_eq(), @realarith.real_pos()]))
  let t54 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.rewrite_tac(@list.List([float(), @realax.real_mul_lid(), @realax.real_div()]))), t54), t55)
  let t57 = (@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) <= num_exp((n2 : Num), (e2 : Num)) → float_num(false, n1, e1) <= float_num(false, n2, e2)"), t56)
  float_f_bound_c.set(@bool.gen_all((fn(x53 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x53.0, x53.1)
  })(t57)))
}

///|
let float_f_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_bound")

///|
/// `Float_theory.FLOAT_F_bound`
pub fn float_f_bound() -> @kernel.Thm {
  float_f_bound_c.get()
}

///|
/// FLOAT_T_bound
fn step_18() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([float_neg_t(), @calc_int.real_le_neg2(), float_f_bound()]))
  let t60 = (@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) <= num_exp((n2 : Num), (e2 : Num)) → float_num(true, n2, e2) <= float_num(true, n1, e1)"), t59)
  float_t_bound_c.set(@bool.gen_all((fn(x58 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x58.0, x58.1)
  })(t60)))
}

///|
let float_t_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_bound")

///|
/// `Float_theory.FLOAT_T_bound`
pub fn float_t_bound() -> @kernel.Thm {
  float_t_bound_c.get()
}

///|
/// FLOAT_INTERVAL_FT_IMP_0
fn step_19() -> Unit raise {
  let t64 = @simp.asm_rewrite_tac(@list.List([float_f_pos()]))
  let t65 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("float_num(false, (n1 : Num), (e1 : Num))")), t64)
  let t63 = @simp.asm_rewrite_tac(@list.List([float_t_neg()]))
  let t66 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("float_num(true, (n2 : Num), (e2 : Num))")), t63), t65])
  let t62 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t61 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t67 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t61), @tactics.conj_tac), t62), t66)
  float_interval_ft_imp_0_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → x == real_of_num(0)"), t67))
}

///|
let float_interval_ft_imp_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_FT_IMP_0")

///|
/// `Float_theory.FLOAT_INTERVAL_FT_IMP_0`
pub fn float_interval_ft_imp_0() -> @kernel.Thm {
  float_interval_ft_imp_0_c.get()
}

///|
/// FLOAT_0
fn step_20() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([float_eq_0()]))
  float_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ e : Num, float_num(s, 0, e) == real_of_num(0)"), t68))
}

///|
let float_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_0")

///|
/// `Float_theory.FLOAT_0`
pub fn float_0() -> @kernel.Thm {
  float_0_c.get()
}

///|
/// FLOAT_ABS
fn step_21() -> Unit raise {
  let t69 = @simp.rewrite_tac(@list.List([float_neg_t(), @calc_int.real_abs_neg(), @real.real_abs_refl(), float_f_pos()]))
  let t70 = @tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(s : Bool)")), t69)
  float_abs_c.set(@tactics.prove(@term_syntax.parse_term("abs(float_num((s : Bool), (n : Num), (e : Num))) == float_num(false, n, e)"), t70))
}

///|
let float_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ABS")

///|
/// `Float_theory.FLOAT_ABS`
pub fn float_abs() -> @kernel.Thm {
  float_abs_c.get()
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
}
