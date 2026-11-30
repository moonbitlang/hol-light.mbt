// Translated from upstream Formal_ineqs/arith/float_pow.hl; edit this file directly.

///|
/// Formal_ineqs/arith/float_pow.hl:34
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// RULE
fn step_2() -> Unit raise {
  let t2 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def(), @equal.gsym(@theorems.imp_imp())]))
  rule_c.set(fn(x4 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(@arith_nat.numerals_to_num(x1))
      })(t2(x3))
    })(@bool.spec_all(x4))
  })
}

///|
let rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("RULE")

///|
/// `RULE`
pub fn rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (rule_c.get())(x)
}

///|
/// `float_eq`
pub fn float_eq(x5 : Int64) -> @kernel.Thm raise {
  let n = x5
  @equal.sym(@arith_float.float_to_num_conv(@arith_float.mk_float(n)(0L)))
}

///|
/// th_rule
fn step_3() -> Unit raise {
  let t6 = @simp.pure_rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def(), @equal.gsym(@theorems.imp_imp())]))
  th_rule_c.set(fn(x8 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x7 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t6(x7))
    })(@bool.spec_all(x8))
  })
}

///|
let th_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("th_rule")

///|
/// `th_rule`
pub fn th_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (th_rule_c.get())(x)
}

///|
/// `eval_suc`
pub fn eval_suc(x9 : @kernel.Term) -> @kernel.Thm raise {
  let i_tm = x9
  @calc_num.num_suc_conv(@kernel.mk_comb(@misc_vars.suc_op_num(), i_tm))
}

///|
/// eval_eq0
fn step_4() -> Unit raise {
  let eq_const = @term_syntax.parse_term("(op_eq : (Num, Num) -> Bool)")
  let zero_const = @term_syntax.parse_term("0")
  eval_eq0_c.set(fn(x10 : @kernel.Term) -> @kernel.Thm raise {
    let i_tm = x10
    @calc_num.num_eq_conv(@kernel.mk_comb(@kernel.mk_comb(eq_const, i_tm), zero_const))
  })
}

///|
let eval_eq0_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("eval_eq0")

///|
/// `eval_eq0`
pub fn eval_eq0(x : @kernel.Term) -> @kernel.Thm raise {
  (eval_eq0_c.get())(x)
}

///|
/// eval_even
fn step_5() -> Unit raise {
  let t11 = @simp.rewrite_tac(@list.List([@calc_num.arith_even()]))
  let b0_th = @tactics.prove(@term_syntax.parse_term("EVEN(NUMERAL(BIT0((n : Num)))) == true"), t11)
  let t12 = @simp.rewrite_tac(@list.List([@calc_num.arith_even()]))
  let b1_th = @tactics.prove(@term_syntax.parse_term("EVEN(NUMERAL(BIT1((n : Num)))) == false"), t12)
  let t13 = @simp.rewrite_tac(@list.List([@calc_num.arith_even()]))
  let z_th = @tactics.prove(@term_syntax.parse_term("EVEN(0) == true"), t13)
  eval_even_c.set(fn(x14 : @kernel.Term) -> @kernel.Thm raise {
    let i_tm = x14
    let m_tm = @kernel.rand(i_tm)
    if (m_tm == @misc_vars.zero_const()) {
      z_th
    } else {
      let (b_tm, n_tm) = @kernel.dest_comb(m_tm)
      if (@kernel.dest_const(b_tm).0 == "BIT0") {
        @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), b0_th)
      } else {
        @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), b1_th)
      }
    }
  })
}

///|
let eval_even_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("eval_even")

///|
/// `eval_even`
pub fn eval_even(x : @kernel.Term) -> @kernel.Thm raise {
  (eval_even_c.get())(x)
}

///|
/// eval_mul2
fn step_6() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (a : Num) == a + a")), @arith.bit0(), @nums.numeral()]))
  let mul2_th = @tactics.prove(@term_syntax.parse_term("2 * NUMERAL((n : Num)) == NUMERAL(BIT0(n))"), t15)
  eval_mul2_c.set(fn(x16 : @kernel.Term) -> @kernel.Thm raise {
    let i_tm = x16
    let n_tm = @kernel.rand(i_tm)
    @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), mul2_th)
  })
}

///|
let eval_mul2_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("eval_mul2")

///|
/// `eval_mul2`
pub fn eval_mul2(x : @kernel.Term) -> @kernel.Thm raise {
  (eval_mul2_c.get())(x)
}

///|
/// float_pow_pos_suc_hi_th
fn step_7() -> Unit raise {
  let t27 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t26 = @tactics.match_mp_tac(@real.real_pow_le())
  let t25 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @realax.real_le_refl()]))
  let t24 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t23 = @simp.asm_rewrite_tac(@list.List([]))
  let t22 = @tactics.exists_tac(@term_syntax.parse_term("float_num(false, (n : Num), (e : Num)) * (t : Real)"))
  let t21 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t20 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x18
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })), t20), t21), t22), t23), t24), t25), t26), t27)
  let t29 = (@term_syntax.parse_term("pow(float_num(false, (n : Num), (e : Num)), (j : Num)) <= (t : Real) && float_num(false, n, e) * t <= (hi : Real) && SUC(j) == (i : Num) → pow(float_num(false, n, e), i) <= hi"), t28)
  float_pow_pos_suc_hi_th_c.set(th_rule((fn(x17 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x17.0, x17.1)
  })(t29)))
}

///|
let float_pow_pos_suc_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_pos_suc_hi_th")

