// Translated from upstream Formal_ineqs/arith/num_exp_theory.hl; edit this file directly.

///|
/// base_const
fn step_1() -> Unit raise {
  base_const_c.set(@nums.mk_small_numeral(@arith_num.arith_base()))
}

///|
let base_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("base_const")

///|
/// `Num_exp_theory.base_const`
pub fn base_const() -> @kernel.Term {
  base_const_c.get()
}

///|
/// num_exp_tm
fn step_2() -> Unit raise {
  let t1 = @term_syntax.parse_term("(e : Num)")
  let t2 = @basics.mk_binop(@term_syntax.parse_term("EXP"), base_const(), t1)
  let t3 = @term_syntax.parse_term("(n : Num)")
  let t4 = @basics.mk_binop(@term_syntax.parse_term("(op_star : (Num, Num) -> Num)"), t3, t2)
  num_exp_tm_c.set(@basics.mk_eq(@term_syntax.parse_term("(num_exp : (Num, Num) -> Num)((n : Num), (e : Num))"), t4))
}

///|
let num_exp_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("num_exp_tm")

///|
/// `Num_exp_theory.num_exp_tm`
pub fn num_exp_tm() -> @kernel.Term {
  num_exp_tm_c.get()
}

///|
/// num_exp
fn step_3() -> Unit raise {
  num_exp_c.set(@pair.new_definition(num_exp_tm()))
}

///|
let num_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num_exp")

///|
/// `Num_exp_theory.num_exp`
pub fn num_exp() -> @kernel.Thm {
  num_exp_c.get()
}

///|
/// NUM_EXP_EXP
fn step_4() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([num_exp(), @arith.exp_add()]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5), @int.arith_tac)
  num_exp_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e1 : Num, ∀ e2 : Num, num_exp(num_exp(n, e1), e2) == num_exp(n, e1 + e2)"), t6))
}

///|
let num_exp_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_EXP")

///|
/// `Num_exp_theory.NUM_EXP_EXP`
pub fn num_exp_exp() -> @kernel.Thm {
  num_exp_exp_c.get()
}

///|
/// NUM_EXP_SUM
fn step_5() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([num_exp(), @arith.exp_add()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7), @int.arith_tac)
  num_exp_sum_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e1 : Num, ∀ e2 : Num, num_exp(n, e1 + e2) == num_exp(n, e1) * num_exp(1, e2)"), t8))
}

///|
let num_exp_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUM")

///|
/// `Num_exp_theory.NUM_EXP_SUM`
pub fn num_exp_sum() -> @kernel.Thm {
  num_exp_sum_c.get()
}

///|
/// NUM_EXP_SUM1
fn step_6() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([num_exp(), @arith.exp_add()]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9), @int.arith_tac)
  num_exp_sum1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e1 : Num, ∀ e2 : Num, num_exp(n, e1 + e2) == num_exp(1, e1) * num_exp(n, e2)"), t10))
}

///|
let num_exp_sum1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUM1")

///|
/// `Num_exp_theory.NUM_EXP_SUM1`
pub fn num_exp_sum1() -> @kernel.Thm {
  num_exp_sum1_c.get()
}

///|
/// NUM_EXP_0
fn step_7() -> Unit raise {
  let t11 = @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([num_exp(), @arith.exp(), @arith.mult_clauses()])))
  num_exp_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n == num_exp(n, 0)"), t11))
}

///|
let num_exp_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_0")

///|
/// `Num_exp_theory.NUM_EXP_0`
pub fn num_exp_0() -> @kernel.Thm {
  num_exp_0_c.get()
}

///|
/// NUM_EXP_LE
fn step_8() -> Unit raise {
  let t12 = @simp.simp_tac(@list.List([num_exp(), @arith.le_mult_rcancel()]))
  num_exp_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ e : Num, m <= n → num_exp(m, e) <= num_exp(n, e)"), t12))
}

///|
let num_exp_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE")

