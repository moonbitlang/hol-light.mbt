// Translated from upstream 100/primerecip.ml; edit this file directly.

///|
/// INDUCTION_FROM_1
fn step_1() -> Unit raise {
  let t2 = @int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 || 1 <= n"))
  let t3 = @meson.asm_meson_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), t2]))
  let t1 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), @nums.induct_tac), t1), t3)
  induction_from_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && P(1) && (∀ n : Num, 1 <= n && P(n) → P(SUC(n))) → (∀ n : Num, P(n))"), t4))
}

///|
let induction_from_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INDUCTION_FROM_1")

///|
/// `INDUCTION_FROM_1`
pub fn induction_from_1() -> @kernel.Thm {
  induction_from_1_c.get()
}

///|
/// SUM_CONV
fn step_2() -> Unit raise {
  let t5 = @simp.simp_tac(@list.List([@iterate.sum_clauses_numseg(), @arith.le_0(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")), @iterate.sum_sing_numseg()]))
  let pth = @tactics.prove(@term_syntax.parse_term("sum(op_dot_dot(1, 1), (f : (Num) -> Real)) == f(1) && sum(op_dot_dot(1, SUC((n : Num))), f) == sum(op_dot_dot(1, n), f) + f(SUC(n))"), t5)
  let econv_0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x6 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x6
  }, @list.List([@bool.conjunct1(pth)]))
  let econv_1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x7 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x7
  }, @list.List([@bool.conjunct2(pth)]))
  fn sconv(x8 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x8
    let t9 = @equal.rand_conv(@calc_num.num_suc_conv)
    let t10 = @equal.comb2_conv(@equal.rand_conv(sconv), t9)
    @equal.orelsec(econv_0, @equal.thenc(@equal.thenc(@equal.land_conv(@equal.rand_conv(@calc_num.num_conv)), econv_1), t10))(tm)
  }
  sum_conv_c.set(sconv)
}

///|
let sum_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("SUM_CONV")

///|
/// `SUM_CONV`
pub fn sum_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (sum_conv_c.get())(x)
}