///|
/// `float_pow_pos_suc_hi_th` (not in the signature of its module)
pub fn float_pow_pos_suc_hi_th() -> @kernel.Thm {
  float_pow_pos_suc_hi_th_c.get()
}

///|
/// float_pow_pos_double_hi_th
fn step_8() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t40 = @tactics.match_mp_tac(@real.real_pow_le())
  let t39 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @realax.real_le_refl()]))
  let t38 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t37 = @simp.asm_rewrite_tac(@list.List([]))
  let t36 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) * t"))
  let t35 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t34 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), @realarith.real_pow_2()]))
  let t33 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x31
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })), t33), t34), t35), t36), t37), t38), t39), t40), t41)
  let t43 = (@term_syntax.parse_term("pow(float_num(false, (n : Num), (e : Num)), (j : Num)) <= (t : Real) && t * t <= (hi : Real) && 2 * j == (i : Num) → pow(float_num(false, n, e), i) <= hi"), t42)
  float_pow_pos_double_hi_th_c.set(th_rule((fn(x30 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x30.0, x30.1)
  })(t43)))
}

///|
let float_pow_pos_double_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_pos_double_hi_th")

///|
/// `float_pow_pos_double_hi_th` (not in the signature of its module)
pub fn float_pow_pos_double_hi_th() -> @kernel.Thm {
  float_pow_pos_double_hi_th_c.get()
}

///|
/// float_pow0_hi
fn step_9() -> Unit raise {
  let t45 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_le_refl()]))
  let t46 = (@term_syntax.parse_term("pow((x : Real), 0) <= real_of_num(1)"), t45)
  let t47 = @simp.rewrite_rule(@list.List([float_eq(1L)]))
  float_pow0_hi_c.set(t47((fn(x44 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x44.0, x44.1)
  })(t46)))
}

///|
let float_pow0_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow0_hi")

///|
/// `float_pow0_hi` (not in the signature of its module)
pub fn float_pow0_hi() -> @kernel.Thm {
  float_pow0_hi_c.get()
}

///|
/// float_pow1_hi
fn step_10() -> Unit raise {
  let t49 = @simp.rewrite_tac(@list.List([@real.real_pow_1(), @realax.real_le_refl()]))
  let t50 = (@term_syntax.parse_term("pow((x : Real), 1) <= x"), t49)
  float_pow1_hi_c.set(th_rule((fn(x48 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x48.0, x48.1)
  })(t50)))
}

///|
let float_pow1_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow1_hi")

///|
/// `float_pow1_hi` (not in the signature of its module)
pub fn float_pow1_hi() -> @kernel.Thm {
  float_pow1_hi_c.get()
}

///|
/// float_pow2_hi
fn step_11() -> Unit raise {
  let t52 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t53 = (@term_syntax.parse_term("(x : Real) * x <= (hi : Real) → pow(x, 2) <= hi"), t52)
  float_pow2_hi_c.set(th_rule((fn(x51 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x51.0, x51.1)
  })(t53)))
}

///|
let float_pow2_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow2_hi")

///|
/// `float_pow2_hi` (not in the signature of its module)
pub fn float_pow2_hi() -> @kernel.Thm {
  float_pow2_hi_c.get()
}

///|
/// float_pow_pos_suc_lo_th
fn step_12() -> Unit raise {
  let t62 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @realax.real_le_refl()]))
  let t61 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t60 = @simp.asm_rewrite_tac(@list.List([]))
  let t59 = @tactics.exists_tac(@term_syntax.parse_term("float_num(false, (n : Num), (e : Num)) * float_num(false, (n1 : Num), (e1 : Num))"))
  let t58 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t57 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x55
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })), t57), t58), t59), t60), t61), t62)
  let t64 = (@term_syntax.parse_term("float_num(false, (n1 : Num), (e1 : Num)) <= pow(float_num(false, (n : Num), (e : Num)), (j : Num)) && (lo : Real) <= float_num(false, n, e) * float_num(false, n1, e1) && SUC(j) == (i : Num) → lo <= pow(float_num(false, n, e), i)"), t63)
  float_pow_pos_suc_lo_th_c.set(th_rule((fn(x54 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x54.0, x54.1)
  })(t64)))
}

///|
let float_pow_pos_suc_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_pos_suc_lo_th")

///|
/// `float_pow_pos_suc_lo_th` (not in the signature of its module)
pub fn float_pow_pos_suc_lo_th() -> @kernel.Thm {
  float_pow_pos_suc_lo_th_c.get()
}

///|
/// float_pow_pos_double_lo_th
fn step_13() -> Unit raise {
  let t74 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @realax.real_le_refl()]))
  let t73 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t72 = @simp.asm_rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t71 = @tactics.exists_tac(@term_syntax.parse_term("pow(float_num(false, (n1 : Num), (e1 : Num)), 2)"))
  let t70 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t69 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t68 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x66
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })), t68), t69), t70), t71), t72), t73), t74)
  let t76 = (@term_syntax.parse_term("float_num(false, (n1 : Num), (e1 : Num)) <= pow((x : Real), (j : Num)) && (lo : Real) <= float_num(false, n1, e1) * float_num(false, n1, e1) && 2 * j == (i : Num) → lo <= pow(x, i)"), t75)
  float_pow_pos_double_lo_th_c.set(th_rule((fn(x65 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x65.0, x65.1)
  })(t76)))
}

///|
let float_pow_pos_double_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_pos_double_lo_th")