///|
/// `Num_exp_theory.NUM_EXP_LE`
pub fn num_exp_le() -> @kernel.Thm {
  num_exp_le_c.get()
}

///|
/// NUM_EXP_LT
fn step_9() -> Unit raise {
  let t13 = @tactics.then_tac(@simp.simp_tac(@list.List([num_exp(), @arith.lt_mult_rcancel(), @arith.exp_eq_0()])), @int.arith_tac)
  num_exp_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ e : Num, m < n → num_exp(m, e) < num_exp(n, e)"), t13))
}

///|
let num_exp_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT")

///|
/// `Num_exp_theory.NUM_EXP_LT`
pub fn num_exp_lt() -> @kernel.Thm {
  num_exp_lt_c.get()
}

///|
/// NUM_EXP_EQ_0
fn step_10() -> Unit raise {
  let t14 = @simp.asm_rewrite_tac(@list.List([num_exp(), @arith.mult_eq_0(), @arith.exp_eq_0()]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t14), @int.arith_tac)
  num_exp_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e : Num, (num_exp(n, e) == 0) == (n == 0)"), t15))
}

///|
let num_exp_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_EQ_0")

///|
/// `Num_exp_theory.NUM_EXP_EQ_0`
pub fn num_exp_eq_0() -> @kernel.Thm {
  num_exp_eq_0_c.get()
}

///|
/// NUM_EXP_MUL
fn step_11() -> Unit raise {
  let t16 = @tactics.then_tac(@simp.rewrite_tac(@list.List([num_exp(), @arith.exp_add()])), @int.arith_tac)
  num_exp_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, num_exp(n1, e1) * num_exp(n2, e2) == num_exp(n1 * n2, e1 + e2)"), t16))
}

///|
let num_exp_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_MUL")

///|
/// `Num_exp_theory.NUM_EXP_MUL`
pub fn num_exp_mul() -> @kernel.Thm {
  num_exp_mul_c.get()
}

///|
/// NUM_EXP_ADD
fn step_12() -> Unit raise {
  let t20 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e2 - e1 + e1 == e2"))]))
  let t19 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_add())]))
  let t18 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) + (b : Num) * (c : Num)) * (d : Num) == a * d + b * (c * d)"))]))
  let t17 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t17), t18), t19), t20)
  num_exp_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, e1 <= e2 → num_exp(n1, e1) + num_exp(n2, e2) == num_exp(n1 + num_exp(n2, e2 - e1), e1)"), t21))
}

///|
let num_exp_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_ADD")

///|
/// `Num_exp_theory.NUM_EXP_ADD`
pub fn num_exp_add() -> @kernel.Thm {
  num_exp_add_c.get()
}

///|
/// NUM_EXP_SUB2
fn step_13() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.right_sub_distrib())]))
  let t38 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t37 = @tactics.disch_then(fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x28
    @simp.gen_rewrite_tac(fn(x36 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x30 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s31 = @equal.land_conv(x30)
        fn(x32 : @kernel.Term) -> @kernel.Thm raise {
          s31(x32)
        }
      })((fn(x33 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s34 = @equal.once_depth_conv(x33)
        fn(x35 : @kernel.Term) -> @kernel.Thm raise {
          s34(x35)
        }
      })(x36))
    }, @list.List([th_1]))
  })
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e2 == e2 - e1 + e1")))
  let t25 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t24 = @tactics.pop_assum(fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x22
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t24), t25), t26), t27), t37), t38), t39)
  num_exp_sub2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, e1 <= e2 && e2 - e1 == r → num_exp(n1, e1) - num_exp(n2, e2) == num_exp(n1 - num_exp(n2, r), e1)"), t40))
}

///|
let num_exp_sub2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUB2")

///|
/// `Num_exp_theory.NUM_EXP_SUB2`
pub fn num_exp_sub2() -> @kernel.Thm {
  num_exp_sub2_c.get()
}