///|
/// PRIMERECIP_HARMONIC_LBOUND
fn step_3() -> Unit raise {
  let t102 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t101 = @tactics.pop_assum(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s99 = @tactics.mp_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  })
  let t97 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t96 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul())]))
  let t95 = @simp.rewrite_tac(@list.List([@realax.real_div(), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(6) * (real_of_num(1) * (n1 : Real)) <= real_of_num(16) * n1 - real_of_num(5) * (n : Real)) == (n <= inv(inv(real_of_num(2))) * n1)"))]))
  let t94 = @simp.simp_tac(@list.List([@real.real_le_div(), @real.real_pow_le(), @transc.ln_pos(), @realax.real_of_num_le(), @calc_num.arith()]))
  let t93 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t92 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(3) / (real_of_num(16) * (l : Real)) * (i : Real) * (real_of_num(32) * (n32 : Real)) == n32 / l * (real_of_num(6) * i)"))]))
  let t91 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(1) / real_of_num(2) * (real_of_num(32) * (n32 : Real) / ((n1 : Real) * (l : Real))) - real_of_num(5) * (n32 / ((n : Real) * l)) == n32 / l * (real_of_num(16) / n1 - real_of_num(5) / n)"))]))
  let t90 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @equal.gsym(@real.real_of_num_suc())]))
  let t89 = @simp.simp_tac(@list.List([@transc.ln_pow(), @real.real_pow_lt(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t86 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) → (b : Real) <= a → b <= x")))
  let t88 = @tactics.first_x_assum(fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t86(x87))
  })
  let t85 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_pow_lt(), @real.real_le_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t84 = @simp.gen_rewrite_tac(fn(x81 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s82 = @equal.rand_conv(x81)
    fn(x83 : @kernel.Term) -> @kernel.Thm raise {
      s82(x83)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t79 = @simp.rewrite_tac(@list.List([@arith.le(), @calc_num.arith(), @arith.add_eq_0()]))
  let t78 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 < (i : Num)) == (i == 0)"))]))
  let t77 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t76 = @tactics.undisch_tac(@term_syntax.parse_term("EXP(32, (n : Num)) + 1 <= (i : Num)"))
  let t75 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_of_num_pow(), @realax.real_of_num_le(), @real.real_of_num_lt()]))
  let t74 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t73 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @analysis.real_mul_rid()]))
  let t72 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl(), @analysis.real_mul_rzero()]))
  let t71 = @simp.rewrite_tac(@list.List([]))
  let t70 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t69 = @tactics.match_mp_tac(@iterate.sum_le_numseg())
  let t80 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_lmul())])), t69), t70), @tactics.strip_tac), t71), @class.cond_cases_tac), t72), t73), t74), t75), t76), t77), t78), t79)])
  let t68 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(32), SUC((n : Num)))) * sum(op_dot_dot(EXP(32, n) + 1, EXP(32, SUC(n))), (i : Num) => if prime(i) { real_of_num(1) } else { real_of_num(0) })"))
  let t67 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t66 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))]))
  let t65 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 31 * n == 32 * n"))]))
  let t64 = @simp.simp_tac(@list.List([@iterate.sum_add_split(), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1")), @real.real_add_sub()]))
  let t63 = @simp.rewrite_tac(@list.List([@arith.exp(), @int.arith_rule(@term_syntax.parse_term("32 * (n : Num) == n + 31 * n"))]))
  let t62 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow())]))
  let t61 = @simp.simp_tac(@list.List([@bertrand.pii(), @analysis.psum_sum_numseg(), @arith.exp_eq_0(), @calc_num.arith(), @arith.add_sub2()]))
  let t58 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (s1 : Real) && (s2 : Real) <= (b : Real) → a - b <= s1 - s2")))
  let t60 = @tactics.disch_then(fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s56 = @tactics.mp_tac(x55)
      fn(x57 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s56(x57)
      }
    })(t58(x59))
  })
  let t54 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t52 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t51 = @simp.asm_rewrite_tac(@list.List([@arith.le_exp()]))
  let t50 = @tactics.exists_tac(@term_syntax.parse_term("EXP(32, 1)"))
  let t53 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.le_trans()), t50), t51), t52), @int.arith_tac), @tactics.all_tac])
  let t49 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("EXP(32, SUC((n : Num)))"), @bertrand.pii_lbound()))
  let t47 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t46 = @simp.asm_rewrite_tac(@list.List([@arith.le_exp()]))
  let t45 = @tactics.exists_tac(@term_syntax.parse_term("EXP(32, 1)"))
  let t48 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.le_trans()), t45), t46), t47), @tactics.all_tac])
  let t44 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("EXP(32, (n : Num))"), @bertrand.pii_ubound_5()))
  let t43 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @real.real_add_sub(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t42 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_ldistrib())]))
  let t41 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) - (a : Real) <= (s2 : Real) - (s1 : Real) → a <= s1 → b <= s2")))
  let t40 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s35 = @tactics.assume_tac(x34)
    fn(x36 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s35(x36)
    }
  }, fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s38 = @tactics.mp_tac(x37)
    fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s38(x39)
    }
  }))
  let t33 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t31 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t30 = @simp.rewrite_tac(@list.List([@bertrand.ln_2_composition(), @realax.real_div(), @realax.real_sub()]))
  let t29 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t28 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t27 = @simp.gen_rewrite_tac(fn(x24 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s25 = @equal.rand_conv(x24)
    fn(x26 : @kernel.Term) -> @kernel.Thm raise {
      s25(x26)
    }
  }, @list.List([@equal.gsym(@real.real_inv_div())]))
  let t23 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t22 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t21 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t20 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t19 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc(), @analysis.real_mul_rid()]))
  let t18 = @simp.simp_tac(@list.List([@transc.ln_pow(), @real.real_of_num_lt(), @calc_num.arith(), @realax.real_div(), @real.real_inv_mul()]))
  let t17 = @simp.rewrite_tac(@list.List([@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("pow(real_of_num(2), 5)")))]))
  let t16 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t15 = @tactics.conv_tac(@equal.once_depth_conv(@pocklington.prime_conv))
  let t14 = @simp.rewrite_tac(@list.List([]))
  let t13 = @tactics.conv_tac(@equal.rand_conv(sum_conv))
  let t32 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.arith(), @iterate.sum_sing_numseg()])), t13), t14), t15), t16), t17), t18), t19), t20), t21), t22), t23), t27), t28), t29), t30), t31), @tactics.all_tac])
  let t11 = @simp.rewrite_tac(@list.List([@prime.prime_1(), @analysis.real_le_refl()]))
  let t12 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.sum_triv_numseg(), @calc_num.arith(), @iterate.sum_sing_numseg(), @analysis.real_mul_rzero()])), t11), @tactics.all_tac])
  let t103 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(induction_from_1()), @tactics.conj_tac), t12), @tactics.conj_tac), t32), t33), t40), t41), t42), t43), t44), @tactics.ants_tac), t48), t49), @tactics.ants_tac), t53), t54), t60), t61), t62), t63), t64), t65), t66), @tactics.strip_tac), t67), t68), @tactics.conj_tac), t80), t84), t85), t88), t89), t90), t91), t92), t93), t94), t95), t96), t97), t101), t102), @calc_rat.real_arith_tac)
  primerecip_harmonic_lbound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(3) / (real_of_num(16) * ln(real_of_num(32))) * sum(op_dot_dot(1, n), (i : Num) => real_of_num(1) / real_of_num(i)) <= sum(op_dot_dot(1, EXP(32, n)), (i : Num) => if prime(i) { real_of_num(1) / real_of_num(i) } else { real_of_num(0) })"), t103))
}