///|
/// `float_pow_pos_double_lo_th` (not in the signature of its module)
pub fn float_pow_pos_double_lo_th() -> @kernel.Thm {
  float_pow_pos_double_lo_th_c.get()
}

///|
/// float_pow0_lo
fn step_14() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_le_refl()]))
  let t81 = (@term_syntax.parse_term("real_of_num(1) <= pow((x : Real), 0)"), t80)
  let t77 = @simp.rewrite_rule(@list.List([float_eq(1L)]))
  float_pow0_lo_c.set((fn(x78 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t77(x78))
  })((fn(x79 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x79.0, x79.1)
  })(t81)))
}

///|
let float_pow0_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow0_lo")

///|
/// `float_pow0_lo` (not in the signature of its module)
pub fn float_pow0_lo() -> @kernel.Thm {
  float_pow0_lo_c.get()
}

///|
/// float_pow1_lo
fn step_15() -> Unit raise {
  let t83 = @simp.rewrite_tac(@list.List([@real.real_pow_1(), @realax.real_le_refl()]))
  let t84 = (@term_syntax.parse_term("(x : Real) <= pow(x, 1)"), t83)
  float_pow1_lo_c.set(th_rule((fn(x82 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x82.0, x82.1)
  })(t84)))
}

///|
let float_pow1_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow1_lo")

///|
/// `float_pow1_lo` (not in the signature of its module)
pub fn float_pow1_lo() -> @kernel.Thm {
  float_pow1_lo_c.get()
}

///|
/// float_pow2_lo
fn step_16() -> Unit raise {
  let t86 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t87 = (@term_syntax.parse_term("(lo : Real) <= (x : Real) * x → lo <= pow(x, 2)"), t86)
  float_pow2_lo_c.set(th_rule((fn(x85 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x85.0, x85.1)
  })(t87)))
}

///|
let float_pow2_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow2_lo")

///|
/// `float_pow2_lo` (not in the signature of its module)
pub fn float_pow2_lo() -> @kernel.Thm {
  float_pow2_lo_c.get()
}

///|
/// float_pow_neg_even_hi_th
fn step_17() -> Unit raise {
  let t93 = @simp.asm_rewrite_tac(@list.List([]))
  let t92 = @list.List([@simp.asm_rewrite_tac(@list.List([@real.real_pow_eq_eq(), @float_theory.float_abs()])), @tactics.all_tac])
  let t94 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@term_syntax.parse_term("pow(float_num(true, (n : Num), (e : Num)), (i : Num)) == pow(float_num(false, n, e), i)"), fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s90 = @tactics.assume_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  })), t92), t93)
  let t95 = (@term_syntax.parse_term("EVEN((i : Num)) == true && pow(float_num(false, (n : Num), (e : Num)), i) <= (hi : Real) → pow(float_num(true, n, e), i) <= hi"), t94)
  float_pow_neg_even_hi_th_c.set(th_rule((fn(x88 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x88.0, x88.1)
  })(t95)))
}

///|
let float_pow_neg_even_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_neg_even_hi_th")

///|
/// `float_pow_neg_even_hi_th` (not in the signature of its module)
pub fn float_pow_neg_even_hi_th() -> @kernel.Thm {
  float_pow_neg_even_hi_th_c.get()
}

///|
/// float_pow_neg_even_lo_th
fn step_18() -> Unit raise {
  let t101 = @simp.asm_rewrite_tac(@list.List([]))
  let t100 = @list.List([@simp.asm_rewrite_tac(@list.List([@real.real_pow_eq_eq(), @float_theory.float_abs()])), @tactics.all_tac])
  let t102 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@term_syntax.parse_term("pow(float_num(true, (n : Num), (e : Num)), (i : Num)) == pow(float_num(false, n, e), i)"), fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s98 = @tactics.assume_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  })), t100), t101)
  let t103 = (@term_syntax.parse_term("EVEN((i : Num)) == true && (lo : Real) <= pow(float_num(false, (n : Num), (e : Num)), i) → lo <= pow(float_num(true, n, e), i)"), t102)
  float_pow_neg_even_lo_th_c.set(th_rule((fn(x96 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x96.0, x96.1)
  })(t103)))
}

///|
let float_pow_neg_even_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_neg_even_lo_th")

///|
/// `float_pow_neg_even_lo_th` (not in the signature of its module)
pub fn float_pow_neg_even_lo_th() -> @kernel.Thm {
  float_pow_neg_even_lo_th_c.get()
}

///|
/// float_pow_neg_odd_hi_th
fn step_19() -> Unit raise {
  let t109 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @calc_int.real_le_neg2()]))
  let t108 = @tactics.repeat_tac(@tactics.strip_tac)
  let t107 = @simp.simp_tac(@list.List([]))
  let t105 = @term_syntax.parse_term("false")
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x106 : @kernel.Thm) => @bool.spec(t105, x106))(@float_theory.float_neg()))), t107), t108), t109)
  let t111 = (@term_syntax.parse_term("EVEN((i : Num)) == false && float_num(false, (n1 : Num), (e1 : Num)) <= pow(float_num(false, (n : Num), (e : Num)), i) → pow(float_num(true, n, e), i) <= float_num(true, n1, e1)"), t110)
  float_pow_neg_odd_hi_th_c.set(th_rule((fn(x104 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x104.0, x104.1)
  })(t111)))
}

///|
let float_pow_neg_odd_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_neg_odd_hi_th")