///|
/// NUM_EXP_SUB1
fn step_14() -> Unit raise {
  let t58 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.right_sub_distrib())]))
  let t57 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t56 = @tactics.disch_then(fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x47
    @simp.gen_rewrite_tac(fn(x55 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x49 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s50 = @equal.land_conv(x49)
        fn(x51 : @kernel.Term) -> @kernel.Thm raise {
          s50(x51)
        }
      })((fn(x52 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s53 = @equal.once_depth_conv(x52)
        fn(x54 : @kernel.Term) -> @kernel.Thm raise {
          s53(x54)
        }
      })(x55))
    }, @list.List([th_1]))
  })
  let t46 = @simp.asm_rewrite_tac(@list.List([]))
  let t45 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e2 : Num) <= (e1 : Num) → e1 == e1 - e2 + e2")))
  let t44 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t43 = @tactics.pop_assum(fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x41
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t43), t44), t45), t46), t56), t57), t58)
  num_exp_sub1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, e2 <= e1 && e1 - e2 == r → num_exp(n1, e1) - num_exp(n2, e2) == num_exp(num_exp(n1, r) - n2, e2)"), t59))
}

///|
let num_exp_sub1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUB1")

///|
/// `Num_exp_theory.NUM_EXP_SUB1`
pub fn num_exp_sub1() -> @kernel.Thm {
  num_exp_sub1_c.get()
}

///|
/// NUM_EXP_LE1
fn step_15() -> Unit raise {
  let t74 = @simp.asm_rewrite_tac(@list.List([@arith.le_mult_rcancel()]))
  let t73 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t72 = @tactics.disch_then(fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x70
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t69 = @simp.asm_rewrite_tac(@list.List([]))
  let t68 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e2 : Num) <= (e1 : Num) → e1 == e1 - e2 + e2")))
  let t67 = @tactics.pop_assum(fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x65
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t64 = @tactics.pop_assum(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s62 = @tactics.mp_tac(x61)
    fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s62(x63)
    }
  })
  let t60 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t60), @tactics.strip_tac), t64), t67), @tactics.disch_tac), t68), t69), t72), t73), t74)
  num_exp_le1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, e2 <= e1 && e1 - e2 == r && n2 <= num_exp(n1, r) → num_exp(n2, e2) <= num_exp(n1, e1)"), t75))
}

///|
let num_exp_le1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE1")

///|
/// `Num_exp_theory.NUM_EXP_LE1`
pub fn num_exp_le1() -> @kernel.Thm {
  num_exp_le1_c.get()
}

///|
/// NUM_EXP_LE2
fn step_16() -> Unit raise {
  let t90 = @simp.asm_rewrite_tac(@list.List([@arith.le_mult_rcancel()]))
  let t89 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t88 = @tactics.disch_then(fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x86
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t85 = @simp.asm_rewrite_tac(@list.List([]))
  let t84 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e2 == e2 - e1 + e1")))
  let t83 = @tactics.pop_assum(fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x81
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t80 = @tactics.pop_assum(fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s78 = @tactics.mp_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  })
  let t76 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t91 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t76), @tactics.strip_tac), t80), t83), @tactics.disch_tac), t84), t85), t88), t89), t90)
  num_exp_le2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, e1 <= e2 && e2 - e1 == r && num_exp(n2, r) <= n1 → num_exp(n2, e2) <= num_exp(n1, e1)"), t91))
}

///|
let num_exp_le2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE2")

///|
/// `Num_exp_theory.NUM_EXP_LE2`
pub fn num_exp_le2() -> @kernel.Thm {
  num_exp_le2_c.get()
}