///|
let primerecip_harmonic_lbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMERECIP_HARMONIC_LBOUND")

///|
/// `PRIMERECIP_HARMONIC_LBOUND`
pub fn primerecip_harmonic_lbound() -> @kernel.Thm {
  primerecip_harmonic_lbound_c.get()
}

///|
/// PRIMERECIP_LBOUND
fn step_4() -> Unit raise {
  let t109 = @simp.simp_tac(@list.List([@real.real_le_div(), @analysis.real_le_mul(), @transc.ln_pos(), @realax.real_of_num_le(), @calc_num.arith()]))
  let t108 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@realax.real_ge()]))(@divharmonic.harmonic_lemma())]))
  let t107 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t106 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(3) / (real_of_num(32) * ln(real_of_num(32))) * real_of_num((n : Num)) == real_of_num(3) / (real_of_num(16) * ln(real_of_num(32))) * (real_of_num(n) / real_of_num(2))"))]))
  let t105 = @simp.rewrite_tac(@list.List([primerecip_harmonic_lbound()]))
  let t104 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) / (real_of_num(16) * ln(real_of_num(32))) * sum(op_dot_dot(1, EXP(2, (n : Num))), (i : Num) => real_of_num(1) / real_of_num(i))"))
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@analysis.real_le_trans())), t104), t105), t106), t107), t108), t109)
  primerecip_lbound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(3) / (real_of_num(32) * ln(real_of_num(32))) * real_of_num(n) <= sum(op_dot_dot(1, EXP(32, EXP(2, n))), (i : Num) => if prime(i) { real_of_num(1) / real_of_num(i) } else { real_of_num(0) })"), t110))
}

///|
let primerecip_lbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMERECIP_LBOUND")

///|
/// `PRIMERECIP_LBOUND`
pub fn primerecip_lbound() -> @kernel.Thm {
  primerecip_lbound_c.get()
}