///|
/// `float_pow_neg_odd_hi_th` (not in the signature of its module)
pub fn float_pow_neg_odd_hi_th() -> @kernel.Thm {
  float_pow_neg_odd_hi_th_c.get()
}

///|
/// float_pow_neg_odd_lo_th
fn step_20() -> Unit raise {
  let t117 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @calc_int.real_le_neg2()]))
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @simp.simp_tac(@list.List([]))
  let t113 = @term_syntax.parse_term("false")
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x114 : @kernel.Thm) => @bool.spec(t113, x114))(@float_theory.float_neg()))), t115), t116), t117)
  let t119 = (@term_syntax.parse_term("EVEN((i : Num)) == false && pow(float_num(false, (n : Num), (e : Num)), i) <= float_num(false, (n1 : Num), (e1 : Num)) → float_num(true, n1, e1) <= pow(float_num(true, n, e), i)"), t118)
  float_pow_neg_odd_lo_th_c.set(th_rule((fn(x112 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x112.0, x112.1)
  })(t119)))
}

///|
let float_pow_neg_odd_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_pow_neg_odd_lo_th")

///|
/// `float_pow_neg_odd_lo_th` (not in the signature of its module)
pub fn float_pow_neg_odd_lo_th() -> @kernel.Thm {
  float_pow_neg_odd_lo_th_c.get()
}

///|
/// `float_pow_pos_suc_hi`
pub fn float_pow_pos_suc_hi(x120 : Int64, x121 : @kernel.Term, x122 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x120
  let x_tm = x121
  let t_th = x122
  let (_, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  let (ltm, t_tm) = @kernel.dest_comb(@kernel.concl(t_th))
  let j_tm = @kernel.rand(@kernel.rand(ltm))
  let suc_j = eval_suc(j_tm)
  let i_tm = @kernel.rand(@kernel.concl(suc_j))
  let mul_hi = @arith_float.float_mul_hi_v1(pp)(x_tm)(t_tm)
  let hi_tm = @kernel.rand(@kernel.concl(mul_hi))
  let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (j_tm, @misc_vars.j_var_num()), (t_tm, @misc_vars.t_var_real()), (hi_tm, @misc_vars.hi_var_real()), (i_tm, @misc_vars.i_var_num())]), float_pow_pos_suc_hi_th())
  @misc_functions.my_prove_hyp(t_th, @misc_functions.my_prove_hyp(mul_hi, @misc_functions.my_prove_hyp(suc_j, th0)))
}

///|
/// `float_pow_pos_suc_lo`
pub fn float_pow_pos_suc_lo(x123 : Int64, x124 : @kernel.Term, x125 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x123
  let x_tm = x124
  let t_th = x125
  let (_, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(t_th))
  let t_tm = @kernel.rand(ltm)
  let j_tm = @kernel.rand(rtm)
  let (_, n1_tm, e1_tm) = @arith_float.dest_float(t_tm)
  let suc_j = eval_suc(j_tm)
  let i_tm = @kernel.rand(@kernel.concl(suc_j))
  let mul_lo = @arith_float.float_mul_lo_v1(pp)(x_tm)(t_tm)
  let lo_tm = @equal.lhand(@kernel.concl(mul_lo))
  let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (j_tm, @misc_vars.j_var_num()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (lo_tm, @misc_vars.lo_var_real()), (i_tm, @misc_vars.i_var_num())]), float_pow_pos_suc_lo_th())
  @misc_functions.my_prove_hyp(t_th, @misc_functions.my_prove_hyp(mul_lo, @misc_functions.my_prove_hyp(suc_j, th0)))
}

///|
/// `float_pow_pos_double_hi`
pub fn float_pow_pos_double_hi(x126 : Int64, x127 : @kernel.Term, x128 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x126
  let x_tm = x127
  let t_th = x128
  let (_, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  let (ltm, t_tm) = @kernel.dest_comb(@kernel.concl(t_th))
  let j_tm = @kernel.rand(@kernel.rand(ltm))
  let double_j = eval_mul2(j_tm)
  let i_tm = @kernel.rand(@kernel.concl(double_j))
  let mul_hi = @arith_float.float_mul_hi_v1(pp)(t_tm)(t_tm)
  let hi_tm = @kernel.rand(@kernel.concl(mul_hi))
  let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (j_tm, @misc_vars.j_var_num()), (t_tm, @misc_vars.t_var_real()), (hi_tm, @misc_vars.hi_var_real()), (i_tm, @misc_vars.i_var_num())]), float_pow_pos_double_hi_th())
  @misc_functions.my_prove_hyp(t_th, @misc_functions.my_prove_hyp(mul_hi, @misc_functions.my_prove_hyp(double_j, th0)))
}

///|
/// `float_pow_pos_double_lo`
pub fn float_pow_pos_double_lo(x129 : Int64, x130 : @kernel.Term, x131 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x129
  let x_tm = x130
  let t_th = x131
  let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(t_th))
  let t_tm = @kernel.rand(ltm)
  let j_tm = @kernel.rand(rtm)
  let (_, n1_tm, e1_tm) = @arith_float.dest_float(t_tm)
  let double_j = eval_mul2(j_tm)
  let i_tm = @kernel.rand(@kernel.concl(double_j))
  let mul_lo = @arith_float.float_mul_lo_v1(pp)(t_tm)(t_tm)
  let lo_tm = @equal.lhand(@kernel.concl(mul_lo))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (j_tm, @misc_vars.j_var_num()), (lo_tm, @misc_vars.lo_var_real()), (i_tm, @misc_vars.i_var_num())]), float_pow_pos_double_lo_th())
  @misc_functions.my_prove_hyp(t_th, @misc_functions.my_prove_hyp(mul_lo, @misc_functions.my_prove_hyp(double_j, th0)))
}