///|
/// NUM_EXP_LE1_EQ
fn step_17() -> Unit raise {
  let t109 = @simp.asm_rewrite_tac(@list.List([@arith.le_mult_rcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t108 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t107 = @tactics.disch_then(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x98
    @simp.gen_rewrite_tac(fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x100 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s101 = @equal.land_conv(x100)
        fn(x102 : @kernel.Term) -> @kernel.Thm raise {
          s101(x102)
        }
      })((fn(x103 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s104 = @equal.depth_conv(x103)
        fn(x105 : @kernel.Term) -> @kernel.Thm raise {
          s104(x105)
        }
      })(x106))
    }, @list.List([th_1]))
  })
  let t97 = @simp.asm_rewrite_tac(@list.List([]))
  let t96 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e2 : Num) <= (e1 : Num) → e1 == e1 - e2 + e2")))
  let t95 = @tactics.replicate_tac(2, @tactics.pop_assum(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x93
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  }))
  let t92 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t92), @tactics.strip_tac), t95), t96), t97), t107), t108), t109)
  num_exp_le1_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, ∀ x : Num, e2 <= e1 && e1 - e2 == r && num_exp(n1, r) == x → (num_exp(n1, e1) <= num_exp(n2, e2)) == (x <= n2)"), t110))
}

///|
let num_exp_le1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE1_EQ")

///|
/// `Num_exp_theory.NUM_EXP_LE1_EQ`
pub fn num_exp_le1_eq() -> @kernel.Thm {
  num_exp_le1_eq_c.get()
}

///|
/// NUM_EXP_LE2_EQ
fn step_18() -> Unit raise {
  let t128 = @simp.asm_rewrite_tac(@list.List([@arith.le_mult_rcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t127 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t126 = @tactics.disch_then(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x117
    @simp.gen_rewrite_tac(fn(x125 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x119 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s120 = @equal.land_conv(x119)
        fn(x121 : @kernel.Term) -> @kernel.Thm raise {
          s120(x121)
        }
      })((fn(x122 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s123 = @equal.depth_conv(x122)
        fn(x124 : @kernel.Term) -> @kernel.Thm raise {
          s123(x124)
        }
      })(x125))
    }, @list.List([th_1]))
  })
  let t116 = @simp.asm_rewrite_tac(@list.List([]))
  let t115 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e2 == e2 - e1 + e1")))
  let t114 = @tactics.replicate_tac(2, @tactics.pop_assum(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x112
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  }))
  let t111 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t111), @tactics.strip_tac), t114), t115), t116), t126), t127), t128)
  num_exp_le2_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, ∀ x : Num, e1 <= e2 && e2 - e1 == r && num_exp(n2, r) == x → (num_exp(n1, e1) <= num_exp(n2, e2)) == (n1 <= x)"), t129))
}

///|
let num_exp_le2_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE2_EQ")

///|
/// `Num_exp_theory.NUM_EXP_LE2_EQ`
pub fn num_exp_le2_eq() -> @kernel.Thm {
  num_exp_le2_eq_c.get()
}

///|
/// NUM_EXP_LT1
fn step_19() -> Unit raise {
  let t144 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_rcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t143 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t142 = @tactics.disch_then(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x140
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t139 = @simp.asm_rewrite_tac(@list.List([]))
  let t138 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e2 : Num) <= (e1 : Num) → e1 == e1 - e2 + e2")))
  let t137 = @tactics.pop_assum(fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x135
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t134 = @tactics.pop_assum(fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s132 = @tactics.mp_tac(x131)
    fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s132(x133)
    }
  })
  let t130 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t145 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t130), @tactics.strip_tac), t134), t137), @tactics.disch_tac), t138), t139), t142), t143), t144)
  num_exp_lt1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, e2 <= e1 && e1 - e2 == r && n2 < num_exp(n1, r) → num_exp(n2, e2) < num_exp(n1, e1)"), t145))
}

///|
let num_exp_lt1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT1")

///|
/// `Num_exp_theory.NUM_EXP_LT1`
pub fn num_exp_lt1() -> @kernel.Thm {
  num_exp_lt1_c.get()
}

