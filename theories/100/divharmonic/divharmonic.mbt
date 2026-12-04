// Translated from upstream 100/divharmonic.ml; edit this file directly.

///|
/// 100/divharmonic.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// HARMONIC_DIVERGES
fn step_2() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @real.real_of_num_lt()]))
  let t40 = @tactics.pop_assum_list(fn(x39 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s36 = @tactics.mp_tac(x35)
      fn(x37 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s36(x37)
      }
    })(((x38 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x38))(x39))
  })
  let t34 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t33 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t32 = @tactics.repeat_tac(@tactics.strip_tac)
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_le_numseg()), t32), t33), t34), t40), t41), @int.arith_tac)
  let t31 = @tactics.conv_tac(@calc_rat.real_field)
  let t30 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @analysis.real_pos()))
  let t28 = @equal.gsym(@realax.real_of_num_add())
  let t29 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), t28]))
  let t43 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.sum_const_numseg(), @int.arith_rule(@term_syntax.parse_term("2 * (x : Num) + 1 - (x + 1) == x"))])), t29), t30), t31), t42])
  let t27 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot((N : Num) + 1 + 1, 2 * (N + 1)), (i : Num) => real_of_num(1) / real_of_num(2 * (N + 1)))"))
  let t26 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t25 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.mult_2())]))
  let t24 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / real_of_num(2) <= (y : Real) → abs((x : Real) + y - (s : Real)) < real_of_num(1) / real_of_num(4) → !(abs(x - s) < real_of_num(1) / real_of_num(4))")))
  let t23 = @simp.simp_tac(@list.List([@iterate.sum_add_split(), @int.arith_rule(@term_syntax.parse_term("1 <= (N : Num) + 1 + 1"))]))
  let t19 = @term_syntax.parse_term("(N : Num) + 1 + (N + 1)")
  let t22 = @tactics.first_x_assum(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s17 = @tactics.mp_tac(x16)
      fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s17(x18)
      }
    })(((x20 : @kernel.Thm) => @bool.spec(t19, x20))(x21))
  })
  let t15 = @simp.rewrite_tac(@list.List([@arith.le_add()]))
  let t11 = @term_syntax.parse_term("(N : Num) + 1")
  let t14 = @tactics.first_assum(fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s9 = @tactics.mp_tac(x8)
      fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s9(x10)
      }
    })(((x12 : @kernel.Thm) => @bool.spec(t11, x12))(x13))
  })
  let t7 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4 = @term_syntax.parse_term("real_of_num(1) / real_of_num(4)")
  let t44 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2 = @tactics.mp_tac(x1)
      fn(x3 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2(x3)
      }
    })(((x5 : @kernel.Thm) => @bool.spec(t4, x5))(x6))
  })), t7), @tactics.strip_tac), t14), t15), t22), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t23), t24), t25), t26), t27), @tactics.conj_tac), t43)
  harmonic_diverges_c.set(@tactics.prove(@term_syntax.parse_term("!(∃ s : Real, ∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, N <= n → abs(sum(op_dot_dot(1, n), (i : Num) => real_of_num(1) / real_of_num(i)) - s) < e))"), t44))
}

///|
let harmonic_diverges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HARMONIC_DIVERGES")

///|
/// `HARMONIC_DIVERGES`
pub fn harmonic_diverges() -> @kernel.Thm {
  harmonic_diverges_c.get()
}

///|
/// HARMONIC_DIVERGES'
fn step_3() -> Unit raise {
  let t45 = @simp.rewrite_tac(@list.List([@analysis.convergent(), @analysis.seq(), @arith.ge(), harmonic_diverges()]))
  harmonic_diverges_p_c.set(@tactics.prove(@term_syntax.parse_term("!convergent((n : Num) => sum(op_dot_dot(1, n), (i : Num) => real_of_num(1) / real_of_num(i)))"), t45))
}

///|
let harmonic_diverges_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HARMONIC_DIVERGES'")