///|
/// `float_pow_pos_hi`
pub fn float_pow_pos_hi(x132 : Int64, x133 : @kernel.Term, x134 : Int64) -> @kernel.Thm raise {
  let pp = x132
  let x_tm = x133
  let n = x134
  fn pow(x135 : Int64) -> @kernel.Thm raise {
    let n_1 = x135
    match n_1 {
      0L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow0_hi())
      1L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow1_hi())
      2L => {
        let mul_hi = @arith_float.float_mul_hi_v1(pp)(x_tm)(x_tm)
        let hi_tm = @kernel.rand(@kernel.concl(mul_hi))
        let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (hi_tm, @misc_vars.hi_var_real())]), float_pow2_hi())
        @misc_functions.my_prove_hyp(mul_hi, th0)
      }
      _ => {
        let _ = if (n_1 > 2L) {
          ()
        } else {
          raise @lib.AssertFailure("tscript.ml:237:11")
        }
        if ((n_1 & 1L) == 0L) {
          let t_th = pow(@lib.lsr_int64(n_1, 1L))
          float_pow_pos_double_hi(pp, x_tm, t_th)
        } else {
          let t_th_1 = pow((n_1 - 1L))
          float_pow_pos_suc_hi(pp, x_tm, t_th_1)
        }
      }
    }
  }
  pow(n)
}

///|
/// `float_pow_pos_lo`
pub fn float_pow_pos_lo(x136 : Int64, x137 : @kernel.Term, x138 : Int64) -> @kernel.Thm raise {
  let pp = x136
  let x_tm = x137
  let n = x138
  fn pow(x139 : Int64) -> @kernel.Thm raise {
    let n_1 = x139
    match n_1 {
      0L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow0_lo())
      1L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow1_lo())
      2L => {
        let mul_lo = @arith_float.float_mul_lo_v1(pp)(x_tm)(x_tm)
        let lo_tm = @equal.lhand(@kernel.concl(mul_lo))
        let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real())]), float_pow2_lo())
        @misc_functions.my_prove_hyp(mul_lo, th0)
      }
      _ => {
        let _ = if (n_1 > 2L) {
          ()
        } else {
          raise @lib.AssertFailure("tscript.ml:260:11")
        }
        if ((n_1 & 1L) == 0L) {
          let t_th = pow(@lib.lsr_int64(n_1, 1L))
          float_pow_pos_double_lo(pp, x_tm, t_th)
        } else {
          let t_th_1 = pow((n_1 - 1L))
          float_pow_pos_suc_lo(pp, x_tm, t_th_1)
        }
      }
    }
  }
  pow(n)
}

///|
/// `float_pow_hi`
pub fn float_pow_hi(x140 : Int64, x141 : Int64, x142 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x140
  let n = x141
  let x_tm = x142
  match n {
    0L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow0_hi())
    1L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow1_hi())
    2L => {
      let mul_hi = @arith_float.float_mul_hi_v1(pp)(x_tm)(x_tm)
      let hi_tm = @kernel.rand(@kernel.concl(mul_hi))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (hi_tm, @misc_vars.hi_var_real())]), float_pow2_hi())
      @misc_functions.my_prove_hyp(mul_hi, th0)
    }
    _ => {
      let (s, xn_tm, e_tm) = @arith_float.dest_float(x_tm)
      if (s == "F") {
        float_pow_pos_hi(pp, x_tm, n)
      } else {
        let x_pos = @arith_float.make_float("F")(xn_tm)(e_tm)
        if ((n & 1L) == 0L) {
          let hi_th = float_pow_pos_hi(pp, x_pos, n)
          let (ltm, hi_tm_1) = @kernel.dest_comb(@kernel.concl(hi_th))
          let n_tm = @kernel.rand(@kernel.rand(ltm))
          let n_even = eval_even(n_tm)
          let th0_1 = @kernel.inst_rule(@list.List([(xn_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (n_tm, @misc_vars.i_var_num()), (hi_tm_1, @misc_vars.hi_var_real())]), float_pow_neg_even_hi_th())
          @misc_functions.my_prove_hyp(n_even, @misc_functions.my_prove_hyp(hi_th, th0_1))
        } else {
          let lo_th = float_pow_pos_lo(pp, x_pos, n)
          let (ltm_1, rtm) = @kernel.dest_comb(@kernel.concl(lo_th))
          let lo_tm = @kernel.rand(ltm_1)
          let n_tm_1 = @kernel.rand(rtm)
          let (_, n1_tm, e1_tm) = @arith_float.dest_float(lo_tm)
          let n_even_1 = eval_even(n_tm_1)
          let th0_2 = @kernel.inst_rule(@list.List([(xn_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (n_tm_1, @misc_vars.i_var_num()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num())]), float_pow_neg_odd_hi_th())
          @misc_functions.my_prove_hyp(n_even_1, @misc_functions.my_prove_hyp(lo_th, th0_2))
        }
      }
    }
  }
}