///|
/// NUM_EXP_LT2
fn step_20() -> Unit raise {
  let t160 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_rcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t159 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t158 = @tactics.disch_then(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x156
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t155 = @simp.asm_rewrite_tac(@list.List([]))
  let t154 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e2 == e2 - e1 + e1")))
  let t153 = @tactics.pop_assum(fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x151
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t150 = @tactics.pop_assum(fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s148 = @tactics.mp_tac(x147)
    fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s148(x149)
    }
  })
  let t146 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t161 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t146), @tactics.strip_tac), t150), t153), @tactics.disch_tac), t154), t155), t158), t159), t160)
  num_exp_lt2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, e1 <= e2 && e2 - e1 == r && num_exp(n2, r) < n1 → num_exp(n2, e2) < num_exp(n1, e1)"), t161))
}

///|
let num_exp_lt2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT2")

///|
/// `Num_exp_theory.NUM_EXP_LT2`
pub fn num_exp_lt2() -> @kernel.Thm {
  num_exp_lt2_c.get()
}

///|
/// NUM_EXP_LT1_EQ
fn step_21() -> Unit raise {
  let t179 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_rcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t178 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t177 = @tactics.disch_then(fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x168
    @simp.gen_rewrite_tac(fn(x176 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x170 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s171 = @equal.land_conv(x170)
        fn(x172 : @kernel.Term) -> @kernel.Thm raise {
          s171(x172)
        }
      })((fn(x173 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s174 = @equal.depth_conv(x173)
        fn(x175 : @kernel.Term) -> @kernel.Thm raise {
          s174(x175)
        }
      })(x176))
    }, @list.List([th_1]))
  })
  let t167 = @simp.asm_rewrite_tac(@list.List([]))
  let t166 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e2 : Num) <= (e1 : Num) → e1 == e1 - e2 + e2")))
  let t165 = @tactics.replicate_tac(2, @tactics.pop_assum(fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x163
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  }))
  let t162 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t180 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t162), @tactics.strip_tac), t165), t166), t167), t177), t178), t179)
  num_exp_lt1_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, ∀ x : Num, e2 <= e1 && e1 - e2 == r && num_exp(n1, r) == x → (num_exp(n1, e1) < num_exp(n2, e2)) == (x < n2)"), t180))
}

///|
let num_exp_lt1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT1_EQ")

///|
/// `Num_exp_theory.NUM_EXP_LT1_EQ`
pub fn num_exp_lt1_eq() -> @kernel.Thm {
  num_exp_lt1_eq_c.get()
}

///|
/// NUM_EXP_LT2_EQ
fn step_22() -> Unit raise {
  let t198 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_rcancel(), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t197 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.mult_assoc()]))
  let t196 = @tactics.disch_then(fn(x187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x187
    @simp.gen_rewrite_tac(fn(x195 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s190 = @equal.land_conv(x189)
        fn(x191 : @kernel.Term) -> @kernel.Thm raise {
          s190(x191)
        }
      })((fn(x192 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s193 = @equal.depth_conv(x192)
        fn(x194 : @kernel.Term) -> @kernel.Thm raise {
          s193(x194)
        }
      })(x195))
    }, @list.List([th_1]))
  })
  let t186 = @simp.asm_rewrite_tac(@list.List([]))
  let t185 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e2 == e2 - e1 + e1")))
  let t184 = @tactics.replicate_tac(2, @tactics.pop_assum(fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x182
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  }))
  let t181 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t199 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t181), @tactics.strip_tac), t184), t185), t186), t196), t197), t198)
  num_exp_lt2_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ n1 : Num, ∀ e1 : Num, ∀ n2 : Num, ∀ e2 : Num, ∀ r : Num, ∀ x : Num, e1 <= e2 && e2 - e1 == r && num_exp(n2, r) == x → (num_exp(n1, e1) < num_exp(n2, e2)) == (n1 < x)"), t199))
}

///|
let num_exp_lt2_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT2_EQ")