///|
/// `HARMONIC_DIVERGES'`
pub fn harmonic_diverges_p() -> @kernel.Thm {
  harmonic_diverges_p_c.get()
}

///|
/// HARMONIC_LEMMA
fn step_4() -> Unit raise {
  let t72 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @real.real_of_num_lt()]))
  let t71 = @tactics.pop_assum_list(fn(x70 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s67 = @tactics.mp_tac(x66)
      fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s67(x68)
      }
    })(((x69 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x69))(x70))
  })
  let t65 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t64 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t63 = @tactics.repeat_tac(@tactics.strip_tac)
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_le_numseg()), t63), t64), t65), t71), t72), @int.arith_tac)
  let t62 = @tactics.conv_tac(@calc_rat.real_field)
  let t61 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t60 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t58 = @term_syntax.parse_term("(m : Num)")
  let t59 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("2"), t58]), @arith.exp_eq_0()))
  let t57 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t74 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.sum_const_numseg(), @arith.exp(), @int.arith_rule(@term_syntax.parse_term("2 * (x : Num) + 1 - (x + 1) == x"))])), t57), t59), t60), t61), t62), t73])
  let t56 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(EXP(2, (m : Num)) + 1, EXP(2, SUC(m))), (n : Num) => real_of_num(1) / real_of_num(EXP(2, SUC(m))))"))
  let t55 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t52 = @equal.gsym(@arith.mult_2())
  let t53 = @equal.gsym(@bool.conjunct2(@arith.exp()))
  let t54 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc()), t53, t52]))
  let t49 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(a : Real) <= (x : Real) → (b : Real) - a <= (y : Real) → b <= x + y")))
  let t51 = @tactics.first_x_assum(fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t49(x50))
  })
  let t48 = @simp.simp_tac(@list.List([@iterate.sum_add_split(), @int.arith_rule(@term_syntax.parse_term("1 <= EXP(2, (m : Num)) + 1"))]))
  let t47 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t46 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.mult_2(), @iterate.sum_sing_numseg()]))
  let t75 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_ge()])), @nums.induct_tac), t46), t47), t48), t51), t54), t55), t56), @tactics.conj_tac), t74)
  harmonic_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, sum(op_dot_dot(1, EXP(2, m)), (n : Num) => real_of_num(1) / real_of_num(n)) >= real_of_num(m) / real_of_num(2)"), t75))
}

///|
let harmonic_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HARMONIC_LEMMA")

///|
/// `HARMONIC_LEMMA`
pub fn harmonic_lemma() -> @kernel.Thm {
  harmonic_lemma_c.get()
}

///|
/// LOG_BOUND
fn step_5() -> Unit raise {
  let t88 = @tactics.pop_assum_list(fn(x87 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s84 = @tactics.mp_tac(x83)
      fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s84(x85)
      }
    })(((x86 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x86))(x87))
  })
  let t82 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) / real_of_num(2)"), @transc.real_exp_bound_lemma()))
  let t81 = @simp.asm_simp_tac(@list.List([@transc.ln_mono_le(), @transc.real_exp_pos_lt(), @analysis.real_lt_add(), @analysis.real_lt_01()]))
  let t80 = @simp.gen_rewrite_tac(fn(x77 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s78 = @equal.land_conv(x77)
    fn(x79 : @kernel.Term) -> @kernel.Thm raise {
      s78(x79)
    }
  }, @list.List([@equal.gsym(@transc.ln_exp())]))
  let t76 = @tactics.repeat_tac(@tactics.strip_tac)
  let t89 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_ge()])), t76), t80), t81), t82), t88), @int.arith_tac)
  log_bound_c.set(@tactics.prove(@term_syntax.parse_term("real_of_num(0) < (x : Real) && x < real_of_num(1) → ln(real_of_num(1) + x) >= x / real_of_num(2)"), t89))
}

///|
let log_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOG_BOUND")

///|
/// `LOG_BOUND`
pub fn log_bound() -> @kernel.Thm {
  log_bound_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