///|
/// `float_pow_lo`
pub fn float_pow_lo(x143 : Int64, x144 : Int64, x145 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x143
  let n = x144
  let x_tm = x145
  match n {
    0L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow0_lo())
    1L => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), float_pow1_lo())
    2L => {
      let mul_lo = @arith_float.float_mul_lo_v1(pp)(x_tm)(x_tm)
      let lo_tm = @equal.lhand(@kernel.concl(mul_lo))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real())]), float_pow2_lo())
      @misc_functions.my_prove_hyp(mul_lo, th0)
    }
    _ => {
      let (s, xn_tm, e_tm) = @arith_float.dest_float(x_tm)
      if (s == "F") {
        float_pow_pos_lo(pp, x_tm, n)
      } else {
        let x_pos = @arith_float.make_float("F")(xn_tm)(e_tm)
        if ((n & 1L) == 0L) {
          let lo_th = float_pow_pos_lo(pp, x_pos, n)
          let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(lo_th))
          let lo_tm_1 = @kernel.rand(ltm)
          let n_tm = @kernel.rand(rtm)
          let n_even = eval_even(n_tm)
          let th0_1 = @kernel.inst_rule(@list.List([(xn_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (n_tm, @misc_vars.i_var_num()), (lo_tm_1, @misc_vars.lo_var_real())]), float_pow_neg_even_lo_th())
          @misc_functions.my_prove_hyp(n_even, @misc_functions.my_prove_hyp(lo_th, th0_1))
        } else {
          let hi_th = float_pow_pos_hi(pp, x_pos, n)
          let (ltm_1, hi_tm) = @kernel.dest_comb(@kernel.concl(hi_th))
          let n_tm_1 = @kernel.rand(@kernel.rand(ltm_1))
          let (_, n1_tm, e1_tm) = @arith_float.dest_float(hi_tm)
          let n_even_1 = eval_even(n_tm_1)
          let th0_2 = @kernel.inst_rule(@list.List([(xn_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (n_tm_1, @misc_vars.i_var_num()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num())]), float_pow_neg_odd_lo_th())
          @misc_functions.my_prove_hyp(n_even_1, @misc_functions.my_prove_hyp(hi_th, th0_2))
        }
      }
    }
  }
}

///|
/// float_interval_pow0
fn step_21() -> Unit raise {
  let t149 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @interval_arith.interval_arith(), @realax.real_le_refl()]))
  let t150 = (@term_syntax.parse_term("interval_arith(pow((x : Real), 0), (real_of_num(1), real_of_num(1)))"), t149)
  let t146 = @simp.pure_rewrite_rule(@list.List([float_eq(1L)]))
  float_interval_pow0_c.set((fn(x147 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t146(x147))
  })((fn(x148 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x148.0, x148.1)
  })(t150)))
}

///|
let float_interval_pow0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow0")

///|
/// `float_interval_pow0` (not in the signature of its module)
pub fn float_interval_pow0() -> @kernel.Thm {
  float_interval_pow0_c.get()
}

///|
/// float_interval_pow1
fn step_22() -> Unit raise {
  let t152 = @simp.rewrite_tac(@list.List([@real.real_pow_1(), @interval_arith.interval_arith()]))
  let t153 = (@term_syntax.parse_term("interval_arith((x : Real), ((lo : Real), (hi : Real))) → interval_arith(pow(x, 1), (lo, hi))"), t152)
  float_interval_pow1_c.set(th_rule((fn(x151 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x151.0, x151.1)
  })(t153)))
}

///|
let float_interval_pow1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow1")

///|
/// `float_interval_pow1` (not in the signature of its module)
pub fn float_interval_pow1() -> @kernel.Thm {
  float_interval_pow1_c.get()
}

///|
/// float_interval_pow_ft
fn step_23() -> Unit raise {
  let t162 = @simp.asm_rewrite_tac(@list.List([@real.real_pow_zero(), @interval_arith.interval_arith(), @realax.real_le_refl()]))
  let t160 = @drule.match_mp(@float_theory.float_interval_ft_imp_0())
  let t163 = @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s158 = @tactics.assume_tac(x157)
      fn(x159 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s158(x159)
      }
    })(t160(x161))
  })), t162)
  let t164 = (@term_syntax.parse_term("((n : Num) == 0) == false && interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → interval_arith(pow(x, n), (real_of_num(0), real_of_num(0)))"), t163)
  let t154 = @simp.pure_rewrite_rule(@list.List([float_eq(0L)]))
  float_interval_pow_ft_c.set((fn(x155 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t154(x155))
  })((fn(x156 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x156.0, x156.1)
  })(t164)))
}

///|
let float_interval_pow_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow_ft")

///|
/// `float_interval_pow_ft` (not in the signature of its module)
pub fn float_interval_pow_ft() -> @kernel.Thm {
  float_interval_pow_ft_c.get()
}

///|
/// float_interval_pow_odd
fn step_24() -> Unit raise {
  let t173 = @simp.asm_rewrite_tac(@list.List([]))
  let t172 = @tactics.match_mp_tac(@real.real_pow_le2_odd())
  let t171 = @simp.asm_rewrite_tac(@list.List([]))
  let t170 = @tactics.exists_tac(@term_syntax.parse_term("pow((high : Real), (n : Num))"))
  let t174 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t170), t171), t172), t173)
  let t169 = @simp.asm_rewrite_tac(@list.List([]))
  let t168 = @tactics.match_mp_tac(@real.real_pow_le2_odd())
  let t167 = @simp.asm_rewrite_tac(@list.List([]))
  let t166 = @tactics.exists_tac(@term_syntax.parse_term("pow((low : Real), (n : Num))"))
  let t175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t166), t167), t168), t169), t174])
  let t176 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.not_even(), @interval_arith.interval_arith()])), @tactics.strip_tac), @tactics.conj_tac), t175)
  let t177 = (@term_syntax.parse_term("interval_arith((x : Real), ((low : Real), (high : Real))) && EVEN((n : Num)) == false && pow(high, n) <= (hi : Real) && (lo : Real) <= pow(low, n) → interval_arith(pow(x, n), (lo, hi))"), t176)
  float_interval_pow_odd_c.set(th_rule((fn(x165 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x165.0, x165.1)
  })(t177)))
}