///|
/// `Num_exp_theory.NUM_EXP_LT2_EQ`
pub fn num_exp_lt2_eq() -> @kernel.Thm {
  num_exp_lt2_eq_c.get()
}

///|
/// mul_op_num
fn step_23() -> Unit raise {
  mul_op_num_c.set(@term_syntax.parse_term("(op_star : (Num, Num) -> Num)"))
}

///|
let mul_op_num_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("mul_op_num")

///|
/// `Num_exp_theory.mul_op_num`
pub fn mul_op_num() -> @kernel.Term {
  mul_op_num_c.get()
}

///|
/// NUM_EXP_DIV1
fn step_24() -> Unit raise {
  let t225 = @simp.asm_rewrite_tac(@list.List([@arith.mult_eq_0(), @class.de_morgan_thm(), @arith.exp_eq_0()]))
  let t224 = @tactics.match_mp_tac(@arith.div_mult2())
  let t223 = @tactics.disch_then(fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x221
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t220 = @list.List([@simp.rewrite_tac(@list.List([num_exp(), @arith.mult_ac()])), @tactics.all_tac])
  let t214 = @term_syntax.parse_term("(n2 : Num)")
  let t213 = @term_syntax.parse_term("(e2 : Num)")
  let t215 = @basics.mk_binop(mul_op_num(), @basics.mk_binop(@term_syntax.parse_term("EXP"), base_const(), t213), t214)
  let t219 = @tactics.subgoal_then(@basics.mk_eq(@term_syntax.parse_term("num_exp((n2 : Num), (e2 : Num))"), t215), fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s217 = @tactics.mp_tac(x216)
    fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s217(x218)
    }
  })
  let t212 = @tactics.disch_then(fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x210
    @simp.rewrite_tac(@list.List([th]))
  })
  let t208 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e2 : Num) <= (e1 : Num) → e2 + (e1 - e2) == e1"))]))
  let t207 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_add())]))
  let t206 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)"))]))
  let t209 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([num_exp()])), t206), t207), t208), @tactics.all_tac])
  let t201 = @term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num) - (e2 : Num))")
  let t200 = @term_syntax.parse_term("(e2 : Num)")
  let t202 = @basics.mk_binop(mul_op_num(), @basics.mk_binop(@term_syntax.parse_term("EXP"), base_const(), t200), t201)
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@basics.mk_eq(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num))"), t202), fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s204 = @tactics.mp_tac(x203)
    fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s204(x205)
    }
  })), t209), t212), t219), t220), t223), t224), t225), @int.arith_tac)
  num_exp_div1_c.set(@tactics.prove(@term_syntax.parse_term("!((n2 : Num) == 0) && (e2 : Num) <= (e1 : Num) → DIV(num_exp((n1 : Num), e1), num_exp(n2, e2)) == DIV(num_exp(n1, e1 - e2), n2)"), t226))
}

///|
let num_exp_div1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_DIV1")

///|
/// `Num_exp_theory.NUM_EXP_DIV1`
pub fn num_exp_div1() -> @kernel.Thm {
  num_exp_div1_c.get()
}