///|
/// UNBOUNDED_DIVERGENT
fn step_5() -> Unit raise {
  let t143 = @simp.rewrite_tac(@list.List([@arith.le_add(), @simp.once_rewrite_rule(@list.List([@arith.add_sym()]))(@arith.le_add()), @arith.ge()]))
  let t139 = @term_syntax.parse_term("(M : Num) + (N : Num)")
  let t142 = @tactics.first_x_assum(fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s137 = @tactics.mp_tac(x136)
      fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s137(x138)
      }
    })(((x140 : @kernel.Thm) => @bool.spec(t139, x140))(x141))
  })
  let t132 = @term_syntax.parse_term("(M : Num) + (N : Num)")
  let t135 = @tactics.disch_then(fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s130 = @tactics.mp_tac(x129)
      fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s130(x131)
      }
    })(((x133 : @kernel.Thm) => @bool.spec(t132, x133))(x134))
  })
  let t128 = @tactics.x_gen_tac(@term_syntax.parse_term("(M : Num)"))
  let t127 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t123 = @term_syntax.parse_term("(l : Real) + real_of_num(1)")
  let t126 = @tactics.first_x_assum(fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s121 = @tactics.mp_tac(x120)
      fn(x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s121(x122)
      }
    })(((x124 : @kernel.Thm) => @bool.spec(t123, x124))(x125))
  })
  let t119 = @simp.rewrite_tac(@list.List([@analysis.real_lt_01()]))
  let t115 = @term_syntax.parse_term("real_of_num(1)")
  let t118 = @tactics.first_x_assum(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s113 = @tactics.mp_tac(x112)
      fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s113(x114)
      }
    })(((x116 : @kernel.Thm) => @bool.spec(t115, x116))(x117))
  })
  let t111 = @tactics.repeat_tac(@tactics.strip_tac)
  let t144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.convergent(), @analysis.seq()])), t111), t118), t119), @tactics.strip_tac), t126), t127), t128), t135), t142), t143), @calc_rat.real_arith_tac)
  unbounded_divergent_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Real, (∀ k : Real, ∃ N : Num, ∀ n : Num, n >= N → sum(op_dot_dot(1, n), s) >= k) → !convergent((n : Num) => sum(op_dot_dot(1, n), s))"), t144))
}

///|
let unbounded_divergent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNBOUNDED_DIVERGENT")

///|
/// `UNBOUNDED_DIVERGENT`
pub fn unbounded_divergent() -> @kernel.Thm {
  unbounded_divergent_c.get()
}

///|
/// PRIMERECIP_DIVERGES_NUMSEG
fn step_6() -> Unit raise {
  let t183 = @simp.simp_tac(@list.List([@real.real_le_div(), @analysis.real_pos()]))
  let t182 = @simp.rewrite_tac(@list.List([]))
  let t181 = @tactics.repeat_tac(@tactics.strip_tac)
  let t180 = @tactics.match_mp_tac(@iterate.sum_pos_le_numseg())
  let t179 = @simp.simp_tac(@list.List([@iterate.sum_add_split(), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1")), @real.real_le_addr()]))
  let t175 = @simp.gen_rewrite_rule(fn(x174 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x174
  }, @list.List([@arith.le_exists()]))
  let t176 = @tactics.choose_then(fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s172 = @tactics.subst1_tac(x171)
    fn(x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s172(x173)
    }
  })
  let t178 = @tactics.first_x_assum(fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t176(t175(x177))
  })
  let t170 = @simp.rewrite_tac(@list.List([primerecip_lbound()]))
  let t169 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(1, EXP(32, EXP(2, (N : Num)))), (i : Num) => if prime(i) { real_of_num(1) / real_of_num(i) } else { real_of_num(0) })"))
  let t168 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t167 = @simp.gen_rewrite_tac(fn(x164 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s165 = @equal.land_conv(x164)
    fn(x166 : @kernel.Term) -> @kernel.Thm raise {
      s165(x166)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t163 = @simp.asm_simp_tac(@list.List([@analysis.real_lt_imp_le()]))
  let t162 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num)) * (real_of_num(3) / (real_of_num(32) * ln(real_of_num(32))))"))
  let t161 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t160 = @simp.rewrite_tac(@list.List([@arith.ge(), @realax.real_ge()]))
  let t159 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t158 = @tactics.exists_tac(@term_syntax.parse_term("EXP(32, EXP(2, (N : Num)))"))
  let t155 = @term_syntax.parse_term("(N : Num)")
  let t157 = @tactics.disch_then((x156 : @kernel.Thm) => @tactics.x_choose_tac(t155, x156))
  let t151 = @term_syntax.parse_term("(k : Real)")
  let t154 = @tactics.disch_then(fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s149 = @tactics.mp_tac(x148)
      fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s149(x150)
      }
    })(((x152 : @kernel.Thm) => @bool.spec(t151, x152))(x153))
  })
  let t147 = @simp.simp_tac(@list.List([@real.real_lt_div(), @transc.ln_pos_lt(), @real.real_lt_mul(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t146 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(3) / (real_of_num(32) * ln(real_of_num(32)))"), @analysis.real_arch()))
  let t145 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Real)"))
  let t184 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(unbounded_divergent()), t145), t146), t147), t154), t157), t158), t159), t160), @tactics.strip_tac), t161), t162), t163), t167), t168), t169), t170), t178), t179), t180), t181), t182), @class.cond_cases_tac), t183)
  primerecip_diverges_numseg_c.set(@tactics.prove(@term_syntax.parse_term("!convergent((n : Num) => sum(op_dot_dot(1, n), (i : Num) => if prime(i) { real_of_num(1) / real_of_num(i) } else { real_of_num(0) }))"), t184))
}