///|
let float_interval_pow_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow_odd")

///|
/// `float_interval_pow_odd` (not in the signature of its module)
pub fn float_interval_pow_odd() -> @kernel.Thm {
  float_interval_pow_odd_c.get()
}

///|
/// float_interval_pow_ff
fn step_25() -> Unit raise {
  let t189 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t188 = @tactics.exists_tac(@term_syntax.parse_term("float_num(false, (n1 : Num), (e1 : Num))"))
  let t187 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t186 = @simp.asm_rewrite_tac(@list.List([]))
  let t185 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t184 = @simp.asm_rewrite_tac(@list.List([]))
  let t183 = @tactics.exists_tac(@term_syntax.parse_term("pow(float_num(false, (n2 : Num), (e2 : Num)), (n : Num))"))
  let t190 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t183), t184), t185), t186), t187), t188), t189)
  let t182 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t181 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @tactics.exists_tac(@term_syntax.parse_term("pow(float_num(false, (n1 : Num), (e1 : Num)), (n : Num))"))
  let t191 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t179), t180), t181), t182), t190])
  let t192 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), @tactics.conj_tac), t191)
  let t193 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && pow(float_num(false, n2, e2), (n : Num)) <= (hi : Real) && (lo : Real) <= pow(float_num(false, n1, e1), n) → interval_arith(pow(x, n), (lo, hi))"), t192)
  float_interval_pow_ff_c.set(th_rule((fn(x178 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x178.0, x178.1)
  })(t193)))
}

///|
let float_interval_pow_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow_ff")

///|
/// `float_interval_pow_ff` (not in the signature of its module)
pub fn float_interval_pow_ff() -> @kernel.Thm {
  float_interval_pow_ff_c.get()
}

///|
/// float_interval_pow_even_tt
fn step_26() -> Unit raise {
  let t214 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= -(b : Real)) == (b <= -a)"))]))
  let t213 = @tactics.exists_tac(@term_syntax.parse_term("float_num(false, (n2 : Num), (e2 : Num))"))
  let t212 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t211 = @simp.asm_rewrite_tac(@list.List([]))
  let t210 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (a : Real)) == (-a <= x)"))]))
  let t209 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t208 = @simp.asm_rewrite_tac(@list.List([]))
  let t207 = @tactics.exists_tac(@term_syntax.parse_term("pow(float_num(false, (n1 : Num), (e1 : Num)), (n : Num))"))
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t207), t208), t209), t210), t211), t212), t213), t214)
  let t206 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= -(b : Real)) == (b <= -a)"))]))
  let t205 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t204 = @simp.asm_rewrite_tac(@list.List([]))
  let t203 = @tactics.exists_tac(@term_syntax.parse_term("pow(float_num(false, (n2 : Num), (e2 : Num)), (n : Num))"))
  let t216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t203), t204), t205), t206), t215])
  let t202 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg()])), @tactics.all_tac])
  let t201 = @tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), (n : Num)) == pow(-x, n)"), fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x199
    @simp.rewrite_tac(@list.List([th]))
  })
  let t198 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t197 = @simp.simp_tac(@list.List([]))
  let t195 = @term_syntax.parse_term("false")
  let t217 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x196 : @kernel.Thm) => @bool.spec(t195, x196))(@float_theory.float_neg()))), t197), @tactics.disch_tac), t198), @tactics.strip_tac), t201), t202), @tactics.conj_tac), t216)
  let t218 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) && EVEN((n : Num)) == true && pow(float_num(false, n1, e1), n) <= (hi : Real) && (lo : Real) <= pow(float_num(false, n2, e2), n) → interval_arith(pow(x, n), (lo, hi))"), t217)
  float_interval_pow_even_tt_c.set(th_rule((fn(x194 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x194.0, x194.1)
  })(t218)))
}

///|
let float_interval_pow_even_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow_even_tt")

///|
/// `float_interval_pow_even_tt` (not in the signature of its module)
pub fn float_interval_pow_even_tt() -> @kernel.Thm {
  float_interval_pow_even_tt_c.get()
}

///|
/// float_interval_pow_even_tf
fn step_27() -> Unit raise {
  let t235 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t234 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t233 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_le_square_abs()), @real.real_abs_pow()]))
  let t232 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t231 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t230 = @simp.asm_rewrite_tac(@list.List([]))
  let t229 = @tactics.exists_tac(@term_syntax.parse_term("pow((t : Real), (n : Num))"))
  let t236 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t229), t230), t231), t232), t233), t234), t235), @int.asm_arith_tac)
  let t228 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t227 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t226 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t237 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@float_theory.float_0()])), t226), t227), t228), t236])
  let t225 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @arith.even_exists()]))
  let t224 = @simp.simp_tac(@list.List([]))
  let t222 = @term_syntax.parse_term("false")
  let t238 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x223 : @kernel.Thm) => @bool.spec(t222, x223))(@float_theory.float_neg()))), t224), @tactics.disch_tac), t225), @tactics.strip_tac), @tactics.conj_tac), t237)
  let t239 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && EVEN((n : Num)) == true && max(float_num(false, n1, e1), float_num(false, n2, e2)) == (t : Real) && pow(t, n) <= (hi : Real) → interval_arith(pow(x, n), (real_of_num(0), hi))"), t238)
  let t219 = @simp.pure_rewrite_rule(@list.List([float_eq(0L)]))
  float_interval_pow_even_tf_c.set((fn(x220 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t219(x220))
  })((fn(x221 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x221.0, x221.1)
  })(t239)))
}