///|
/// NUM_EXP_DIV2
fn step_25() -> Unit raise {
  let t252 = @simp.asm_rewrite_tac(@list.List([num_exp(), @arith.mult_eq_0(), @class.de_morgan_thm(), @arith.exp_eq_0()]))
  let t251 = @tactics.match_mp_tac(@arith.div_mult2())
  let t250 = @tactics.disch_then(fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x248
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t247 = @list.List([@simp.rewrite_tac(@list.List([num_exp(), @arith.mult_ac()])), @tactics.all_tac])
  let t241 = @term_syntax.parse_term("(n1 : Num)")
  let t240 = @term_syntax.parse_term("(e1 : Num)")
  let t242 = @basics.mk_binop(mul_op_num(), @basics.mk_binop(@term_syntax.parse_term("EXP"), base_const(), t240), t241)
  let t246 = @tactics.subgoal_then(@basics.mk_eq(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num))"), t242), fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s244 = @tactics.mp_tac(x243)
    fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s244(x245)
    }
  })
  let t239 = @tactics.disch_then(fn(x237 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x237
    @simp.rewrite_tac(@list.List([th]))
  })
  let t235 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(e1 : Num) <= (e2 : Num) → e1 + (e2 - e1) == e2"))]))
  let t234 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_add())]))
  let t233 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)"))]))
  let t236 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([num_exp()])), t233), t234), t235), @tactics.all_tac])
  let t228 = @term_syntax.parse_term("num_exp((n2 : Num), (e2 : Num) - (e1 : Num))")
  let t227 = @term_syntax.parse_term("(e1 : Num)")
  let t229 = @basics.mk_binop(mul_op_num(), @basics.mk_binop(@term_syntax.parse_term("EXP"), base_const(), t227), t228)
  let t253 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@basics.mk_eq(@term_syntax.parse_term("num_exp((n2 : Num), (e2 : Num))"), t229), fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s231 = @tactics.mp_tac(x230)
    fn(x232 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s231(x232)
    }
  })), t236), t239), t246), t247), t250), t251), t252), @int.arith_tac)
  num_exp_div2_c.set(@tactics.prove(@term_syntax.parse_term("!((n2 : Num) == 0) && (e1 : Num) <= (e2 : Num) → DIV(num_exp((n1 : Num), e1), num_exp(n2, e2)) == DIV(n1, num_exp(n2, e2 - e1))"), t253))
}

///|
let num_exp_div2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_DIV2")

///|
/// `Num_exp_theory.NUM_EXP_DIV2`
pub fn num_exp_div2() -> @kernel.Thm {
  num_exp_div2_c.get()
}

///|
/// EXP_INV_lemma
fn step_26() -> Unit raise {
  let t258 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_eq(), @realax.real_div()]))
  let t255 = @term_syntax.parse_term("(e1 : Num)")
  let t256 = @term_syntax.parse_term("(e2 : Num)")
  let t257 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num((n : Num))"), t256, t255]), @real.real_pow_sub()))
  let t254 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow())]))
  let t259 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t254), t257), t258)
  exp_inv_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e1 : Num, ∀ e2 : Num, !(n == 0) && e2 <= e1 → real_of_num(EXP(n, e1 - e2)) == real_of_num(EXP(n, e1)) * inv(real_of_num(EXP(n, e2)))"), t259))
}

///|
let exp_inv_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXP_INV_lemma")

///|
/// `Num_exp_theory.EXP_INV_lemma`
pub fn exp_inv_lemma() -> @kernel.Thm {
  exp_inv_lemma_c.get()
}

///|
/// NUM_EXP_SUB_lemma
fn step_27() -> Unit raise {
  let t267 = @tactics.disch_then(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x265
    @simp.rewrite_tac(@list.List([th]))
  })
  let t264 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @int.arith_tac), @tactics.all_tac])
  let t262 = @term_syntax.parse_term("(e2 : Num)")
  let t263 = @tactics.mp_tac(@bool.specl(@list.List([base_const(), @term_syntax.parse_term("(e1 : Num)"), t262]), exp_inv_lemma()))
  let t261 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t260 = @simp.rewrite_tac(@list.List([num_exp()]))
  let t268 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t260), t261), t263), @tactics.ants_tac), t264), t267), @calc_rat.real_arith_tac)
  num_exp_sub_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e1 : Num, ∀ e2 : Num, e2 <= e1 → real_of_num(num_exp(n, e1 - e2)) == real_of_num(num_exp(n, e1)) * inv(real_of_num(num_exp(1, e2)))"), t268))
}

///|
let num_exp_sub_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUB_lemma")

///|
/// `Num_exp_theory.NUM_EXP_SUB_lemma`
pub fn num_exp_sub_lemma() -> @kernel.Thm {
  num_exp_sub_lemma_c.get()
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