///|
let primerecip_diverges_numseg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMERECIP_DIVERGES_NUMSEG")

///|
/// `PRIMERECIP_DIVERGES_NUMSEG`
pub fn primerecip_diverges_numseg() -> @kernel.Thm {
  primerecip_diverges_numseg_c.get()
}

///|
/// PRIMERECIP_DIVERGES
fn step_7() -> Unit raise {
  let t210 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")), @calc_int.real_add_ac()]))
  let t209 = @meson.meson_tac(@list.List([@prime.prime_0(), @int.arith_rule(@term_syntax.parse_term("(1 <= (i : Num)) == !(i == 0)"))]))
  let t208 = @simp.simp_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg(), @sets.in_elim_thm(), @sets.subset()]))
  let t207 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(1, (n : Num))"))
  let t211 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t207), t208), t209), t210])
  let t206 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(p : Num) | prime(p) && p <= (n : Num)})"), fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x204
    @simp.simp_tac(@list.List([@iterate.sum_clauses(), th_1]))
  })
  let t203 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_add_rid()]))
  let t201 = @meson.asm_meson_tac(@list.List([]))
  let t200 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert(), @arith.le()]))
  let t202 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert()])), @tactics.gen_tac), @class.cond_cases_tac), t200), t201), @tactics.all_tac])
  let t199 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Num) | prime(p) && p <= SUC((n : Num))} == (if prime(SUC(n)) { INSERT(SUC(n), {(p : Num) | prime(p) && p <= n}) } else { {(p : Num) | prime(p) && p <= n} })"), fn(x196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s197 = @tactics.subst1_tac(x196)
    fn(x198 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s197(x198)
    }
  })
  let t195 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_numseg(), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t193 = @meson.meson_tac(@list.List([@prime.prime_0()]))
  let t192 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty(), @arith.le()]))
  let t194 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("{(p : Num) | prime(p) && p <= 0} == {}"), fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x190
    @simp.simp_tac(@list.List([@iterate.sum_clauses(), @iterate.sum_triv_numseg(), th, @calc_num.arith()]))
  }), t192), t193), @tactics.all_tac])
  let t188 = @term_syntax.parse_term("(n : Num)")
  let t189 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t188)
  let t187 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t186 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t185 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → !a → !b")))
  let t212 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(primerecip_diverges_numseg()), t185), @tactics.ap_term_tac), t186), t187), t189), @nums.induct_tac), t194), t195), t199), t202), @class.cond_cases_tac), t203), t206), t211)
  primerecip_diverges_c.set(@tactics.prove(@term_syntax.parse_term("!convergent((n : Num) => sum({(p : Num) | prime(p) && p <= n}, (p : Num) => real_of_num(1) / real_of_num(p)))"), t212))
}

///|
let primerecip_diverges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMERECIP_DIVERGES")

///|
/// `PRIMERECIP_DIVERGES`
pub fn primerecip_diverges() -> @kernel.Thm {
  primerecip_diverges_c.get()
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
}