///|
let float_interval_pow_even_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_pow_even_tf")

///|
/// `float_interval_pow_even_tf` (not in the signature of its module)
pub fn float_interval_pow_even_tf() -> @kernel.Thm {
  float_interval_pow_even_tf_c.get()
}

///|
/// `float_interval_pow`
pub fn float_interval_pow(x240 : Int64, x241 : Int64, x242 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x240
  let n = x241
  let x_th = x242
  let (x, low, high) = @arith_float.dest_float_interval(@kernel.concl(x_th))
  match n {
    0L => @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real())]), float_interval_pow0())
    1L => {
      let th0 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (low, @misc_vars.lo_var_real()), (high, @misc_vars.hi_var_real())]), float_interval_pow1())
      @misc_functions.my_prove_hyp(x_th, th0)
    }
    _ => {
      let _ = if (n > 1L) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:454:11")
      }
      if ((n & 1L) == 1L) {
        let hi_th = float_pow_hi(pp, n, high)
        let lo_th = float_pow_lo(pp, n, low)
        let hi = @kernel.rand(@kernel.concl(hi_th))
        let lo = @equal.lhand(@kernel.concl(lo_th))
        let n_tm = @kernel.rand(@kernel.rand(@kernel.concl(lo_th)))
        let even_n = eval_even(n_tm)
        let th0_1 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (low, @misc_vars.low_var_real()), (high, @misc_vars.high_var_real()), (hi, @misc_vars.hi_var_real()), (lo, @misc_vars.lo_var_real()), (n_tm, @misc_vars.n_var_num())]), float_interval_pow_odd())
        @misc_functions.my_prove_hyp(even_n, @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(x_th, th0_1))))
      } else {
        let (s1, n1, e1) = @arith_float.dest_float(low)
        let (s2, n2, e2) = @arith_float.dest_float(high)
        if (s1 == s2) {
          if (s1 == "F") {
            let hi_th_1 = float_pow_hi(pp, n, high)
            let lo_th_1 = float_pow_lo(pp, n, low)
            let hi_1 = @kernel.rand(@kernel.concl(hi_th_1))
            let lo_1 = @equal.lhand(@kernel.concl(lo_th_1))
            let n_tm_1 = @kernel.rand(@kernel.rand(@kernel.concl(lo_th_1)))
            let th0_2 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num()), (n_tm_1, @misc_vars.n_var_num()), (lo_1, @misc_vars.lo_var_real()), (hi_1, @misc_vars.hi_var_real())]), float_interval_pow_ff())
            @misc_functions.my_prove_hyp(lo_th_1, @misc_functions.my_prove_hyp(hi_th_1, @misc_functions.my_prove_hyp(x_th, th0_2)))
          } else {
            let hi_th_2 = float_pow_hi(pp, n, @arith_float.make_float("F")(n1)(e1))
            let lo_th_2 = float_pow_lo(pp, n, @arith_float.make_float("F")(n2)(e2))
            let hi_2 = @kernel.rand(@kernel.concl(hi_th_2))
            let lo_2 = @equal.lhand(@kernel.concl(lo_th_2))
            let n_tm_2 = @kernel.rand(@kernel.rand(@kernel.concl(lo_th_2)))
            let even_n_1 = eval_even(n_tm_2)
            let th0_3 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num()), (n_tm_2, @misc_vars.n_var_num()), (lo_2, @misc_vars.lo_var_real()), (hi_2, @misc_vars.hi_var_real())]), float_interval_pow_even_tt())
            @misc_functions.my_prove_hyp(lo_th_2, @misc_functions.my_prove_hyp(hi_th_2, @misc_functions.my_prove_hyp(even_n_1, @misc_functions.my_prove_hyp(x_th, th0_3))))
          }
        } else {
          if (s1 == "F") {
            let n_tm_3 = @nums.mk_small_numeral(n)
            let n0 = eval_eq0(n_tm_3)
            let th0_4 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n_tm_3, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_interval_pow_ft())
            @misc_functions.my_prove_hyp(n0, @misc_functions.my_prove_hyp(x_th, th0_4))
          } else {
            let max_eq = @arith_float.float_max_v1(@arith_float.make_float("F")(n1)(e1))(high)
            let t_tm = @kernel.rand(@kernel.concl(max_eq))
            let hi_th_3 = float_pow_hi(pp, n, t_tm)
            let (ltm, hi_3) = @kernel.dest_comb(@kernel.concl(hi_th_3))
            let n_tm_4 = @kernel.rand(@kernel.rand(ltm))
            let even_n_2 = eval_even(n_tm_4)
            let th0_5 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n_tm_4, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num()), (t_tm, @misc_vars.t_var_real()), (hi_3, @misc_vars.hi_var_real())]), float_interval_pow_even_tf())
            @misc_functions.my_prove_hyp(hi_th_3, @misc_functions.my_prove_hyp(max_eq, @misc_functions.my_prove_hyp(even_n_2, @misc_functions.my_prove_hyp(x_th, th0_5))))
          }
        }
      }
    }
  }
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
}
