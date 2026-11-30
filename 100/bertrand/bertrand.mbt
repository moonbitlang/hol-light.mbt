// Translated from upstream 100/bertrand.ml; edit this file directly.

///|
/// 100/bertrand.ml:12
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// num_of_float
fn step_2() -> Unit raise {
  let p22 = @lib.float_pow(2.0, 22.0)
  let p44 = @lib.float_pow(2.0, 44.0)
  let p66 = @lib.float_pow(2.0, 66.0)
  let q22 = @num.pow2(22)
  let q44 = @num.pow2(44)
  let q66 = @num.pow2(66)
  num_of_float_c.set(fn(x1 : Double) -> @num.Num raise {
    let x = x1
    let (y0, n) = @lib.float_frexp(x)
    let u0 = (Double::to_int64((y0 * p22)))
    let t2 = Int64::to_double(u0)
    let y1 = ((p22 * y0) - t2)
    let u1 = (Double::to_int64((y1 * p22)))
    let t3 = Int64::to_double(u1)
    let y2 = ((p22 * y1) - t3)
    let u2 = (Double::to_int64((y2 * p22)))
    let t4 = Int64::to_double(u2)
    let y3 = ((p22 * y2) - t4)
    if (y3 != 0.0) {
      raise Failure("num_of_float: inexactness!")
    } else {
      let t7 = @num.pow2(@lib.int64_to_int(n))
      let t6 = @num.div_num(@num.num_of_int64(u2), q66)
      let t5 = @num.div_num(@num.num_of_int64(u1), q44)
      @num.mult_num(@num.add_num(@num.add_num(@num.div_num(@num.num_of_int64(u0), q22), t5), t6), t7)
    }
  })
}

///|
let num_of_float_c : @lib.Cell[(Double) -> @num.Num raise] = @lib.Cell::new("num_of_float")

///|
/// `num_of_float`
pub fn num_of_float(x : Double) -> @num.Num raise {
  (num_of_float_c.get())(x)
}

///|
/// ISQRT
fn step_3() -> Unit raise {
  isqrt_c.set(@pair.new_definition(@term_syntax.parse_term("(ISQRT : (Num) -> Num)((n : Num)) == select((m : Num) => EXP(m, 2) <= n && n < EXP(m + 1, 2))")))
}

///|
let isqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISQRT")

///|
/// `ISQRT`
pub fn isqrt() -> @kernel.Thm {
  isqrt_c.get()
}

///|
/// ISQRT_WORKS
fn step_4() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([@arith.le_square_refl(), @arith.exp_2(), @arith.le_trans()]))
  let t19 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t18 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t16 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @arith.le_0()]))
  let t17 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t16), @tactics.all_tac])
  let t14 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((m : Num) + 1 <= m)")), @arith.not_le()]))
  let t13 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t15 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@arith.num_max()])), t13), t14)])
  let t12 = @tactics.subgoal_then(@term_syntax.parse_term("(∃ m : Num, EXP(m, 2) <= (n : Num)) && (∃ a : Num, ∀ m : Num, EXP(m, 2) <= n → m <= a)"), fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s10 = @tactics.mp_tac(x9)
    fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s10(x11)
    }
  })
  let t8 = @tactics.conv_tac(@class.select_conv)
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([isqrt()]))), t8), t12), t15), @tactics.conj_tac), t17), t18), t19), t20)
  isqrt_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, EXP(ISQRT(n), 2) <= n && n < EXP(ISQRT(n) + 1, 2)"), t21))
}

///|
let isqrt_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISQRT_WORKS")

///|
/// `ISQRT_WORKS`
pub fn isqrt_works() -> @kernel.Thm {
  isqrt_works_c.get()
}

///|
/// ISQRT_0
fn step_5() -> Unit raise {
  let t22 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) <= 0) == (x == 0)")), @arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t23 = @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("0"), isqrt_works())), t22)
  isqrt_0_c.set(@tactics.prove(@term_syntax.parse_term("ISQRT(0) == 0"), t23))
}

///|
let isqrt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISQRT_0")

///|
/// `ISQRT_0`
pub fn isqrt_0() -> @kernel.Thm {
  isqrt_0_c.get()
}

///|
/// ISQRT_UNIQUE
fn step_6() -> Unit raise {
  let t31 = @equal.gsym(@arith.le_antisym())
  let t32 = @tactics.then_tac(@simp.simp_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @arith.exp_mono_lt(), @nums.not_suc(), t31])), @int.arith_tac)
  let t33 = @list.List([@meson.asm_meson_tac(@list.List([@arith.lt_suc_le(), @arith.le_suc_lt(), @arith.let_trans(), @arith.lte_trans()])), t32])
  let t30 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(ISQRT((n : Num)), 2) < EXP((m : Num) + 1, 2) && EXP(m, 2) < EXP(ISQRT(n) + 1, 2)"), fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s28 = @tactics.mp_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  })
  let t26 = @tactics.repeat_tac(@tactics.strip_tac)
  let t25 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t24 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), isqrt_works()))
  let t34 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t24), t25), t26), t30), t33)
  isqrt_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (ISQRT(n) == m) == (EXP(m, 2) <= n && n < EXP(m + 1, 2))"), t34))
}

///|
let isqrt_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISQRT_UNIQUE")

///|
/// `ISQRT_UNIQUE`
pub fn isqrt_unique() -> @kernel.Thm {
  isqrt_unique_c.get()
}

///|
/// ISQRT_SUC
fn step_7() -> Unit raise {
  let t58 = @simp.rewrite_tac(@list.List([@arith.lt_suc_le(), @arith.le_suc_lt()]))
  let t57 = @tactics.first_x_assum(fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s54 = @tactics.subst1_tac(x53)
      fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s54(x55)
      }
    })(@equal.sym(x56))
  })
  let t52 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t51 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), isqrt_works()))
  let t50 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @arith.exp_mono_le(), @arith.exp_mono_lt(), @nums.not_suc()])), @int.arith_tac)])
  let t49 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(ISQRT((n : Num)), 2) < EXP((m : Num), 2) && EXP(m, 2) <= EXP(SUC(ISQRT(n)), 2)"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s47 = @tactics.mp_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  })
  let t45 = @list.List([@tactics.all_tac, @simp.asm_rewrite_tac(@list.List([@arith.le_refl()]))])
  let t44 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) == SUC(ISQRT((n : Num)))"), fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s42 = @tactics.subst_all_tac(x41)
    fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s42(x43)
    }
  })
  let t38 = @term_syntax.parse_term("(m : Num)")
  let t40 = @tactics.pop_assum((x39 : @kernel.Thm) => @tactics.x_choose_tac(t38, x39))
  let t36 = @simp.rewrite_tac(@list.List([@arith.exp_2(), @equal.gsym(@arith.add1()), @arith.mult_clauses(), @arith.add_clauses(), @arith.lt_suc()]))
  let t37 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.conjunct2(@bool.spec(@term_syntax.parse_term("(n : Num)"), isqrt_works()))), t36), @int.arith_tac)])
  let t35 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([isqrt_works(), @int.arith_rule(@term_syntax.parse_term("(a : Num) <= (n : Num) && n < (b : Num) && !(SUC(n) == a) && !(SUC(n) == b) → a <= SUC(n) && SUC(n) < b"))]))])
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([isqrt_unique()]))), @class.cond_cases_tac), t35), @tactics.conj_tac), t37), t40), t44), t45), t49), t50), t51), t52), t57), t58)
  isqrt_suc_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ISQRT(SUC(n)) == (if (∃ m : Num, SUC(n) == EXP(m, 2)) { SUC(ISQRT(n)) } else { ISQRT(n) })"), t59))
}

///|
let isqrt_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISQRT_SUC")

///|
/// `ISQRT_SUC`
pub fn isqrt_suc() -> @kernel.Thm {
  isqrt_suc_c.get()
}

///|
/// LN_2_COMPOSITION
fn step_8() -> Unit raise {
  let t63 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t60 = @equal.gsym(@transc.ln_div())
  let t61 = @equal.gsym(@transc.ln_mul())
  let t62 = @list.List([@equal.gsym(@transc.ln_pow()), t61, t60, @real.real_pow_lt(), @realax.real_div(), @analysis.real_lt_add(), @real.real_lt_mul(), @real.real_lt_inv_eq(), @real.real_of_num_lt(), @calc_num.arith()])
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@simp.gen_simplify_conv(@simp.top_depth_sqconv, @simp.basic_ss(@list.List([])), 4, t62)), @tactics.ap_term_tac), t63)
  ln_2_composition_c.set(@tactics.prove(@term_syntax.parse_term("ln(real_of_num(2)) == real_of_num(7) * ln(real_of_num(1) + inv(real_of_num(8))) - real_of_num(2) * ln(real_of_num(1) + inv(real_of_num(24))) - real_of_num(4) * ln(real_of_num(1) + inv(real_of_num(80)))"), t64))
}

///|
let ln_2_composition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_2_COMPOSITION")

///|
/// `LN_2_COMPOSITION`
pub fn ln_2_composition() -> @kernel.Thm {
  ln_2_composition_c.get()
}

///|
/// LN_N_CONV
fn step_9() -> Unit raise {
  let t68 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t67 = @tactics.match_mp_tac(@real.real_pow_nz())
  let t66 = @tactics.match_mp_tac(@real.real_div_lmul())
  let t65 = @tactics.conv_tac(@equal.sym_conv)
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t65), t66), t67), t68)
  let pth = @tactics.prove(@term_syntax.parse_term("(x : Real) == pow(real_of_num(1) + inv(real_of_num(8)), (n : Num)) * (x / pow(real_of_num(1) + inv(real_of_num(8)), n))"), t69)
  let t70 = @simp.simp_tac(@list.List([@transc.ln_mul(), @transc.ln_pow(), @real.real_lt_div(), @real.real_pow_lt(), @calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + inv(real_of_num(8))"))]))
  let t71 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + ((x : Real) - real_of_num(1)) == x"))])), t70)
  let qth = @tactics.prove(@term_syntax.parse_term("real_of_num(0) < (x : Real) → ln(pow(real_of_num(1) + inv(real_of_num(8)), (n : Num)) * (x / pow(real_of_num(1) + inv(real_of_num(8)), n))) == real_of_num(n) * ln(real_of_num(1) + inv(real_of_num(8))) + ln(real_of_num(1) + (x / pow(real_of_num(1) + inv(real_of_num(8)), n) - real_of_num(1)))"), t71)
  let ln_tm = @term_syntax.parse_term("ln")
  let x_tm = @term_syntax.parse_term("(x : Real)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  ln_n_conv_c.set(fn(x72 : @kernel.Term) -> @kernel.Thm raise {
    let tm0 = x72
    let (ltm, tm) = @kernel.dest_comb(tm0)
    if (ltm != ln_tm) {
      raise Failure("expected ln(ratconst)")
    } else {
      let x = @calc_int.rat_of_term(tm)
      fn dlog(x73 : Int64, x74 : @num.Num) -> Int64 raise {
        let n = x73
        let y = x74
        let y_p = @num.add_num(y, @num.div_num(y, @num.num_of_int64(8L)))
        if @num.lt_num(y_p, x) {
          dlog((n + 1L), y_p)
        } else {
          n
        }
      }
      let n_1 = dlog(0L, @num.num_of_int64(1L))
      let th1 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral(n_1), n_tm), (tm, x_tm)]), pth)
      let th2 = @equal.ap_term(ltm, th1)
      let t76 = @kernel.rand(@kernel.concl(th2))
      let th3 = @drule.part_match(fn(x75 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhs(@kernel.rand(x75))
      }, qth)(t76)
      let th4 = @bool.mp(th3, @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(@equal.lhand(@kernel.concl(th3)))))
      let th5 = @kernel.trans(th2, th4)
      @equal.conv_rule(@lib.funpow(4, fn(x77 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s78 = @equal.rand_conv(x77)
        fn(x79 : @kernel.Term) -> @kernel.Thm raise {
          s78(x79)
        }
      }, @calc_rat.real_rat_reduce_conv), th5)
    }
  })
}

///|
let ln_n_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("LN_N_CONV")

///|
/// `LN_N_CONV`
pub fn ln_n_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (ln_n_conv_c.get())(x)
}

///|
/// LN_N2_CONV
fn step_10() -> Unit raise {
  let t83 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t82 = @tactics.match_mp_tac(@real.real_pow_nz())
  let t81 = @tactics.match_mp_tac(@real.real_div_lmul())
  let t80 = @tactics.conv_tac(@equal.sym_conv)
  let t84 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t80), t81), t82), t83)
  let pth = @tactics.prove(@term_syntax.parse_term("(x : Real) == pow(real_of_num(2), (n : Num)) * (x / pow(real_of_num(2), n))"), t84)
  let t85 = @simp.simp_tac(@list.List([@transc.ln_mul(), @transc.ln_pow(), @real.real_lt_div(), @real.real_pow_lt(), @calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t86 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + ((x : Real) - real_of_num(1)) == x"))])), t85)
  let qth = @tactics.prove(@term_syntax.parse_term("real_of_num(0) < (x : Real) → ln(pow(real_of_num(2), (n : Num)) * (x / pow(real_of_num(2), n))) == real_of_num(n) * ln(real_of_num(2)) + ln(real_of_num(1) + (x / pow(real_of_num(2), n) - real_of_num(1)))"), t86)
  let ln_tm = @term_syntax.parse_term("ln")
  let x_tm = @term_syntax.parse_term("(x : Real)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  ln_n2_conv_c.set(fn(x87 : @kernel.Term) -> @kernel.Thm raise {
    let tm0 = x87
    let (ltm, tm) = @kernel.dest_comb(tm0)
    if (ltm != ln_tm) {
      raise Failure("expected ln(ratconst)")
    } else {
      let x = @calc_int.rat_of_term(tm)
      fn dlog(x88 : Int64, x89 : @num.Num) -> Int64 raise {
        let n = x88
        let y = x89
        let y_p = @num.mult_num(y, @num.num_of_int64(2L))
        if @num.lt_num(y_p, x) {
          dlog((n + 1L), y_p)
        } else {
          n
        }
      }
      let n_1 = dlog(0L, @num.num_of_int64(1L))
      let th1 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral(n_1), n_tm), (tm, x_tm)]), pth)
      let th2 = @equal.ap_term(ltm, th1)
      let t91 = @kernel.rand(@kernel.concl(th2))
      let th3 = @drule.part_match(fn(x90 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhs(@kernel.rand(x90))
      }, qth)(t91)
      let th4 = @bool.mp(th3, @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(@equal.lhand(@kernel.concl(th3)))))
      let th5 = @kernel.trans(th2, th4)
      let th6 = @equal.conv_rule(@lib.funpow(4, fn(x92 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s93 = @equal.rand_conv(x92)
        fn(x94 : @kernel.Term) -> @kernel.Thm raise {
          s93(x94)
        }
      }, @calc_rat.real_rat_reduce_conv), th5)
      let th7 = @equal.conv_rule(@lib.funpow(3, fn(x95 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s96 = @equal.rand_conv(x95)
        fn(x97 : @kernel.Term) -> @kernel.Thm raise {
          s96(x97)
        }
      }, @calc_rat.real_rat_reduce_conv), th6)
      @equal.conv_rule(@equal.rand_conv(@equal.once_depth_conv(ln_n_conv)), th7)
    }
  })
}

///|
let ln_n2_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("LN_N2_CONV")

///|
/// `LN_N2_CONV`
pub fn ln_n2_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (ln_n2_conv_c.get())(x)
}

///|
/// FLOOR_DOUBLE_NUM
fn step_11() -> Unit raise {
  let t126 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq(), @realax.real_mul_lid(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t125 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) < (a : Real) → (n : Real) + a <= (c : Real) → n + b < c")))
  let t124 = @simp.simp_tac(@list.List([@floor.real_lt_integers(), @floor.floor(), @floor.integer_closed()]))
  let t123 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_of_num_lt()]))
  let t122 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num((n : Num)) / real_of_num((r : Num)) < floor(real_of_num(n) / real_of_num(r)) + real_of_num(1)"))
  let t120 = @simp.simp_tac(@list.List([@analysis.real_le_mul(), @analysis.real_pos(), @real.real_le_inv_eq()]))
  let t119 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_add_rdistrib(), @real.real_le_addr()]))
  let t118 = @simp.asm_rewrite_tac(@list.List([]))
  let t117 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num)) / real_of_num((r : Num))"))
  let t121 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t117), t118), t119), t120), @tactics.all_tac])
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @simp.simp_tac(@list.List([]))
  let t114 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num((n : Num)) / real_of_num((r : Num))"), @floor.floor()))
  let t113 = @simp.rewrite_tac(@list.List([@equal.gsym(@floor.floor_unique())]))
  let t112 = @tactics.conv_tac(@equal.sym_conv)
  let t110 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div()), @floor.floor_double()]))
  let t108 = @equal.gsym(@realax.real_mul_assoc())
  let t109 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_add_ldistrib()), t108, @realax.real_div()]))
  let t107 = @list.List([@simp.simp_tac(@list.List([@realax.real_add_ldistrib(), @real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith_eq()])), @tactics.all_tac])
  let t106 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * real_of_num((n : Num)) + real_of_num((d : Num)) == real_of_num(2) * (real_of_num(n) + real_of_num(d) / real_of_num(2))"), fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s104 = @tactics.subst1_tac(x103)
    fn(x105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s104(x105)
    }
  })
  let t102 = @equal.gsym(@realax.real_of_num_mul())
  let t111 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t102])), t106), t107), t109), t110)])
  let t101 = @tactics.subgoal_then(@term_syntax.parse_term("floor(real_of_num((n : Num)) / real_of_num((r : Num))) == floor((real_of_num(n) + real_of_num((d : Num)) / real_of_num(2)) / real_of_num(r))"), fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s99 = @tactics.subst1_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  })
  let t127 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t101), t111), t112), t113), t114), t115), t116), t121), t122), t123), t124), t125), t126)
  floor_double_num_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ r : Num, ∀ d : Num, d < 2 && 0 < r → real_of_num(2) * floor(real_of_num(n) / real_of_num(r)) <= floor(real_of_num(2 * n + d) / real_of_num(r)) && floor(real_of_num(2 * n + d) / real_of_num(r)) <= real_of_num(2) * floor(real_of_num(n) / real_of_num(r)) + real_of_num(1)"), t127))
}

///|
let floor_double_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOOR_DOUBLE_NUM")

///|
/// `FLOOR_DOUBLE_NUM`
pub fn floor_double_num() -> @kernel.Thm {
  floor_double_num_c.get()
}

///|
/// LN_FACT
fn step_12() -> Unit raise {
  let t130 = @simp.rewrite_tac(@list.List([@arith.add_ac(), @calc_int.real_add_ac()]))
  let t129 = @simp.asm_rewrite_tac(@list.List([@arith.add1()]))
  let t128 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), @transc.ln_mul(), @real.real_of_num_lt(), @arith.fact_lt(), @arith.lt_0()]))
  let t131 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.fact(), @analysis.sum(), @transc.ln_1()]))), t128), t129), t130)
  ln_fact_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ln(real_of_num(FACT(n))) == sum((1, n), (d : Num) => ln(real_of_num(d)))"), t131))
}

///|
let ln_fact_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_FACT")

///|
/// `LN_FACT`
pub fn ln_fact() -> @kernel.Thm {
  ln_fact_c.get()
}

///|
/// LN_FACT_BOUNDS
fn step_13() -> Unit raise {
  let t263 = @simp.asm_rewrite_tac(@list.List([@arith.add1(), ln_fact()]))
  let t262 = @simp.rewrite_tac(@list.List([@nums.not_suc()]))
  let t260 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) - (c : Real) - (a - c) == b")), @analysis.real_le_refl()]))
  let t259 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t258 = @simp.rewrite_tac(@list.List([@analysis.sum(), @arith.add_clauses()]))
  let t257 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 + (n : Num) == SUC(1 + n)"))]))
  let t256 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @analysis.sum_2(), @analysis.sum_1(), @transc.ln_1(), @calc_int.real_add_rid()]))
  let t255 = @simp.once_rewrite_tac(@list.List([@analysis.sum_diff()]))
  let t252 = @term_syntax.parse_term("1")
  let t253 = @term_syntax.parse_term("(m : Num)")
  let t254 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t253, t252]), @analysis.sum_reindex()))]))
  let t251 = @simp.rewrite_tac(@list.List([@analysis.sum_sub()]))
  let t248 = @int.arith_rule(@term_syntax.parse_term("!((r : Num) == 0) == (1 <= r)"))
  let t249 = @simp.asm_simp_tac(@list.List([@real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (r : Num)) == (1 <= r)")), t248]))
  let t247 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@transc.ln_mono_lt(), @realarith.real_lt_trans()]))])
  let t246 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((r : Num)) && real_of_num(r) < (k : (Num) -> Real)(r) && k(r) < real_of_num(r + 1)"), fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s244 = @tactics.mp_tac(x243)
    fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s244(x245)
    }
  })
  let t242 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (b : Real) && b < (c : Real) → abs(c - b) <= c - a")))
  let t241 = @simp.rewrite_tac(@list.List([]))
  let t240 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t250 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t240), @tactics.strip_tac), t241), t242), t246), t247), t249), @tactics.all_tac])
  let t239 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, (n : Num)), (i : Num) => ln(real_of_num(i + 1)) - ln(real_of_num(i)))"))
  let t238 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t237 = @simp.rewrite_tac(@list.List([@analysis.abs_sum()]))
  let t236 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, (n : Num)), (n : Num) => abs(ln(real_of_num(n + 1)) - ln((k : (Num) -> Real)(n))))"))
  let t235 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t234 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_sub())]))
  let t232 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t231 = @simp.rewrite_tac(@list.List([@analysis.sum_reindex()]))
  let t230 = @simp.gen_rewrite_tac((x229 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x226 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s227 = @equal.land_conv(x226)
    fn(x228 : @kernel.Term) -> @kernel.Thm raise {
      s227(x228)
    }
  }, x229), @list.List([@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("0 + 1")))]))
  let t225 = @simp.rewrite_tac(@list.List([@analysis.sum_1(), @arith.add_clauses(), @transc.ln_1(), @analysis.real_sub_rzero()]))
  let t233 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x222 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s223 = @equal.rand_conv(x222)
    fn(x224 : @kernel.Term) -> @kernel.Thm raise {
      s223(x224)
    }
  }, @list.List([@analysis.sum_diff()])), t225), t230), t231), t232), @tactics.all_tac])
  let t221 = @tactics.subgoal_then(@term_syntax.parse_term("sum((1, (n : Num) + 1), (i : Num) => ln(real_of_num(i))) == sum((1, n), (i : Num) => ln(real_of_num(i + 1)))"), fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s219 = @tactics.subst1_tac(x218)
    fn(x220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s219(x220)
    }
  })
  let t217 = @tactics.first_assum(fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x204
    @simp.gen_rewrite_tac(fn(x216 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x212 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x206 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s207 = @equal.land_conv(x206)
          fn(x208 : @kernel.Term) -> @kernel.Thm raise {
            s207(x208)
          }
        })((fn(x209 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s210 = @equal.rand_conv(x209)
          fn(x211 : @kernel.Term) -> @kernel.Thm raise {
            s210(x211)
          }
        })(x212))
      })((fn(x213 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s214 = @equal.rand_conv(x213)
        fn(x215 : @kernel.Term) -> @kernel.Thm raise {
          s214(x215)
        }
      })(x216))
    }, @list.List([@equal.gsym(th)]))
  })
  let t203 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - ((y : Real) - (z : Real))) <= (a : Real) → abs(x - (y - (z + real_of_num(1)))) <= real_of_num(1) + a")))
  let t261 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x202 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x195 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s196 = @equal.land_conv(x195)
      fn(x197 : @kernel.Term) -> @kernel.Thm raise {
        s196(x197)
      }
    })(((x201 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s199 = @equal.rand_conv(x198)
      fn(x200 : @kernel.Term) -> @kernel.Thm raise {
        s199(x200)
      }
    }, x201))(x202))
  }, @list.List([@equal.gsym(@realax.real_of_num_add())]))), t203), t217), t221), t233), t234), t235), t236), t237), t238), t239), @tactics.conj_tac), t250), t251), t254), t255), t256), t257), t258), t259), t260), @tactics.all_tac])
  let t194 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, abs(sum((1, n + 1), (i : Num) => ln(real_of_num(i))) - (real_of_num(n + 1) * ln(real_of_num(n + 1)) - real_of_num(n + 1))) <= real_of_num(1) + ln(real_of_num(n + 1))"), fn(x191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s192 = @tactics.assume_tac(x191)
    fn(x193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s192(x193)
    }
  })
  let t190 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (b : Real) + (c : Real) * real_of_num(1)) == (b == a - c)"))]))
  let t189 = @simp.rewrite_tac(@list.List([@arith.add1(), @analysis.sum_reindex(), @analysis.sum_const()]))
  let t188 = @tactics.conv_tac(@equal.land_conv(@equal.binder_conv(@equal.rand_conv(@equal.rand_conv(@equal.land_conv(@equal.land_conv(@calc_num.num_conv)))))))
  let t187 = @simp.rewrite_tac(@list.List([@analysis.sum_add()]))
  let t185 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t184 = @simp.asm_rewrite_tac(@list.List([]))
  let t183 = @tactics.disch_then(fn(x180 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s181 = @tactics.subst1_tac(x180)
    fn(x182 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s181(x182)
    }
  })
  let t179 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) == (c : Real)) == (a == b + c)"))]))
  let t178 = @tactics.disch_then(fn(x177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x176 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s174 = @tactics.mp_tac(x173)
        fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s174(x175)
        }
      })(@lib.last(x176))
    })(@bool.conjuncts_rule(x177))
  })
  let t171 = @int.arith_rule(@term_syntax.parse_term("SUC((n : Num) + 1) == n + 2"))
  let t172 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 + 1 == n + 2")), t171]))
  let t170 = @simp.rewrite_tac(@list.List([@arith.add_eq_0(), @calc_num.arith_eq()]))
  let t166 = @term_syntax.parse_term("(n : Num) + 1")
  let t169 = @tactics.first_x_assum(fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s164 = @tactics.mp_tac(x163)
      fn(x165 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s164(x165)
      }
    })(((x167 : @kernel.Thm) => @bool.spec(t166, x167))(x168))
  })
  let t162 = @simp.rewrite_tac(@list.List([@analysis.sum(), @arith.add_clauses(), @transc.ln_1(), @analysis.real_mul_rzero()]))
  let t186 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@nums.not_suc()]))), t162), t169), t170), t172), t178), t179), t183), t184), t185), @tactics.all_tac])
  let t161 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(n + 1) * ln(real_of_num(n + 1)) == sum((1, n), (i : Num) => ln((k : (Num) -> Real)(i)) + real_of_num(1))"), fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s159 = @tactics.mp_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  })
  let t155 = @term_syntax.parse_term("(k : (Num) -> Real)")
  let t157 = @tactics.disch_then((x156 : @kernel.Thm) => @tactics.x_choose_tac(t155, x156))
  let t154 = @simp.rewrite_tac(@list.List([@class.right_imp_exists_thm(), @class.skolem_thm()]))
  let t152 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t151 = @simp.asm_rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t150 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t149 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t148 = @tactics.disch_then(@tactics.match_mp_tac)
  let t147 = @simp.simp_tac(@list.List([@realax.real_mul_lid(), @analysis.real_mul_rid(), @realax.real_mul_linv(), @analysis.real_lt_imp_nz()]))
  let t145 = @transc.diff_conv(@term_syntax.parse_term("(x : Real) => x * ln(x)"))
  let t146 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), t145))
  let t144 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t143 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < a + real_of_num(1)"))]))
  let t142 = @tactics.disch_then(@tactics.match_mp_tac)
  let t141 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t140 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) + real_of_num(1) - n == real_of_num(1)"))]))
  let t139 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t135 = @term_syntax.parse_term("real_of_num((n : Num) + 1)")
  let t136 = @term_syntax.parse_term("real_of_num((n : Num))")
  let t137 = @term_syntax.parse_term("(x : Real) => ln(x) + real_of_num(1)")
  let t138 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => x * ln(x)"), t137, t136, t135]), @analysis.mvt_alt()))
  let t153 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t138), t139), t140), t141), t142), t143), t144), @tactics.strip_tac), t146), t147), t148), t149), t150), t151), t152), @int.arith_tac), @tactics.all_tac])
  let t264 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, !(n == 0) → (∃ z : Real, real_of_num(n) < z && z < real_of_num(n + 1) && real_of_num(n + 1) * ln(real_of_num(n + 1)) - real_of_num(n) * ln(real_of_num(n)) == ln(z) + real_of_num(1))"), fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s133 = @tactics.mp_tac(x132)
    fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s133(x134)
    }
  }), t153), t154), t157), t161), t186), t187), t188), t189), t190), @tactics.disch_tac), t194), t261), @nums.induct_tac), t262), t263)
  ln_fact_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → abs(ln(real_of_num(FACT(n))) - (real_of_num(n) * ln(real_of_num(n)) - real_of_num(n))) <= real_of_num(1) + ln(real_of_num(n))"), t264))
}

///|
let ln_fact_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_FACT_BOUNDS")

///|
/// `LN_FACT_BOUNDS`
pub fn ln_fact_bounds() -> @kernel.Thm {
  ln_fact_bounds_c.get()
}

///|
/// primepow
fn step_14() -> Unit raise {
  primepow_c.set(@pair.new_definition(@term_syntax.parse_term("(primepow : (Num) -> Bool)((q : Num)) == (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && q == EXP(p, k))")))
}

///|
let primepow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("primepow")

///|
/// `primepow`
pub fn primepow() -> @kernel.Thm {
  primepow_c.get()
}

///|
/// aprimedivisor
fn step_15() -> Unit raise {
  aprimedivisor_c.set(@pair.new_definition(@term_syntax.parse_term("(aprimedivisor : (Num) -> Num)((q : Num)) == select((p : Num) => prime(p) && divides(p, q))")))
}

///|
let aprimedivisor_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("aprimedivisor")

///|
/// `aprimedivisor`
pub fn aprimedivisor() -> @kernel.Thm {
  aprimedivisor_c.get()
}

///|
/// PRIMEPOW_GE_2
fn step_16() -> Unit raise {
  let t287 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t286 = @simp.rewrite_tac(@list.List([@arith.le_exp()]))
  let t285 = @simp.gen_rewrite_tac(fn(x282 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s283 = @equal.land_conv(x282)
    fn(x284 : @kernel.Term) -> @kernel.Thm raise {
      s283(x284)
    }
  }, @list.List([@equal.gsym(@arith.exp_1())]))
  let t281 = @simp.asm_simp_tac(@list.List([@prime.prime_ge_2()]))
  let t280 = @tactics.exists_tac(@term_syntax.parse_term("(p : Num)"))
  let t279 = @tactics.match_mp_tac(@arith.le_trans())
  let t278 = @tactics.disch_then(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s276 = @tactics.subst1_tac(x275)
    fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s276(x277)
    }
  })
  let t274 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s269 = @tactics.assume_tac(x268)
    fn(x270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s269(x270)
    }
  }, fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s272 = @tactics.mp_tac(x271)
    fn(x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s272(x273)
    }
  })))
  let t265 = @term_syntax.parse_term("(k : Num)")
  let t266 = @term_syntax.parse_term("(p : Num)")
  let t267 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(q : Num)"), t266, t265]))
  let t288 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([primepow(), @theorems.left_imp_exists_thm()])), t267), t274), t278), t279), t280), t281), t285), t286), @class.cond_cases_tac), t287)
  primepow_ge_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ q : Num, primepow(q) → 2 <= q"), t288))
}

///|
let primepow_ge_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMEPOW_GE_2")

///|
/// `PRIMEPOW_GE_2`
pub fn primepow_ge_2() -> @kernel.Thm {
  primepow_ge_2_c.get()
}

///|
/// PRIMEPOW_0
fn step_17() -> Unit raise {
  let t289 = @meson.meson_tac(@list.List([@calc_num.num_reduce_conv(@term_syntax.parse_term("2 <= 0")), primepow_ge_2()]))
  primepow_0_c.set(@tactics.prove(@term_syntax.parse_term("!primepow(0)"), t289))
}

///|
let primepow_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMEPOW_0")

///|
/// `PRIMEPOW_0`
pub fn primepow_0() -> @kernel.Thm {
  primepow_0_c.get()
}

///|
/// APRIMEDIVISOR_PRIMEPOW
fn step_18() -> Unit raise {
  let t301 = @meson.asm_meson_tac(@list.List([@prime.divides_refl(), @prime.divides_rmul(), @prime.prime_divexp(), @prime.prime_divprod(), @int.prime(), @prime.prime_1()]))
  let t300 = @simp.rewrite_tac(@list.List([@arith.exp()]))
  let t297 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → k == SUC(k - 1)")))
  let t299 = @tactics.first_assum(fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s295 = @tactics.subst1_tac(x294)
      fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s295(x296)
      }
    })(t297(x298))
  })
  let t293 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t292 = @simp.rewrite_tac(@list.List([]))
  let t291 = @tactics.match_mp_tac(@class.select_unique())
  let t290 = @simp.rewrite_tac(@list.List([aprimedivisor()]))
  let t302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t290), t291), t292), t293), t299), t300), t301)
  aprimedivisor_primepow_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ k : Num, prime(p) && 1 <= k → aprimedivisor(EXP(p, k)) == p"), t302))
}

///|
let aprimedivisor_primepow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("APRIMEDIVISOR_PRIMEPOW")

///|
/// `APRIMEDIVISOR_PRIMEPOW`
pub fn aprimedivisor_primepow() -> @kernel.Thm {
  aprimedivisor_primepow_c.get()
}

///|
/// APRIMEDIVISOR
fn step_19() -> Unit raise {
  let t305 = @simp.asm_simp_tac(@list.List([@prime.prime_factor()]))
  let t304 = @tactics.conv_tac(@class.select_conv)
  let t303 = @simp.rewrite_tac(@list.List([aprimedivisor()]))
  let t306 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t303), t304), t305)
  aprimedivisor_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 1) → prime(aprimedivisor(n)) && divides(aprimedivisor(n), n)"), t306))
}

///|
let aprimedivisor_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("APRIMEDIVISOR")

///|
/// `APRIMEDIVISOR`
pub fn aprimedivisor_v1() -> @kernel.Thm {
  aprimedivisor_v1_c.get()
}

///|
/// BIG_POWER_LEMMA
fn step_20() -> Unit raise {
  let t319 = @term_syntax.parse_term("(m : Num)")
  let t320 = @tactics.spec_tac(@term_syntax.parse_term("EXP(2, (n : Num))"), t319)
  let t318 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t316 = @term_syntax.parse_term("(n : Num)")
  let t317 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("2"), t316]), @arith.exp_eq_0()))
  let t315 = @simp.rewrite_tac(@list.List([@arith.exp()]))
  let t314 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) <= EXP(2, SUC(n))"))
  let t313 = @simp.rewrite_tac(@list.List([@arith.exp(), @calc_num.arith()]))
  let t311 = @term_syntax.parse_term("(n : Num)")
  let t312 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t311)
  let t310 = @simp.asm_rewrite_tac(@list.List([@arith.exp_mono_le(), @nums.not_suc()]))
  let t309 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, SUC((n : Num)))"))
  let t308 = @tactics.match_mp_tac(@arith.le_trans())
  let t307 = @tactics.exists_tac(@term_syntax.parse_term("SUC((n : Num))"))
  let t321 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t307), t308), t309), t310), t312), @nums.induct_tac), t313), t314), t315), t317), t318), t320), @int.arith_tac)
  big_power_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, 2 <= m → (∃ k : Num, n <= EXP(m, k))"), t321))
}

///|
let big_power_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BIG_POWER_LEMMA")

///|
/// `BIG_POWER_LEMMA`
pub fn big_power_lemma() -> @kernel.Thm {
  big_power_lemma_c.get()
}

///|
/// PRIME_PRIMEPOW
fn step_21() -> Unit raise {
  let t322 = @meson.meson_tac(@list.List([@int.prime(), primepow(), @arith.le_refl(), @arith.exp_1()]))
  prime_primepow_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, prime(p) → primepow(p)"), t322))
}

///|
let prime_primepow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIME_PRIMEPOW")

///|
/// `PRIME_PRIMEPOW`
pub fn prime_primepow() -> @kernel.Thm {
  prime_primepow_c.get()
}

///|
/// `bezout`
pub fn bezout(x323 : @num.Num, x324 : @num.Num) -> ((@num.Num, @num.Num)) raise {
  let (m, n) = (x323, x324)
  if @num.eq_num(m, @num.num_of_int64(0L)) {
    let t325 = @num.num_of_int64(1L)
    (@num.num_of_int64(0L), t325)
  } else {
    if @num.eq_num(n, @num.num_of_int64(0L)) {
      let t326 = @num.num_of_int64(0L)
      (@num.num_of_int64(1L), t326)
    } else {
      if @num.le_num(m, n) {
        let q = @num.quo_num(n, m)
        let r = @num.mod_num(n, m)
        let (x, y) = bezout(m, r)
        (@num.sub_num(x, @num.mult_num(q, y)), y)
      } else {
        let (x_1, y_1) = bezout(n, m)
        (y_1, x_1)
      }
    }
  }
}

///|
/// PRIMEPOW_CONV
fn step_22() -> Unit raise {
  let t327 = @meson.meson_tac(@list.List([@arith.exp_eq_0(), @prime.prime_0()]))
  let t328 = @tactics.then_tac(@simp.rewrite_tac(@list.List([primepow()])), t327)
  let pth0 = @tactics.prove(@term_syntax.parse_term("primepow(0) == false"), t328)
  let t329 = @meson.meson_tac(@list.List([@arith.exp_eq_1(), @prime.prime_1(), @calc_num.num_reduce_conv(@term_syntax.parse_term("1 <= 0"))]))
  let t330 = @tactics.then_tac(@simp.rewrite_tac(@list.List([primepow()])), t329)
  let pth1 = @tactics.prove(@term_syntax.parse_term("primepow(1) == false"), t330)
  let t331 = @meson.meson_tac(@list.List([primepow()]))
  let pth2 = @tactics.prove(@term_syntax.parse_term("prime((p : Num)) → 1 <= (k : Num) && (q : Num) == EXP(p, k) → primepow(q) == true"), t331)
  let t399 = @meson.asm_meson_tac(@list.List([@prime.divides_add_revr(), @int.divides(), @arith.mult_ac(), @int.divides_one(), @int.prime()]))
  let t398 = @list.List([@meson.asm_meson_tac(@list.List([@int.prime()])), @tactics.all_tac])
  let t396 = @tactics.conjuncts_then(fn(x393 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s394 = @tactics.subst_all_tac(x393)
    fn(x395 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s394(x395)
    }
  })
  let t397 = @tactics.subgoal_then(@term_syntax.parse_term("(P_p : Num) == (P : Num) && (P_r : Num) == P"), t396)
  let t391 = @meson.asm_meson_tac(@list.List([@int.divides(), @arith.mult_ac()]))
  let t390 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))
  let t392 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@prime.prime_divexp())), t390), t391), @tactics.all_tac])
  let t389 = @tactics.subgoal_then(@term_syntax.parse_term("divides((P_p : Num), (P : Num)) && divides((P_r : Num), P)"), fn(x386 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s387 = @tactics.assume_tac(x386)
    fn(x388 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s387(x388)
    }
  })
  let t385 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d_r : Num)"))(fn(x382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s383 = @tactics.subst_all_tac(x382)
    fn(x384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s383(x384)
    }
  }))
  let t381 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s376 = @tactics.assume_tac(x375)
    fn(x377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s376(x377)
    }
  }, fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s379 = @tactics.mp_tac(x378)
    fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s379(x380)
    }
  }))
  let t374 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P_r : Num)"))(fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s372 = @tactics.mp_tac(x371)
    fn(x373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s372(x373)
    }
  }))
  let t370 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d_p : Num)"))(fn(x367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s368 = @tactics.subst_all_tac(x367)
    fn(x369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s368(x369)
    }
  }))
  let t366 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x360 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s361 = @tactics.assume_tac(x360)
    fn(x362 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s361(x362)
    }
  }, fn(x363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s364 = @tactics.mp_tac(x363)
    fn(x365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s364(x365)
    }
  }))
  let t359 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t358 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P_p : Num)"))(fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s356 = @tactics.mp_tac(x355)
    fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s356(x357)
    }
  }))
  let t354 = @simp.asm_rewrite_tac(@list.List([]))
  let t353 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Num)"), @prime.prime_factor()))
  let t352 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Num)"), @prime.prime_factor()))
  let t351 = @tactics.disch_then(fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s349 = @tactics.subst_all_tac(x348)
    fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s349(x350)
    }
  })
  let t347 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s342 = @tactics.assume_tac(x341)
    fn(x343 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s342(x343)
    }
  }, fn(x344 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s345 = @tactics.mp_tac(x344)
    fn(x346 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s345(x346)
    }
  })))
  let t340 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s338 = @tactics.mp_tac(x337)
    fn(x339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s338(x339)
    }
  }))
  let t336 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P : Num)"))(fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s334 = @tactics.mp_tac(x333)
    fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s334(x335)
    }
  }))
  let t332 = @simp.rewrite_tac(@list.List([primepow()]))
  let t400 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t332), t336), t340), t347), t351), t352), t353), t354), t358), t359), t366), t370), t374), t381), t385), t389), t392), t397), t398), t399)
  let pth3 = @tactics.prove(@term_syntax.parse_term("(p : Num) * (x : Num) == (r : Num) * (y : Num) + 1 && !(p == 1) && !(r == 1) && (q : Num) == p * (r * (d : Num)) → primepow(q) == false"), t400)
  let p_tm = @term_syntax.parse_term("(p : Num)")
  let k_tm = @term_syntax.parse_term("(k : Num)")
  let q_tm = @term_syntax.parse_term("(q : Num)")
  let r_tm = @term_syntax.parse_term("(r : Num)")
  let d_tm = @term_syntax.parse_term("(d : Num)")
  let x_tm = @term_syntax.parse_term("(x : Num)")
  let y_tm = @term_syntax.parse_term("(y : Num)")
  let primepow_tm = @term_syntax.parse_term("primepow")
  primepow_conv_c.set(fn(x401 : @kernel.Term) -> @kernel.Thm raise {
    let tm0 = x401
    let (ptm, tm) = @kernel.dest_comb(tm0)
    if (ptm != primepow_tm) {
      raise Failure("expected primepow(numeral)")
    } else {
      let q = @basics.dest_numeral(tm)
      if @num.eq_num(q, @num.num_of_int64(0L)) {
        pth0
      } else {
        if @num.eq_num(q, @num.num_of_int64(1L)) {
          pth1
        } else {
          match @pocklington.factor(q) {
            Empty => raise Failure("internal failure in PRIMEPOW_CONV")
            More((p, k), tail=Empty) => {
              let t402 = (@nums.mk_numeral(k), k_tm)
              let t403 = (@nums.mk_numeral(p), p_tm)
              let th1 = @kernel.inst_rule(@list.List([(@nums.mk_numeral(q), q_tm), t403, t402]), pth2)
              let th2 = @bool.mp(th1, @bool.eqt_elim(@pocklington.prime_conv(@equal.lhand(@kernel.concl(th1)))))
              @bool.mp(th2, @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.concl(th2)))))
            }
            More((p_1, _), tail=More((r, _), tail=_)) => {
              let d = @num.div_num(q, @num.mult_num(p_1, r))
              let (x, y) = bezout(p_1, r)
              let (p_2, r_1, x_1, y_1) = if @num.lt_num(x, @num.num_of_int64(0L)) {
                (r, p_1, y, @num.minus_num(x))
              } else {
                (p_1, r, x, @num.minus_num(y))
              }
              let t404 = (@nums.mk_numeral(d), d_tm)
              let t405 = (@nums.mk_numeral(y_1), y_tm)
              let t406 = (@nums.mk_numeral(x_1), x_tm)
              let t407 = (@nums.mk_numeral(r_1), r_tm)
              let t408 = (@nums.mk_numeral(p_2), p_tm)
              let th1_1 = @kernel.inst_rule(@list.List([(@nums.mk_numeral(q), q_tm), t408, t407, t406, t405, t404]), pth3)
              @bool.mp(th1_1, @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.concl(th1_1)))))
            }
          }
        }
      }
    }
  })
}

///|
let primepow_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("PRIMEPOW_CONV")

///|
/// `PRIMEPOW_CONV`
pub fn primepow_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (primepow_conv_c.get())(x)
}

///|
/// APRIMEDIVISOR_CONV
fn step_23() -> Unit raise {
  let t409 = @meson.meson_tac(@list.List([aprimedivisor_primepow()]))
  let pth = @tactics.prove(@term_syntax.parse_term("prime((p : Num)) → 1 <= (k : Num) && (q : Num) == EXP(p, k) → aprimedivisor(q) == p"), t409)
  let p_tm = @term_syntax.parse_term("(p : Num)")
  let k_tm = @term_syntax.parse_term("(k : Num)")
  let q_tm = @term_syntax.parse_term("(q : Num)")
  let aprimedivisor_tm = @term_syntax.parse_term("aprimedivisor")
  aprimedivisor_conv_c.set(fn(x410 : @kernel.Term) -> @kernel.Thm raise {
    let tm0 = x410
    let (ptm, tm) = @kernel.dest_comb(tm0)
    if (ptm != aprimedivisor_tm) {
      raise Failure("expected primepow(numeral)")
    } else {
      let q = @basics.dest_numeral(tm)
      if @num.eq_num(q, @num.num_of_int64(0L)) {
        raise Failure("APRIMEDIVISOR_CONV: not a prime power")
      } else {
        match @pocklington.factor(q) {
          More((p, k), tail=Empty) => {
            let t411 = (@nums.mk_numeral(k), k_tm)
            let t412 = (@nums.mk_numeral(p), p_tm)
            let th1 = @kernel.inst_rule(@list.List([(@nums.mk_numeral(q), q_tm), t412, t411]), pth)
            let th2 = @bool.mp(th1, @bool.eqt_elim(@pocklington.prime_conv(@equal.lhand(@kernel.concl(th1)))))
            @bool.mp(th2, @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.concl(th2)))))
          }
          _ => raise Failure("APRIMEDIVISOR_CONV: not a prime power")
        }
      }
    }
  })
}

///|
let aprimedivisor_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("APRIMEDIVISOR_CONV")

///|
/// `APRIMEDIVISOR_CONV`
pub fn aprimedivisor_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (aprimedivisor_conv_c.get())(x)
}

///|
/// mangoldt
fn step_24() -> Unit raise {
  mangoldt_c.set(@pair.new_definition(@term_syntax.parse_term("(mangoldt : (Num) -> Real)((d : Num)) == (if primepow(d) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) })")))
}

///|
let mangoldt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mangoldt")

///|
/// `mangoldt`
pub fn mangoldt() -> @kernel.Thm {
  mangoldt_c.get()
}

///|
/// MANGOLDT_POS
fn step_25() -> Unit raise {
  let t414 = @meson.asm_meson_tac(@list.List([aprimedivisor_primepow(), @int.arith_rule(@term_syntax.parse_term("2 <= (a : Num) → 1 <= a")), @prime.prime_ge_2(), @transc.ln_pos(), @realax.real_of_num_le(), primepow()]))
  let t413 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t415 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([mangoldt()]))), @class.cond_cases_tac), t413), t414)
  mangoldt_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : Num, real_of_num(0) <= mangoldt(d)"), t415))
}

///|
let mangoldt_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MANGOLDT_POS")

///|
/// `MANGOLDT_POS`
pub fn mangoldt_pos() -> @kernel.Thm {
  mangoldt_pos_c.get()
}

///|
/// LN_PRIMEFACT
fn step_26() -> Unit raise {
  let t748 = @meson.asm_meson_tac(@list.List([]))
  let t747 = @simp.simp_tac(@list.List([@arith.eq_mult_lcancel()]))
  let t746 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)"))]))
  let t745 = @tactics.disch_then(@tactics.choose_then(fn(x742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s743 = @tactics.subst1_tac(x742)
    fn(x744 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s743(x744)
    }
  }))
  let t741 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t740 = @tactics.undisch_tac(@term_syntax.parse_term("divides((p : Num), (r : Num))"))
  let t739 = @tactics.undisch_tac(@term_syntax.parse_term("(p : Num) * (m : Num) == EXP((q : Num), (j : Num)) * (r : Num)"))
  let t737 = @meson.asm_meson_tac(@list.List([@int.prime(), @prime.prime_1()]))
  let t736 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_divexp()])), @tactics.all_tac])
  let t738 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("divides((p : Num), (q : Num))"), fn(x733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s734 = @tactics.mp_tac(x733)
    fn(x735 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s734(x735)
    }
  }), t736), t737), @tactics.all_tac])
  let t732 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t731 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_divprod()])), @tactics.all_tac])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("divides((p : Num), EXP((q : Num), (j : Num))) || divides(p, (r : Num))"), fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s728 = @tactics.mp_tac(x727)
    fn(x729 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s728(x729)
    }
  })
  let t726 = @simp.simp_tac(@list.List([@prime.divides_rmul(), @prime.divides_refl()]))
  let t725 = @tactics.disch_then(fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x722
    let t724 = @tactics.mp_tac(@equal.ap_term(@term_syntax.parse_term("divides((p : Num))"), th_4))
    @tactics.then_tac(@tactics.assume_tac(th_4), t724)
  })
  let t721 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(fn(x718 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s719 = @tactics.mp_tac(x718)
    fn(x720 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s719(x720)
    }
  }))
  let t717 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t716 = @simp.rewrite_tac(@list.List([@prime.divides_lmul()]))
  let t715 = @tactics.disch_then(fn(x712 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s713 = @tactics.subst_all_tac(x712)
    fn(x714 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s713(x714)
    }
  })
  let t710 = @simp.asm_simp_tac(@list.List([@prime.prime_ge_2(), @arith.not_lt()]))
  let t709 = @simp.rewrite_tac(@list.List([@arith.lt_exp()]))
  let t706 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(a : Num) + 1 <= (b : Num) → a < b")))
  let t708 = @tactics.first_assum(fn(x707 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x703 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s704 = @tactics.mp_tac(x703)
      fn(x705 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s704(x705)
      }
    })(t706(x707))
  })
  let t702 = @simp.rewrite_tac(@list.List([@prime.divides_lmul()]))
  let t701 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) && !a → a == b")))
  let t700 = @tactics.disch_then(fn(x697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s698 = @tactics.subst_all_tac(x697)
    fn(x699 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s698(x699)
    }
  })
  let t711 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_then(@term_syntax.parse_term("(q : Num) == (p : Num)"), fn(x694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s695 = @tactics.subst_all_tac(x694)
    fn(x696 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s695(x696)
    }
  }), t700), t701), t702), @tactics.disch_tac), t708), t709), t710), @tactics.all_tac])
  let t693 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == (p : Num)"))
  let t692 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x686 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s687 = @tactics.assume_tac(x686)
    fn(x688 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s687(x688)
    }
  }, fn(x689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s690 = @tactics.mp_tac(x689)
    fn(x691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s690(x691)
    }
  })))
  let t685 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(fn(x682 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s683 = @tactics.mp_tac(x682)
    fn(x684 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s683(x684)
    }
  }))
  let t681 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(fn(x678 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s679 = @tactics.mp_tac(x678)
    fn(x680 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s679(x680)
    }
  }))
  let t677 = @simp.rewrite_tac(@list.List([primepow()]))
  let t676 = @tactics.undisch_tac(@term_syntax.parse_term("primepow((d : Num))"))
  let t675 = @tactics.subgoal_then(@term_syntax.parse_term("divides((d : Num), (p : Num) * (m : Num)) == divides(d, m)"), fn(x673 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x673
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t672 = @simp.asm_rewrite_tac(@list.List([]))
  let t671 = @class.asm_cases_tac(@term_syntax.parse_term("primepow((d : Num))"))
  let t670 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.le_0()]))
  let t669 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t668 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t666 = @meson.asm_meson_tac(@list.List([aprimedivisor_primepow()]))
  let t665 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_add_rid()]))
  let t663 = @meson.meson_tac(@list.List([@arith.mult_assoc(), @prime.divides_refl(), @prime.divides_rmul()]))
  let t662 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1()]))
  let t661 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t660 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) + 1"))]))
  let t659 = @tactics.first_assum(@tactics.match_mp_tac)
  let t658 = @simp.rewrite_tac(@list.List([]))
  let t657 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("!((k : Num) + 1 <= k)")))
  let t656 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s654 = @tactics.subst_all_tac(x653)
    fn(x655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s654(x655)
    }
  }))
  let t664 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.divides()])), t656), t657), t658), t659), t660), t661), t662), t663), @tactics.all_tac])
  let t652 = @tactics.subgoal_then(@term_syntax.parse_term("!divides(EXP((p : Num), (k : Num)), (m : Num))"), fn(x649 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s650 = @tactics.assume_tac(x649)
    fn(x651 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s650(x651)
    }
  })
  let t648 = @simp.asm_rewrite_tac(@list.List([]))
  let t647 = @list.List([@meson.asm_meson_tac(@list.List([primepow()])), @tactics.all_tac])
  let t667 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("primepow(EXP((p : Num), (k : Num)))"), fn(x644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s645 = @tactics.assume_tac(x644)
    fn(x646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s645(x646)
    }
  }), t647), t648), t652), t664), t665), @tactics.ap_term_tac), @tactics.ap_term_tac), t666), @tactics.all_tac])
  let t643 = @simp.rewrite_tac(@list.List([@realax.real_add_assoc()]))
  let t642 = @simp.rewrite_tac(@list.List([@analysis.sum_1()]))
  let t641 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t639 = @meson.asm_meson_tac(@list.List([]))
  let t638 = @simp.simp_tac(@list.List([@arith.eq_mult_lcancel()]))
  let t637 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) * ((b : Num) * (c : Num)) == b * (a * c)"))]))
  let t636 = @tactics.disch_then(@tactics.choose_then(fn(x633 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s634 = @tactics.subst1_tac(x633)
    fn(x635 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s634(x635)
    }
  }))
  let t632 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t631 = @tactics.undisch_tac(@term_syntax.parse_term("divides((p : Num), (r : Num))"))
  let t630 = @tactics.undisch_tac(@term_syntax.parse_term("(p : Num) * (m : Num) == EXP((q : Num), (j : Num)) * (r : Num)"))
  let t628 = @meson.asm_meson_tac(@list.List([@int.prime(), @prime.prime_1()]))
  let t627 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_divexp()])), @tactics.all_tac])
  let t629 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("divides((p : Num), (q : Num))"), fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s625 = @tactics.mp_tac(x624)
    fn(x626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s625(x626)
    }
  }), t627), t628), @tactics.all_tac])
  let t623 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t622 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_divprod()])), @tactics.all_tac])
  let t621 = @tactics.subgoal_then(@term_syntax.parse_term("divides((p : Num), EXP((q : Num), (j : Num))) || divides(p, (r : Num))"), fn(x618 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s619 = @tactics.mp_tac(x618)
    fn(x620 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s619(x620)
    }
  })
  let t617 = @simp.simp_tac(@list.List([@prime.divides_rmul(), @prime.divides_refl()]))
  let t616 = @tactics.disch_then(fn(x613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x613
    let t615 = @tactics.mp_tac(@equal.ap_term(@term_syntax.parse_term("divides((p : Num))"), th_2))
    @tactics.then_tac(@tactics.assume_tac(th_2), t615)
  })
  let t612 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(fn(x609 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s610 = @tactics.mp_tac(x609)
    fn(x611 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s610(x611)
    }
  }))
  let t608 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t607 = @simp.rewrite_tac(@list.List([@prime.divides_lmul()]))
  let t605 = @simp.asm_rewrite_tac(@list.List([]))
  let t604 = @simp.simp_tac(@list.List([@equal.gsym(@arith.mult_assoc()), @arith.eq_mult_lcancel()]))
  let t603 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t602 = @simp.rewrite_tac(@list.List([@int.divides(), @arith.exp()]))
  let t599 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → k == SUC(k - 1)")))
  let t601 = @tactics.first_assum(fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let th_1 = x589
      @simp.gen_rewrite_tac(fn(x598 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        ((x594 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x591 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s592 = @equal.land_conv(x591)
          fn(x593 : @kernel.Term) -> @kernel.Thm raise {
            s592(x593)
          }
        }, x594))((fn(x595 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s596 = @equal.rand_conv(x595)
          fn(x597 : @kernel.Term) -> @kernel.Thm raise {
            s596(x597)
          }
        })(x598))
      }, @list.List([th_1]))
    })(t599(x600))
  })
  let t588 = @tactics.undisch_tac(@term_syntax.parse_term("divides(EXP((p : Num), (k : Num)), p * (m : Num))"))
  let t586 = @simp.asm_rewrite_tac(@list.List([@arith.lt_exp()]))
  let t585 = @tactics.undisch_tac(@term_syntax.parse_term("EXP((p : Num), (j : Num)) < EXP(p, (k : Num))"))
  let t584 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_add())]))
  let t583 = @tactics.exists_tac(@term_syntax.parse_term("EXP((p : Num), (k : Num) - 1 - (j : Num))"))
  let t587 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.divides()])), t583), t584), @tactics.ap_term_tac), t585), t586), @int.arith_tac), @tactics.all_tac])
  let t582 = @tactics.exists_tac(@term_syntax.parse_term("EXP((p : Num), (k : Num) - 1)"))
  let t581 = @tactics.match_mp_tac(@prime.divides_trans())
  let t580 = @simp.rewrite_tac(@list.List([@prime.divides_lmul()]))
  let t579 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) && b → a == b")))
  let t606 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x576 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s577 = @tactics.subst_all_tac(x576)
    fn(x578 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s577(x578)
    }
  }), t579), t580), t581), t582), @tactics.conj_tac), t587), t588), t601), t602), t603), t604), t605), @tactics.all_tac])
  let t575 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == (p : Num)"))
  let t574 = @tactics.disch_then(fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s572 = @tactics.subst_all_tac(x571)
    fn(x573 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s572(x573)
    }
  })
  let t570 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s565 = @tactics.assume_tac(x564)
    fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s565(x566)
    }
  }, fn(x567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s568 = @tactics.mp_tac(x567)
    fn(x569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s568(x569)
    }
  })))
  let t563 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(fn(x560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s561 = @tactics.mp_tac(x560)
    fn(x562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s561(x562)
    }
  }))
  let t559 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s557 = @tactics.mp_tac(x556)
    fn(x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s557(x558)
    }
  }))
  let t555 = @simp.rewrite_tac(@list.List([primepow()]))
  let t554 = @tactics.undisch_tac(@term_syntax.parse_term("primepow((d : Num))"))
  let t553 = @tactics.subgoal_then(@term_syntax.parse_term("divides((d : Num), (p : Num) * (m : Num)) == divides(d, m)"), fn(x551 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x551
    @simp.rewrite_tac(@list.List([th]))
  })
  let t550 = @simp.asm_rewrite_tac(@list.List([]))
  let t549 = @class.asm_cases_tac(@term_syntax.parse_term("primepow((d : Num))"))
  let t548 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.le_0()]))
  let t547 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t640 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_eq()), t547), t548), @tactics.strip_tac), t549), t550), t553), t554), t555), t559), t563), t570), t574), t575), t606), @tactics.eq_tac), t607), t608), t612), t616), t617), @tactics.disch_tac), t621), t622), t623), t629), t630), t631), t632), t636), t637), t638), t639), @tactics.all_tac])
  let t546 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (a' : Real) && (l : Real) + (b : Real) == (c : Real) → l + (a + b) == a' + c")))
  let t545 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_two())]))
  let t543 = @meson.asm_meson_tac(@list.List([@int.divides_le(), @arith.mult_eq_0()]))
  let t544 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(k : Num) <= (p : Num) → 1 + p == k + (1 + (p - k))"))), t543), @tactics.all_tac])
  let t542 = @tactics.subgoal_then(@term_syntax.parse_term("1 + (p : Num) * (m : Num) == EXP(p, (k : Num)) + (1 + (p * m - EXP(p, k)))"), fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s540 = @tactics.subst1_tac(x539)
    fn(x541 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s540(x541)
    }
  })
  let t538 = @simp.rewrite_tac(@list.List([primepow_0(), @analysis.real_sub_rzero()]))
  let t537 = @simp.rewrite_tac(@list.List([@analysis.sum_1()]))
  let t536 = @simp.once_rewrite_tac(@list.List([@analysis.sum_diff()]))
  let t534 = @tactics.disch_then(@tactics.match_mp_tac)
  let t531 = @drule.match_mp(@analysis.sum_zero())
  let t533 = @tactics.disch_then(fn(x532 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s529 = @tactics.mp_tac(x528)
      fn(x530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s529(x530)
      }
    })(t531(x532))
  })
  let t526 = @meson.asm_meson_tac(@list.List([@int.divides_le(), @int.arith_rule(@term_syntax.parse_term("!(1 + (m : Num) <= (d : Num) && d <= m)"))]))
  let t525 = @simp.asm_rewrite_tac(@list.List([]))
  let t524 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t527 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)")), t524), @tactics.disch_tac), @class.cond_cases_tac), t525), t526), @tactics.all_tac])
  let t523 = @tactics.subgoal_then(@term_syntax.parse_term("∀ d : Num, d >= 1 + (m : Num) → (if primepow(d) && divides(d, m) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }) == real_of_num(0)"), fn(x520 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s521 = @tactics.mp_tac(x520)
    fn(x522 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s521(x522)
    }
  })
  let t519 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == real_of_num(0) → (a : Real) == a + b")))
  let t518 = @simp.gen_rewrite_tac(fn(x515 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s516 = @equal.rand_conv(x515)
    fn(x517 : @kernel.Term) -> @kernel.Thm raise {
      s516(x517)
    }
  }, @list.List([@equal.gsym(@analysis.sum_two())]))
  let t513 = @meson.asm_meson_tac(@list.List([@prime.prime_ge_2(), @int.arith_rule(@term_syntax.parse_term("2 <= (p : Num) → 1 <= p"))]))
  let t512 = @simp.simp_tac(@list.List([@arith.le_mult_rcancel()]))
  let t514 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 * (y : Num) <= (x : Num) → 1 + x == 1 + y + (x - y)"))), t512), t513), @tactics.all_tac])
  let t511 = @tactics.subgoal_then(@term_syntax.parse_term("1 + (p : Num) * (m : Num) == 1 + m + (p * m - m)"), fn(x508 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s509 = @tactics.subst1_tac(x508)
    fn(x510 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s509(x510)
    }
  })
  let t535 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@analysis.sum_diff()])), @tactics.ap_thm_tac), @tactics.ap_term_tac), t511), t514), t518), t519), t523), t527), t533), t534), @int.arith_tac), @tactics.all_tac])
  let t507 = @tactics.subgoal_then(@term_syntax.parse_term("sum((1, (m : Num)), (d : Num) => if primepow(d) && divides(d, m) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }) == sum((1, (p : Num) * m), (d : Num) => if primepow(d) && divides(d, m) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) })"), fn(x504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s505 = @tactics.subst1_tac(x504)
    fn(x506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s505(x506)
    }
  })
  let t503 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(@tactics.strip_assume_tac))
  let t502 = @simp.gen_rewrite_tac(fn(x499 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s500 = @equal.land_conv(x499)
    fn(x501 : @kernel.Term) -> @kernel.Thm raise {
      s500(x501)
    }
  }, @list.List([@arith.num_max()]))
  let t498 = @simp.gen_rewrite_tac(fn(x497 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x497
  }, @list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t495 = @simp.asm_simp_tac(@list.List([@prime.prime_ge_2()]))
  let t494 = @simp.asm_rewrite_tac(@list.List([@arith.lt_exp()]))
  let t493 = @tactics.exists_tac(@term_syntax.parse_term("EXP((p : Num), (k : Num))"))
  let t492 = @tactics.match_mp_tac(@arith.let_trans())
  let t491 = @simp.rewrite_tac(@list.List([@arith.not_le()]))
  let t490 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t489 = @simp.asm_rewrite_tac(@list.List([@arith.mult_eq_0()]))
  let t486 = @drule.match_mp(@int.divides_le())
  let t488 = @tactics.first_x_assum(fn(x487 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s484 = @tactics.mp_tac(x483)
      fn(x485 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s484(x485)
      }
    })(t486(x487))
  })
  let t482 = @tactics.repeat_tac(@tactics.strip_tac)
  let t481 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t480 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t479 = @simp.asm_simp_tac(@list.List([@prime.prime_ge_2()]))
  let t478 = @term_syntax.parse_term("(p : Num) * (m : Num)")
  let t496 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Num)"), t478]), big_power_lemma())), t479), t480), t481), t482), t488), t489), t490), t491), @tactics.disch_tac), t492), t493), t494), t495), @tactics.all_tac])
  let t477 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, ∀ j : Num, 1 <= j && divides(EXP((p : Num), j), p * (m : Num)) → j <= k"), fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s475 = @tactics.mp_tac(x474)
    fn(x476 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s475(x476)
    }
  })
  let t472 = @simp.simp_tac(@list.List([@arith.exp_1(), @prime.divides_rmul(), @prime.divides_refl(), @arith.le_refl()]))
  let t473 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t472), @tactics.all_tac])
  let t471 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, 1 <= k && divides(EXP((p : Num), k), p * (m : Num))"), fn(x468 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s469 = @tactics.mp_tac(x468)
    fn(x470 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s469(x470)
    }
  })
  let t467 = @tactics.disch_then(fn(x466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t465 = @simp.asm_simp_tac(@list.List([@transc.ln_mul(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (n : Num)) == !(n == 0)"))]))
  let t464 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t463 = @simp.asm_rewrite_tac(@list.List([]))
  let t461 = @simp.asm_simp_tac(@list.List([@prime.prime_ge_2()]))
  let t460 = @simp.simp_tac(@list.List([@arith.lt_mult_rcancel(), @int.arith_rule(@term_syntax.parse_term("(1 < (p : Num)) == (2 <= p)"))]))
  let t462 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((m : Num) < (p : Num) * m) == (1 * m < p * m)"))])), t460), t461), @tactics.all_tac])
  let t459 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.mult_eq_0(), @class.de_morgan_thm()])))
  let t455 = @term_syntax.parse_term("(m : Num)")
  let t458 = @tactics.first_x_assum(fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s453 = @tactics.mp_tac(x452)
      fn(x454 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s453(x454)
      }
    })(((x456 : @kernel.Thm) => @bool.spec(t455, x456))(x457))
  })
  let t451 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s449 = @tactics.subst_all_tac(x448)
    fn(x450 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s449(x450)
    }
  }))
  let t447 = @simp.gen_rewrite_tac(fn(x444 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s445 = @equal.land_conv(x444)
    fn(x446 : @kernel.Term) -> @kernel.Thm raise {
      s445(x446)
    }
  }, @list.List([@int.divides()]))
  let t443 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x437 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s438 = @tactics.assume_tac(x437)
    fn(x439 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s438(x439)
    }
  }, fn(x440 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s441 = @tactics.mp_tac(x440)
    fn(x442 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s441(x442)
    }
  }))
  let t436 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s434 = @tactics.mp_tac(x433)
    fn(x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s434(x435)
    }
  }))
  let t430 = @drule.match_mp(@prime.prime_factor())
  let t432 = @tactics.first_assum(fn(x431 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s428 = @tactics.mp_tac(x427)
      fn(x429 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s428(x429)
      }
    })(t430(x431))
  })
  let t425 = @meson.asm_meson_tac(@list.List([primepow_ge_2(), @int.divides_le(), @calc_num.num_reduce_conv(@term_syntax.parse_term("2 <= 1")), @arith.le_trans()]))
  let t424 = @simp.asm_rewrite_tac(@list.List([]))
  let t423 = @simp.rewrite_tac(@list.List([]))
  let t422 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t421 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t420 = @list.List([@simp.asm_rewrite_tac(@list.List([@analysis.sum_0(), @transc.ln_1()])), @tactics.all_tac])
  let t419 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, (n : Num)), (d : Num) => real_of_num(0))"))
  let t426 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t419), @tactics.conj_tac), t420), t421), t422), @tactics.strip_tac), t423), @class.cond_cases_tac), t424), t425), @tactics.all_tac])
  let t418 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t417 = @tactics.repeat_tac(@tactics.strip_tac)
  let t416 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t749 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.num_wf()), t416), t417), t418), t426), t432), t436), t443), t447), t451), t458), t459), @tactics.ants_tac), t462), t463), t464), t465), t467), t471), t473), t477), t496), t498), t502), t503), t507), t535), t536), t537), t538), t542), t544), t545), t546), @tactics.conj_tac), t640), t641), t642), t643), @tactics.binop_tac), t667), t668), t669), t670), @tactics.strip_tac), t671), t672), t675), t676), t677), t681), t685), t692), t693), t711), t715), @tactics.eq_tac), t716), t717), t721), t725), t726), @tactics.disch_tac), t730), t731), t732), t738), t739), t740), t741), t745), t746), t747), t748)
  ln_primefact_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → ln(real_of_num(n)) == sum((1, n), (d : Num) => if primepow(d) && divides(d, n) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) })"), t749))
}

///|
let ln_primefact_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_PRIMEFACT")

///|
/// `LN_PRIMEFACT`
pub fn ln_primefact() -> @kernel.Thm {
  ln_primefact_c.get()
}

///|
/// MANGOLDT
fn step_27() -> Unit raise {
  let t942 = @meson.meson_tac(@list.List([@prime.divides_refl(), @prime.divides_lmul(), @prime.divides_add_revl()]))
  let t941 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(t : Num) + ((m : Num) * (d : Num) + 1) == t + 1 + m * d"))]))
  let t940 = @tactics.undisch_tac(@term_syntax.parse_term("divides((d : Num), (t : Num) + ((m : Num) * d + 1))"))
  let t937 = @tactics.then_tac(@tactics.disch_tac, @int.arith_tac)
  let t938 = @list.List([@meson.asm_meson_tac(@list.List([@prime.divides_refl(), @prime.divides_lmul(), @prime.divides_add_revr(), @int.divides_one(), primepow_ge_2(), @calc_num.num_reduce_conv(@term_syntax.parse_term("2 <= 1"))])), t937])
  let t936 = @simp.asm_rewrite_tac(@list.List([@arith.add_clauses()]))
  let t935 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Num) == 0"))
  let t934 = @tactics.undisch_tac(@term_syntax.parse_term("divides((d : Num), (t : Num) + ((m : Num) * d + 1))"))
  let t933 = @simp.rewrite_tac(@list.List([@arith.lt_add_rcancel()]))
  let t932 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Num) + ((m : Num) * (d : Num) + 1) < d - 1 + (m * d + 1)"))
  let t930 = @drule.match_mp(@int.divides_le())
  let t939 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x927 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s928 = @tactics.mp_tac(x927)
      fn(x929 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s928(x929)
      }
    })(t930(x931))
  }), t932), t933), t934), t935), t936), t938), @tactics.all_tac])
  let t926 = @tactics.subgoal_then(@term_syntax.parse_term("!divides((d : Num), (t : Num) + 1)"), fn(x923 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s924 = @tactics.mp_tac(x923)
    fn(x925 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s924(x925)
    }
  })
  let t922 = @simp.asm_rewrite_tac(@list.List([]))
  let t921 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Num)"))(fn(x918 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s919 = @tactics.subst_all_tac(x918)
    fn(x920 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s919(x920)
    }
  }))
  let t917 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t916 = @simp.rewrite_tac(@list.List([]))
  let t915 = @simp.gen_rewrite_tac(fn(x912 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s913 = @equal.land_conv(x912)
    fn(x914 : @kernel.Term) -> @kernel.Thm raise {
      s913(x914)
    }
  }, @list.List([@arith.le_exists()]))
  let t911 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s906 = @tactics.mp_tac(x905)
    fn(x907 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s906(x907)
    }
  }, fn(x908 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s909 = @tactics.assume_tac(x908)
    fn(x910 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s909(x910)
    }
  }))
  let t904 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t903 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t902 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_0()]))])
  let t901 = @tactics.exists_tac(@term_syntax.parse_term("sum(((m : Num) * (d : Num) + 1, d - 1), (x : Num) => real_of_num(0))"))
  let t900 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t899 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == real_of_num(0) → (a : Real) + b == a")))
  let t898 = @simp.simp_tac(@list.List([@prime.divides_lmul(), @prime.divides_refl()]))
  let t897 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split()), @analysis.sum_1()]))
  let t896 = @tactics.disch_then(fn(x886 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x886
    @simp.gen_rewrite_tac(fn(x895 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      ((x891 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x888 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s889 = @equal.land_conv(x888)
        fn(x890 : @kernel.Term) -> @kernel.Thm raise {
          s889(x890)
        }
      }, x891))((fn(x892 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s893 = @equal.rand_conv(x892)
        fn(x894 : @kernel.Term) -> @kernel.Thm raise {
          s893(x894)
        }
      })(x895))
    }, @list.List([th_1]))
  })
  let t883 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (d : Num) → d == 1 + (d - 1)")))
  let t885 = @tactics.first_assum(fn(x884 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s881 = @tactics.mp_tac(x880)
      fn(x882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s881(x882)
      }
    })(t883(x884))
  })
  let t879 = @simp.rewrite_tac(@list.List([]))
  let t878 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t877 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t876 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_const(), @real.real_mul_ac()]))])
  let t875 = @tactics.exists_tac(@term_syntax.parse_term("sum((0, (q : Num)), (x : Num) => ln(real_of_num(aprimedivisor((d : Num)))))"))
  let t874 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t873 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_group())]))
  let t872 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) - b == a"))]))
  let t871 = @simp.simp_tac(@list.List([@analysis.sum_1(), @prime.divides_0(), @prime.divides_lmul(), @prime.divides_refl()]))
  let t870 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_two())]))
  let t869 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t868 = @simp.once_rewrite_tac(@list.List([@analysis.sum_diff()]))
  let t866 = @simp.asm_rewrite_tac(@list.List([@arith.not_le()]))
  let t863 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(a : Num) + (b : Num) <= (c : Num) → a <= c")))
  let t865 = @tactics.disch_then(fn(x864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x860 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s861 = @tactics.mp_tac(x860)
      fn(x862 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s861(x862)
      }
    })(t863(x864))
  })
  let t859 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((d : Num) * (q : Num) + (x : Num) < (y : Num) + (1 + q * d)) == (x <= y)"))]))
  let t858 = @simp.rewrite_tac(@list.List([@arith.left_add_distrib(), @arith.mult_clauses(), @equal.gsym(@arith.add_assoc())]))
  let t857 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t856 = @tactics.undisch_tac(@term_syntax.parse_term("(d : Num) * ((q : Num) + SUC((e : Num))) < (r : Num) + (1 + q * d)"))
  let t855 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : Num)"))(fn(x852 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s853 = @tactics.subst_all_tac(x852)
    fn(x854 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s853(x854)
    }
  }))
  let t851 = @simp.rewrite_tac(@list.List([@arith.lt_exists()]))
  let t850 = @simp.asm_simp_tac(@list.List([@arith.lt_mult_rcancel(), @int.arith_rule(@term_syntax.parse_term("1 <= (d : Num) → !(d == 0)"))]))
  let t847 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 + (x : Num) <= (y : Num) * (z : Num) → x < z * y")))
  let t849 = @tactics.first_x_assum(fn(x848 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x844 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s845 = @tactics.mp_tac(x844)
      fn(x846 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s845(x846)
      }
    })(t847(x848))
  })
  let t843 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Num)"))(fn(x840 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s841 = @tactics.subst_all_tac(x840)
    fn(x842 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s841(x842)
    }
  }))
  let t839 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t838 = @tactics.undisch_tac(@term_syntax.parse_term("divides((d : Num), (s : Num))"))
  let t837 = @simp.asm_rewrite_tac(@list.List([]))
  let t836 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t835 = @simp.rewrite_tac(@list.List([]))
  let t834 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t833 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_0()]))])
  let t832 = @tactics.exists_tac(@term_syntax.parse_term("sum((1 + (q : Num) * (d : Num), (r : Num)), (x : Num) => real_of_num(0))"))
  let t867 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t832), @tactics.conj_tac), t833), t834), t835), t836), @tactics.strip_tac), @class.cond_cases_tac), t837), t838), t839), t843), t849), t850), t851), t855), t856), t857), @tactics.disch_tac), t858), t859), t865), t866), @tactics.all_tac])
  let t831 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == real_of_num(0) && (a : Real) == (c : Real) → a + b == c")))
  let t830 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t828 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) < (d : Num)"))
  let t827 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @real.real_of_num_lt()]))
  let t826 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add(), @realax.real_of_num_mul()]))
  let t825 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (d : Num)) == (1 <= d)"))]))
  let t824 = @simp.rewrite_tac(@list.List([@floor.integer_closed()]))
  let t829 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@floor.floor_unique())])), t824), t825), t826), t827), t828), @int.arith_tac), @tactics.all_tac])
  let t823 = @tactics.subgoal_then(@term_syntax.parse_term("floor(real_of_num((q : Num) * (d : Num) + (r : Num)) / real_of_num(d)) == real_of_num(q)"), fn(x820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s821 = @tactics.subst1_tac(x820)
    fn(x822 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s821(x822)
    }
  })
  let t819 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s814 = @tactics.subst_all_tac(x813)
    fn(x815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s814(x815)
    }
  }, fn(x816 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s817 = @tactics.assume_tac(x816)
    fn(x818 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s817(x818)
    }
  }))
  let t811 = @term_syntax.parse_term("(r : Num) == MOD((n : Num), (d : Num))")
  let t812 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(q : Num) == DIV((n : Num), (d : Num))"), t811]))
  let t807 = @term_syntax.parse_term("(n : Num)")
  let t810 = @tactics.disch_then(fn(x809 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x804 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s805 = @tactics.mp_tac(x804)
      fn(x806 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s805(x806)
      }
    })(((x808 : @kernel.Thm) => @bool.spec(t807, x808))(x809))
  })
  let t801 = @drule.match_mp(@arith.division())
  let t803 = @tactics.disch_then(fn(x802 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s799 = @tactics.mp_tac(x798)
      fn(x800 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s799(x800)
      }
    })(t801(x802))
  })
  let t795 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (d : Num) → !(d == 0)")))
  let t797 = @tactics.first_assum(fn(x796 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s793 = @tactics.mp_tac(x792)
      fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s793(x794)
      }
    })(t795(x796))
  })
  let t791 = @simp.asm_rewrite_tac(@list.List([@analysis.sum_0(), @analysis.real_mul_lzero()]))
  let t790 = @class.asm_cases_tac(@term_syntax.parse_term("primepow((d : Num))"))
  let t789 = @simp.rewrite_tac(@list.List([mangoldt()]))
  let t788 = @simp.rewrite_tac(@list.List([]))
  let t787 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t786 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t785 = @simp.once_rewrite_tac(@list.List([@analysis.sum_swap()]))
  let t783 = @meson.asm_meson_tac(@list.List([@int.divides_le(), @int.arith_rule(@term_syntax.parse_term("1 <= (d : Num) && 1 + d <= (r : Num) && (r <= d || d == 0) → false"))]))
  let t782 = @simp.asm_rewrite_tac(@list.List([]))
  let t781 = @simp.rewrite_tac(@list.List([]))
  let t780 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t779 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t778 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_0()]))])
  let t777 = @tactics.exists_tac(@term_syntax.parse_term("sum((1 + (d : Num), (n : Num) - d), (k : Num) => real_of_num(0))"))
  let t776 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t775 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == a + (b : Real)) == (b == real_of_num(0))"))]))
  let t774 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t773 = @tactics.disch_then(fn(x760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x760
    @simp.gen_rewrite_tac(fn(x772 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x768 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x762 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s763 = @equal.rand_conv(x762)
          fn(x764 : @kernel.Term) -> @kernel.Thm raise {
            s763(x764)
          }
        })((fn(x765 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s766 = @equal.land_conv(x765)
          fn(x767 : @kernel.Term) -> @kernel.Thm raise {
            s766(x767)
          }
        })(x768))
      })((fn(x769 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s770 = @equal.rand_conv(x769)
        fn(x771 : @kernel.Term) -> @kernel.Thm raise {
          s770(x771)
        }
      })(x772))
    }, @list.List([th]))
  })
  let t757 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(d : Num) < (n : Num) + 1 → n == d + (n - d)")))
  let t759 = @tactics.first_assum(fn(x758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x754 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s755 = @tactics.mp_tac(x754)
      fn(x756 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s755(x756)
      }
    })(t757(x758))
  })
  let t753 = @simp.asm_simp_tac(@list.List([ln_primefact(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) == (1 <= n)"))]))
  let t752 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t784 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_eq()), t752), @tactics.strip_tac), t753), t759), t773), t774), t775), t776), t777), @tactics.conj_tac), t778), t779), t780), @tactics.strip_tac), t781), @class.cond_cases_tac), t782), t783), @tactics.all_tac])
  let t751 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, (n : Num)), (m : Num) => sum((1, n), (d : Num) => if primepow(d) && divides(d, m) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }))"))
  let t750 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t943 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([ln_fact()]))), t750), t751), @tactics.conj_tac), t784), t785), t786), t787), @tactics.strip_tac), t788), t789), t790), t791), t797), t803), t810), t812), t819), t823), t829), t830), t831), @tactics.conj_tac), t867), t868), t869), t870), t871), t872), t873), t874), t875), @tactics.conj_tac), t876), t877), t878), @tactics.strip_tac), t879), t885), t896), t897), t898), t899), t900), t901), @tactics.conj_tac), t902), t903), t904), t911), t915), t916), t917), t921), @class.cond_cases_tac), t922), t926), t939), t940), t941), t942)
  mangoldt_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ln(real_of_num(FACT(n))) == sum((1, n), (d : Num) => mangoldt(d) * floor(real_of_num(n) / real_of_num(d)))"), t943))
}

///|
let mangoldt_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MANGOLDT")

///|
/// `MANGOLDT`
pub fn mangoldt_v1() -> @kernel.Thm {
  mangoldt_v1_c.get()
}

///|
/// psi
fn step_28() -> Unit raise {
  psi_c.set(@pair.new_definition(@term_syntax.parse_term("(psi : (Num) -> Real)((n : Num)) == sum((1, n), (d : Num) => mangoldt(d))")))
}

///|
let psi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("psi")

///|
/// `psi`
pub fn psi() -> @kernel.Thm {
  psi_c.get()
}

///|
/// PSI_BOUNDS_LN_FACT
fn step_29() -> Unit raise {
  let t1041 = @tactics.pop_assum_list(fn(x1040 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1036 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1037 = @tactics.mp_tac(x1036)
      fn(x1038 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1037(x1038)
      }
    })(((x1039 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x1039))(x1040))
  })
  let t1035 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @real.real_of_num_lt(), @realax.real_of_num_mul(), @realax.real_of_num_add()]))
  let t1034 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t1033 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (r : Num)) == (1 <= r)"))]))
  let t1032 = @simp.rewrite_tac(@list.List([@equal.gsym(@floor.floor_unique()), @floor.integer_closed()]))
  let t1031 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == real_of_num(1) → real_of_num(1) <= a")))
  let t1029 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_le())]))
  let t1028 = @simp.asm_rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t1027 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero(), @realax.real_mul_lid(), @analysis.real_pos()]))
  let t1026 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (r : Num)) == (1 <= r)"))]))
  let t1030 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@floor.floor_eq_0()])), t1026), t1027), t1028), t1029), @tactics.all_tac])
  let t1025 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == real_of_num(0) && real_of_num(1) <= (a : Real) → real_of_num(1) <= a - real_of_num(2) * b")))
  let t1024 = @simp.rewrite_tac(@list.List([mangoldt_pos()]))
  let t1023 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1022 = @simp.gen_rewrite_tac(fn(x1019 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1020 = @equal.land_conv(x1019)
    fn(x1021 : @kernel.Term) -> @kernel.Thm raise {
      s1020(x1021)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == a * real_of_num(1)"))]))
  let t1017 = @simp.asm_simp_tac(@list.List([@analysis.real_sub_le(), floor_double_num(), @int.arith_rule(@term_syntax.parse_term("(0 < (r : Num)) == (1 <= r)"))]))
  let t1016 = @simp.rewrite_tac(@list.List([mangoldt_pos()]))
  let t1018 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_mul()), t1016), t1017), @tactics.all_tac])
  let t1015 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) * (a : Real) - real_of_num(2) * (m * (b : Real)) == m * (a - real_of_num(2) * b)"))]))
  let t1014 = @simp.rewrite_tac(@list.List([]))
  let t1013 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1012 = @tactics.match_mp_tac(@analysis.sum_le())
  let t1010 = @equal.gsym(@analysis.sum_sub())
  let t1011 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul()), t1010]))
  let t1008 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) <= (r : Num) → !(r <= n)"))]))
  let t1007 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t1005 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((r : Num) < (n : Num) + 1) == (r <= n)"))]))
  let t1004 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t1003 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_0()]))])
  let t1002 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, (n : Num)), (k : Num) => real_of_num(0))"))
  let t1006 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t1002), @tactics.conj_tac), t1003), t1004), t1005), @tactics.all_tac])
  let t1001 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) == real_of_num(0) && (b : Real) == (d : Real) → (a : Real) + b - a == c + d")))
  let t1000 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t1009 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + (d : Num) == n + (n + d)"))])), t1000), t1001), @tactics.conj_tac), t1006), t1007), t1008), @tactics.all_tac])
  let t999 = @tactics.subgoal_then(@term_syntax.parse_term("sum((1, 2 * (n : Num) + (d : Num)), (d : Num) => mangoldt(d)) - sum((1, n), (d : Num) => mangoldt(d)) == sum((1, 2 * n + d), (d : Num) => if d <= n { real_of_num(0) } else { mangoldt(d) })"), fn(x996 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s997 = @tactics.subst1_tac(x996)
    fn(x998 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s997(x998)
    }
  })
  let t994 = @simp.asm_simp_tac(@list.List([floor_double_num(), @int.arith_rule(@term_syntax.parse_term("(0 < (r : Num)) == (1 <= r)"))]))
  let t993 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (a : Real) <= (b : Real) && b <= real_of_num(2) * a + real_of_num(1) → b - real_of_num(2) * a <= real_of_num(1)")))
  let t992 = @simp.rewrite_tac(@list.List([mangoldt_pos()]))
  let t991 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t990 = @simp.gen_rewrite_tac(fn(x987 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s988 = @equal.rand_conv(x987)
    fn(x989 : @kernel.Term) -> @kernel.Thm raise {
      s988(x989)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t986 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) * (f : Real) - real_of_num(2) * (m * (f' : Real)) == m * (f - real_of_num(2) * f')"))]))
  let t985 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t984 = @tactics.match_mp_tac(@analysis.sum_le())
  let t983 = @equal.gsym(@analysis.sum_sub())
  let t995 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul()), t983])), t984), t985), @tactics.strip_tac), t986), t990), t991), t992), t993), t994), @tactics.all_tac])
  let t981 = @tactics.undisch_tac(@term_syntax.parse_term("1 + (n : Num) <= (r : Num)"))
  let t980 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero(), @analysis.real_pos(), @realax.real_mul_lid(), @real.real_of_num_lt()]))
  let t979 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_ldiv_eq(), @real.real_of_num_lt()]))
  let t976 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) <= (r : Num) → 0 < r")))
  let t978 = @tactics.first_assum(fn(x977 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x973 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s974 = @tactics.assume_tac(x973)
      fn(x975 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s974(x975)
      }
    })(t976(x977))
  })
  let t972 = @simp.rewrite_tac(@list.List([@floor.floor_eq_0()]))
  let t971 = @simp.rewrite_tac(@list.List([@realarith.real_entire()]))
  let t970 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t969 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t968 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_0()]))])
  let t967 = @tactics.exists_tac(@term_syntax.parse_term("sum((1 + (n : Num), n + (d : Num)), (k : Num) => real_of_num(0))"))
  let t966 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t965 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == a + (b : Real)) == (b == real_of_num(0))"))]))
  let t964 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t982 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + (d : Num) == n + (n + d)"))])), t964), t965), t966), t967), @tactics.conj_tac), t968), t969), t970), @tactics.strip_tac), t971), @tactics.disj2_tac), t972), t978), t979), t980), t981), @int.arith_tac), @tactics.all_tac])
  let t963 = @tactics.subgoal_then(@term_syntax.parse_term("sum((1, (n : Num)), (d : Num) => mangoldt(d) * floor(real_of_num(n) / real_of_num(d))) == sum((1, 2 * n + (d : Num)), (d : Num) => mangoldt(d) * floor(real_of_num(n) / real_of_num(d)))"), fn(x960 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s961 = @tactics.subst1_tac(x960)
    fn(x962 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s961(x962)
    }
  })
  let t959 = @simp.rewrite_tac(@list.List([psi(), mangoldt_v1()]))
  let t958 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x952 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s953 = @tactics.subst1_tac(x952)
    fn(x954 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s953(x954)
    }
  }, fn(x955 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s956 = @tactics.assume_tac(x955)
    fn(x957 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s956(x957)
    }
  }))
  let t951 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t950 = @tactics.pop_assum_list(fn(x949 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t947 = @term_syntax.parse_term("(d : Num) == MOD((k : Num), 2)")
  let t948 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(n : Num) == DIV((k : Num), 2)"), t947]))
  let t946 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t944 = @term_syntax.parse_term("2")
  let t945 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num)"), t944]), @arith.division()))
  let t1042 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t945), t946), t948), t950), t951), t958), t959), t963), t982), @tactics.conj_tac), t995), t999), t1009), t1011), t1012), t1013), @tactics.strip_tac), t1014), t1015), @class.cond_cases_tac), t1018), t1022), t1023), t1024), t1025), @tactics.conj_tac), t1030), t1031), t1032), t1033), t1034), t1035), t1041), @int.arith_tac)
  psi_bounds_ln_fact_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2)))) <= psi(n) && psi(n) - psi(DIV(n, 2)) <= ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2))))"), t1042))
}

///|
let psi_bounds_ln_fact_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_BOUNDS_LN_FACT")

///|
/// `PSI_BOUNDS_LN_FACT`
pub fn psi_bounds_ln_fact() -> @kernel.Thm {
  psi_bounds_ln_fact_c.get()
}

///|
/// LN_FACT_DIFF_BOUNDS
fn step_30() -> Unit raise {
  let t1128 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @calc_num.arith()]))
  let t1127 = @tactics.match_mp_tac(@transc.ln_pos())
  let t1126 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= ln(real_of_num(2))"), fn(x1124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1124
    @tactics.then_tac(@tactics.mp_tac(th), @calc_rat.real_arith_tac)
  })
  let t1123 = @simp.asm_simp_tac(@list.List([@transc.ln_mul(), @real.real_of_num_lt(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("(0 < (q : Num)) == !(q == 0)"))]))
  let t1121 = @simp.rewrite_tac(@list.List([@real.real_le_addr(), @analysis.real_pos()]))
  let t1118 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (q : Real) → real_of_num(0) < q * real_of_num(2)"))
  let t1119 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (q : Real) && real_of_num(0) <= (r : Real) → real_of_num(0) < q * real_of_num(2) + r"))
  let t1120 = @simp.asm_simp_tac(@list.List([@transc.ln_mono_le(), @analysis.real_pos(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (q : Num)) == !(q == 0)")), t1119, t1118]))
  let t1122 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@analysis.real_le_radd(), @real.real_le_lmul_eq(), @real.real_of_num_lt(), @calc_num.arith()])), t1120), t1121)])
  let t1117 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) * ln(real_of_num((q : Num)) * real_of_num(2)) + real_of_num(3)"))
  let t1116 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1115 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((l2 : Real) + (lnn : Real) <= real_of_num(4) * lnn + real_of_num(3) - (a : Real) - (b : Real)) == (a + (b + l2) <= real_of_num(3) * lnn + real_of_num(3))"))]))
  let t1113 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add(), @realax.real_of_num_mul(), @realax.real_of_num_le()]))
  let t1112 = @tactics.match_mp_tac(@transc.ln_pos())
  let t1111 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) <= x")))
  let t1108 = @equal.gsym(@realax.real_of_num_mul())
  let t1109 = @equal.gsym(@realax.real_of_num_add())
  let t1110 = @simp.rewrite_tac(@list.List([@arith.add1(), @equal.gsym(@real.real_of_num_suc()), t1109, t1108]))
  let t1107 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((b : Real) - ((a : Real) + b)) == abs(a)"))]))
  let t1106 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), @transc.ln_mul(), @real.real_of_num_lt(), @arith.fact_lt(), @arith.lt_0()]))
  let t1105 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.fact()]))
  let t1103 = @tactics.undisch_tac(@term_syntax.parse_term("!((q : Num) == 0)"))
  let t1102 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @realax.real_of_num_mul()]))
  let t1101 = @tactics.match_mp_tac(@transc.ln_pos())
  let t1104 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.add_clauses(), @analysis.real_sub_refl(), @calc_int.real_add_rid(), @calc_int.real_abs_num()])), t1101), t1102), t1103), @int.arith_tac), @tactics.all_tac])
  let t1097 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(r : Num) < 2 → r == 0 || r == 1")))
  let t1098 = @tactics.disj_cases_then(fn(x1094 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1095 = @tactics.subst1_tac(x1094)
    fn(x1096 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1095(x1096)
    }
  })
  let t1100 = @tactics.first_assum(fn(x1099 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t1098(t1097(x1099))
  })
  let t1092 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) < 2"))
  let t1091 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1090 = @simp.simp_tac(@list.List([@transc.ln_pos_lt(), @analysis.real_lt_imp_le(), @analysis.real_le_rmul_eq(), @analysis.real_le_mul(), @analysis.real_pos(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1093 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(1) * (y : Real) → abs(x) <= y"))), t1090), t1091), t1092), @int.arith_tac), @tactics.all_tac])
  let t1114 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_add2()), @tactics.conj_tac), t1093), t1100), t1104), t1105), t1106), t1107), t1110), t1111), t1112), t1113), @int.arith_tac), @tactics.all_tac])
  let t1089 = @tactics.exists_tac(@term_syntax.parse_term("ln(real_of_num(2)) + ln(real_of_num((q : Num)) * real_of_num(2) + real_of_num((r : Num)))"))
  let t1088 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1087 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= (a : Real) - (b : Real) - (c : Real) - (d : Real)) == (x + b <= a - c - d)"))]))
  let t1086 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((q : Real) * real_of_num(2) + (r : Real)) * (l2 : Real) - (q * real_of_num(2) * ((lq : Real) + l2) - q * real_of_num(2) - real_of_num(2) * (q * lq - q)) == r * l2"))]))
  let t1085 = @simp.asm_simp_tac(@list.List([@transc.ln_mul(), @real.real_of_num_lt(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("(0 < (q : Num)) == !(q == 0)"))]))
  let t1083 = @equal.gsym(@realax.real_of_num_mul())
  let t1084 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t1083]))
  let t1082 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real) - ((a2 : Real) - real_of_num(2) * (a1 : Real))) <= (b : Real) - real_of_num(2) * (b1 : Real) - (b2 : Real) → abs((l2 : Real) - a2) <= b2 → abs((l1 : Real) - a1) <= b1 → abs(l2 - real_of_num(2) * l1 - a) <= b")))
  let t1081 = @simp.asm_rewrite_tac(@list.List([@arith.mult_eq_0(), @calc_num.arith_eq()]))
  let t1080 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(q : Num) * 2"), ln_fact_bounds()))
  let t1079 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(q : Num)"), ln_fact_bounds()))
  let t1078 = @tactics.exists_tac(@term_syntax.parse_term("ln(real_of_num(FACT((q : Num) * 2)))"))
  let t1077 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ a' : Real, abs(a' - (b : Real) - (c : Real)) <= (d : Real) - abs(a' - (a : Real)) → abs(a - b - c) <= d")))
  let t1075 = @simp.asm_simp_tac(@list.List([@transc.ln_pos(), @transc.ln_le(), @realax.real_of_num_le(), @calc_num.arith(), @real.real_le_addl()]))
  let t1074 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(1) → abs(x) <= real_of_num(1) + real_of_num(1)")))
  let t1073 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) == real_of_num(1) + real_of_num(1)")))
  let t1072 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= real_of_num(2) → x <= real_of_num(3)")))
  let t1071 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_neg()]))
  let t1070 = @simp.rewrite_tac(@list.List([@analysis.real_neg_0(), @analysis.real_sub_lzero(), @realax.real_add_lid(), @realax.real_mul_lid()]))
  let t1069 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @analysis.real_sub_lzero(), @analysis.real_sub_rzero()]))
  let t1068 = @simp.rewrite_tac(@list.List([@transc.ln_1()]))
  let t1067 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1066 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @arith.fact(), @arith.mult_clauses()]))
  let t1065 = @tactics.disch_then(fn(x1062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1063 = @tactics.subst_all_tac(x1062)
    fn(x1064 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1063(x1064)
    }
  })
  let t1061 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) < 2 → (r == 0) == !(r == 1)"))]))
  let t1060 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @arith.add_clauses()]))
  let t1076 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((q : Num) * 2 + (r : Num) == 0)")), t1060), t1061), t1065), t1066), t1067), t1068), t1069), t1070), t1071), t1072), t1073), t1074), t1075), @tactics.all_tac])
  let t1059 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Num) == 0"))
  let t1058 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1052 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1053 = @tactics.subst_all_tac(x1052)
    fn(x1054 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1053(x1054)
    }
  }, fn(x1055 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1056 = @tactics.assume_tac(x1055)
    fn(x1057 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1056(x1057)
    }
  }))
  let t1050 = @term_syntax.parse_term("(r : Num) == MOD((n : Num), 2)")
  let t1051 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(q : Num) == DIV((n : Num), 2)"), t1050]))
  let t1049 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t1047 = @term_syntax.parse_term("2")
  let t1048 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t1047]), @arith.division()))
  let t1045 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1044 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero()]))
  let t1046 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@arith.fact(), @arith.mult_clauses(), @transc.ln_1(), @arith.div_0(), @calc_num.arith_eq()])), t1044), t1045), @tactics.all_tac])
  let t1043 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1043), t1046), t1048), t1049), t1051), t1058), t1059), t1076), t1077), t1078), t1079), t1080), t1081), t1082), t1084), t1085), t1086), t1087), t1088), t1089), @tactics.conj_tac), t1114), t1115), t1116), t1117), @tactics.conj_tac), t1122), t1123), t1126), t1127), t1128)
  ln_fact_diff_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, abs(ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2)))) - real_of_num(n) * ln(real_of_num(2))) <= real_of_num(4) * ln(if n == 0 { real_of_num(1) } else { real_of_num(n) }) + real_of_num(3)"), t1129))
}

///|
let ln_fact_diff_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_FACT_DIFF_BOUNDS")

///|
/// `LN_FACT_DIFF_BOUNDS`
pub fn ln_fact_diff_bounds() -> @kernel.Thm {
  ln_fact_diff_bounds_c.get()
}

///|
/// PSI_BOUNDS_INDUCT
fn step_31() -> Unit raise {
  let t1130 = @meson.meson_tac(@list.List([psi_bounds_ln_fact(), ln_fact_diff_bounds(), @calc_rat.real_arith(@term_syntax.parse_term("(m : Real) <= (a : Real) && (b : Real) <= m && abs(m - (n : Real)) <= (k : Real) → n - k <= a && b <= n + k"))]))
  psi_bounds_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(n) * ln(real_of_num(2)) - (real_of_num(4) * ln(if n == 0 { real_of_num(1) } else { real_of_num(n) }) + real_of_num(3)) <= psi(n) && psi(n) - psi(DIV(n, 2)) <= real_of_num(n) * ln(real_of_num(2)) + (real_of_num(4) * ln(if n == 0 { real_of_num(1) } else { real_of_num(n) }) + real_of_num(3))"), t1130))
}

///|
let psi_bounds_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_BOUNDS_INDUCT")

///|
/// `PSI_BOUNDS_INDUCT`
pub fn psi_bounds_induct() -> @kernel.Thm {
  psi_bounds_induct_c.get()
}

///|
/// MANGOLDT_CONV
fn step_32() -> Unit raise {
  let t1138 = @equal.try_conv(@lib.funpow(2, fn(x1135 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1136 = @equal.rand_conv(x1135)
    fn(x1137 : @kernel.Term) -> @kernel.Thm raise {
      s1136(x1137)
    }
  }, aprimedivisor_conv))
  let t1134 = @simp.gen_rewrite_conv(fn(x1133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1133
  }, @list.List([@class.cond_clauses()]))
  let t1132 = @equal.rator_conv(@equal.land_conv(primepow_conv))
  mangoldt_conv_v1_c.set(@equal.thenc(@equal.thenc(@equal.thenc(@simp.gen_rewrite_conv(fn(x1131 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1131
  }, @list.List([mangoldt()])), t1132), t1134), t1138))
}

///|
let mangoldt_conv_v1_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("MANGOLDT_CONV")

///|
/// `MANGOLDT_CONV`
pub fn mangoldt_conv_v1(x : @kernel.Term) -> @kernel.Thm raise {
  (mangoldt_conv_v1_c.get())(x)
}

///|
/// MANGOLDT_CONV
fn step_33() -> Unit raise {
  let t1139 = @meson.asm_meson_tac(@list.List([@arith.exp_eq_0(), @prime.prime_0()]))
  let t1140 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([mangoldt(), primepow(), @transc.ln_1()])), @class.cond_cases_tac), t1139)
  let pth0 = @tactics.prove(@term_syntax.parse_term("mangoldt(0) == ln(real_of_num(1))"), t1140)
  let t1141 = @meson.asm_meson_tac(@list.List([@arith.exp_eq_1(), @prime.prime_1(), @calc_num.num_reduce_conv(@term_syntax.parse_term("1 <= 0"))]))
  let t1142 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([mangoldt(), primepow(), @transc.ln_1()])), @class.cond_cases_tac), t1141)
  let pth1 = @tactics.prove(@term_syntax.parse_term("mangoldt(1) == ln(real_of_num(1))"), t1142)
  let t1143 = @meson.asm_meson_tac(@list.List([primepow()]))
  let t1144 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([mangoldt(), aprimedivisor_primepow()])), @class.cond_cases_tac), t1143)
  let pth2 = @tactics.prove(@term_syntax.parse_term("prime((p : Num)) → 1 <= (k : Num) && (q : Num) == EXP(p, k) → mangoldt(q) == ln(real_of_num(p))"), t1144)
  let t1215 = @meson.asm_meson_tac(@list.List([@prime.divides_add_revr(), @int.divides(), @arith.mult_ac(), @int.divides_one(), @int.prime()]))
  let t1214 = @list.List([@meson.asm_meson_tac(@list.List([@int.prime()])), @tactics.all_tac])
  let t1212 = @tactics.conjuncts_then(fn(x1209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1210 = @tactics.subst_all_tac(x1209)
    fn(x1211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1210(x1211)
    }
  })
  let t1213 = @tactics.subgoal_then(@term_syntax.parse_term("(P_p : Num) == (P : Num) && (P_r : Num) == P"), t1212)
  let t1207 = @meson.asm_meson_tac(@list.List([@int.divides(), @arith.mult_ac()]))
  let t1206 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))
  let t1208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@prime.prime_divexp())), t1206), t1207), @tactics.all_tac])
  let t1205 = @tactics.subgoal_then(@term_syntax.parse_term("divides((P_p : Num), (P : Num)) && divides((P_r : Num), P)"), fn(x1202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1203 = @tactics.assume_tac(x1202)
    fn(x1204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1203(x1204)
    }
  })
  let t1201 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d_r : Num)"))(fn(x1198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1199 = @tactics.subst_all_tac(x1198)
    fn(x1200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1199(x1200)
    }
  }))
  let t1197 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1192 = @tactics.assume_tac(x1191)
    fn(x1193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1192(x1193)
    }
  }, fn(x1194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1195 = @tactics.mp_tac(x1194)
    fn(x1196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1195(x1196)
    }
  }))
  let t1190 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P_r : Num)"))(fn(x1187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1188 = @tactics.mp_tac(x1187)
    fn(x1189 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1188(x1189)
    }
  }))
  let t1186 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d_p : Num)"))(fn(x1183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1184 = @tactics.subst_all_tac(x1183)
    fn(x1185 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1184(x1185)
    }
  }))
  let t1182 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1177 = @tactics.assume_tac(x1176)
    fn(x1178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1177(x1178)
    }
  }, fn(x1179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1180 = @tactics.mp_tac(x1179)
    fn(x1181 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1180(x1181)
    }
  }))
  let t1175 = @simp.rewrite_tac(@list.List([@int.divides()]))
  let t1174 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P_p : Num)"))(fn(x1171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1172 = @tactics.mp_tac(x1171)
    fn(x1173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1172(x1173)
    }
  }))
  let t1170 = @simp.asm_rewrite_tac(@list.List([]))
  let t1169 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Num)"), @prime.prime_factor()))
  let t1168 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Num)"), @prime.prime_factor()))
  let t1167 = @tactics.disch_then(fn(x1164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1165 = @tactics.subst_all_tac(x1164)
    fn(x1166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1165(x1166)
    }
  })
  let t1163 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x1157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1158 = @tactics.assume_tac(x1157)
    fn(x1159 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1158(x1159)
    }
  }, fn(x1160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1161 = @tactics.mp_tac(x1160)
    fn(x1162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1161(x1162)
    }
  })))
  let t1156 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x1153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1154 = @tactics.mp_tac(x1153)
    fn(x1155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1154(x1155)
    }
  }))
  let t1152 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P : Num)"))(fn(x1149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1150 = @tactics.mp_tac(x1149)
    fn(x1151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1150(x1151)
    }
  }))
  let t1148 = @simp.rewrite_tac(@list.List([primepow()]))
  let t1147 = @tactics.subgoal_then(@term_syntax.parse_term("!primepow((q : Num))"), fn(x1145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1145
    @simp.rewrite_tac(@list.List([@transc.ln_1(), th, mangoldt()]))
  })
  let t1216 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1147), t1148), t1152), t1156), t1163), t1167), t1168), t1169), t1170), t1174), t1175), t1182), t1186), t1190), t1197), t1201), t1205), t1208), t1213), t1214), t1215)
  let pth3 = @tactics.prove(@term_syntax.parse_term("(p : Num) * (x : Num) == (r : Num) * (y : Num) + 1 && !(p == 1) && !(r == 1) && (q : Num) == p * (r * (d : Num)) → mangoldt(q) == ln(real_of_num(1))"), t1216)
  let p_tm = @term_syntax.parse_term("(p : Num)")
  let k_tm = @term_syntax.parse_term("(k : Num)")
  let q_tm = @term_syntax.parse_term("(q : Num)")
  let r_tm = @term_syntax.parse_term("(r : Num)")
  let d_tm = @term_syntax.parse_term("(d : Num)")
  let x_tm = @term_syntax.parse_term("(x : Num)")
  let y_tm = @term_syntax.parse_term("(y : Num)")
  let mangoldt_tm = @term_syntax.parse_term("mangoldt")
  mangoldt_conv_c.set(fn(x1217 : @kernel.Term) -> @kernel.Thm raise {
    let tm0 = x1217
    let (ptm, tm) = @kernel.dest_comb(tm0)
    if (ptm != mangoldt_tm) {
      raise Failure("expected mangoldt(numeral)")
    } else {
      let q = @basics.dest_numeral(tm)
      if @num.eq_num(q, @num.num_of_int64(0L)) {
        pth0
      } else {
        if @num.eq_num(q, @num.num_of_int64(1L)) {
          pth1
        } else {
          match @pocklington.factor(q) {
            Empty => raise Failure("internal failure in MANGOLDT_CONV")
            More((p, k), tail=Empty) => {
              let t1218 = (@nums.mk_numeral(k), k_tm)
              let t1219 = (@nums.mk_numeral(p), p_tm)
              let th1 = @kernel.inst_rule(@list.List([(@nums.mk_numeral(q), q_tm), t1219, t1218]), pth2)
              let th2 = @bool.mp(th1, @bool.eqt_elim(@pocklington.prime_conv(@equal.lhand(@kernel.concl(th1)))))
              @bool.mp(th2, @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.concl(th2)))))
            }
            More((p_1, _), tail=More((r, _), tail=_)) => {
              let d = @num.div_num(q, @num.mult_num(p_1, r))
              let (x, y) = bezout(p_1, r)
              let (p_2, r_1, x_1, y_1) = if @num.lt_num(x, @num.num_of_int64(0L)) {
                (r, p_1, y, @num.minus_num(x))
              } else {
                (p_1, r, x, @num.minus_num(y))
              }
              let t1220 = (@nums.mk_numeral(d), d_tm)
              let t1221 = (@nums.mk_numeral(y_1), y_tm)
              let t1222 = (@nums.mk_numeral(x_1), x_tm)
              let t1223 = (@nums.mk_numeral(r_1), r_tm)
              let t1224 = (@nums.mk_numeral(p_2), p_tm)
              let th1_1 = @kernel.inst_rule(@list.List([(@nums.mk_numeral(q), q_tm), t1224, t1223, t1222, t1221, t1220]), pth3)
              @bool.mp(th1_1, @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.concl(th1_1)))))
            }
          }
        }
      }
    }
  })
}

///|
let mangoldt_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("MANGOLDT_CONV")

///|
/// `MANGOLDT_CONV`
pub fn mangoldt_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (mangoldt_conv_c.get())(x)
}

///|
/// PSI_LIST
fn step_34() -> Unit raise {
  let t1225 = @simp.rewrite_tac(@list.List([psi(), @analysis.sum(), @transc.ln_1()]))
  let psi_0 = @tactics.prove(@term_syntax.parse_term("psi(0) == ln(real_of_num(1))"), t1225)
  let t1226 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t1227 = @tactics.then_tac(@simp.rewrite_tac(@list.List([psi(), @analysis.sum(), @arith.add1()])), t1226)
  let psi_suc = @tactics.prove(@term_syntax.parse_term("psi(SUC((n : Num))) == psi(n) + mangoldt(SUC(n))"), t1227)
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let simper_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.simp_conv(@list.List([@calc_int.real_add_rid(), @equal.gsym(@transc.ln_mul()), @realax.real_of_num_mul(), @real.real_of_num_lt(), @calc_num.arith()]))
  fn psi_list_1(x1228 : Int64) -> @list.List[@kernel.Thm] raise {
    let n = x1228
    if (n == 0L) {
      @list.List([psi_0])
    } else {
      let ths = psi_list_1((n - 1L))
      let th1 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral((n - 1L)), n_tm)]), psi_suc)
      let th2 = @simp.gen_rewrite_rule(fn(x1235 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x1229 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1230 = @equal.rand_conv(x1229)
          fn(x1231 : @kernel.Term) -> @kernel.Thm raise {
            s1230(x1231)
          }
        })((fn(x1232 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1233 = @equal.land_conv(x1232)
          fn(x1234 : @kernel.Term) -> @kernel.Thm raise {
            s1233(x1234)
          }
        })(x1235))
      }, @list.List([@lib.hd(ths)]))(th1)
      let th3 = @equal.conv_rule(@equal.comb_conv(@lib.funpow(2, fn(x1236 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1237 = @equal.rand_conv(x1236)
        fn(x1238 : @kernel.Term) -> @kernel.Thm raise {
          s1237(x1238)
        }
      }, @calc_num.num_suc_conv)), th2)
      let th4 = @equal.conv_rule(@lib.funpow(2, fn(x1239 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1240 = @equal.rand_conv(x1239)
        fn(x1241 : @kernel.Term) -> @kernel.Thm raise {
          s1240(x1241)
        }
      }, mangoldt_conv), th3)
      ths.prepend(@equal.conv_rule(@equal.rand_conv(simper_conv), th4))
    }
  }
  psi_list_c.set(psi_list_1)
}

///|
let psi_list_c : @lib.Cell[(Int64) -> @list.List[@kernel.Thm] raise] = @lib.Cell::new("PSI_LIST")

///|
/// `PSI_LIST`
pub fn psi_list(x : Int64) -> @list.List[@kernel.Thm] raise {
  (psi_list_c.get())(x)
}

///|
/// PSI_LIST_300
fn step_35() -> Unit raise {
  psi_list_300_c.set(psi_list(300L))
}

///|
let psi_list_300_c : @lib.Cell[@list.List[@kernel.Thm]] = @lib.Cell::new("PSI_LIST_300")

///|
/// `PSI_LIST_300`
pub fn psi_list_300() -> @list.List[@kernel.Thm] {
  psi_list_300_c.get()
}

///|
/// PSI_UBOUND_128
fn step_36() -> Unit raise {
  let t1242 = @meson.meson_tac(@list.List([@analysis.real_le_trans()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(a : Real) <= (b : Real) && (l : Real) <= a && (rest : Bool) → l <= a && l <= b && rest"), t1242)
  let t1243 = @tactics.conv_tac(@equal.thenc(@equal.land_conv(ln_n2_conv), @calc_real.realcalc_rel_conv_v1))
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = (x1244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @lib.time(t1243, x1244)
  let t1252 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(tac, @tactics.no_tac), @tactics.all_tac]))
  let t1251 = @simp.gen_rewrite_tac(fn(x1250 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1250
  }, @list.List([@class.taut(@term_syntax.parse_term("(true && (a : Bool)) == a"))]))
  let t1249 = @tactics.conv_tac(@equal.land_conv(@calc_rat.real_rat_reduce_conv))
  let t1253 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t1249), t1251), t1252), tac))
  let t1248 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1247 = @simp.rewrite_tac(@list.List([@transc.ln_1()]))
  let t1246 = @simp.rewrite_tac(psi_list_300())
  let t1245 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t1254 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) <= 128) == (n < 129)"))])), t1245), t1246), t1247), t1248), t1253)
  psi_ubound_128_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n <= 128 → psi(n) <= real_of_num(133) / real_of_num(128) * real_of_num(n)"), t1254))
}

///|
let psi_ubound_128_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_UBOUND_128")

///|
/// `PSI_UBOUND_128`
pub fn psi_ubound_128() -> @kernel.Thm {
  psi_ubound_128_c.get()
}

///|
/// PSI_UBOUND_128_LOG
fn step_37() -> Unit raise {
  let t1263 = @tactics.conv_tac(@equal.thenc(@equal.once_depth_conv(ln_n2_conv), @calc_real.realcalc_rel_conv_v1))
  let t1262 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1261 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1260 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t1258 = @drule.match_mp(psi_ubound_128())
  let t1264 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1256 = @tactics.mp_tac(x1255)
      fn(x1257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1256(x1257)
      }
    })(t1258(x1259))
  })), t1260), t1261), t1262), t1263)
  psi_ubound_128_log_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n <= 128 → psi(n) <= real_of_num(3) / real_of_num(2) * ln(real_of_num(2)) * real_of_num(n)"), t1264))
}

///|
let psi_ubound_128_log_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_UBOUND_128_LOG")

///|
/// `PSI_UBOUND_128_LOG`
pub fn psi_ubound_128_log() -> @kernel.Thm {
  psi_ubound_128_log_c.get()
}

///|
/// OVERPOWER_LEMMA
fn step_38() -> Unit raise {
  let t1292 = @simp.asm_simp_tac(@list.List([@analysis.real_sub_le(), @analysis.real_lt_imp_le()]))
  let t1291 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t1290 = @simp.asm_rewrite_tac(@list.List([]))
  let t1289 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(fa : Real) <= (ga : Real) && real_of_num(0) <= (d : Real) → (gx : Real) - (fx : Real) - (ga - fa) == d → fx <= gx")))
  let t1288 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x1282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1283 = @tactics.assume_tac(x1282)
    fn(x1284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1283(x1284)
    }
  }, fn(x1285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1286 = @tactics.mp_tac(x1285)
    fn(x1287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1286(x1287)
    }
  })))
  let t1281 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Real)"))(fn(x1278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1279 = @tactics.mp_tac(x1278)
    fn(x1280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1279(x1280)
    }
  }))
  let t1277 = @simp.asm_rewrite_tac(@list.List([]))
  let t1276 = @simp.asm_simp_tac(@list.List([]))
  let t1275 = @simp.asm_rewrite_tac(@list.List([]))
  let t1274 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == (a : Real)"))
  let t1273 = @simp.gen_rewrite_tac(fn(x1270 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1271 = @equal.land_conv(x1270)
    fn(x1272 : @kernel.Term) -> @kernel.Thm raise {
      s1271(x1272)
    }
  }, @list.List([@analysis.real_le_lt()]))
  let t1269 = @tactics.undisch_tac(@term_syntax.parse_term("(a : Real) <= (x : Real)"))
  let t1265 = @term_syntax.parse_term("(x : Real)")
  let t1266 = @term_syntax.parse_term("(a : Real)")
  let t1267 = @term_syntax.parse_term("(d : (Real) -> Real)")
  let t1268 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => (g : (Real) -> Real)(x) - (f : (Real) -> Real)(x)"), t1267, t1266, t1265]), @analysis.mvt_alt()))
  let t1293 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1268), t1269), t1273), t1274), t1275), t1276), @tactics.disch_tac), t1277), t1281), t1288), t1289), t1290), t1291), t1292)
  overpower_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ g : (Real) -> Real, ∀ d : (Real) -> Real, ∀ a : Real, f(a) <= g(a) && (∀ x : Real, a <= x → diffl((x : Real) => g(x) - f(x), d(x), x)) && (∀ x : Real, a <= x → real_of_num(0) <= d(x)) → (∀ x : Real, a <= x → f(x) <= g(x))"), t1293))
}

///|
let overpower_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OVERPOWER_LEMMA")

///|
/// `OVERPOWER_LEMMA`
pub fn overpower_lemma() -> @kernel.Thm {
  overpower_lemma_c.get()
}

///|
/// `DOUBLE_CASES_RULE`
pub fn double_cases_rule(x1294 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x1294
  let bod = @basics.dest_forall(@kernel.concl(th)).1
  let (ant, cons) = @basics.dest_imp(bod)
  let m = @basics.dest_numeral(@kernel.rand(ant))
  let c = @calc_int.rat_of_term(@equal.lhand(@equal.lhand(@kernel.rand(cons))))
  let x = @num.float_of_num(@num.add_num(m, @num.num_of_int64(1L)))
  let t1295 = (x * @lib.float_log(2.0))
  let d = (((4.0 * @lib.float_log(x)) + 3.0) / t1295)
  let t1298 = @num.num_of_int64(1024L)
  let t1297 = @num.num_of_int64(2L)
  let t1299 = @num.div_num(@num.add_num(@num.floor_num(num_of_float((1024.0 * d))), t1297), t1298)
  let t1296 = @num.num_of_int64(1L)
  let c_p = @num.add_num(@num.add_num(@num.div_num(c, @num.num_of_int64(2L)), t1296), t1299)
  let c_p_p = @num.max_num(c, c_p)
  let t1301 = @equal.lhand(@equal.lhand(@kernel.rand(cons)))
  let t1302 = (@calc_int.term_of_rat(c_p_p), t1301)
  let t1300 = @kernel.rand(ant)
  let t1303 = @basics.subst(@list.List([(@nums.mk_numeral(@num.mult_num(@num.num_of_int64(2L), m)), t1300), t1302]), bod)
  let tm = @bool.mk_forall(@term_syntax.parse_term("(n : Num)"), t1303)
  let t1439 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t1438 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t1437 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1436 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_ldiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1435 = @simp.gen_rewrite_tac(fn(x1432 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1433 = @equal.rand_conv(x1432)
    fn(x1434 : @kernel.Term) -> @kernel.Thm raise {
      s1433(x1434)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t1431 = @simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1429 = @tactics.pop_assum(fn(x1426 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1427 = @tactics.mp_tac(x1426)
    fn(x1428 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1427(x1428)
    }
  })
  let t1425 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1430 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t1425), t1429), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1422 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) → inv(real_of_num(1) + x) <= inv(real_of_num(1) + a) && inv(real_of_num(1) + a) <= (b : Real) → inv(real_of_num(1) + x) <= b")))
  let t1424 = @tactics.first_assum(fn(x1423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1422(x1423))
  })
  let t1421 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1420 = @simp.rewrite_tac(@list.List([@analysis.real_sub_le()]))
  let t1419 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t1418 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x1415
    let t1417 = @tactics.mp_tac(th_3)
    @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t1417)
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1414 = @simp.rewrite_tac(@list.List([]))
  let t1412 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t1411 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t1410 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t1413 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t1410), t1411), t1412), @tactics.all_tac])
  let t1405 = @simp.gen_rewrite_tac(fn(x1404 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1398 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1399 = @equal.land_conv(x1398)
      fn(x1400 : @kernel.Term) -> @kernel.Thm raise {
        s1399(x1400)
      }
    })((fn(x1401 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1402 = @equal.top_depth_conv(x1401)
      fn(x1403 : @kernel.Term) -> @kernel.Thm raise {
        s1402(x1403)
      }
    })(x1404))
  }, @list.List([@analysis.real_mul_lzero(), @realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_rid(), @realax.real_mul_lid()]))
  let t1394 = @tactics.match_mp_tac(overpower_lemma())
  let t1393 = @tactics.pop_assum_list(fn(x1392 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1390 = @term_syntax.parse_term("(x : Real)")
  let t1391 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real)"), t1390)
  let t1389 = @tactics.conv_tac(@equal.thenc(@equal.land_conv(@calc_num.num_reduce_conv), @calc_rat.real_rat_reduce_conv))
  let t1388 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == real_of_num((n : Num)) - real_of_num(1)"))
  let t1385 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (n : Real) → a - real_of_num(1) <= n - real_of_num(1)")))
  let t1387 = @tactics.disch_then(fn(x1386 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1383 = @tactics.mp_tac(x1382)
      fn(x1384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1383(x1384)
      }
    })(t1385(x1386))
  })
  let t1381 = @simp.gen_rewrite_tac(fn(x1378 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1379 = @equal.land_conv(x1378)
    fn(x1380 : @kernel.Term) -> @kernel.Thm raise {
      s1379(x1380)
    }
  }, @list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t1375 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (b : Num)) → b + 1 <= n")))
  let t1377 = @tactics.first_x_assum(fn(x1376 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1373 = @tactics.mp_tac(x1372)
      fn(x1374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1373(x1374)
      }
    })(t1375(x1376))
  })
  let t1371 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num((n : Num)) == real_of_num(1) + (real_of_num(n) - real_of_num(1))")))
  let t1370 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1369 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(logtm : Real) <= ((c : Real) - (a : Real) * (b : Real)) * (l2 : Real) * (n : Real) → a * l2 * (n * b) <= c * l2 * n - logtm")))
  let t1368 = @simp.gen_rewrite_tac(fn(x1367 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1361 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1362 = @equal.land_conv(x1361)
      fn(x1363 : @kernel.Term) -> @kernel.Thm raise {
        s1362(x1363)
      }
    })((fn(x1364 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1365 = @equal.rand_conv(x1364)
      fn(x1366 : @kernel.Term) -> @kernel.Thm raise {
        s1365(x1366)
      }
    })(x1367))
  }, @list.List([@realax.real_div()]))
  let t1358 = @term_syntax.parse_term("2")
  let t1359 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t1358]), @arith.division()))
  let t1357 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_le()]))
  let t1356 = @simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1354 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1353 = @tactics.match_mp_tac(@transc.ln_pos())
  let t1352 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1355 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_mul()), t1352), t1353), t1354), @tactics.all_tac])
  let t1360 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), @tactics.conj_tac), t1355), t1356), t1357), t1359), @int.arith_tac), @tactics.all_tac])
  let t1346 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t1344 = @tactics.first_assum(fn(x1343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1341 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1334 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1335 = @tactics.undisch_tac(x1334)
        fn(x1336 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1335(x1336)
        }
      })(((x1340 : @kernel.Term) => @lib.check(fn(x1339 : @kernel.Term) -> Bool raise {
        (fn(x1337 : Bool) -> Bool raise {
          !x1337
        })((fn(x1338 : @kernel.Term) -> Bool raise {
          @basics.is_neg(x1338)
        })(x1339))
      }, x1340))(x1341))
    })((fn(x1342 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1342)
    })(x1343))
  })
  let t1345 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@arith.le_ldiv_eq(), @calc_num.arith()])), t1344), @int.arith_tac), @tactics.all_tac])
  let t1333 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("DIV((n : Num), 2)"), th))
  let t1332 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(pn2 : Real) <= ((a : Real) - real_of_num(1)) * (l2 : Real) * (n : Real) - (logtm : Real) → (u : Real) <= (v : Real) && (pn : Real) - pn2 <= n * l2 + logtm → pn <= a * l2 * n")))
  let t1331 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x1330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1328 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1323 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1324 = @tactics.undisch_tac(x1323)
        fn(x1325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1324(x1325)
        }
      })(((x1327 : @kernel.Term) => @lib.check(fn(x1326 : @kernel.Term) -> Bool raise {
        @basics.is_neg(x1326)
      }, x1327))(x1328))
    })((fn(x1329 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1329)
    })(x1330))
  }), @int.arith_tac), @tactics.all_tac])
  let t1322 = @tactics.subgoal_then(@term_syntax.parse_term("!((n : Num) == 0)"), fn(x1320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1320
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1319 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_bounds_induct()))
  let t1317 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1316 = @tactics.match_mp_tac(@transc.ln_pos())
  let t1315 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1314 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1313 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1312 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1311 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t1309 = @drule.match_mp(th)
  let t1318 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x1310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1307 = @tactics.mp_tac(x1306)
      fn(x1308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1307(x1308)
      }
    })(t1309(x1310))
  }), t1311), t1312), t1313), t1314), t1315), t1316), t1317), @tactics.all_tac])
  let t1304 = @nums.mk_numeral(m)
  let t1305 = @class.asm_cases_tac(@kernel.mk_comb(@term_syntax.parse_term("op_lt_eq((n : Num))"), t1304))
  @tactics.prove(tm, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1305), t1318), t1319), t1322), t1331), t1332), t1333), @tactics.ants_tac), t1345), t1346), fn(x1351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x1347
      let t1349 = @term_syntax.parse_term("real_of_num((n : Num)) / real_of_num(2)")
      let t1350 = @tactics.exists_tac(@kernel.mk_comb(@kernel.rator(@equal.lhand(w)), t1349))
      @tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t1350)
    })(x1351)(x1351)
  }), @tactics.conj_tac), t1360), t1368), t1369), t1370), t1371), t1377), t1381), t1387), t1388), t1389), t1391), t1393), t1394), fn(x1397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1395 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_1, w_1) = x1395
      let th_2 = @transc.diff_conv(@equal.lhand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(@kernel.rand(@basics.body(@kernel.rand(w_1))))))))))
      @tactics.mp_tac(th_2)
    })(x1397)(x1397)
  }), t1405), fn(x1409 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_2, w_2) = x1406
      let t1408 = @kernel.rand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(w_2))))))
      let tm_1 = @kernel.mk_abs(@term_syntax.parse_term("(x : Real)"), t1408)
      @tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(tm_1))
    })(x1409)(x1409)
  }), @tactics.conj_tac), t1413), t1414), @tactics.conj_tac), t1418), t1419), @tactics.disch_tac), t1420), t1421), t1424), @tactics.conj_tac), t1430), t1431), t1435), t1436), t1437), t1438), t1439))
}

///|
/// PSI_UBOUND_1024_LOG
fn step_39() -> Unit raise {
  psi_ubound_1024_log_c.set(@lib.funpow(3, double_cases_rule, psi_ubound_128_log()))
}

///|
let psi_ubound_1024_log_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_UBOUND_1024_LOG")

///|
/// `PSI_UBOUND_1024_LOG`
pub fn psi_ubound_1024_log() -> @kernel.Thm {
  psi_ubound_1024_log_c.get()
}

///|
/// PSI_BOUNDS_SUSTAINED_INDUCT
fn step_40() -> Unit raise {
  let t1556 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1555 = @simp.gen_rewrite_tac(fn(x1552 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1553 = @equal.land_conv(x1552)
    fn(x1554 : @kernel.Term) -> @kernel.Thm raise {
      s1553(x1554)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t1551 = @simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1549 = @simp.asm_simp_tac(@list.List([@real.real_pow_lt(), @real.real_of_num_lt(), @calc_num.arith(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < real_of_num(1) + x"))]))
  let t1548 = @simp.asm_rewrite_tac(@list.List([@analysis.real_le_ladd()]))
  let t1550 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t1548), t1549), @tactics.all_tac])
  let t1545 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) → inv(real_of_num(1) + x) <= inv(real_of_num(1) + a) && inv(real_of_num(1) + a) <= (b : Real) → inv(real_of_num(1) + x) <= b")))
  let t1547 = @tactics.first_assum(fn(x1546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1545(x1546))
  })
  let t1544 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1543 = @simp.rewrite_tac(@list.List([@analysis.real_sub_le()]))
  let t1542 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)"))
  let t1540 = @simp.simp_tac(@list.List([@real.real_pow_lt(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1539 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) → a <= (x : Real) → real_of_num(0) < real_of_num(1) + x")))
  let t1541 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1536
    let t1538 = @tactics.mp_tac(th_2)
    @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t1538)
  })), t1539), t1540), @tactics.all_tac])
  let t1535 = @simp.rewrite_tac(@list.List([]))
  let t1534 = @list.List([@tactics.first_assum(fn(x1531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1532 = @tactics.accept_tac(x1531)
    fn(x1533 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1532(x1533)
    }
  }), @tactics.all_tac])
  let t1526 = @simp.gen_rewrite_tac(fn(x1525 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1519 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1520 = @equal.land_conv(x1519)
      fn(x1521 : @kernel.Term) -> @kernel.Thm raise {
        s1520(x1521)
      }
    })((fn(x1522 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1523 = @equal.top_depth_conv(x1522)
      fn(x1524 : @kernel.Term) -> @kernel.Thm raise {
        s1523(x1524)
      }
    })(x1525))
  }, @list.List([@analysis.real_mul_lzero(), @realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_rid(), @realax.real_mul_lid()]))
  let t1515 = @tactics.match_mp_tac(overpower_lemma())
  let t1513 = @term_syntax.parse_term("(x : Real)")
  let t1514 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real)"), t1513)
  let t1512 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == real_of_num((n : Num)) - real_of_num(1)"))
  let t1509 = @equal.gsym(@calc_int.real_of_num_pow())
  let t1510 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t1509]))
  let t1508 = @simp.gen_rewrite_tac(fn(x1505 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1506 = @equal.land_conv(x1505)
    fn(x1507 : @kernel.Term) -> @kernel.Thm raise {
      s1506(x1507)
    }
  }, @list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t1502 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (b : Num)) → b + 1 <= n")))
  let t1504 = @tactics.first_x_assum(fn(x1503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1499 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1500 = @tactics.mp_tac(x1499)
      fn(x1501 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1500(x1501)
      }
    })(t1502(x1503))
  })
  let t1498 = @list.List([@simp.asm_simp_tac(@list.List([@real.real_pow_mono(), @realax.real_of_num_le(), @calc_num.arith()])), @tactics.all_tac])
  let t1497 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num(2), (k : Num))"))
  let t1511 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t1497), @tactics.conj_tac), t1498), t1504), t1508), t1510), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1496 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(2), (j : Num)) <= real_of_num((n : Num)) - real_of_num(1)"), fn(x1493 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1494 = @tactics.mp_tac(x1493)
    fn(x1495 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1494(x1495)
    }
  })
  let t1492 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num((n : Num)) == real_of_num(1) + (real_of_num(n) - real_of_num(1))")))
  let t1490 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((d : Real) <= (c : Real) - real_of_num(1) - (c2 : Real)) == (c2 + (d + real_of_num(1)) <= c)"))]))
  let t1489 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1488 = @simp.simp_tac(@list.List([@transc.ln_pos(), @realax.real_of_num_le(), @calc_num.arith()]))
  let t1487 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1486 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1491 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_rmul()), t1486), t1487), t1488), t1489), t1490)])
  let t1485 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real) * ln(real_of_num(2)) * real_of_num((n : Num))"))
  let t1484 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1483 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(logtm : Real) <= ((c : Real) - (a : Real) * (b : Real)) * (l2 : Real) * (n : Real) → a * l2 * (n * b) <= c * l2 * n - logtm")))
  let t1482 = @simp.gen_rewrite_tac(fn(x1481 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1475 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1476 = @equal.land_conv(x1475)
      fn(x1477 : @kernel.Term) -> @kernel.Thm raise {
        s1476(x1477)
      }
    })((fn(x1478 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1479 = @equal.rand_conv(x1478)
      fn(x1480 : @kernel.Term) -> @kernel.Thm raise {
        s1479(x1480)
      }
    })(x1481))
  }, @list.List([@realax.real_div()]))
  let t1472 = @term_syntax.parse_term("2")
  let t1473 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t1472]), @arith.division()))
  let t1471 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_le()]))
  let t1470 = @simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1468 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1467 = @tactics.match_mp_tac(@transc.ln_pos())
  let t1466 = @simp.asm_rewrite_tac(@list.List([]))
  let t1469 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_mul()), t1466), t1467), t1468), @tactics.all_tac])
  let t1474 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), @tactics.conj_tac), t1469), t1470), t1471), t1473), @int.arith_tac), @tactics.all_tac])
  let t1460 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t1458 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@arith.exp()))]))
  let t1457 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) <= 2 * (k : Num) → n < 2 * (k + 1)")))
  let t1459 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@arith.le_ldiv_eq(), @calc_num.arith()])), t1457), t1458), @tactics.all_tac])
  let t1453 = @term_syntax.parse_term("DIV((n : Num), 2)")
  let t1456 = @tactics.first_x_assum(fn(x1455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1451 = @tactics.mp_tac(x1450)
      fn(x1452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1451(x1452)
      }
    })(((x1454 : @kernel.Thm) => @bool.spec(t1453, x1454))(x1455))
  })
  let t1449 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(pn2 : Real) <= ((a : Real) - real_of_num(1)) * (l2 : Real) * (n : Real) - (logtm : Real) → (u : Real) <= (v : Real) && (pn : Real) - pn2 <= n * l2 + logtm → pn <= a * l2 * n")))
  let t1447 = @simp.asm_rewrite_tac(@list.List([@arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t1446 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, (k : Num))"))
  let t1448 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ a : Num, !(a == 0) && !((n : Num) <= a) → !(n == 0)"))), t1446), t1447), @tactics.all_tac])
  let t1445 = @tactics.subgoal_then(@term_syntax.parse_term("!((n : Num) == 0)"), fn(x1443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1443
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1442 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_bounds_induct()))
  let t1441 = @simp.asm_simp_tac(@list.List([]))
  let t1440 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) <= EXP(2, (k : Num))"))
  let t1557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1440), t1441), t1442), t1445), t1448), t1449), t1456), @tactics.ants_tac), t1459), t1460), fn(x1465 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x1461
      let t1463 = @term_syntax.parse_term("real_of_num((n : Num)) / real_of_num(2)")
      let t1464 = @tactics.exists_tac(@kernel.mk_comb(@kernel.rator(@equal.lhand(w)), t1463))
      @tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t1464)
    })(x1465)(x1465)
  }), @tactics.conj_tac), t1474), t1482), t1483), t1484), t1485), @tactics.conj_tac), t1491), t1492), t1496), t1511), t1512), t1514), t1515), fn(x1518 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1516 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_1, w_1) = x1516
      let th_1 = @transc.diff_conv(@equal.lhand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(@kernel.rand(@basics.body(@kernel.rand(w_1))))))))))
      @tactics.mp_tac(th_1)
    })(x1518)(x1518)
  }), t1526), fn(x1530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1527 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_2, w_2) = x1527
      let t1529 = @kernel.rand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(w_2))))))
      let tm = @kernel.mk_abs(@term_syntax.parse_term("(x : Real)"), t1529)
      @tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(tm))
    })(x1530)(x1530)
  }), @tactics.conj_tac), t1534), t1535), @tactics.conj_tac), t1541), t1542), @tactics.disch_tac), t1543), t1544), t1547), @tactics.conj_tac), t1550), t1551), t1555), t1556)
  psi_bounds_sustained_induct_c.set(@tactics.prove(@term_syntax.parse_term("real_of_num(4) * ln(real_of_num(1) + pow(real_of_num(2), (j : Num))) + real_of_num(3) <= (d : Real) * ln(real_of_num(2)) * (real_of_num(1) + pow(real_of_num(2), j)) && real_of_num(4) / (real_of_num(1) + pow(real_of_num(2), j)) <= d * ln(real_of_num(2)) && real_of_num(0) <= (c : Real) && c / real_of_num(2) + (d + real_of_num(1)) <= c → (∀ k : Num, j <= k && (∀ n : Num, n <= EXP(2, k) → psi(n) <= c * ln(real_of_num(2)) * real_of_num(n)) → (∀ n : Num, n <= EXP(2, SUC(k)) → psi(n) <= c * ln(real_of_num(2)) * real_of_num(n)))"), t1557))
}

///|
let psi_bounds_sustained_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_BOUNDS_SUSTAINED_INDUCT")

///|
/// `PSI_BOUNDS_SUSTAINED_INDUCT`
pub fn psi_bounds_sustained_induct() -> @kernel.Thm {
  psi_bounds_sustained_induct_c.get()
}

///|
/// PSI_BOUNDS_SUSTAINED
fn step_41() -> Unit raise {
  let t1558 = @simp.simp_tac(@list.List([@real.real_div_lmul(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @analysis.real_le_refl()]))
  let t1559 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(c2 : Real) + (c2 - real_of_num(1) + real_of_num(1)) == real_of_num(2) * c2"))])), t1558)
  let lemma = @tactics.prove(@term_syntax.parse_term("(c : Real) / real_of_num(2) + (c / real_of_num(2) - real_of_num(1) + real_of_num(1)) <= c"), t1559)
  let t1606 = @tactics.undisch_tac(@term_syntax.parse_term("!((k : Num) <= (j : Num))"))
  let t1605 = @simp.asm_rewrite_tac(@list.List([@arith.le_exp(), @calc_num.arith()]))
  let t1604 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(2, SUC((j : Num))) <= EXP(2, (k : Num))"), fn(x1602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1602
    @meson.asm_meson_tac(@list.List([th, @arith.le_trans()]))
  })
  let t1601 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1600 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) <= (j : Num)"))
  let t1598 = @simp.asm_rewrite_tac(@list.List([@arith.le_exp(), @calc_num.arith_eq(), @arith.le_0()]))
  let t1597 = @simp.asm_rewrite_tac(@list.List([]))
  let t1596 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, 0)"))
  let t1595 = @tactics.match_mp_tac(@arith.le_trans())
  let t1594 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1599 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1594), t1595), t1596), t1597), t1598), @tactics.all_tac])
  let t1593 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t1591 = @term_syntax.parse_term("(m : Num)")
  let t1592 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t1591)
  let t1590 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t1588 = @simp.asm_rewrite_tac(@list.List([@arith.exp_eq_0(), @calc_num.arith_eq()]))
  let t1587 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((a : Num) == 0) && (m : Num) <= a → SUC(m) <= 2 * a")))
  let t1586 = @simp.rewrite_tac(@list.List([@arith.exp()]))
  let t1585 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t1584 = @tactics.pop_assum_list(fn(x1583 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1581 = @term_syntax.parse_term("(m : Num)")
  let t1582 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t1581)
  let t1589 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num)")), t1582), t1584), @nums.induct_tac), t1585), t1586), t1587), t1588), @tactics.all_tac])
  let t1580 = @tactics.subgoal_then(@term_syntax.parse_term("∃ j : Num, (m : Num) <= EXP(2, j)"), fn(x1577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1578 = @tactics.mp_tac(x1577)
    fn(x1579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1578(x1579)
    }
  })
  let t1576 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t1573 = @drule.match_mp(psi_bounds_sustained_induct())
  let t1575 = @tactics.disch_then(fn(x1574 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1571 = @tactics.assume_tac(x1570)
      fn(x1572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1571(x1572)
      }
    })(t1573(x1574))
  })
  let t1569 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t1568 = @simp.abbrev_tac(@term_syntax.parse_term("(d : Real) == (c : Real) / real_of_num(2) - real_of_num(1)"))
  let t1567 = @tactics.disch_then(fn(x1566 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1561 = @tactics.mp_tac(x1560)
      fn(x1562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1561(x1562)
      }
    })((fn(x1565 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1563 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x1564 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x1563, x1564)
        }
      })(x1565)(lemma)
    })(x1566))
  })
  let t1607 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1567), t1568), t1569), t1575), t1576), t1580), t1589), t1590), t1592), t1593), @nums.induct_tac), t1599), t1600), t1601), t1604), t1605), t1606), @int.arith_tac)
  psi_bounds_sustained_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, n <= EXP(2, (k : Num)) → psi(n) <= (c : Real) * ln(real_of_num(2)) * real_of_num(n)) → real_of_num(4) * ln(real_of_num(1) + pow(real_of_num(2), k)) + real_of_num(3) <= (c / real_of_num(2) - real_of_num(1)) * ln(real_of_num(2)) * (real_of_num(1) + pow(real_of_num(2), k)) && real_of_num(4) / (real_of_num(1) + pow(real_of_num(2), k)) <= (c / real_of_num(2) - real_of_num(1)) * ln(real_of_num(2)) && real_of_num(0) <= c → (∀ n : Num, psi(n) <= c * ln(real_of_num(2)) * real_of_num(n))"), t1607))
}

///|
let psi_bounds_sustained_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_BOUNDS_SUSTAINED")

///|
/// `PSI_BOUNDS_SUSTAINED`
pub fn psi_bounds_sustained() -> @kernel.Thm {
  psi_bounds_sustained_c.get()
}

///|
/// PSI_UBOUND_LOG
fn step_42() -> Unit raise {
  let t1614 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t1613 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t1612 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1609 = @drule.match_mp(psi_bounds_sustained())
  let t1611 = @tactics.disch_then(fn(x1610 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1609(x1610))
  })
  let t1608 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("EXP(2, 10)"))))
  let t1615 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(psi_ubound_1024_log()), t1608), t1611), t1612), t1613), @tactics.conj_tac), t1614)
  psi_ubound_log_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, psi(n) <= real_of_num(4407) / real_of_num(2048) * ln(real_of_num(2)) * real_of_num(n)"), t1615))
}

///|
let psi_ubound_log_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_UBOUND_LOG")

///|
/// `PSI_UBOUND_LOG`
pub fn psi_ubound_log() -> @kernel.Thm {
  psi_ubound_log_c.get()
}

///|
/// PSI_UBOUND_3_2
fn step_43() -> Unit raise {
  let t1621 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t1620 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t1619 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1618 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1617 = @simp.rewrite_tac(@list.List([psi_ubound_log()]))
  let t1616 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(4407) / real_of_num(2048) * ln(real_of_num(2)) * real_of_num((n : Num))"))
  let t1622 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@analysis.real_le_trans())), t1616), t1617), t1618), t1619), t1620), t1621)
  psi_ubound_3_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, psi(n) <= real_of_num(3) / real_of_num(2) * real_of_num(n)"), t1622))
}

///|
let psi_ubound_3_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_UBOUND_3_2")

///|
/// `PSI_UBOUND_3_2`
pub fn psi_ubound_3_2() -> @kernel.Thm {
  psi_ubound_3_2_c.get()
}

///|
/// PSI_LBOUND_3_5
fn step_44() -> Unit raise {
  let t1623 = @meson.meson_tac(@list.List([@analysis.real_le_trans()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(a : Real) <= (b : Real) && b <= (l : Real) && (rest : Bool) → a <= l && b <= l && rest"), t1623)
  let t1624 = @tactics.conv_tac(@equal.thenc(@equal.rand_conv(ln_n2_conv), @calc_real.realcalc_rel_conv_v1))
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = (x1625 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @lib.time(t1624, x1625)
  let t1711 = @tactics.pop_assum(fn(x1708 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1709 = @tactics.mp_tac(x1708)
    fn(x1710 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1709(x1710)
    }
  })
  let t1707 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1706 = @list.List([@tactics.all_tac, @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)])
  let t1705 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) + real_of_num(299))"))
  let t1704 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1703 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1702 = @simp.rewrite_tac(@list.List([@analysis.real_sub_le()]))
  let t1701 = @tactics.pop_assum_list(fn(x1700 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1696
    let t1698 = @tactics.mp_tac(th_1)
    @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t1698)
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1695 = @simp.rewrite_tac(@list.List([]))
  let t1693 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t1692 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t1694 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t1692), t1693), @tactics.all_tac])
  let t1687 = @simp.gen_rewrite_tac(fn(x1686 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1680 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1681 = @equal.land_conv(x1680)
      fn(x1682 : @kernel.Term) -> @kernel.Thm raise {
        s1681(x1682)
      }
    })((fn(x1683 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1684 = @equal.top_depth_conv(x1683)
      fn(x1685 : @kernel.Term) -> @kernel.Thm raise {
        s1684(x1685)
      }
    })(x1686))
  }, @list.List([@analysis.real_mul_lzero(), @realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_rid(), @realax.real_mul_lid()]))
  let t1676 = @tactics.match_mp_tac(overpower_lemma())
  let t1675 = @tactics.pop_assum_list(fn(x1674 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1672 = @term_syntax.parse_term("(x : Real)")
  let t1673 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real)"), t1672)
  let t1670 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) < 300)"))
  let t1669 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add(), @realax.real_of_num_le(), @calc_num.arith()]))
  let t1668 = @simp.rewrite_tac(@list.List([@analysis.real_le_sub_ladd()]))
  let t1671 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@analysis.expand_tac("x"), t1668), t1669), t1670), @int.arith_tac), @tactics.all_tac])
  let t1667 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(299) <= (x : Real)"), fn(x1664 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1665 = @tactics.mp_tac(x1664)
    fn(x1666 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1665(x1666)
    }
  })
  let t1663 = @list.List([@tactics.then_tac(@analysis.expand_tac("x"), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1662 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((n : Num)) == real_of_num(1) + (x : Real)"), fn(x1659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1660 = @tactics.subst1_tac(x1659)
    fn(x1661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1660(x1661)
    }
  })
  let t1658 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == real_of_num((n : Num)) - real_of_num(1)"))
  let t1656 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t1655 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t1654 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t1653 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t1657 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_rmul()), t1653), t1654), t1655), t1656)])
  let t1652 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / real_of_num(11) * real_of_num((n : Num))"))
  let t1651 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1650 = @simp.gen_rewrite_tac(fn(x1647 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1648 = @equal.rand_conv(x1647)
    fn(x1649 : @kernel.Term) -> @kernel.Thm raise {
      s1648(x1649)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t1646 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) <= (n : Real) * ((b : Real) - (a : Real)) → a * n <= n * b - c")))
  let t1645 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) < 300) → !(n == 0)"))]))
  let t1644 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → b <= (x : Real) → a <= x")))
  let t1643 = @tactics.mp_tac(@bool.conjunct1(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_bounds_induct())))
  let t1642 = @tactics.disch_then(fn(x1641 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1638 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(tac, @tactics.no_tac), @tactics.all_tac]))
  let t1637 = @simp.gen_rewrite_tac(fn(x1636 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1636
  }, @list.List([@class.taut(@term_syntax.parse_term("(true && (a : Bool)) == a"))]))
  let t1635 = @tactics.conv_tac(@equal.land_conv(@calc_rat.real_rat_reduce_conv))
  let t1639 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t1635), t1637), t1638), tac))
  let t1634 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1633 = @simp.rewrite_tac(@list.List([@transc.ln_1(), @calc_num.arith()]))
  let t1632 = @simp.rewrite_tac(psi_list_300())
  let t1631 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t1629 = @term_syntax.parse_term("(n : Num)")
  let t1630 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1629)
  let t1640 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1627 = @tactics.mp_tac(x1626)
    fn(x1628 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1627(x1628)
    }
  }), t1630), t1631), t1632), t1633), t1634), t1639), @tactics.all_tac])
  let t1712 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < 300"))), t1640), t1642), t1643), t1644), t1645), t1646), t1650), t1651), t1652), @tactics.conj_tac), t1657), t1658), t1662), t1663), t1667), t1671), t1673), t1675), t1676), fn(x1679 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1677 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x1677
      let th = @transc.diff_conv(@equal.lhand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(@kernel.rand(@basics.body(@kernel.rand(w))))))))))
      @tactics.mp_tac(th)
    })(x1679)(x1679)
  }), t1687), fn(x1691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1688 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_1, w_1) = x1688
      let t1690 = @kernel.rand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(w_1))))))
      let tm = @kernel.mk_abs(@term_syntax.parse_term("(x : Real)"), t1690)
      @tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(tm))
    })(x1691)(x1691)
  }), @tactics.conj_tac), t1694), t1695), @tactics.conj_tac), t1699), t1701), @tactics.gen_tac), @tactics.disch_tac), t1702), t1703), t1704), t1705), @tactics.conj_tac), t1706), t1707), t1711), @calc_rat.real_arith_tac)
  psi_lbound_3_5_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 4 <= n → real_of_num(3) / real_of_num(5) * real_of_num(n) <= psi(n)"), t1712))
}

///|
let psi_lbound_3_5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_LBOUND_3_5")

///|
/// `PSI_LBOUND_3_5`
pub fn psi_lbound_3_5() -> @kernel.Thm {
  psi_lbound_3_5_c.get()
}

///|
/// theta
fn step_45() -> Unit raise {
  theta_c.set(@pair.new_definition(@term_syntax.parse_term("(theta : (Num) -> Real)((n : Num)) == sum((1, n), (p : Num) => if prime(p) { ln(real_of_num(p)) } else { real_of_num(0) })")))
}

///|
let theta_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("theta")

///|
/// `theta`
pub fn theta() -> @kernel.Thm {
  theta_c.get()
}

///|
/// THETA_LIST
fn step_46() -> Unit raise {
  let t1713 = @simp.rewrite_tac(@list.List([theta(), @analysis.sum(), @transc.ln_1()]))
  let theta_0 = @tactics.prove(@term_syntax.parse_term("theta(0) == ln(real_of_num(1))"), t1713)
  let t1714 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t1715 = @tactics.then_tac(@simp.rewrite_tac(@list.List([theta(), @analysis.sum(), @arith.add1()])), t1714)
  let theta_suc = @tactics.prove(@term_syntax.parse_term("theta(SUC((n : Num))) == theta(n) + (if prime(SUC(n)) { ln(real_of_num(SUC(n))) } else { real_of_num(0) })"), t1715)
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let t1720 = @simp.simp_conv(@list.List([@equal.gsym(@transc.ln_mul()), @realax.real_of_num_mul(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t1719 = @simp.gen_rewrite_conv(fn(x1716 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1717 = @equal.top_depth_conv(x1716)
    fn(x1718 : @kernel.Term) -> @kernel.Thm raise {
      s1717(x1718)
    }
  }, @list.List([@class.cond_clauses(), @realax.real_add_lid(), @calc_int.real_add_rid()]))
  let simper_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.thenc(@equal.thenc(@calc_num.num_reduce_conv, @equal.once_depth_conv(@pocklington.prime_conv)), t1719), t1720)
  fn theta_list_1(x1721 : Int64) -> @list.List[@kernel.Thm] raise {
    let n = x1721
    if (n == 0L) {
      @list.List([theta_0])
    } else {
      let ths = theta_list_1((n - 1L))
      let th1 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral((n - 1L)), n_tm)]), theta_suc)
      let th2 = @simp.gen_rewrite_rule(fn(x1728 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x1722 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1723 = @equal.rand_conv(x1722)
          fn(x1724 : @kernel.Term) -> @kernel.Thm raise {
            s1723(x1724)
          }
        })((fn(x1725 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1726 = @equal.land_conv(x1725)
          fn(x1727 : @kernel.Term) -> @kernel.Thm raise {
            s1726(x1727)
          }
        })(x1728))
      }, @list.List([@lib.hd(ths)]))(th1)
      ths.prepend(@equal.conv_rule(simper_conv, th2))
    }
  }
  theta_list_c.set(theta_list_1)
}

///|
let theta_list_c : @lib.Cell[(Int64) -> @list.List[@kernel.Thm] raise] = @lib.Cell::new("THETA_LIST")

///|
/// `THETA_LIST`
pub fn theta_list(x : Int64) -> @list.List[@kernel.Thm] raise {
  (theta_list_c.get())(x)
}

///|
/// PRIMEPOW_ODD_EVEN
fn step_47() -> Unit raise {
  let t1760 = @simp.rewrite_tac(@list.List([@arith.even_add(), @arith.even_mult(), @calc_num.arith_even()]))
  let t1756 = @term_syntax.parse_term("EVEN")
  let t1759 = @tactics.disch_then(fn(x1758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1753 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1754 = @tactics.mp_tac(x1753)
      fn(x1755 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1754(x1755)
      }
    })(((x1757 : @kernel.Thm) => @equal.ap_term(t1756, x1757))(x1758))
  })
  let t1752 = @simp.rewrite_tac(@list.List([@arith.le_antisym()]))
  let t1751 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_1()])), @tactics.all_tac])
  let t1750 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Num) == 1)"), fn(x1748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1748
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1747 = @simp.rewrite_tac(@list.List([]))
  let t1746 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.all_tac])
  let t1745 = @simp.rewrite_tac(@list.List([@arith.le_exp()]))
  let t1744 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.le_antisym())]))
  let t1743 = @tactics.undisch_tac(@term_syntax.parse_term("EXP((p : Num), 2 * (j : Num)) == EXP(p, 2 * (k : Num) + 1)"))
  let t1742 = @list.List([@meson.asm_meson_tac(@list.List([@int.prime()])), @tactics.all_tac])
  let t1741 = @tactics.subgoal_then(@term_syntax.parse_term("(q : Num) == (p : Num)"), fn(x1738 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1739 = @tactics.subst_all_tac(x1738)
    fn(x1740 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1739(x1740)
    }
  })
  let t1736 = @meson.asm_meson_tac(@list.List([@int.divides(), @arith.mult_sym()]))
  let t1735 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1()]))
  let t1734 = @tactics.undisch_tac(@term_syntax.parse_term("EXP((p : Num), 2 * (j : Num)) == EXP((q : Num), 2 * (k : Num) + 1)"))
  let t1733 = @tactics.exists_tac(@term_syntax.parse_term("2 * (j : Num)"))
  let t1737 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prime.prime_divexp()), t1733), t1734), t1735), t1736), @tactics.all_tac])
  let t1732 = @tactics.subgoal_then(@term_syntax.parse_term("divides((q : Num), (p : Num))"), fn(x1729 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1730 = @tactics.assume_tac(x1729)
    fn(x1731 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1730(x1731)
    }
  })
  let t1761 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1732), t1737), t1741), t1742), t1743), t1744), t1745), @class.cond_cases_tac), t1746), t1747), t1750), t1751), t1752), t1759), t1760)
  primepow_odd_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ q : Num, ∀ j : Num, ∀ k : Num, !(prime(p) && prime(q) && 1 <= j && EXP(p, 2 * j) == EXP(q, 2 * k + 1))"), t1761))
}

///|
let primepow_odd_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMEPOW_ODD_EVEN")

///|
/// `PRIMEPOW_ODD_EVEN`
pub fn primepow_odd_even() -> @kernel.Thm {
  primepow_odd_even_c.get()
}

///|
/// PSI_SPLIT
fn step_48() -> Unit raise {
  let t1866 = @meson.asm_meson_tac(@list.List([primepow_odd_even(), @arith.mult_sym(), @int.arith_rule(@term_syntax.parse_term("!((k : Num) == 0) → 1 <= k"))]))
  let t1865 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@realax.real_add_lid(), @calc_int.real_add_rid()]))))
  let t1864 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((k : Num) * 2 + 1 == 1) == (k == 0)")), @calc_num.arith_eq()]))
  let t1862 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (j : Num) → !(1 == 2 * j + 1)"))]))
  let t1861 = @simp.rewrite_tac(@list.List([@arith.le_antisym()]))
  let t1860 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.mult_clauses()]))
  let t1859 = @simp.asm_rewrite_tac(@list.List([]))
  let t1858 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_1()])), @tactics.all_tac])
  let t1857 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 1"))
  let t1856 = @simp.asm_rewrite_tac(@list.List([]))
  let t1855 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_0()])), @tactics.all_tac])
  let t1854 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Num) == 0"))
  let t1853 = @simp.rewrite_tac(@list.List([@arith.le_exp()]))
  let t1852 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.le_antisym())]))
  let t1851 = @tactics.undisch_tac(@term_syntax.parse_term("EXP((p : Num), (k : Num) * 2 + 1) == EXP(p, 2 * (j : Num) + 1)"))
  let t1850 = @list.List([@meson.asm_meson_tac(@list.List([@int.prime()])), @tactics.all_tac])
  let t1849 = @tactics.subgoal_then(@term_syntax.parse_term("(q : Num) == (p : Num)"), fn(x1846 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1847 = @tactics.subst_all_tac(x1846)
    fn(x1848 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1847(x1848)
    }
  })
  let t1844 = @meson.asm_meson_tac(@list.List([@int.divides(), @arith.mult_sym()]))
  let t1843 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1()]))
  let t1842 = @tactics.undisch_tac(@term_syntax.parse_term("EXP((p : Num), (k : Num) * 2 + 1) == EXP((q : Num), 2 * (j : Num) + 1)"))
  let t1841 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) * 2 + 1"))
  let t1845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prime.prime_divexp()), t1841), t1842), t1843), t1844), @tactics.all_tac])
  let t1840 = @tactics.subgoal_then(@term_syntax.parse_term("divides((q : Num), (p : Num))"), fn(x1837 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1838 = @tactics.assume_tac(x1837)
    fn(x1839 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1838(x1839)
    }
  })
  let t1836 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(fn(x1833 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1834 = @tactics.mp_tac(x1833)
    fn(x1835 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1834(x1835)
    }
  }))
  let t1832 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(fn(x1829 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1830 = @tactics.mp_tac(x1829)
    fn(x1831 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1830(x1831)
    }
  }))
  let t1828 = @list.List([@meson.asm_meson_tac(@list.List([primepow_odd_even(), @arith.mult_sym()])), @tactics.all_tac])
  let t1827 = @simp.asm_rewrite_tac(@list.List([]))
  let t1826 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_num.arith(), @arith.exp_1()])), @tactics.all_tac])
  let t1863 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (a' : Real) && (b : Real) == real_of_num(0) && (c : Real) == real_of_num(0) → a == a' + (b + c)"))), @tactics.conj_tac), t1826), @tactics.conj_tac), @class.cond_cases_tac), t1827), t1828), t1832), t1836), @tactics.strip_tac), t1840), t1845), t1849), t1850), t1851), t1852), t1853), t1854), t1855), t1856), t1857), t1858), t1859), t1860), t1861), t1862), @tactics.all_tac])
  let t1825 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t1823 = @meson.asm_meson_tac(@list.List([primepow_odd_even(), @arith.mult_sym(), @int.arith_rule(@term_syntax.parse_term("!((k : Num) == 0) → 1 <= k"))]))
  let t1822 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@realax.real_add_lid(), @calc_int.real_add_rid()]))))
  let t1820 = @simp.rewrite_tac(@list.List([@arith.even_mult(), @calc_num.arith_even()]))
  let t1817 = @term_syntax.parse_term("EVEN")
  let t1821 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x1819 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1814 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1815 = @tactics.mp_tac(x1814)
      fn(x1816 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1815(x1816)
      }
    })(((x1818 : @kernel.Thm) => @equal.ap_term(t1817, x1818))(x1819))
  }), t1820), @tactics.all_tac])
  let t1813 = @tactics.subgoal_then(@term_syntax.parse_term("!((k : Num) * 2 == 1)"), fn(x1811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1811
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1810 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t1809 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t1808 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t1824 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 <= (k : Num) * 2 + 0")), t1808), t1809), t1810), @tactics.disch_tac), t1813), t1821), t1822), t1823), @tactics.all_tac])
  let t1807 = @simp.asm_rewrite_tac(@list.List([@prime.prime_exp(), @arith.add_eq_0(), @arith.mult_eq_0(), @calc_num.arith_eq()]))
  let t1803 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(d : Num) < 2 → d == 0 || d == 1")))
  let t1804 = @tactics.disj_cases_then(fn(x1800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1801 = @tactics.subst_all_tac(x1800)
    fn(x1802 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1801(x1802)
    }
  })
  let t1806 = @tactics.first_assum(fn(x1805 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t1804(t1803(x1805))
  })
  let t1799 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow()]))
  let t1798 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1793 = @tactics.subst_all_tac(x1792)
    fn(x1794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1793(x1794)
    }
  }, fn(x1795 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1796 = @tactics.assume_tac(x1795)
    fn(x1797 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1796(x1797)
    }
  }))
  let t1790 = @term_syntax.parse_term("(d : Num) == MOD((m : Num), 2)")
  let t1791 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(k : Num) == DIV((m : Num), 2)"), t1790]))
  let t1789 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t1787 = @term_syntax.parse_term("2")
  let t1788 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t1787]), @arith.division()))
  let t1786 = @tactics.disch_then(fn(x1783 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1784 = @tactics.subst_all_tac(x1783)
    fn(x1785 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1784(x1785)
    }
  })
  let t1782 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x1776 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1777 = @tactics.assume_tac(x1776)
    fn(x1778 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1777(x1778)
    }
  }, fn(x1779 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1780 = @tactics.mp_tac(x1779)
    fn(x1781 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1780(x1781)
    }
  })))
  let t1774 = @tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x1771 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1772 = @tactics.mp_tac(x1771)
    fn(x1773 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1772(x1773)
    }
  })
  let t1775 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(t1774))
  let t1769 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k && 1 <= 2 * k + 1")), @arith.exp_1(), @arith.le_refl()]))
  let t1770 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("!(∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && (r : Num) == EXP(p, 2 * k)) && !(∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && r == EXP(p, 2 * k + 1)) && !prime(r)"), fn(x1767 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1767
    @simp.rewrite_tac(@list.List([th, @realax.real_add_lid()]))
  }), t1769)])
  let t1766 = @simp.asm_rewrite_tac(@list.List([]))
  let t1765 = @class.asm_cases_tac(@term_syntax.parse_term("∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && (r : Num) == EXP(p, k)"))
  let t1764 = @simp.rewrite_tac(@list.List([mangoldt(), primepow()]))
  let t1763 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1762 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t1867 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([psi(), theta(), @equal.gsym(@analysis.sum_add())])), t1762), t1763), @tactics.strip_tac), t1764), t1765), t1766), t1770), t1775), t1782), t1786), t1788), t1789), t1791), t1798), t1799), t1806), t1807), t1824), t1825), t1863), t1864), t1865), t1866)
  psi_split_c.set(@tactics.prove(@term_syntax.parse_term("psi((n : Num)) == theta(n) + (sum((1, n), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }) + sum((1, n), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k + 1)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }))"), t1867))
}

///|
let psi_split_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_SPLIT")

///|
/// `PSI_SPLIT`
pub fn psi_split() -> @kernel.Thm {
  psi_split_c.get()
}

///|
/// SUM_SURJECT
fn step_49() -> Unit raise {
  let t1977 = @term_syntax.parse_term("(m : Num) <= (s : Num)")
  let t1978 = @term_syntax.parse_term("(s : Num) < (m : Num) + (n : Num)")
  let t1979 = @term_syntax.parse_term("(s : Num) + 1 <= (r : Num)")
  let t1980 = @tactics.map_every(fn(x1974 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1975 = @tactics.undisch_tac(x1974)
    fn(x1976 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1975(x1976)
    }
  }, @list.List([@term_syntax.parse_term("(r : Num) < (m : Num) + (n : Num) - ((s : Num) + 1) + (s + 1)"), t1979, t1978, t1977]))
  let t1973 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1972 = @tactics.first_assum(fn(x1971 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1968 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1969 = @tactics.subst1_tac(x1968)
      fn(x1970 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1969(x1970)
      }
    })(@equal.sym(x1971))
  })
  let t1967 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t1966 = @simp.rewrite_tac(@list.List([]))
  let t1965 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1964 = @tactics.match_mp_tac(@analysis.sum_le())
  let t1963 = @list.List([@simp.rewrite_tac(@list.List([@analysis.sum_0(), @analysis.real_le_refl()])), @tactics.all_tac])
  let t1962 = @tactics.exists_tac(@term_syntax.parse_term("sum(((s : Num) + 1, (m : Num) + (n : Num) - (s + 1)), (r : Num) => real_of_num(0))"))
  let t1981 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t1962), @tactics.conj_tac), t1963), t1964), t1965), t1966), @class.cond_cases_tac), t1967), t1972), t1973), t1980), @int.arith_tac)
  let t1958 = @term_syntax.parse_term("(m : Num) <= (s : Num)")
  let t1959 = @term_syntax.parse_term("(s : Num) < (m : Num) + (n : Num)")
  let t1960 = @term_syntax.parse_term("(r : Num) < (s : Num) - (m : Num) + m")
  let t1961 = @tactics.map_every(fn(x1955 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1956 = @tactics.undisch_tac(x1955)
    fn(x1957 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1956(x1957)
    }
  }, @list.List([@term_syntax.parse_term("(m : Num) <= (r : Num)"), t1960, t1959, t1958]))
  let t1954 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1953 = @tactics.first_assum(fn(x1952 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1950 = @tactics.subst1_tac(x1949)
      fn(x1951 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1950(x1951)
      }
    })(@equal.sym(x1952))
  })
  let t1948 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t1947 = @simp.rewrite_tac(@list.List([]))
  let t1946 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1945 = @tactics.match_mp_tac(@analysis.sum_le())
  let t1944 = @list.List([@simp.rewrite_tac(@list.List([@analysis.sum_0(), @analysis.real_le_refl()])), @tactics.all_tac])
  let t1943 = @tactics.exists_tac(@term_syntax.parse_term("sum(((m : Num), (s : Num) - m), (r : Num) => real_of_num(0))"))
  let t1982 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t1943), @tactics.conj_tac), t1944), t1945), t1946), t1947), @class.cond_cases_tac), t1948), t1953), t1954), t1961), @int.arith_tac), t1981])
  let t1942 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → (a : Real) <= x + (a + y)")))
  let t1941 = @simp.asm_simp_tac(@list.List([@analysis.sum_1(), @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (s : Num) → m + (s - m) == s"))]))
  let t1940 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t1938 = @term_syntax.parse_term("(s : Num) < (m : Num) + (n : Num)")
  let t1939 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1935 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1936 = @tactics.undisch_tac(x1935)
    fn(x1937 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1936(x1937)
    }
  }, @list.List([@term_syntax.parse_term("(m : Num) <= (s : Num)"), t1938])), @int.arith_tac), @tactics.all_tac])
  let t1934 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == (s : Num) - (m : Num) + (1 + (m + n - (s + 1)))"), fn(x1931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1932 = @tactics.subst1_tac(x1931)
    fn(x1933 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1932(x1933)
    }
  })
  let t1930 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Num)"))(@tactics.strip_assume_tac))
  let t1928 = @meson.asm_meson_tac(@list.List([@arith.add_sym()]))
  let t1927 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t1926 = @simp.rewrite_tac(@list.List([]))
  let t1925 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1924 = @tactics.match_mp_tac(@analysis.sum_le())
  let t1923 = @list.List([@simp.rewrite_tac(@list.List([@analysis.sum_0(), @analysis.real_le_refl()])), @tactics.all_tac])
  let t1922 = @tactics.exists_tac(@term_syntax.parse_term("sum(((m : Num), (n : Num)), (r : Num) => real_of_num(0))"))
  let t1929 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t1922), @tactics.conj_tac), t1923), t1924), t1925), t1926), @class.cond_cases_tac), t1927), t1928), @tactics.all_tac])
  let t1921 = @simp.asm_rewrite_tac(@list.List([]))
  let t1920 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (Num) -> Real)((p : Num) + (q : Num)) == real_of_num(0)"))
  let t1916 = @term_syntax.parse_term("(p : Num) + (q : Num)")
  let t1919 = @tactics.disch_then(fn(x1918 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1913 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1914 = @tactics.mp_tac(x1913)
      fn(x1915 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1914(x1915)
      }
    })(((x1917 : @kernel.Thm) => @bool.spec(t1916, x1917))(x1918))
  })
  let t1912 = @tactics.undisch_tac(@term_syntax.parse_term("∀ s : Num, (p : Num) <= s && s < p + SUC((q : Num)) && !((f : (Num) -> Real)(s) == real_of_num(0)) → (∃ r : Num, (m : Num) <= r && r < m + (n : Num) && (i : (Num) -> Num)(r) == s)"))
  let t1911 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(f : Real) <= (s'' : Real) → (s : Real) <= (s' : Real) → s + f <= s' + s''")))
  let t1909 = @simp.rewrite_tac(@list.List([@calc_int.real_add_rid()]))
  let t1908 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((r : Num) < (p : Num) + SUC((q : Num))) == (r == p + q || r < p + q)"))]))
  let t1906 = @simp.rewrite_tac(@list.List([@realax.real_add_lid(), @calc_int.real_add_rid()]))
  let t1907 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.le_add(), @arith.lt_refl(), @int.arith_rule(@term_syntax.parse_term("(p : Num) + (q : Num) < p + SUC(q)"))])), t1906), @tactics.all_tac])
  let t1905 = @simp.asm_rewrite_tac(@list.List([]))
  let t1904 = @class.asm_cases_tac(@term_syntax.parse_term("(i : (Num) -> Num)((r : Num)) == (p : Num) + (q : Num)"))
  let t1903 = @simp.rewrite_tac(@list.List([]))
  let t1902 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1901 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t1910 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_add())])), t1901), t1902), @tactics.strip_tac), t1903), t1904), t1905), t1907), t1908), t1909), @tactics.all_tac])
  let t1900 = @tactics.subgoal_then(@term_syntax.parse_term("sum(((m : Num), (n : Num)), (r : Num) => if (p : Num) <= (i : (Num) -> Num)(r) && i(r) < p + SUC((q : Num)) { (f : (Num) -> Real)(i(r)) } else { real_of_num(0) }) == sum((m, n), (r : Num) => if p <= i(r) && i(r) < p + q { f(i(r)) } else { real_of_num(0) }) + sum((m, n), (r : Num) => if i(r) == p + q { f(i(r)) } else { real_of_num(0) })"), fn(x1897 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1898 = @tactics.subst1_tac(x1897)
    fn(x1899 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1898(x1899)
    }
  })
  let t1896 = @simp.rewrite_tac(@list.List([@analysis.sum()]))
  let t1894 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(s : Num) < (p : Num) + (q : Num) → s < p + SUC(q)"))]))
  let t1893 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1892 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1895 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1892), t1893), t1894), @tactics.all_tac])
  let t1891 = @tactics.disch_then(fn(x1885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1885
    let t1890 = @tactics.strip_assume_tac(th)
    @tactics.then_tac(@tactics.pop_assum(fn(x1887 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1888 = @tactics.mp_tac(x1887)
      fn(x1889 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1888(x1889)
      }
    }), t1890)
  })
  let t1883 = @simp.rewrite_tac(@list.List([@analysis.sum_0(), @analysis.real_le_refl()]))
  let t1882 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((p : Num) <= (q : Num) && q < p + 0)"))]))
  let t1884 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.rewrite_tac(@list.List([@analysis.sum()]))), t1882), t1883), @tactics.all_tac])
  let t1880 = @term_syntax.parse_term("(q : Num)")
  let t1881 = @tactics.spec_tac(@term_syntax.parse_term("(q : Num)"), t1880)
  let t1879 = @tactics.pop_assum_list(fn(x1878 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1875 = @tactics.mp_tac(x1874)
      fn(x1876 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1875(x1876)
      }
    })(((x1877 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x1877))(x1878))
  })
  let t1872 = @meson.asm_meson_tac(@list.List([@analysis.real_le_refl(), @arith.add_ac()]))
  let t1871 = @simp.rewrite_tac(@list.List([]))
  let t1870 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t1873 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_le()), t1870), @tactics.strip_tac), t1871), @class.cond_cases_tac), t1872)])
  let t1869 = @tactics.exists_tac(@term_syntax.parse_term("sum(((m : Num), (n : Num)), (r : Num) => if (p : Num) <= (i : (Num) -> Num)(r) && i(r) < p + (q : Num) { (f : (Num) -> Real)(i(r)) } else { real_of_num(0) })"))
  let t1868 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t1983 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1868), t1869), @tactics.conj_tac), t1873), t1879), t1881), @nums.induct_tac), t1884), t1891), @tactics.ants_tac), t1895), t1896), t1900), t1910), t1911), t1912), t1919), t1920), t1921), t1929), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t1930), t1934), t1939), t1940), t1941), t1942), @tactics.conj_tac), t1982)
  sum_surject_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ i : (Num) -> Num, ∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, (∀ r : Num, m <= r && r < m + n → real_of_num(0) <= f(i(r))) && (∀ s : Num, p <= s && s < p + q && !(f(s) == real_of_num(0)) → (∃ r : Num, m <= r && r < m + n && i(r) == s)) → sum((p, q), f) <= sum((m, n), (r : Num) => f(i(r)))"), t1983))
}

///|
let sum_surject_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_SURJECT")

///|
/// `SUM_SURJECT`
pub fn sum_surject() -> @kernel.Thm {
  sum_surject_c.get()
}

///|
/// PSI_RESIDUES_COMPARE_2
fn step_50() -> Unit raise {
  let t2136 = @meson.asm_meson_tac(@list.List([@prime.prime_0()]))
  let t2135 = @simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1(), @arith.eq_mult_rcancel()]))
  let t2134 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) * (p : Num) == EXP(p, 2 * (k : Num) + 1)"))
  let t2133 = @list.List([@meson.asm_meson_tac(@list.List([@int.prime()])), @tactics.all_tac])
  let t2132 = @tactics.subgoal_then(@term_syntax.parse_term("(q : Num) == (p : Num)"), fn(x2129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2130 = @tactics.subst_all_tac(x2129)
    fn(x2131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2130(x2131)
    }
  })
  let t2127 = @meson.asm_meson_tac(@list.List([@int.divides(), @arith.mult_sym()]))
  let t2126 = @tactics.exists_tac(@term_syntax.parse_term("2 * (k : Num) + 1"))
  let t2128 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prime.prime_divexp()), t2126), t2127), @tactics.all_tac])
  let t2125 = @tactics.subgoal_then(@term_syntax.parse_term("divides((q : Num), (p : Num))"), fn(x2122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2123 = @tactics.assume_tac(x2122)
    fn(x2124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2123(x2124)
    }
  })
  let t2121 = @simp.abbrev_tac(@term_syntax.parse_term("(q : Num) == aprimedivisor((r : Num))"))
  let t2120 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 1)"))]))
  let t2119 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(r : Num)"), aprimedivisor_v1()))
  let t2118 = @simp.asm_rewrite_tac(@list.List([]))
  let t2116 = @term_syntax.parse_term("(k : Num)")
  let t2117 = @tactics.map_every(fn(x2113 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2114 = @tactics.exists_tac(x2113)
    fn(x2115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2114(x2115)
    }
  }, @list.List([@term_syntax.parse_term("(p : Num)"), t2116]))
  let t2112 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool)) → !a → b → (c : Bool)")))
  let t2111 = @tactics.first_assum(fn(x2110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2108 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2103 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2104 = @tactics.undisch_tac(x2103)
        fn(x2105 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2104(x2105)
        }
      })(((x2107 : @kernel.Term) => @lib.check(fn(x2106 : @kernel.Term) -> Bool raise {
        @basics.is_neg(x2106)
      }, x2107))(x2108))
    })((fn(x2109 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x2109)
    })(x2110))
  })
  let t2102 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x2099 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2100 = @tactics.mp_tac(x2099)
    fn(x2101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2100(x2101)
    }
  }))
  let t2098 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x2095 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2096 = @tactics.mp_tac(x2095)
    fn(x2097 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2096(x2097)
    }
  }))
  let t2094 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t2092 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow(), @analysis.real_le_refl(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k + 1"))]))
  let t2091 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t2090 = @list.List([@simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1(), @arith.mult_ac()])), @tactics.all_tac])
  let t2089 = @tactics.subgoal_then(@term_syntax.parse_term("EXP((p : Num), 2 * (k : Num)) * p == EXP(p, 2 * k + 1)"), fn(x2086 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2087 = @tactics.subst1_tac(x2086)
    fn(x2088 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2087(x2088)
    }
  })
  let t2085 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k"))]))
  let t2084 = @tactics.disch_then(fn(x2081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2082 = @tactics.subst_all_tac(x2081)
    fn(x2083 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2082(x2083)
    }
  })
  let t2080 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x2074 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2075 = @tactics.assume_tac(x2074)
    fn(x2076 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2075(x2076)
    }
  }, fn(x2077 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2078 = @tactics.mp_tac(x2077)
    fn(x2079 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2078(x2079)
    }
  })))
  let t2073 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x2070 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2071 = @tactics.mp_tac(x2070)
    fn(x2072 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2071(x2072)
    }
  }))
  let t2093 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x2067 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2068 = @tactics.mp_tac(x2067)
    fn(x2069 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2068(x2069)
    }
  })), t2073), t2080), t2084), t2085), t2089), t2090), @class.cond_cases_tac), t2091), t2092), @tactics.all_tac])
  let t2066 = @simp.asm_rewrite_tac(@list.List([]))
  let t2065 = @class.asm_cases_tac(@term_syntax.parse_term("∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && (r : Num) == EXP(p, 2 * k)"))
  let t2064 = @tactics.first_x_assum(@tactics.choose_then(fn(x2063 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }))
  let t2061 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k && 1 <= 2 * k + 1"))]))
  let t2060 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t2062 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@class.cond_cases_tac), t2060), t2061)])
  let t2059 = @simp.asm_rewrite_tac(@list.List([]))
  let t2058 = @class.asm_cases_tac(@term_syntax.parse_term("∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && (r : Num) == EXP(p, k)"))
  let t2057 = @simp.rewrite_tac(@list.List([]))
  let t2056 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2055 = @tactics.match_mp_tac(@analysis.sum_le())
  let t2054 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (c : Real) → (a : Real) <= b → a <= c")))
  let t2052 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (k : Num)"))
  let t2051 = @simp.asm_rewrite_tac(@list.List([@arith.le_exp()]))
  let t2050 = @tactics.exists_tac(@term_syntax.parse_term("EXP((p : Num), 2 * (k : Num) + 1)"))
  let t2049 = @tactics.match_mp_tac(@arith.let_trans())
  let t2047 = @meson.asm_meson_tac(@list.List([@prime.prime_1(), @prime.prime_0(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → !(2 * k == 0)"))]))
  let t2048 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 <= (n : Num)) == (!(n == 0) && !(n == 1))")), @arith.exp_eq_0(), @arith.exp_eq_1()])), t2047), @tactics.all_tac])
  let t2046 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow(), @arith.exp_add(), @arith.exp_1(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k"))]))
  let t2045 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k"))]))])
  let t2044 = @tactics.exists_tac(@term_syntax.parse_term("EXP((p : Num), 2 * (k : Num))"))
  let t2043 = @tactics.disch_then(fn(x2040 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2041 = @tactics.subst_all_tac(x2040)
    fn(x2042 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2041(x2042)
    }
  })
  let t2039 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x2033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2034 = @tactics.assume_tac(x2033)
    fn(x2035 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2034(x2035)
    }
  }, fn(x2036 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2037 = @tactics.mp_tac(x2036)
    fn(x2038 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2037(x2038)
    }
  })))
  let t2032 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x2029 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2030 = @tactics.mp_tac(x2029)
    fn(x2031 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2030(x2031)
    }
  }))
  let t2028 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x2025 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2026 = @tactics.mp_tac(x2025)
    fn(x2027 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2026(x2027)
    }
  }))
  let t2024 = @simp.asm_rewrite_tac(@list.List([]))
  let t2023 = @class.asm_cases_tac(@term_syntax.parse_term("∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && (s : Num) == EXP(p, 2 * k + 1)"))
  let t2022 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Num)"))
  let t2021 = @meson.asm_meson_tac(@list.List([@transc.ln_pos(), @realax.real_of_num_le(), @prime.prime_ge_2(), @analysis.real_le_refl(), @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → 1 <= n"))]))
  let t2020 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) + 1"))]))
  let t2019 = @list.List([@simp.rewrite_tac(@list.List([@arith.exp_add(), @arith.exp_1(), @arith.mult_ac()])), @tactics.all_tac])
  let t2018 = @tactics.subgoal_then(@term_syntax.parse_term("EXP((p : Num), (k : Num)) * p == EXP(p, k + 1)"), fn(x2015 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2016 = @tactics.subst1_tac(x2015)
    fn(x2017 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2016(x2017)
    }
  })
  let t2014 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t2013 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow()]))
  let t2012 = @tactics.disch_then(fn(x2009 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2010 = @tactics.subst_all_tac(x2009)
    fn(x2011 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2010(x2011)
    }
  })
  let t2008 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x2002 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2003 = @tactics.assume_tac(x2002)
    fn(x2004 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2003(x2004)
    }
  }, fn(x2005 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2006 = @tactics.mp_tac(x2005)
    fn(x2007 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2006(x2007)
    }
  })))
  let t2001 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x1998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1999 = @tactics.mp_tac(x1998)
    fn(x2000 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1999(x2000)
    }
  }))
  let t1997 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x1994 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1995 = @tactics.mp_tac(x1994)
    fn(x1996 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1995(x1996)
    }
  }))
  let t1992 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k + 1"))]))
  let t1993 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))), t1992)])
  let t1991 = @simp.asm_rewrite_tac(@list.List([]))
  let t1990 = @class.asm_cases_tac(@term_syntax.parse_term("∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && (r : Num) == EXP(p, k)"))
  let t2053 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)")), @tactics.strip_tac), t1990), t1991), t1993), t1997), t2001), t2008), t2012), t2013), @class.cond_cases_tac), t2014), t2018), t2019), t2020), t2021), @tactics.all_tac])), t2022), t2023), t2024), @tactics.strip_tac), t2028), t2032), t2039), t2043), t2044), @class.cond_cases_tac), t2045), t2046), @tactics.conj_tac), t2048), t2049), t2050), t2051), @class.cond_cases_tac), t2052), @int.arith_tac), @tactics.all_tac])
  let t1989 = @simp.rewrite_tac(@list.List([]))
  let t1984 = @term_syntax.parse_term("(n : Num)")
  let t1985 = @term_syntax.parse_term("2")
  let t1986 = @term_syntax.parse_term("(n : Num)")
  let t1987 = @term_syntax.parse_term("2")
  let t1988 = @term_syntax.parse_term("(d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, k)) { d * aprimedivisor(d) } else { d }")
  let t2137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k + 1)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }"), t1988, t1987, t1986, t1985, t1984]), sum_surject())), t1989), @tactics.ants_tac), t2053), t2054), t2055), t2056), @tactics.strip_tac), t2057), t2058), t2059), t2062), t2064), t2065), t2066), t2093), @class.cond_cases_tac), t2094), t2098), t2102), t2111), t2112), @tactics.strip_tac), t2117), t2118), t2119), t2120), t2121), @tactics.strip_tac), t2125), t2128), t2132), t2133), t2134), t2135), t2136)
  psi_residues_compare_2_c.set(@tactics.prove(@term_syntax.parse_term("sum((2, (n : Num)), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k + 1)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }) <= sum((2, n), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) })"), t2137))
}

///|
let psi_residues_compare_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_RESIDUES_COMPARE_2")

///|
/// `PSI_RESIDUES_COMPARE_2`
pub fn psi_residues_compare_2() -> @kernel.Thm {
  psi_residues_compare_2_c.get()
}

///|
/// PSI_RESIDUES_COMPARE
fn step_51() -> Unit raise {
  let t2149 = @meson.asm_meson_tac(@list.List([@arith.exp_eq_1(), @prime.prime_1(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → !(2 * k == 0) && !(2 * k + 1 == 0)"))]))
  let t2148 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t2147 = @simp.rewrite_tac(@list.List([psi_residues_compare_2(), @calc_num.arith()]))
  let t2146 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (d : Real) && (a : Real) == real_of_num(0) && (c : Real) == real_of_num(0) → a + b <= c + d")))
  let t2145 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split()), @analysis.sum_1()]))
  let t2142 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n == 1 + (n - 1)")))
  let t2144 = @tactics.first_assum(fn(x2143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2140 = @tactics.subst1_tac(x2139)
      fn(x2141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2140(x2141)
      }
    })(t2142(x2143))
  })
  let t2138 = @simp.asm_rewrite_tac(@list.List([@analysis.sum(), @analysis.real_le_refl()]))
  let t2150 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t2138), t2144), t2145), t2146), t2147), t2148), t2149)
  psi_residues_compare_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, sum((1, n), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k + 1)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) }) <= sum((1, n), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) })"), t2150))
}

///|
let psi_residues_compare_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_RESIDUES_COMPARE")

///|
/// `PSI_RESIDUES_COMPARE`
pub fn psi_residues_compare() -> @kernel.Thm {
  psi_residues_compare_c.get()
}

///|
/// PSI_SQRT
fn step_52() -> Unit raise {
  let t2199 = @simp.asm_simp_tac(@list.List([@prime.prime_divexp_eq(), @calc_num.arith_eq()]))
  let t2198 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.exp_1()]))
  let t2197 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)")))
  let t2196 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t2195 = @simp.rewrite_tac(@list.List([aprimedivisor()]))
  let t2194 = @simp.asm_rewrite_tac(@list.List([]))
  let t2193 = @simp.rewrite_tac(@list.List([@arith.exp_mono_eq(), @calc_num.arith_eq()]))
  let t2192 = @simp.rewrite_tac(@list.List([@arith.exp_mult()]))
  let t2191 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t2190 = @simp.rewrite_tac(@list.List([mangoldt(), primepow()]))
  let t2189 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))]))
  let t2187 = @simp.rewrite_tac(@list.List([@arith.exp_mono_le(), @arith.exp_mono_lt(), @nums.not_suc()]))
  let t2185 = @equal.gsym(@arith.le_antisym())
  let t2186 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), t2185]))
  let t2184 = @simp.asm_rewrite_tac(@list.List([]))
  let t2183 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("SUC((n : Num))"), isqrt_works()))
  let t2182 = @tactics.disch_then(fn(x2181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2178 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2179 = @tactics.subst1_tac(x2178)
      fn(x2180 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2179(x2180)
      }
    })(@equal.sym(x2181))
  })
  let t2177 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))]))
  let t2176 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t2175 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), isqrt_suc()))
  let t2173 = @simp.rewrite_tac(@list.List([@arith.exp_mono_le(), @arith.exp_mono_lt(), @nums.not_suc()]))
  let t2172 = @equal.gsym(@arith.le_antisym())
  let t2174 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), t2172])), t2173)])
  let t2188 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("EXP(1 + ISQRT((n : Num)), 2) == SUC(n)"), fn(x2169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2170 = @tactics.mp_tac(x2169)
    fn(x2171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2170(x2171)
    }
  }), t2174), t2175), @class.cond_cases_tac), t2176), t2177), t2182), t2183), t2184), t2186), t2187), @int.arith_tac), @tactics.all_tac])
  let t2168 = @tactics.subgoal_then(@term_syntax.parse_term("1 + ISQRT((n : Num)) == (m : Num)"), fn(x2165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2166 = @tactics.subst1_tac(x2165)
    fn(x2167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2166(x2167)
    }
  })
  let t2162 = @term_syntax.parse_term("(m : Num)")
  let t2164 = @tactics.first_x_assum((x2163 : @kernel.Thm) => @tactics.x_choose_tac(t2162, x2163))
  let t2161 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_eq_add_lcancel(), @analysis.sum()]))
  let t2159 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_add_rid()]))
  let t2157 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))]))
  let t2156 = @simp.rewrite_tac(@list.List([@arith.exp_mult()]))
  let t2158 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@arith.mult_sym()])), t2156), t2157), @tactics.all_tac])
  let t2160 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && 1 + (n : Num) == EXP(p, 2 * k))"), fn(x2153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2154 = @tactics.assume_tac(x2153)
    fn(x2155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2154(x2155)
    }
  }), t2158), t2159)])
  let t2152 = @class.asm_cases_tac(@term_syntax.parse_term("∃ m : Num, SUC((n : Num)) == EXP(m, 2)"))
  let t2151 = @simp.rewrite_tac(@list.List([isqrt_0(), @analysis.sum(), isqrt_suc()]))
  let t2200 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([psi()])), @nums.induct_tac), t2151), t2152), t2160), t2161), t2164), t2168), t2188), t2189), t2190), t2191), t2192), t2193), @class.cond_cases_tac), t2194), t2195), t2196), @tactics.abs_tac), t2197), @tactics.disch_tac), t2198), t2199)
  psi_sqrt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, psi(ISQRT(n)) == sum((1, n), (d : Num) => if (∃ p : Num, ∃ k : Num, 1 <= k && prime(p) && d == EXP(p, 2 * k)) { ln(real_of_num(aprimedivisor(d))) } else { real_of_num(0) })"), t2200))
}

///|
let psi_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_SQRT")

///|
/// `PSI_SQRT`
pub fn psi_sqrt() -> @kernel.Thm {
  psi_sqrt_c.get()
}

///|
/// PSI_THETA
fn step_53() -> Unit raise {
  let t2247 = @meson.asm_meson_tac(@list.List([@prime.prime_0(), @int.arith_rule(@term_syntax.parse_term("!((p : Num) == 0) → 1 <= p"))]))
  let t2246 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t2245 = @tactics.match_mp_tac(@transc.ln_pos())
  let t2244 = @simp.asm_simp_tac(@list.List([aprimedivisor_primepow(), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → 1 <= 2 * k + 1"))]))
  let t2243 = @tactics.disch_then(fn(x2240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2241 = @tactics.subst1_tac(x2240)
    fn(x2242 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2241(x2242)
    }
  })
  let t2239 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x2233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2234 = @tactics.assume_tac(x2233)
    fn(x2235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2234(x2235)
    }
  }, fn(x2236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2237 = @tactics.mp_tac(x2236)
    fn(x2238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2237(x2238)
    }
  })))
  let t2232 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x2229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2230 = @tactics.mp_tac(x2229)
    fn(x2231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2230(x2231)
    }
  }))
  let t2228 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x2225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2226 = @tactics.mp_tac(x2225)
    fn(x2227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2226(x2227)
    }
  }))
  let t2224 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t2223 = @simp.rewrite_tac(@list.List([]))
  let t2222 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2221 = @tactics.match_mp_tac(@analysis.sum_pos_gen())
  let t2220 = @tactics.disch_then(fn(x2219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2218 = @simp.simp_tac(@list.List([@real.real_mul_2(), @equal.gsym(@realax.real_add_assoc()), @analysis.real_le_ladd(), @real.real_le_addr()]))
  let t2217 = @simp.rewrite_tac(@list.List([@equal.gsym(psi_sqrt())]))
  let t2216 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_residues_compare()))
  let t2215 = @simp.gen_rewrite_tac(fn(x2214 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2208 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2209 = @equal.rand_conv(x2208)
      fn(x2210 : @kernel.Term) -> @kernel.Thm raise {
        s2209(x2210)
      }
    })((fn(x2211 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2212 = @equal.land_conv(x2211)
      fn(x2213 : @kernel.Term) -> @kernel.Thm raise {
        s2212(x2213)
      }
    })(x2214))
  }, @list.List([psi_split()]))
  let t2248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x2207 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2201 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2202 = @equal.land_conv(x2201)
      fn(x2203 : @kernel.Term) -> @kernel.Thm raise {
        s2202(x2203)
      }
    })((fn(x2204 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2205 = @equal.rand_conv(x2204)
      fn(x2206 : @kernel.Term) -> @kernel.Thm raise {
        s2205(x2206)
      }
    })(x2207))
  }, @list.List([psi_split()]))), t2215), t2216), t2217), t2218), t2220), t2221), t2222), @tactics.disch_tac), t2223), @class.cond_cases_tac), t2224), t2228), t2232), t2239), t2243), t2244), t2245), t2246), t2247)
  psi_theta_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, theta(n) + psi(ISQRT(n)) <= psi(n) && psi(n) <= theta(n) + real_of_num(2) * psi(ISQRT(n))"), t2248))
}

///|
let psi_theta_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_THETA")

///|
/// `PSI_THETA`
pub fn psi_theta() -> @kernel.Thm {
  psi_theta_c.get()
}

///|
/// THETA_LE_PSI
fn step_54() -> Unit raise {
  let t2257 = @meson.asm_meson_tac(@list.List([aprimedivisor_primepow(), @arith.exp_1(), @arith.le_refl()]))
  let t2256 = @tactics.subgoal_then(@term_syntax.parse_term("aprimedivisor((p : Num)) == p"), fn(x2254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2254
    @simp.rewrite_tac(@list.List([th, @analysis.real_le_refl()]))
  })
  let t2253 = @simp.asm_simp_tac(@list.List([mangoldt(), prime_primepow()]))
  let t2252 = @simp.asm_rewrite_tac(@list.List([mangoldt_pos()]))
  let t2251 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t2250 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t2249 = @tactics.match_mp_tac(@analysis.sum_le())
  let t2258 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([theta(), psi()]))), t2249), t2250), @tactics.strip_tac), t2251), t2252), t2253), t2256), t2257)
  theta_le_psi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, theta(n) <= psi(n)"), t2258))
}

///|
let theta_le_psi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("THETA_LE_PSI")

///|
/// `THETA_LE_PSI`
pub fn theta_le_psi() -> @kernel.Thm {
  theta_le_psi_c.get()
}

///|
/// PSI_UBOUND_30
fn step_55() -> Unit raise {
  let t2259 = @meson.meson_tac(@list.List([@analysis.real_le_trans()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(a : Real) <= (b : Real) && (l : Real) <= a && (rest : Bool) → l <= a && l <= b && rest"), t2259)
  let t2260 = @tactics.conv_tac(@equal.thenc(@equal.land_conv(ln_n2_conv), @calc_real.realcalc_rel_conv_v1))
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = (x2261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @lib.time(t2260, x2261)
  let t2269 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(tac, @tactics.no_tac), @tactics.all_tac]))
  let t2268 = @simp.gen_rewrite_tac(fn(x2267 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2267
  }, @list.List([@class.taut(@term_syntax.parse_term("(true && (a : Bool)) == a"))]))
  let t2266 = @tactics.conv_tac(@equal.land_conv(@calc_rat.real_rat_reduce_conv))
  let t2270 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t2266), t2268), t2269), tac))
  let t2265 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2264 = @simp.rewrite_tac(@list.List([@transc.ln_1()]))
  let t2263 = @simp.rewrite_tac(psi_list_300())
  let t2262 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t2271 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) <= 30) == (n < 31)"))])), t2262), t2263), t2264), t2265), t2270)
  psi_ubound_30_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n <= 30 → psi(n) <= real_of_num(65) / real_of_num(64) * real_of_num(n)"), t2271))
}

///|
let psi_ubound_30_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_UBOUND_30")

///|
/// `PSI_UBOUND_30`
pub fn psi_ubound_30() -> @kernel.Thm {
  psi_ubound_30_c.get()
}

///|
/// THETA_UBOUND_3_2
fn step_56() -> Unit raise {
  let t2272 = @meson.meson_tac(@list.List([@analysis.real_le_trans(), psi_ubound_3_2(), theta_le_psi()]))
  theta_ubound_3_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, theta(n) <= real_of_num(3) / real_of_num(2) * real_of_num(n)"), t2272))
}

///|
let theta_ubound_3_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("THETA_UBOUND_3_2")

///|
/// `THETA_UBOUND_3_2`
pub fn theta_ubound_3_2() -> @kernel.Thm {
  theta_ubound_3_2_c.get()
}

///|
/// THETA_LBOUND_1_2
fn step_57() -> Unit raise {
  let t2273 = @meson.meson_tac(@list.List([@analysis.real_le_trans()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(a : Real) <= (b : Real) && b <= (l : Real) && (rest : Bool) → a <= l && b <= l && rest"), t2273)
  let t2274 = @tactics.conv_tac(@equal.thenc(@equal.rand_conv(ln_n2_conv), @calc_real.realcalc_rel_conv_v1))
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = (x2275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @lib.time(t2274, x2275)
  let t2394 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) < 413)"))
  let t2393 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t2392 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2391 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(413)"))
  let t2390 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2389 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2388 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_ldiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2387 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2386 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t2385 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t2384 = @simp.gen_rewrite_tac(fn(x2381 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2382 = @equal.land_conv(x2381)
    fn(x2383 : @kernel.Term) -> @kernel.Thm raise {
      s2382(x2383)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t2380 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (a * b) == a * (a * (b * b))"))]))
  let t2379 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow(), @realax.real_of_num_le(), isqrt_works()])), @tactics.all_tac])
  let t2378 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t2377 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2375 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2374 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t2373 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t2372 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2371 = @simp.asm_rewrite_tac(@list.List([]))
  let t2370 = @tactics.match_mp_tac(@real.real_pow_lt2())
  let t2369 = @simp.rewrite_tac(@list.List([@analysis.real_not_le()]))
  let t2376 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())])), t2369), @tactics.disch_tac), t2370), t2371), t2372), t2373), t2374), t2375)])
  let t2368 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(ISQRT((n : Num))), 2) <= pow(real_of_num(n) * (real_of_num(16) / real_of_num(325)), 2)"), fn(x2365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2366 = @tactics.mp_tac(x2365)
    fn(x2367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2366(x2367)
    }
  })
  let t2364 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2363 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t2362 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2361 = @simp.gen_rewrite_tac(fn(x2358 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2359 = @equal.land_conv(x2358)
    fn(x2360 : @kernel.Term) -> @kernel.Thm raise {
      s2359(x2360)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t2356 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) >= 900)"))
  let t2355 = @simp.rewrite_tac(@list.List([@calc_num.arith(), isqrt_works()]))
  let t2354 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2353 = @tactics.match_mp_tac(@arith.le_trans())
  let t2352 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@arith.exp_mono_le(), @nums.not_suc()]))])
  let t2351 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(ISQRT((n : Num)), SUC(1)) <= EXP(30, SUC(1))"), fn(x2348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2349 = @tactics.mp_tac(x2348)
    fn(x2350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2349(x2350)
    }
  })
  let t2357 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(psi_ubound_30()), t2351), t2352), t2353), t2354), t2355), t2356), @int.arith_tac), @tactics.all_tac])
  let t2347 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(65) / real_of_num(64) * real_of_num(ISQRT((n : Num)))"))
  let t2346 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2345 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2344 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t2343 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2342 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t2341 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) <= ((a : Real) - (b : Real)) * (n : Real) → a * n <= (ps : Real) → ps <= (th : Real) + d → b * n <= th")))
  let t2340 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("5 <= (n : Num) → 4 <= n"))]))
  let t2339 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_lbound_3_5()))
  let t2338 = @tactics.mp_tac(@bool.conjunct2(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_theta())))
  let t2335 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(tac, @tactics.no_tac), @tactics.all_tac]))
  let t2334 = @simp.gen_rewrite_tac(fn(x2333 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2333
  }, @list.List([@class.taut(@term_syntax.parse_term("(true && (a : Bool)) == a"))]))
  let t2332 = @tactics.conv_tac(@equal.land_conv(@calc_rat.real_rat_reduce_conv))
  let t2336 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t2332), t2334), t2335), tac))
  let t2331 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2330 = @simp.rewrite_tac(@list.List([@transc.ln_1(), @calc_num.arith()]))
  let t2329 = @simp.rewrite_tac(theta_list(412L))
  let t2328 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2327 = @tactics.conv_tac(@calc_num.expand_cases_conv)
  let t2326 = @tactics.pop_assum_list(fn(x2325 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2323 = @term_syntax.parse_term("(n : Num)")
  let t2324 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t2323)
  let t2322 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) < 413"))
  let t2337 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("5 <= (n : Num)")), t2322), t2324), t2326), t2327), t2328), t2329), t2330), t2331), t2336), @tactics.all_tac])
  let t2321 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < 413"))
  let t2319 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) >= 900"))
  let t2318 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t2317 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2316 = @simp.simp_tac(@list.List([@realax.real_mul_assoc(), @equal.gsym(@real.real_le_ldiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2315 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t2314 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t2313 = @simp.gen_rewrite_tac(fn(x2310 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2311 = @equal.land_conv(x2310)
    fn(x2312 : @kernel.Term) -> @kernel.Thm raise {
      s2311(x2312)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t2309 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (a * b) == a * (a * (b * b))"))]))
  let t2308 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow(), @realax.real_of_num_le(), isqrt_works()])), @tactics.all_tac])
  let t2307 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t2306 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2304 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2303 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t2302 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t2301 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2300 = @simp.asm_rewrite_tac(@list.List([]))
  let t2299 = @tactics.match_mp_tac(@real.real_pow_lt2())
  let t2298 = @simp.rewrite_tac(@list.List([@analysis.real_not_le()]))
  let t2305 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())])), t2298), @tactics.disch_tac), t2299), t2300), t2301), t2302), t2303), t2304)])
  let t2297 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(ISQRT((n : Num))), 2) <= pow(real_of_num(n) * (real_of_num(1) / real_of_num(30)), 2)"), fn(x2294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2295 = @tactics.mp_tac(x2294)
    fn(x2296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2295(x2296)
    }
  })
  let t2293 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2292 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t2291 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2290 = @simp.gen_rewrite_tac(fn(x2287 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2288 = @equal.land_conv(x2287)
    fn(x2289 : @kernel.Term) -> @kernel.Thm raise {
      s2288(x2289)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t2286 = @simp.rewrite_tac(@list.List([psi_ubound_3_2()]))
  let t2285 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) / real_of_num(2) * real_of_num(ISQRT((n : Num)))"))
  let t2284 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2283 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2282 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t2281 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2280 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t2279 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) <= ((a : Real) - (b : Real)) * (n : Real) → a * n <= (ps : Real) → ps <= (th : Real) + d → b * n <= th")))
  let t2278 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) >= 900 → 4 <= n"))]))
  let t2277 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_lbound_3_5()))
  let t2320 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.conjunct2(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_theta()))), t2277), t2278), t2279), t2280), t2281), t2282), t2283), t2284), t2285), t2286), t2290), t2291), t2292), t2293), t2297), t2305), t2306), t2307), @tactics.conj_tac), t2308), t2309), t2313), t2314), t2315), t2316), t2317), t2318), t2319), @int.arith_tac), @tactics.all_tac])
  let t2276 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) >= 900"))
  let t2395 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2276), t2320), t2321), t2337), t2338), t2339), t2340), t2341), t2342), t2343), t2344), t2345), t2346), t2347), @tactics.conj_tac), t2357), t2361), t2362), t2363), t2364), t2368), t2376), t2377), t2378), @tactics.conj_tac), t2379), t2380), t2384), t2385), t2386), t2387), t2388), t2389), t2390), t2391), t2392), t2393), t2394), @int.arith_tac)
  theta_lbound_1_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 5 <= n → real_of_num(1) / real_of_num(2) * real_of_num(n) <= theta(n)"), t2395))
}

///|
let theta_lbound_1_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("THETA_LBOUND_1_2")

///|
/// `THETA_LBOUND_1_2`
pub fn theta_lbound_1_2() -> @kernel.Thm {
  theta_lbound_1_2_c.get()
}

///|
/// FLOOR_POS
fn step_58() -> Unit raise {
  let t2399 = @tactics.undisch_tac(@term_syntax.parse_term("!((x : Real) < real_of_num(1))"))
  let t2398 = @tactics.mp_tac(@lib.last(@bool.conjuncts_rule(@bool.spec(@term_syntax.parse_term("(x : Real)"), @floor.floor()))))
  let t2397 = @list.List([@meson.asm_meson_tac(@list.List([@floor.floor_eq_0(), @analysis.real_le_refl()])), @tactics.all_tac])
  let t2396 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) < real_of_num(1)"))
  let t2400 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t2396), t2397), t2398), t2399), @calc_rat.real_arith_tac)
  floor_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → real_of_num(0) <= floor(x)"), t2400))
}

///|
let floor_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOOR_POS")

///|
/// `FLOOR_POS`
pub fn floor_pos() -> @kernel.Thm {
  floor_pos_c.get()
}

///|
/// FLOOR_NUM_EXISTS
fn step_59() -> Unit raise {
  let t2403 = @meson.asm_meson_tac(@list.List([floor_pos(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"))]))
  let t2402 = @simp.rewrite_tac(@list.List([@int.integer()]))
  let t2401 = @tactics.mp_tac(@bool.conjunct1(@bool.spec(@term_syntax.parse_term("(x : Real)"), @floor.floor())))
  let t2404 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2401), t2402), t2403)
  floor_num_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → (∃ k : Num, floor(x) == real_of_num(k))"), t2404))
}

///|
let floor_num_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOOR_NUM_EXISTS")

///|
/// `FLOOR_NUM_EXISTS`
pub fn floor_num_exists() -> @kernel.Thm {
  floor_num_exists_c.get()
}

///|
/// FLOOR_DIV_INTERVAL
fn step_60() -> Unit raise {
  let t2412 = @simp.rewrite_tac(@list.List([@real.real_mul_ac(), @theorems.conj_aci(), @realax.real_of_num_add()]))
  let t2410 = @int.arith_rule(@term_syntax.parse_term("0 < (k : Num) + 1"))
  let t2411 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (d : Num)) == !(d == 0)")), t2410]))
  let t2409 = @simp.rewrite_tac(@list.List([@equal.gsym(@floor.floor_unique()), @floor.integer_closed()]))
  let t2407 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_lzero(), @analysis.real_pos(), @realax.real_mul_lid(), @real.real_of_num_lt()]))
  let t2406 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("(0 < (d : Num)) == !(d == 0)"))]))
  let t2408 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@floor.floor_eq_0()])), t2406), t2407), @tactics.all_tac])
  let t2405 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t2413 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2405), t2408), t2409), t2411), t2412)
  floor_div_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Num, ∀ k : Num, !(d == 0) → (floor(real_of_num(n) / real_of_num(d)) == real_of_num(k)) == (if k == 0 { real_of_num(n) < real_of_num(d) } else { real_of_num(n) / real_of_num(k + 1) < real_of_num(d) && real_of_num(d) <= real_of_num(n) / real_of_num(k) })"), t2413))
}

///|
let floor_div_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOOR_DIV_INTERVAL")

///|
/// `FLOOR_DIV_INTERVAL`
pub fn floor_div_interval() -> @kernel.Thm {
  floor_div_interval_c.get()
}

///|
/// FLOOR_DIV_EXISTS
fn step_61() -> Unit raise {
  let t2426 = @simp.rewrite_tac(@list.List([@theorems.conj_aci()]))
  let t2425 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t2424 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_le_rdiv_eq(), @real.real_of_num_lt(), @int.arith_rule(@term_syntax.parse_term("0 < (k : Num) + 1 && (!(k == 0) → 0 < k)"))]))
  let t2423 = @simp.asm_rewrite_tac(@list.List([@arith.mult_clauses(), @arith.le_0(), @arith.add_clauses(), @real.real_of_num_lt()]))
  let t2422 = @simp.asm_simp_tac(@list.List([floor_div_interval()]))
  let t2421 = @simp.simp_tac(@list.List([]))
  let t2420 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2419 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t2418 = @list.List([@simp.asm_simp_tac(@list.List([floor_num_exists(), @real.real_le_div(), @analysis.real_pos()])), @tactics.all_tac])
  let t2417 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, floor(real_of_num((n : Num)) / real_of_num((d : Num))) == real_of_num(k)"), fn(x2414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2415 = @tactics.mp_tac(x2414)
    fn(x2416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2415(x2416)
    }
  })
  let t2427 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2417), t2418), t2419), t2420), t2421), t2422), @class.cond_cases_tac), t2423), t2424), t2425), t2426)
  floor_div_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Num, !(d == 0) → (∃ k : Num, floor(real_of_num(n) / real_of_num(d)) == real_of_num(k) && d * k <= n && n < d * (k + 1))"), t2427))
}

///|
let floor_div_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOOR_DIV_EXISTS")

///|
/// `FLOOR_DIV_EXISTS`
pub fn floor_div_exists() -> @kernel.Thm {
  floor_div_exists_c.get()
}

///|
/// FLOOR_HALF_INTERVAL
fn step_62() -> Unit raise {
  let t2428 = @meson.meson_tac(@list.List([@arith.even(), @arith.not_even()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("ODD((k : Num)) → !(k == 0)"), t2428)
  let t2530 = @tactics.pop_assum_list(fn(x2529 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2525 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2526 = @tactics.mp_tac(x2525)
      fn(x2527 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2526(x2527)
      }
    })(((x2528 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x2528))(x2529))
  })
  let t2522 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("2 * (k1 : Num) < 2 * (k3 : Num) + 1 + 1 && 2 * k3 + 1 < 2 * (k1 + 1) → k3 == k1")))
  let t2524 = @tactics.disch_then(fn(x2523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2520 = @tactics.subst_all_tac(x2519)
      fn(x2521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2520(x2521)
      }
    })(t2522(x2523))
  })
  let t2518 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_lcancel()]))
  let t2517 = @list.List([@meson.asm_meson_tac(@list.List([@arith.let_trans(), @arith.mult_ac()])), @tactics.all_tac])
  let t2516 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) * (2 * (k1 : Num)) < d * (2 * (k3 : Num) + 1 + 1) && d * (2 * k3 + 1) < d * (2 * (k1 + 1))"), fn(x2513 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2514 = @tactics.mp_tac(x2513)
    fn(x2515 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2514(x2515)
    }
  })
  let t2512 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k3 : Num)"))(fn(x2509 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2510 = @tactics.subst_all_tac(x2509)
    fn(x2511 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2510(x2511)
    }
  }))
  let t2508 = @simp.rewrite_tac(@list.List([@arith.odd_exists(), @arith.add1()]))
  let t2507 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2505 = @tactics.mp_tac(x2504)
    fn(x2506 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2505(x2506)
    }
  }, @tactics.strip_assume_tac))
  let t2503 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x2500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2501 = @tactics.mp_tac(x2500)
    fn(x2502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2501(x2502)
    }
  }))
  let t2498 = @meson.asm_meson_tac(@list.List([@arith.mult_ac()]))
  let t2497 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_odd(), @arith.odd_add(), @arith.odd_mult()]))
  let t2493 = @term_syntax.parse_term("2 * (k1 : Num) + 1")
  let t2496 = @tactics.disch_then(fn(x2495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2491 = @tactics.mp_tac(x2490)
      fn(x2492 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2491(x2492)
      }
    })(((x2494 : @kernel.Thm) => @bool.spec(t2493, x2494))(x2495))
  })
  let t2488 = @simp.gen_rewrite_rule(fn(x2487 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2487
  }, @list.List([@class.not_exists_thm()]))
  let t2499 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x2489 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2484 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2485 = @tactics.mp_tac(x2484)
      fn(x2486 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2485(x2486)
      }
    })(t2488(x2489))
  }), t2496), t2497), t2498)])
  let t2483 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_eq(), @calc_num.arith_eq()]))
  let t2481 = @equal.gsym(@realax.real_of_num_mul())
  let t2482 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t2481, @real.real_add_sub(), @analysis.real_sub_refl()]))
  let t2480 = @tactics.disch_then(@tactics.disj_cases_then(fn(x2477 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2478 = @tactics.subst_all_tac(x2477)
    fn(x2479 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2478(x2479)
    }
  }))
  let t2474 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("2 * (k1 : Num) < (k2 : Num) + 1 && k2 < 2 * (k1 + 1) → k2 == 2 * k1 || k2 == 2 * k1 + 1")))
  let t2476 = @tactics.disch_then(fn(x2475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2471 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2472 = @tactics.mp_tac(x2471)
      fn(x2473 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2472(x2473)
      }
    })(t2474(x2475))
  })
  let t2470 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_lcancel()]))
  let t2469 = @list.List([@meson.asm_meson_tac(@list.List([@arith.let_trans(), @arith.mult_ac()])), @tactics.all_tac])
  let t2468 = @tactics.subgoal_then(@term_syntax.parse_term("(d : Num) * (2 * (k1 : Num)) < d * ((k2 : Num) + 1) && d * k2 < d * (2 * (k1 + 1))"), fn(x2465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2466 = @tactics.mp_tac(x2465)
    fn(x2467 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2466(x2467)
    }
  })
  let t2464 = @simp.rewrite_tac(@list.List([@arith.not_le(), @class.not_imp()]))
  let t2463 = @simp.simp_tac(@list.List([@equal.gsym(@arith.not_le()), @arith.le_ldiv_eq(), @arith.le_rdiv_eq(), @calc_num.arith_eq(), lemma, @arith.add_eq_0()]))
  let t2462 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == !(a → !(b && c))"))]))
  let t2460 = @term_syntax.parse_term("(d : Num) * (k1 : Num) <= DIV((n : Num), 2)")
  let t2461 = @tactics.map_every(fn(x2457 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2458 = @tactics.undisch_tac(x2457)
    fn(x2459 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2458(x2459)
    }
  }, @list.List([@term_syntax.parse_term("DIV((n : Num), 2) < (d : Num) * ((k1 : Num) + 1)"), t2460]))
  let t2455 = @tactics.conjuncts_then2(fn(x2452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2453 = @tactics.subst1_tac(x2452)
    fn(x2454 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2453(x2454)
    }
  }, @tactics.strip_assume_tac)
  let t2456 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k2 : Num)"))(t2455))
  let t2450 = @tactics.conjuncts_then2(fn(x2447 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2448 = @tactics.subst1_tac(x2447)
    fn(x2449 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2448(x2449)
    }
  }, @tactics.strip_assume_tac)
  let t2451 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k1 : Num)"))(t2450))
  let t2444 = @drule.match_mp(floor_div_exists())
  let t2441 = @term_syntax.parse_term("DIV((n : Num), 2)")
  let t2446 = @tactics.first_assum(fn(x2445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2439 = @tactics.mp_tac(x2438)
        fn(x2440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2439(x2440)
        }
      })(((x2442 : @kernel.Thm) => @bool.spec(t2441, x2442))(x2443))
    })(t2444(x2445))
  })
  let t2435 = @drule.match_mp(floor_div_exists())
  let t2432 = @term_syntax.parse_term("(n : Num)")
  let t2437 = @tactics.first_assum(fn(x2436 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2429 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s2430 = @tactics.mp_tac(x2429)
        fn(x2431 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2430(x2431)
        }
      })(((x2433 : @kernel.Thm) => @bool.spec(t2432, x2433))(x2434))
    })(t2435(x2436))
  })
  let t2531 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2437), t2446), t2451), t2456), t2461), t2462), t2463), t2464), @tactics.disch_tac), @tactics.disch_tac), t2468), t2469), t2470), t2476), t2480), t2482), @class.cond_cases_tac), t2483), t2499), t2503), t2507), t2508), t2512), t2516), t2517), t2518), t2524), t2530), @int.arith_tac)
  floor_half_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Num, !(d == 0) → floor(real_of_num(n) / real_of_num(d)) - real_of_num(2) * floor(real_of_num(DIV(n, 2)) / real_of_num(d)) == (if (∃ k : Num, ODD(k) && DIV(n, k + 1) < d && d <= DIV(n, k)) { real_of_num(1) } else { real_of_num(0) })"), t2531))
}

///|
let floor_half_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOOR_HALF_INTERVAL")

///|
/// `FLOOR_HALF_INTERVAL`
pub fn floor_half_interval() -> @kernel.Thm {
  floor_half_interval_c.get()
}

///|
/// SUM_EXPAND_LEMMA
fn step_63() -> Unit raise {
  let t2691 = @meson.asm_meson_tac(@list.List([@arith.let_trans(), @arith.lt_refl(), @arith.mult_ac()]))
  let t2688 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("2 * (j : Num) + 1 < 2 * (k : Num) + 3 && 2 * k + 2 < 2 * j + 2 → j == k")))
  let t2690 = @tactics.disch_then(fn(x2689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2685 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2686 = @tactics.subst_all_tac(x2685)
      fn(x2687 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2686(x2687)
      }
    })(t2688(x2689))
  })
  let t2684 = @simp.asm_rewrite_tac(@list.List([]))
  let t2683 = @class.asm_cases_tac(@term_syntax.parse_term("(r : Num) == 0"))
  let t2682 = @simp.asm_rewrite_tac(@list.List([@arith.lt_mult_rcancel()]))
  let t2681 = @list.List([@meson.asm_meson_tac(@list.List([@arith.let_trans()])), @tactics.all_tac])
  let t2680 = @tactics.subgoal_then(@term_syntax.parse_term("(2 * (j : Num) + 1) * (r : Num) < (2 * (k : Num) + 3) * r && (2 * k + 2) * r < (2 * j + 2) * r"), fn(x2677 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2678 = @tactics.mp_tac(x2677)
    fn(x2679 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2678(x2679)
    }
  })
  let t2676 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2675 = @simp.rewrite_tac(@list.List([@arith.not_le()]))
  let t2674 = @simp.simp_tac(@list.List([@equal.gsym(@arith.not_le()), @arith.le_rdiv_eq(), @arith.le_ldiv_eq(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t2671 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(a : Num) < 1 + (b : Num) → a <= b")))
  let t2673 = @tactics.first_x_assum(fn(x2672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2669 = @tactics.mp_tac(x2668)
      fn(x2670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2669(x2670)
      }
    })(t2671(x2672))
  })
  let t2665 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 + (a : Num) <= (b : Num) → a < b")))
  let t2667 = @tactics.first_x_assum(fn(x2666 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2662 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2663 = @tactics.mp_tac(x2662)
      fn(x2664 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2663(x2664)
      }
    })(t2665(x2666))
  })
  let t2661 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(2 * (k : Num)) == 2 * k + 1"))]))
  let t2660 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(2 * (k : Num)) + 1 == 2 * k + 2"))]))
  let t2659 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(j : Num)"))(fn(x2656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2657 = @tactics.subst1_tac(x2656)
    fn(x2658 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2657(x2658)
    }
  }))
  let t2655 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2649 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2650 = @tactics.assume_tac(x2649)
    fn(x2651 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2650(x2651)
    }
  }, fn(x2652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2653 = @tactics.mp_tac(x2652)
    fn(x2654 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2653(x2654)
    }
  }))
  let t2648 = @simp.rewrite_tac(@list.List([@arith.odd_exists()]))
  let t2647 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(oj : Num)"))(fn(x2644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2645 = @tactics.mp_tac(x2644)
    fn(x2646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2645(x2646)
    }
  }))
  let t2643 = @simp.asm_rewrite_tac(@list.List([]))
  let t2642 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(2 * (k : Num)) + 1 == 2 * k + 2"))]))
  let t2641 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * SUC((k : Num)) + 1 == 2 * k + 3"))]))
  let t2640 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2639 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@arith.div_mono2()), @int.arith_tac), @tactics.all_tac])
  let t2638 = @tactics.match_mp_tac(@analysis.sum_moreterms_eq())
  let t2636 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (k : Num) + 1 + 1 == SUC(2 * k) + 1"))]))
  let t2635 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) < (r : Num)) == (1 + n <= r)"))]))
  let t2634 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) <= (r : Num)) == (n < 1 + r)"))]))
  let t2633 = @simp.rewrite_tac(@list.List([@arith.odd_add(), @arith.odd_mult(), @calc_num.arith_odd()]))
  let t2629 = @term_syntax.parse_term("2 * (k : Num) + 1")
  let t2632 = @tactics.disch_then(fn(x2631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2627 = @tactics.mp_tac(x2626)
      fn(x2628 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2627(x2628)
      }
    })(((x2630 : @kernel.Thm) => @bool.spec(t2629, x2630))(x2631))
  })
  let t2623 = @simp.gen_rewrite_rule(fn(x2622 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2622
  }, @list.List([@class.not_exists_thm()]))
  let t2625 = @tactics.first_x_assum(fn(x2624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2619 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2620 = @tactics.mp_tac(x2619)
      fn(x2621 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2620(x2621)
      }
    })(t2623(x2624))
  })
  let t2618 = @simp.asm_rewrite_tac(@list.List([]))
  let t2617 = @simp.rewrite_tac(@list.List([]))
  let t2616 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2615 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2614 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@arith.div_mono2()), @int.arith_tac), @tactics.all_tac])
  let t2637 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_differences_eq()), @tactics.conj_tac), t2614), t2615), t2616), t2617), @class.cond_cases_tac), t2618), t2625), t2632), t2633), t2634), t2635), t2636), @tactics.all_tac])
  let t2613 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, DIV((n : Num), SUC(2 * (k : Num)) + 1)), (d : Num) => if (∃ k : Num, ODD(k) && DIV(n, k + 1) < d && d <= DIV(n, k)) { mangoldt(d) } else { real_of_num(0) })"))
  let t2612 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ b : Real, (a : Real) - b == (d : Real) && b == (c : Real) → a - c == d")))
  let t2611 = @simp.rewrite_tac(@list.List([psi(), @equal.gsym(@realax.real_sub())]))
  let t2610 = @simp.gen_rewrite_tac(fn(x2609 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2603 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2604 = @equal.rand_conv(x2603)
      fn(x2605 : @kernel.Term) -> @kernel.Thm raise {
        s2604(x2605)
      }
    })((fn(x2606 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2607 = @equal.once_depth_conv(x2606)
      fn(x2608 : @kernel.Term) -> @kernel.Thm raise {
        s2607(x2608)
      }
    })(x2609))
  }, @list.List([@arith.add_sym()]))
  let t2602 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @realax.real_mul_lid(), @calc_int.real_mul_lneg()]))
  let t2601 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even_add(), @calc_num.arith_even(), @arith.even(), @arith.even_mult()]))
  let t2600 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) - (ss : Real) == (x : Real) + (y : Real) → ss == (a : Real) - ((b : Real) + x + y) → s == a - b")))
  let t2599 = @simp.gen_rewrite_tac(fn(x2598 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2594 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2587 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2588 = @equal.land_conv(x2587)
        fn(x2589 : @kernel.Term) -> @kernel.Thm raise {
          s2588(x2589)
        }
      })(((x2593 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x2590 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2591 = @equal.rand_conv(x2590)
        fn(x2592 : @kernel.Term) -> @kernel.Thm raise {
          s2591(x2592)
        }
      }, x2593))(x2594))
    })((fn(x2595 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2596 = @equal.top_depth_conv(x2595)
      fn(x2597 : @kernel.Term) -> @kernel.Thm raise {
        s2596(x2597)
      }
    })(x2598))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("2 * SUC((k : Num)) == SUC(SUC(2 * k))")), @analysis.sum()]))
  let t2586 = @list.List([@tactics.then_tac(@tactics.pop_assum_list(fn(x2585 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2582 = @tactics.mp_tac(x2581)
      fn(x2583 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2582(x2583)
      }
    })(((x2584 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x2584))(x2585))
  }), @int.arith_tac), @tactics.all_tac])
  let t2577 = @term_syntax.parse_term("SUC((k : Num))")
  let t2580 = @tactics.first_x_assum(fn(x2579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2574 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2575 = @tactics.mp_tac(x2574)
      fn(x2576 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2575(x2576)
      }
    })(((x2578 : @kernel.Thm) => @bool.spec(t2577, x2578))(x2579))
  })
  let t2573 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2572 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((m : Num) == 0) → m - 2 < m"))]))
  let t2568 = @term_syntax.parse_term("(m : Num) - 2")
  let t2571 = @tactics.disch_then(fn(x2570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2565 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2566 = @tactics.mp_tac(x2565)
      fn(x2567 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2566(x2567)
      }
    })(((x2569 : @kernel.Thm) => @bool.spec(t2568, x2569))(x2570))
  })
  let t2563 = @simp.rewrite_tac(psi_list(1L).prepend(@transc.ln_1()))
  let t2562 = @simp.simp_tac(@list.List([@arith.div_refl(), @nums.not_suc()]))
  let t2561 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))]))
  let t2560 = @simp.rewrite_tac(@list.List([@realarith.real_entire()]))
  let t2559 = @tactics.conv_tac(@equal.sym_conv)
  let t2558 = @simp.rewrite_tac(@list.List([@class.cond_id()]))
  let t2557 = @tactics.conv_tac(@equal.once_depth_conv(primepow_conv))
  let t2556 = @simp.rewrite_tac(@list.List([@real.real_add_sub(), mangoldt()]))
  let t2555 = @simp.simp_tac(@list.List([@arith.div_refl(), @nums.not_suc(), @analysis.sum(), @analysis.sum_1()]))
  let t2553 = @int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))
  let t2554 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), t2553]))
  let t2552 = @tactics.disch_then(fn(x2551 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2549 = @tactics.subst1_tac(x2548)
      fn(x2550 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2549(x2550)
      }
    })(@equal.sym(x2551))
  })
  let t2547 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2546 = @simp.asm_rewrite_tac(@list.List([]))
  let t2564 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t2546), t2547), t2552), t2554), t2555), t2556), t2557), t2558), t2559), t2560), @tactics.disj2_tac), t2561), t2562), t2563), @tactics.all_tac])
  let t2544 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 1"))
  let t2542 = @meson.asm_meson_tac(@list.List([@arith.div_eq_0(), @int.arith_rule(@term_syntax.parse_term("(n : Num) < n + 1 && !(n + 1 == 0)"))]))
  let t2541 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((n : Num), n + 1) == 0"), fn(x2539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2539
    @simp.rewrite_tac(@list.List([th, @analysis.sum()]))
  })
  let t2538 = @simp.asm_simp_tac(@list.List([@arith.div_refl(), @analysis.sum_1(), @arith.div_1(), @analysis.real_sub_refl()]))
  let t2537 = @simp.asm_simp_tac(@list.List([@arith.add_clauses()]))
  let t2543 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t2537), t2538), t2541), t2542), @tactics.all_tac])
  let t2535 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t2534 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2533 = @tactics.match_mp_tac(@arith.num_wf())
  let t2532 = @list.List([@simp.asm_simp_tac(@list.List([@arith.div_0(), @arith.add_eq_0(), @calc_num.arith_eq(), @analysis.real_sub_refl(), @analysis.sum()])), @tactics.all_tac])
  let t2692 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t2532), t2533), t2534), t2535), t2543), t2544), t2564), t2571), t2572), @tactics.disch_tac), t2573), @tactics.disch_tac), t2580), @tactics.ants_tac), t2586), t2599), t2600), t2601), t2602), t2610), t2611), t2612), t2613), @tactics.conj_tac), t2637), t2638), @tactics.conj_tac), t2639), t2640), t2641), t2642), @tactics.strip_tac), @class.cond_cases_tac), t2643), t2647), t2648), t2655), t2659), t2660), t2661), t2667), t2673), t2674), t2675), t2676), t2680), t2681), t2682), t2683), t2684), t2690), t2691)
  sum_expand_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ k : Num, m + 2 * k == n → sum((1, DIV(n, 2 * k + 1)), (d : Num) => if (∃ k : Num, ODD(k) && DIV(n, k + 1) < d && d <= DIV(n, k)) { mangoldt(d) } else { real_of_num(0) }) == sum((1, n), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d))) - sum((1, 2 * k), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d)))"), t2692))
}

///|
let sum_expand_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_EXPAND_LEMMA")

///|
/// `SUM_EXPAND_LEMMA`
pub fn sum_expand_lemma() -> @kernel.Thm {
  sum_expand_lemma_c.get()
}

///|
/// FACT_EXPAND_PSI
fn step_64() -> Unit raise {
  let t2737 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.mult_clauses(), @analysis.sum(), @analysis.real_sub_rzero(), @arith.div_1()]))
  let t2734 = @term_syntax.parse_term("0")
  let t2735 = @term_syntax.parse_term("(n : Num)")
  let t2736 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t2735, t2734]), sum_expand_lemma()))
  let t2732 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_rid(), @analysis.real_mul_rzero()]))
  let t2731 = @simp.asm_simp_tac(@list.List([floor_half_interval(), @int.arith_rule(@term_syntax.parse_term("1 <= (d : Num) → !(d == 0)"))]))
  let t2730 = @simp.rewrite_tac(@list.List([]))
  let t2729 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2733 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.sum_eq()), t2729), @tactics.strip_tac), t2730), t2731), @class.cond_cases_tac), t2732), @tactics.all_tac])
  let t2728 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, (n : Num)), (d : Num) => if (∃ k : Num, ODD(k) && DIV(n, k + 1) < d && d <= DIV(n, k)) { mangoldt(d) } else { real_of_num(0) })"))
  let t2727 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t2726 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(m : Real) * (x : Real) - real_of_num(2) * (m * (y : Real)) == m * (x - real_of_num(2) * y)"))]))
  let t2724 = @equal.gsym(@analysis.sum_sub())
  let t2725 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul()), t2724]))
  let t2722 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_of_num_lt(), @realax.real_mul_lid()]))
  let t2721 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("1 + DIV((n : Num), 2) <= (r : Num)")), @int.arith_tac), @tactics.all_tac])
  let t2720 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (r : Num) && DIV((n : Num), 2) < r"), fn(x2717 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2718 = @tactics.mp_tac(x2717)
    fn(x2719 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2718(x2719)
    }
  })
  let t2716 = @simp.simp_tac(@list.List([@real.real_le_div(), @analysis.real_pos()]))
  let t2715 = @simp.rewrite_tac(@list.List([@realarith.real_entire(), @floor.floor_eq_0()]))
  let t2714 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2713 = @tactics.match_mp_tac(@analysis.sum_eq_0())
  let t2712 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == real_of_num(0) → (a : Real) == a + b")))
  let t2711 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t2710 = @list.List([@meson.meson_tac(@list.List([@arith.sub_add(), @arith.div_le(), @arith.add_sym(), @calc_num.num_reduce_conv(@term_syntax.parse_term("2 == 0"))])), @tactics.all_tac])
  let t2723 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == DIV(n, 2) + (n - DIV(n, 2))"), fn(x2697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2697
    @simp.gen_rewrite_tac(fn(x2709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2705 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2699 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2700 = @equal.rand_conv(x2699)
          fn(x2701 : @kernel.Term) -> @kernel.Thm raise {
            s2700(x2701)
          }
        })((fn(x2702 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2703 = @equal.land_conv(x2702)
          fn(x2704 : @kernel.Term) -> @kernel.Thm raise {
            s2703(x2704)
          }
        })(x2705))
      })((fn(x2706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2707 = @equal.rand_conv(x2706)
        fn(x2708 : @kernel.Term) -> @kernel.Thm raise {
          s2707(x2708)
        }
      })(x2709))
    }, @list.List([th]))
  }), t2710), t2711), t2712), t2713), t2714), @tactics.strip_tac), t2715), @tactics.disj2_tac), t2716), t2720), t2721), t2722), @tactics.all_tac])
  let t2696 = @tactics.subgoal_then(@term_syntax.parse_term("sum((1, DIV((n : Num), 2)), (d : Num) => mangoldt(d) * floor(real_of_num(DIV(n, 2)) / real_of_num(d))) == sum((1, n), (d : Num) => mangoldt(d) * floor(real_of_num(DIV(n, 2)) / real_of_num(d)))"), fn(x2693 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2694 = @tactics.subst1_tac(x2693)
    fn(x2695 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2694(x2695)
    }
  })
  let t2738 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([mangoldt_v1()]))), t2696), t2723), t2725), t2726), t2727), t2728), @tactics.conj_tac), t2733), t2736), t2737)
  fact_expand_psi_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2)))) == sum((1, n), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d)))"), t2738))
}

///|
let fact_expand_psi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_EXPAND_PSI")

///|
/// `FACT_EXPAND_PSI`
pub fn fact_expand_psi() -> @kernel.Thm {
  fact_expand_psi_c.get()
}

///|
/// PSI_MONO
fn step_65() -> Unit raise {
  let t2743 = @simp.rewrite_tac(@list.List([mangoldt_pos()]))
  let t2742 = @tactics.match_mp_tac(@analysis.sum_pos_gen())
  let t2741 = @simp.rewrite_tac(@list.List([@real.real_le_addr()]))
  let t2740 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2739 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t2744 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm(), psi()])), t2739), t2740), t2741), t2742), t2743)
  psi_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → psi(m) <= psi(n)"), t2744))
}

///|
let psi_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_MONO")

///|
/// `PSI_MONO`
pub fn psi_mono() -> @kernel.Thm {
  psi_mono_c.get()
}

///|
/// PSI_POS
fn step_66() -> Unit raise {
  let t2747 = @simp.rewrite_tac(psi_list(0L).prepend(@transc.ln_1()))
  let t2748 = @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("psi(0) == real_of_num(0)"), fn(x2745 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2745
    @meson.meson_tac(@list.List([th, psi_mono(), @arith.le_0()]))
  }), t2747)
  psi_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(0) <= psi(n)"), t2748))
}

///|
let psi_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_POS")

///|
/// `PSI_POS`
pub fn psi_pos() -> @kernel.Thm {
  psi_pos_c.get()
}

///|
/// PSI_EXPANSION_CUTOFF
fn step_67() -> Unit raise {
  let t2765 = @tactics.match_mp_tac(@arith.div_mono2())
  let t2764 = @tactics.match_mp_tac(psi_mono())
  let t2763 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (a : Real) + -(b : Real)) == (b <= a)"))]))
  let t2762 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @realax.real_mul_lid(), @calc_int.real_mul_lneg(), @analysis.real_neg_neg()]))
  let t2761 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even_add(), @arith.even_mult(), @calc_num.arith_even(), @arith.even()]))
  let t2758 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(s1 : Real) <= (s1' : Real) && (s2' : Real) <= (s2 : Real) → real_of_num(0) <= (a : Real) + (b : Real) && real_of_num(0) <= -(c : Real) + -(d : Real) → s1 <= s1' + a + b && s2' + c + d <= s2")))
  let t2760 = @tactics.first_assum(fn(x2759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t2758(x2759))
  })
  let t2756 = @int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) + 1 == SUC(SUC(n + 1))"))
  let t2757 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * SUC((n : Num)) == SUC(SUC(2 * n))")), t2756, @analysis.sum()]))
  let t2755 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @analysis.real_le_refl()]))
  let t2754 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2753 = @simp.simp_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t2752 = @simp.gen_rewrite_tac(fn(x2749 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2750 = @equal.binder_conv(x2749)
    fn(x2751 : @kernel.Term) -> @kernel.Thm raise {
      s2750(x2751)
    }
  }, @list.List([@theorems.swap_forall_thm()]))
  let t2766 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.simp_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm()]))), t2752), t2753), t2754), @nums.induct_tac), t2755), t2757), t2760), t2761), t2762), t2763), @tactics.conj_tac), t2764), t2765), @int.arith_tac)
  psi_expansion_cutoff_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ p : Num, m <= p → sum((1, 2 * m), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d))) <= sum((1, 2 * p), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d))) && sum((1, 2 * p + 1), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d))) <= sum((1, 2 * m + 1), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d)))"), t2766))
}

///|
let psi_expansion_cutoff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_EXPANSION_CUTOFF")

///|
/// `PSI_EXPANSION_CUTOFF`
pub fn psi_expansion_cutoff() -> @kernel.Thm {
  psi_expansion_cutoff_c.get()
}

///|
/// FACT_PSI_BOUND_ODD
fn step_68() -> Unit raise {
  let t2831 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @realax.real_mul_lid(), psi_pos()]))
  let t2830 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even(), @arith.even_add(), @arith.even_mult(), @calc_num.arith_even()]))
  let t2829 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.add_clauses(), @analysis.sum(), @real.real_le_addr()]))
  let t2828 = @simp.rewrite_tac(@list.List([@arith.add1(), @arith.mult_ac(), @analysis.real_le_refl()]))
  let t2827 = @tactics.disch_then(@tactics.disj_cases_then(fn(x2824 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2825 = @tactics.subst_all_tac(x2824)
    fn(x2826 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2825(x2826)
    }
  }))
  let t2823 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((r : Num) < 2) == (r == 0 || r == 1)"))]))
  let t2822 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2806 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x2806
    @simp.gen_rewrite_tac(fn(x2818 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2814 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2808 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2809 = @equal.land_conv(x2808)
          fn(x2810 : @kernel.Term) -> @kernel.Thm raise {
            s2809(x2810)
          }
        })((fn(x2811 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2812 = @equal.land_conv(x2811)
          fn(x2813 : @kernel.Term) -> @kernel.Thm raise {
            s2812(x2813)
          }
        })(x2814))
      })((fn(x2815 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2816 = @equal.rand_conv(x2815)
        fn(x2817 : @kernel.Term) -> @kernel.Thm raise {
          s2816(x2817)
        }
      })(x2818))
    }, @list.List([th_1]))
  }, fn(x2819 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2820 = @tactics.mp_tac(x2819)
    fn(x2821 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2820(x2821)
    }
  }))
  let t2804 = @term_syntax.parse_term("(r : Num) == MOD((n : Num), 2)")
  let t2805 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(q : Num) == DIV((n : Num), 2)"), t2804]))
  let t2803 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t2801 = @term_syntax.parse_term("2")
  let t2802 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t2801]), @arith.division()))
  let t2799 = @tactics.pop_assum(fn(x2796 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2797 = @tactics.mp_tac(x2796)
    fn(x2798 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2797(x2798)
    }
  })
  let t2795 = @simp.simp_tac(@list.List([@arith.le_rdiv_eq(), @calc_num.arith_eq()]))
  let t2800 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= DIV((n : Num), 2)"), fn(x2793 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2793
    @simp.simp_tac(@list.List([th, @arith.add1(), psi_expansion_cutoff()]))
  }), t2795), t2799), @int.arith_tac)])
  let t2792 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, SUC(2 * DIV((n : Num), 2))), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d)))"))
  let t2791 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2790 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x2787 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2788 = @tactics.subst_all_tac(x2787)
    fn(x2789 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2788(x2789)
    }
  }))
  let t2784 = @simp.gen_rewrite_rule(fn(x2783 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2783
  }, @list.List([@arith.odd_exists()]))
  let t2786 = @tactics.first_x_assum(fn(x2785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2780 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2781 = @tactics.mp_tac(x2780)
      fn(x2782 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2781(x2782)
      }
    })(t2784(x2785))
  })
  let t2777 = @simp.rewrite_tac(psi_list(0L).prepend(@transc.ln_1()))
  let t2778 = @list.List([@meson.asm_meson_tac(@list.List([@arith.div_eq_0(), @int.arith_rule(@term_syntax.parse_term("1 + (n : Num) <= (r : Num) → n < r && !(r == 0)"))])), t2777])
  let t2776 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((n : Num), (r : Num)) == 0"), fn(x2773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2774 = @tactics.subst1_tac(x2773)
    fn(x2775 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2774(x2775)
    }
  })
  let t2772 = @simp.rewrite_tac(@list.List([@realarith.real_entire()]))
  let t2771 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2770 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((k : Num) <= (n : Num)) → n <= k"))]))
  let t2769 = @tactics.match_mp_tac(@analysis.sum_moreterms_eq())
  let t2779 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == (a : Real) → a <= b"))), t2769), t2770), t2771), @tactics.strip_tac), t2772), @tactics.disj2_tac), t2776), t2778)])
  let t2768 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) <= (n : Num)"))
  let t2767 = @simp.rewrite_tac(@list.List([fact_expand_psi()]))
  let t2832 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2767), t2768), t2779), t2786), t2790), t2791), t2792), @tactics.conj_tac), t2800), t2802), t2803), t2805), t2822), t2823), t2827), t2828), t2829), t2830), t2831)
  fact_psi_bound_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, ODD(k) → ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2)))) <= sum((1, k), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d)))"), t2832))
}

///|
let fact_psi_bound_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_PSI_BOUND_ODD")

///|
/// `FACT_PSI_BOUND_ODD`
pub fn fact_psi_bound_odd() -> @kernel.Thm {
  fact_psi_bound_odd_c.get()
}

///|
/// FACT_PSI_BOUND_EVEN
fn step_69() -> Unit raise {
  let t2897 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @realax.real_mul_lid(), psi_pos()]))
  let t2896 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even(), @arith.even_add(), @arith.even_mult(), @calc_num.arith_even()]))
  let t2895 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.add_clauses(), @analysis.sum(), @real.real_le_addr()]))
  let t2894 = @simp.rewrite_tac(@list.List([@arith.add1(), @arith.mult_ac(), @arith.add_clauses(), @analysis.real_le_refl()]))
  let t2893 = @tactics.disch_then(@tactics.disj_cases_then(fn(x2890 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2891 = @tactics.subst_all_tac(x2890)
    fn(x2892 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2891(x2892)
    }
  }))
  let t2889 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((r : Num) < 2) == (r == 0 || r == 1)"))]))
  let t2888 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2872 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x2872
    @simp.gen_rewrite_tac(fn(x2884 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x2880 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x2874 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2875 = @equal.rand_conv(x2874)
          fn(x2876 : @kernel.Term) -> @kernel.Thm raise {
            s2875(x2876)
          }
        })((fn(x2877 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s2878 = @equal.land_conv(x2877)
          fn(x2879 : @kernel.Term) -> @kernel.Thm raise {
            s2878(x2879)
          }
        })(x2880))
      })((fn(x2881 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s2882 = @equal.rand_conv(x2881)
        fn(x2883 : @kernel.Term) -> @kernel.Thm raise {
          s2882(x2883)
        }
      })(x2884))
    }, @list.List([th_1]))
  }, fn(x2885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2886 = @tactics.mp_tac(x2885)
    fn(x2887 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2886(x2887)
    }
  }))
  let t2870 = @term_syntax.parse_term("(r : Num) == MOD((n : Num), 2)")
  let t2871 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(q : Num) == DIV((n : Num), 2)"), t2870]))
  let t2869 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t2867 = @term_syntax.parse_term("2")
  let t2868 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t2867]), @arith.division()))
  let t2865 = @tactics.pop_assum(fn(x2862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2863 = @tactics.mp_tac(x2862)
    fn(x2864 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2863(x2864)
    }
  })
  let t2861 = @simp.simp_tac(@list.List([@arith.le_rdiv_eq(), @calc_num.arith_eq()]))
  let t2866 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= DIV((n : Num), 2)"), fn(x2859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2859
    @simp.simp_tac(@list.List([th, @arith.add1(), psi_expansion_cutoff()]))
  }), t2861), t2865), @int.arith_tac), @tactics.all_tac])
  let t2858 = @tactics.exists_tac(@term_syntax.parse_term("sum((1, 2 * DIV((n : Num), 2)), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d)))"))
  let t2857 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2856 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(fn(x2853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2854 = @tactics.subst_all_tac(x2853)
    fn(x2855 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2854(x2855)
    }
  }))
  let t2850 = @simp.gen_rewrite_rule(fn(x2849 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x2849
  }, @list.List([@arith.even_exists()]))
  let t2852 = @tactics.first_x_assum(fn(x2851 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2846 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2847 = @tactics.mp_tac(x2846)
      fn(x2848 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2847(x2848)
      }
    })(t2850(x2851))
  })
  let t2843 = @simp.rewrite_tac(psi_list(0L).prepend(@transc.ln_1()))
  let t2844 = @list.List([@meson.asm_meson_tac(@list.List([@arith.div_eq_0(), @int.arith_rule(@term_syntax.parse_term("1 + (n : Num) <= (r : Num) → n < r && !(r == 0)"))])), t2843])
  let t2842 = @tactics.subgoal_then(@term_syntax.parse_term("DIV((n : Num), (r : Num)) == 0"), fn(x2839 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2840 = @tactics.subst1_tac(x2839)
    fn(x2841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2840(x2841)
    }
  })
  let t2838 = @simp.rewrite_tac(@list.List([@realarith.real_entire()]))
  let t2837 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t2836 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((k : Num) <= (n : Num)) → n <= k"))]))
  let t2835 = @tactics.match_mp_tac(@analysis.sum_moreterms_eq())
  let t2845 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b"))), t2835), t2836), t2837), @tactics.strip_tac), t2838), @tactics.disj2_tac), t2842), t2844)])
  let t2834 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) <= (n : Num)"))
  let t2833 = @simp.rewrite_tac(@list.List([fact_expand_psi()]))
  let t2898 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2833), t2834), t2845), t2852), t2856), t2857), t2858), @tactics.conj_tac), t2866), t2868), t2869), t2871), t2888), t2889), t2893), t2894), t2895), t2896), t2897)
  fact_psi_bound_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, EVEN(k) → sum((1, k), (d : Num) => pow(-real_of_num(1), d + 1) * psi(DIV(n, d))) <= ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2))))"), t2898))
}

///|
let fact_psi_bound_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_PSI_BOUND_EVEN")

///|
/// `FACT_PSI_BOUND_EVEN`
pub fn fact_psi_bound_even() -> @kernel.Thm {
  fact_psi_bound_even_c.get()
}

///|
/// FACT_PSI_BOUND_2_3
fn step_70() -> Unit raise {
  let t2905 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @calc_num.arith(), @real.real_pow_one(), @realax.real_mul_lid()]))
  let t2904 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @realax.real_add_lid(), @arith.div_1()]))
  let t2903 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t2902 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t2900 = @term_syntax.parse_term("3")
  let t2901 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t2900]), fact_psi_bound_odd()))
  let t2899 = @term_syntax.parse_term("2")
  let t2906 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t2899]), fact_psi_bound_even()))), t2901), t2902), t2903), t2904), t2905), @calc_rat.real_arith_tac)
  fact_psi_bound_2_3_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, psi(n) - psi(DIV(n, 2)) <= ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2)))) && ln(real_of_num(FACT(n))) - real_of_num(2) * ln(real_of_num(FACT(DIV(n, 2)))) <= psi(n) - psi(DIV(n, 2)) + psi(DIV(n, 3))"), t2906))
}

///|
let fact_psi_bound_2_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FACT_PSI_BOUND_2_3")

///|
/// `FACT_PSI_BOUND_2_3`
pub fn fact_psi_bound_2_3() -> @kernel.Thm {
  fact_psi_bound_2_3_c.get()
}

///|
/// PSI_DOUBLE_LEMMA
fn step_71() -> Unit raise {
  let t2999 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2997 = @tactics.pop_assum(fn(x2994 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2995 = @tactics.mp_tac(x2994)
    fn(x2996 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2995(x2996)
    }
  })
  let t2993 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2998 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t2993), t2997), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2990 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x : Real) → inv(real_of_num(1) + x) <= inv(real_of_num(1) + a) && inv(real_of_num(1) + a) <= (b : Real) → inv(real_of_num(1) + x) <= b")))
  let t2992 = @tactics.first_assum(fn(x2991 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t2990(x2991))
  })
  let t2989 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2988 = @simp.rewrite_tac(@list.List([@analysis.real_sub_le()]))
  let t2987 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2986 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x2983 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x2983
    let t2985 = @tactics.mp_tac(th_1)
    @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t2985)
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2982 = @simp.rewrite_tac(@list.List([]))
  let t2980 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t2979 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t2978 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t2981 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t2978), t2979), t2980), @tactics.all_tac])
  let t2973 = @simp.gen_rewrite_tac(fn(x2972 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2966 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2967 = @equal.land_conv(x2966)
      fn(x2968 : @kernel.Term) -> @kernel.Thm raise {
        s2967(x2968)
      }
    })((fn(x2969 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2970 = @equal.top_depth_conv(x2969)
      fn(x2971 : @kernel.Term) -> @kernel.Thm raise {
        s2970(x2971)
      }
    })(x2972))
  }, @list.List([@analysis.real_mul_lzero(), @realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_rid(), @realax.real_mul_lid()]))
  let t2962 = @tactics.match_mp_tac(overpower_lemma())
  let t2961 = @tactics.pop_assum_list(fn(x2960 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t2958 = @term_syntax.parse_term("(x : Real)")
  let t2959 = @tactics.spec_tac(@term_syntax.parse_term("(x : Real)"), t2958)
  let t2957 = @tactics.conv_tac(@equal.thenc(@equal.land_conv(@calc_num.num_reduce_conv), @calc_rat.real_rat_reduce_conv))
  let t2956 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == real_of_num((n : Num)) - real_of_num(1)"))
  let t2953 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (n : Real) → a - real_of_num(1) <= n - real_of_num(1)")))
  let t2955 = @tactics.disch_then(fn(x2954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2950 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2951 = @tactics.mp_tac(x2950)
      fn(x2952 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2951(x2952)
      }
    })(t2953(x2954))
  })
  let t2949 = @simp.gen_rewrite_tac(fn(x2946 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2947 = @equal.land_conv(x2946)
    fn(x2948 : @kernel.Term) -> @kernel.Thm raise {
      s2947(x2948)
    }
  }, @list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t2943 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(n : Num) >= (b : Num) → b <= n")))
  let t2945 = @tactics.first_x_assum(fn(x2944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2941 = @tactics.mp_tac(x2940)
      fn(x2942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2941(x2942)
      }
    })(t2943(x2944))
  })
  let t2939 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num((n : Num)) == real_of_num(1) + (real_of_num(n) - real_of_num(1))")))
  let t2937 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t2936 = @tactics.conv_tac(@equal.rand_conv(ln_n2_conv))
  let t2935 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2934 = @simp.simp_tac(@list.List([@analysis.real_le_sub_ladd()]))
  let t2933 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t2938 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), t2933), t2934), t2935), t2936), t2937)])
  let t2932 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num)) * (real_of_num(1) / real_of_num(38))"))
  let t2931 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2929 = @equal.gsym(@realax.real_add_ldistrib())
  let t2930 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@analysis.real_sub_ldistrib()), t2929]))
  let t2928 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) >= 1200 → !(n == 0)"))]))
  let t2927 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(ltm : Real) <= (nl2 : Real) - (a : Real) → abs((lf : Real) - nl2) <= ltm → a <= lf")))
  let t2926 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), ln_fact_diff_bounds()))
  let t2922 = @simp.rewrite_tac(@list.List([@analysis.real_le_refl()]))
  let t2921 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2920 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t2923 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()])), t2920), t2921), t2922)
  let t2918 = @term_syntax.parse_term("3")
  let t2919 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t2918]), @arith.division()))
  let t2917 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_le()]))
  let t2916 = @simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t2915 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2924 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), t2915), t2916), t2917), t2919), @int.arith_tac), t2923])
  let t2914 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) / real_of_num(2) * (real_of_num((n : Num)) / real_of_num(3))"))
  let t2913 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2912 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t2911 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("DIV((n : Num), 3)"), psi_ubound_3_2()))
  let t2925 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_le_ladd()])), t2911), t2912), t2913), t2914), @tactics.conj_tac), t2924), @tactics.all_tac])
  let t2910 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num)) / real_of_num(6) + real_of_num(n) / real_of_num(2)"))
  let t2909 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t2908 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (p3 : Real) <= (a : Real) → (u : Real) <= (v : Real) && a <= (p : Real) - (p2 : Real) + p3 → b <= p - p2")))
  let t2907 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), fact_psi_bound_2_3()))
  let t3000 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2907), t2908), t2909), t2910), @tactics.conj_tac), t2925), t2926), t2927), t2928), t2930), t2931), t2932), @tactics.conj_tac), t2938), t2939), t2945), t2949), t2955), t2956), t2957), t2959), t2961), t2962), fn(x2965 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2963 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x2963
      let th = @transc.diff_conv(@equal.lhand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(@kernel.rand(@basics.body(@kernel.rand(w))))))))))
      @tactics.mp_tac(th)
    })(x2965)(x2965)
  }), t2973), fn(x2977 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2974 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_1, w_1) = x2974
      let t2976 = @kernel.rand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(w_1))))))
      let tm = @kernel.mk_abs(@term_syntax.parse_term("(x : Real)"), t2976)
      @tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(tm))
    })(x2977)(x2977)
  }), @tactics.conj_tac), t2981), t2982), @tactics.conj_tac), t2986), t2987), @tactics.disch_tac), t2988), t2989), t2992), @tactics.conj_tac), t2998), t2999)
  psi_double_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n >= 1200 → real_of_num(n) / real_of_num(6) <= psi(n) - psi(DIV(n, 2))"), t3000))
}

///|
let psi_double_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSI_DOUBLE_LEMMA")

///|
/// `PSI_DOUBLE_LEMMA`
pub fn psi_double_lemma() -> @kernel.Thm {
  psi_double_lemma_c.get()
}

///|
/// THETA_DOUBLE_LEMMA
fn step_72() -> Unit raise {
  let t3041 = @tactics.pop_assum(fn(x3038 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3039 = @tactics.mp_tac(x3038)
    fn(x3040 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3039(x3040)
    }
  })
  let t3042 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.lt_mult_rcancel()])), t3041), @int.arith_tac)
  let t3043 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_2()), isqrt_works(), @arith.le_mult_lcancel()])), t3042])
  let t3037 = @tactics.exists_tac(@term_syntax.parse_term("324 * (n : Num)"))
  let t3036 = @tactics.match_mp_tac(@arith.let_trans())
  let t3035 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("324 * ((i : Num) * i) < (a : Num) → i * 18 * (i * 18) < a")))
  let t3034 = @simp.rewrite_tac(@list.List([@arith.exp(), @arith.exp_1()]))
  let t3033 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@arith.exp_mono_lt(), @nums.not_suc()]))])
  let t3032 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(ISQRT((n : Num)) * 18, SUC(1)) < EXP(n, SUC(1))"), fn(x3029 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3030 = @tactics.mp_tac(x3029)
    fn(x3031 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3030(x3031)
    }
  })
  let t3028 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @real.real_of_num_lt()]))
  let t3027 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_lt_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3026 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t3025 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3024 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3023 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_lt_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3022 = @simp.gen_rewrite_tac(fn(x3019 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3020 = @equal.land_conv(x3019)
    fn(x3021 : @kernel.Term) -> @kernel.Thm raise {
      s3020(x3021)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t3018 = @simp.rewrite_tac(@list.List([psi_ubound_3_2()]))
  let t3017 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) / real_of_num(2) * real_of_num(ISQRT((n : Num)))"))
  let t3016 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t3015 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3014 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_lt_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3013 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3012 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * psi(ISQRT((n : Num))) < real_of_num(n) / real_of_num(6)"), fn(x3010 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3010
    @tactics.then_tac(@tactics.mp_tac(th), @calc_rat.real_arith_tac)
  })
  let t3009 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("ISQRT(DIV((n : Num), 2))"), psi_pos()))
  let t3006 = @drule.match_mp(psi_double_lemma())
  let t3008 = @tactics.first_assum(fn(x3007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3003 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3004 = @tactics.mp_tac(x3003)
      fn(x3005 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3004(x3005)
      }
    })(t3006(x3007))
  })
  let t3002 = @tactics.mp_tac(@bool.conjunct1(@bool.spec(@term_syntax.parse_term("DIV((n : Num), 2)"), psi_theta())))
  let t3001 = @tactics.mp_tac(@bool.conjunct2(@bool.spec(@term_syntax.parse_term("(n : Num)"), psi_theta())))
  let t3044 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3001), t3002), t3008), t3009), t3012), t3013), t3014), t3015), t3016), t3017), t3018), t3022), t3023), t3024), t3025), t3026), t3027), t3028), t3032), t3033), t3034), t3035), t3036), t3037), @tactics.conj_tac), t3043)
  theta_double_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n >= 1200 → theta(DIV(n, 2)) < theta(n)"), t3044))
}

///|
let theta_double_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("THETA_DOUBLE_LEMMA")

///|
/// `THETA_DOUBLE_LEMMA`
pub fn theta_double_lemma() -> @kernel.Thm {
  theta_double_lemma_c.get()
}

///|
/// BIG_BERTRAND
fn step_73() -> Unit raise {
  let t3066 = @simp.rewrite_tac(@list.List([@arith.mult_2()]))
  let t3065 = @simp.rewrite_tac(@list.List([@analysis.sum_split()]))
  let t3064 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t3063 = @simp.rewrite_tac(@list.List([theta()]))
  let t3062 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (a : Real) == (c : Real) → a == real_of_num(0) → !(b < c)")))
  let t3060 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 <= (r : Num) && r < n + (n + 1) → n <= r && r <= 2 * n"))]))
  let t3059 = @tactics.match_mp_tac(@analysis.sum_eq())
  let t3058 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@analysis.sum_0()]))])
  let t3057 = @tactics.exists_tac(@term_syntax.parse_term("sum(((n : Num) + 1, n), (r : Num) => real_of_num(0))"))
  let t3061 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t3057), @tactics.conj_tac), t3058), t3059), t3060), @tactics.all_tac])
  let t3056 = @tactics.subgoal_then(@term_syntax.parse_term("sum(((n : Num) + 1, n), (p : Num) => if prime(p) { ln(real_of_num(p)) } else { real_of_num(0) }) == real_of_num(0)"), fn(x3053 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3054 = @tactics.mp_tac(x3053)
    fn(x3055 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3054(x3055)
    }
  })
  let t3052 = @simp.rewrite_tac(@list.List([@class.not_exists_thm(), @class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool) && (c : Bool)) == (b && c → !a)"))]))
  let t3051 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t3050 = @simp.simp_tac(@list.List([@arith.div_mult(), @calc_num.arith_eq()]))
  let t3049 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x3046 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3047 = @tactics.mp_tac(x3046)
    fn(x3048 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3047(x3048)
    }
  }), @int.arith_tac), @tactics.all_tac])
  let t3045 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("2 * (n : Num)"), theta_double_lemma()))
  let t3067 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3045), @tactics.ants_tac), t3049), t3050), t3051), t3052), @tactics.disch_tac), t3056), t3061), t3062), t3063), t3064), t3065), t3066)
  big_bertrand_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n >= 2400 → (∃ p : Num, prime(p) && n <= p && p <= 2 * n)"), t3067))
}

///|
let big_bertrand_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BIG_BERTRAND")

///|
/// `BIG_BERTRAND`
pub fn big_bertrand() -> @kernel.Thm {
  big_bertrand_c.get()
}

///|
/// LANDAU_TRICK
fn step_74() -> Unit raise {
  let lemma = @class.taut(@term_syntax.parse_term("((p : Bool) && (b1 : Bool) → (a1 : Bool)) && (!b1 → (a2 : Bool)) → p → b1 && a1 || a2"))
  let t3069 = @tactics.repeat_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(lemma), @tactics.conj_tac), @list.List([@int.arith_tac, @tactics.all_tac])))
  let t3068 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.disj_assoc())]))
  let t3070 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (a → c || !b)"))]))), t3068), t3069), @int.arith_tac)
  landau_trick_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 0 < n && n < 2400 → n <= 2 && 2 <= 2 * n || n <= 3 && 3 <= 2 * n || n <= 5 && 5 <= 2 * n || n <= 7 && 7 <= 2 * n || n <= 13 && 13 <= 2 * n || n <= 23 && 23 <= 2 * n || n <= 43 && 43 <= 2 * n || n <= 83 && 83 <= 2 * n || n <= 163 && 163 <= 2 * n || n <= 317 && 317 <= 2 * n || n <= 631 && 631 <= 2 * n || n <= 1259 && 1259 <= 2 * n || n <= 2503 && 2503 <= 2 * n"), t3070))
}

///|
let landau_trick_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LANDAU_TRICK")

///|
/// `LANDAU_TRICK`
pub fn landau_trick() -> @kernel.Thm {
  landau_trick_c.get()
}

///|
/// BERTRAND
fn step_75() -> Unit raise {
  let t3076 = @term_syntax.parse_term("prime")
  let t3080 = @meson.asm_meson_tac(@lib.map(fn(x3079 : Int64) -> @kernel.Thm raise {
    (fn(x3078 : @kernel.Term) -> @kernel.Thm raise {
      @pocklington.prime_conv(((x3077 : @kernel.Term) => @lib.curry(fn(x3075 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        @kernel.mk_comb(x3075.0, x3075.1)
      }, t3076, x3077))(x3078))
    })(@nums.mk_small_numeral(x3079))
  }, @list.List([2L, 3L, 5L, 7L, 13L, 23L, 43L, 83L, 163L, 317L, 631L, 1259L, 2503L])))
  let t3074 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(0 < (n : Num)) == !(n == 0)"))]))
  let t3073 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), landau_trick()))
  let t3072 = @simp.asm_simp_tac(@list.List([big_bertrand()]))
  let t3071 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) >= 2400 || n < 2400")))
  let t3081 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3071), t3072), t3073), t3074), @tactics.strip_tac), t3080)
  bertrand_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → (∃ p : Num, prime(p) && n <= p && p <= 2 * n)"), t3081))
}

///|
let bertrand_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BERTRAND")

///|
/// `BERTRAND`
pub fn bertrand() -> @kernel.Thm {
  bertrand_c.get()
}

///|
/// pii
fn step_76() -> Unit raise {
  pii_c.set(@pair.new_definition(@term_syntax.parse_term("(pii : (Num) -> Real)((n : Num)) == sum((1, n), (p : Num) => if prime(p) { real_of_num(1) } else { real_of_num(0) })")))
}

///|
let pii_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pii")

///|
/// `pii`
pub fn pii() -> @kernel.Thm {
  pii_c.get()
}

///|
/// PII_LIST
fn step_77() -> Unit raise {
  let t3082 = @simp.rewrite_tac(@list.List([pii(), @analysis.sum()]))
  let pii_0 = @tactics.prove(@term_syntax.parse_term("pii(0) == real_of_num(0)"), t3082)
  let t3083 = @simp.rewrite_tac(@list.List([@arith.add_ac()]))
  let t3084 = @tactics.then_tac(@simp.rewrite_tac(@list.List([pii(), @analysis.sum(), @arith.add1()])), t3083)
  let pii_suc = @tactics.prove(@term_syntax.parse_term("pii(SUC((n : Num))) == pii(n) + (if prime(SUC(n)) { real_of_num(1) } else { real_of_num(0) })"), t3084)
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let t3088 = @simp.gen_rewrite_conv(fn(x3085 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3086 = @equal.top_depth_conv(x3085)
    fn(x3087 : @kernel.Term) -> @kernel.Thm raise {
      s3086(x3087)
    }
  }, @list.List([@class.cond_clauses()]))
  let simper_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.thenc(@equal.thenc(@calc_num.num_reduce_conv, @equal.once_depth_conv(@pocklington.prime_conv)), t3088), @calc_rat.real_rat_reduce_conv)
  fn pii_list_1(x3089 : Int64) -> @list.List[@kernel.Thm] raise {
    let n = x3089
    if (n == 0L) {
      @list.List([pii_0])
    } else {
      let ths = pii_list_1((n - 1L))
      let th1 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral((n - 1L)), n_tm)]), pii_suc)
      let th2 = @simp.gen_rewrite_rule(fn(x3096 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x3090 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s3091 = @equal.rand_conv(x3090)
          fn(x3092 : @kernel.Term) -> @kernel.Thm raise {
            s3091(x3092)
          }
        })((fn(x3093 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s3094 = @equal.land_conv(x3093)
          fn(x3095 : @kernel.Term) -> @kernel.Thm raise {
            s3094(x3095)
          }
        })(x3096))
      }, @list.List([@lib.hd(ths)]))(th1)
      ths.prepend(@equal.conv_rule(simper_conv, th2))
    }
  }
  pii_list_c.set(pii_list_1)
}

///|
let pii_list_c : @lib.Cell[(Int64) -> @list.List[@kernel.Thm] raise] = @lib.Cell::new("PII_LIST")

///|
/// `PII_LIST`
pub fn pii_list(x : Int64) -> @list.List[@kernel.Thm] raise {
  (pii_list_c.get())(x)
}

///|
/// PRIMES_FINITE
fn step_78() -> Unit raise {
  let t3099 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()]))
  let t3098 = @simp.rewrite_tac(@list.List([@sets.finite_numseg_lt()]))
  let t3097 = @tactics.exists_tac(@term_syntax.parse_term("{(p : Num) | p < SUC((n : Num))}"))
  let t3100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.finite_subset())), t3097), t3098), t3099), @int.arith_tac)
  primes_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, FINITE({(p : Num) | p <= n && prime(p)})"), t3100))
}

///|
let primes_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PRIMES_FINITE")

///|
/// `PRIMES_FINITE`
pub fn primes_finite() -> @kernel.Thm {
  primes_finite_c.get()
}

///|
/// PII
fn step_79() -> Unit raise {
  let t3117 = @simp.rewrite_tac(@list.List([@real.real_of_num_suc()]))
  let t3116 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)"))]))
  let t3118 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))), t3116), t3117])
  let t3115 = @simp.simp_tac(@list.List([@sets.card_clauses(), primes_finite()]))
  let t3114 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_add_rid()]))
  let t3113 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 + (n : Num) == SUC(n)"))]))
  let t3112 = @simp.rewrite_tac(@list.List([@equal.gsym(pii())]))
  let t3111 = @simp.rewrite_tac(@list.List([pii(), @analysis.sum()]))
  let t3109 = @meson.asm_meson_tac(@list.List([@arith.le()]))
  let t3110 = @list.List([@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@sets.extension(), @sets.in_insert(), @sets.in_elim_thm()]))), t3109), @tactics.all_tac])
  let t3108 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Num) | p <= SUC((n : Num)) && prime(p)} == (if prime(SUC(n)) { INSERT(SUC(n), {(p : Num) | p <= n && prime(p)}) } else { {(p : Num) | p <= n && prime(p)} })"), fn(x3105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3106 = @tactics.subst1_tac(x3105)
    fn(x3107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3106(x3107)
    }
  })
  let t3104 = @meson.meson_tac(@list.List([@arith.le(), @prime.prime_0(), @sets.not_in_empty()]))
  let t3103 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t3119 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("{(p : Num) | p <= 0 && prime(p)} == {}"), fn(x3101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3101
    @simp.rewrite_tac((pii_list(0L).prepend(@sets.card_clauses())).prepend(th))
  }), t3103), t3104), @tactics.all_tac])), t3108), t3110), t3111), t3112), t3113), @class.cond_cases_tac), t3114), t3115), @class.cond_cases_tac), t3118)
  pii_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, pii(n) == real_of_num(CARD({(p : Num) | p <= n && prime(p)}))"), t3119))
}

///|
let pii_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII")

///|
/// `PII`
pub fn pii_v1() -> @kernel.Thm {
  pii_v1_c.get()
}

///|
/// PII_LBOUND
fn step_80() -> Unit raise {
  let t3156 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) < (n : Num) + 1"))
  let t3155 = @tactics.undisch_tac(@term_syntax.parse_term("1 <= (r : Num)"))
  let t3154 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t3153 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((r : Num)) && real_of_num(r) <= real_of_num((n : Num))"), fn(x3151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3151
    @meson.meson_tac(@list.List([th, @transc.ln_mono_le(), @analysis.real_lte_trans()]))
  })
  let t3150 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @analysis.real_mul_rid(), @analysis.real_le_refl()]))
  let t3149 = @simp.rewrite_tac(@list.List([]))
  let t3148 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t3147 = @tactics.match_mp_tac(@analysis.sum_le())
  let t3146 = @simp.rewrite_tac(@list.List([theta(), pii(), @equal.gsym(@analysis.sum_cmul())]))
  let t3145 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (y : Real) → (a : Real) <= x → a <= y")))
  let t3142 = @drule.match_mp(theta_lbound_1_2())
  let t3144 = @tactics.first_assum(fn(x3143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3140 = @tactics.mp_tac(x3139)
      fn(x3141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3140(x3141)
      }
    })(t3142(x3143))
  })
  let t3136 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t3137 = @tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv)), t3136)
  let t3135 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t3138 = @list.List([@tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv)), t3135), t3137, @tactics.all_tac])
  let t3134 = @simp.asm_rewrite_tac(pii_list(4L))
  let t3130 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("3 <= (n : Num) → n == 3 || n == 4 || 5 <= n")))
  let t3131 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x3127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3128 = @tactics.assume_tac(x3127)
    fn(x3129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3128(x3129)
    }
  })
  let t3133 = @tactics.first_x_assum(fn(x3132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t3131(t3130(x3132))
  })
  let t3126 = @simp.gen_rewrite_tac(fn(x3123 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3124 = @equal.rand_conv(x3123)
    fn(x3125 : @kernel.Term) -> @kernel.Thm raise {
      s3124(x3125)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t3121 = @int.arith_rule(@term_syntax.parse_term("3 <= (n : Num) → 1 < n"))
  let t3122 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_le_ldiv_eq(), @transc.ln_pos_lt(), @real.real_of_num_lt(), t3121]))
  let t3120 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()]))
  let t3157 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3120), t3122), t3126), t3133), t3134), t3138), t3144), t3145), t3146), t3147), t3148), @tactics.strip_tac), t3149), @class.cond_cases_tac), t3150), t3153), t3154), t3155), t3156), @int.arith_tac)
  pii_lbound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 3 <= n → real_of_num(1) / real_of_num(2) * (real_of_num(n) / ln(real_of_num(n))) <= pii(n)"), t3157))
}

///|
let pii_lbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_LBOUND")

///|
/// `PII_LBOUND`
pub fn pii_lbound() -> @kernel.Thm {
  pii_lbound_c.get()
}

///|
/// PII_UBOUND_CASES_50
fn step_81() -> Unit raise {
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.conv_tac(@equal.thenc(@equal.once_depth_conv(ln_n2_conv), @calc_real.realcalc_rel_conv_v1))
  let t3163 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(tac, @tactics.no_tac), @tactics.all_tac])))
  let t3162 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3161 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3160 = @simp.rewrite_tac(pii_list(49L))
  let t3159 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3158 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3164 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_num.expand_cases_conv), t3158), t3159), t3160), t3161), t3162), t3163), tac)
  pii_ubound_cases_50_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, n < 50 → 3 <= n → ln(real_of_num(n)) * pii(n) <= real_of_num(5) * real_of_num(n)"), t3164))
}

///|
let pii_ubound_cases_50_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_UBOUND_CASES_50")

///|
/// `PII_UBOUND_CASES_50`
pub fn pii_ubound_cases_50() -> @kernel.Thm {
  pii_ubound_cases_50_c.get()
}

///|
/// THETA_POS
fn step_82() -> Unit raise {
  let t3168 = @simp.asm_simp_tac(@list.List([@arith.le_refl(), @transc.ln_pos(), @realax.real_of_num_le()]))
  let t3167 = @simp.rewrite_tac(@list.List([]))
  let t3166 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t3165 = @tactics.match_mp_tac(@analysis.sum_pos_gen())
  let t3169 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([theta()]))), t3165), t3166), @tactics.disch_tac), t3167), @class.cond_cases_tac), t3168)
  theta_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(0) <= theta(n)"), t3169))
}

///|
let theta_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("THETA_POS")

///|
/// `THETA_POS`
pub fn theta_pos() -> @kernel.Thm {
  theta_pos_c.get()
}

///|
/// PII_MONO
fn step_83() -> Unit raise {
  let t3175 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3174 = @simp.rewrite_tac(@list.List([]))
  let t3173 = @tactics.match_mp_tac(@analysis.sum_pos_gen())
  let t3172 = @simp.rewrite_tac(@list.List([@real.real_le_addr()]))
  let t3171 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3170 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_split())]))
  let t3176 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm(), pii()])), t3170), t3171), t3172), t3173), @tactics.gen_tac), t3174), @class.cond_cases_tac), t3175)
  pii_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → pii(m) <= pii(n)"), t3176))
}

///|
let pii_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_MONO")

///|
/// `PII_MONO`
pub fn pii_mono() -> @kernel.Thm {
  pii_mono_c.get()
}

///|
/// PII_POS
fn step_84() -> Unit raise {
  let t3179 = @simp.rewrite_tac(pii_list(0L).prepend(@transc.ln_1()))
  let t3180 = @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("pii(0) == real_of_num(0)"), fn(x3177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3177
    @meson.meson_tac(@list.List([th, pii_mono(), @arith.le_0()]))
  }), t3179)
  pii_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(0) <= pii(n)"), t3180))
}

///|
let pii_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_POS")

///|
/// `PII_POS`
pub fn pii_pos() -> @kernel.Thm {
  pii_pos_c.get()
}

///|
/// PII_CHANGE
fn step_85() -> Unit raise {
  let t3220 = @tactics.undisch_tac(@term_syntax.parse_term("!((m : Num) == 0)"))
  let t3219 = @tactics.undisch_tac(@term_syntax.parse_term("1 + (m : Num) <= (r : Num)"))
  let t3218 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t3217 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((m : Num)) && real_of_num(m) <= real_of_num((r : Num))"), fn(x3215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3215
    @meson.meson_tac(@list.List([th, @transc.ln_mono_le(), @analysis.real_lte_trans()]))
  })
  let t3214 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rzero(), @analysis.real_le_refl(), @analysis.real_mul_rid()]))
  let t3213 = @simp.rewrite_tac(@list.List([]))
  let t3212 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Num)"))
  let t3211 = @tactics.match_mp_tac(@analysis.sum_le())
  let t3210 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.sum_cmul())]))
  let t3209 = @simp.rewrite_tac(@list.List([pii(), theta(), @equal.gsym(@analysis.sum_split()), @real.real_add_sub()]))
  let t3208 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x3205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3206 = @tactics.subst1_tac(x3205)
    fn(x3207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3206(x3207)
    }
  }))
  let t3202 = @simp.gen_rewrite_rule(fn(x3201 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x3201
  }, @list.List([@arith.le_exists()]))
  let t3204 = @tactics.first_x_assum(fn(x3203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3199 = @tactics.mp_tac(x3198)
      fn(x3200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3199(x3200)
      }
    })(t3202(x3203))
  })
  let t3197 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (n : Real) - (m : Real) → real_of_num(0) <= m → a <= n")))
  let t3196 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), theta_pos()))
  let t3195 = @simp.rewrite_tac(@list.List([theta_ubound_3_2()]))
  let t3194 = @tactics.exists_tac(@term_syntax.parse_term("theta((n : Num))"))
  let t3193 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3191 = @tactics.undisch_tac(@term_syntax.parse_term("!((m : Num) <= (n : Num))"))
  let t3190 = @tactics.match_mp_tac(pii_mono())
  let t3189 = @simp.rewrite_tac(@list.List([@analysis.real_sub_le()]))
  let t3188 = @simp.asm_simp_tac(@list.List([@transc.ln_pos(), @realax.real_of_num_le(), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t3187 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t3186 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) * ((c : Real) - (b : Real)) → a * (b - c) <= real_of_num(0)")))
  let t3184 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3183 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t3185 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_mul()), t3183), t3184)])
  let t3182 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t3192 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t3182), @tactics.conj_tac), t3185), t3186), t3187), t3188), t3189), t3190), t3191), @int.arith_tac)])
  let t3181 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t3221 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3181), t3192), t3193), t3194), t3195), t3196), t3197), t3204), t3208), t3209), t3210), t3211), t3212), @tactics.strip_tac), t3213), @class.cond_cases_tac), t3214), t3217), t3218), t3219), t3220), @int.arith_tac)
  pii_change_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m == 0) → ln(real_of_num(m)) * (pii(n) - pii(m)) <= real_of_num(3) / real_of_num(2) * real_of_num(n)"), t3221))
}

///|
let pii_change_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_CHANGE")

///|
/// `PII_CHANGE`
pub fn pii_change() -> @kernel.Thm {
  pii_change_c.get()
}

///|
/// PII_ISQRT_INDUCT
fn step_86() -> Unit raise {
  let t3330 = @simp.simp_tac(@list.List([@transc.ln_pos(), @realarith.real_le_add(), @analysis.real_pos(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(7) <= (x : Real) → real_of_num(1) <= x"))]))
  let t3329 = @simp.rewrite_tac(@list.List([@analysis.real_sub_rzero()]))
  let t3328 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3327 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x3324
    let t3326 = @tactics.mp_tac(th_2)
    @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t3326)
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3323 = @simp.rewrite_tac(@list.List([]))
  let t3321 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t3320 = @tactics.conv_tac(@equal.once_depth_conv(ln_n2_conv))
  let t3319 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t3322 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t3319), t3320), t3321), @tactics.all_tac])
  let t3314 = @simp.simp_tac(@list.List([@realax.real_mul_linv(), @analysis.real_lt_imp_nz()]))
  let t3313 = @simp.gen_rewrite_tac(fn(x3312 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3306 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3307 = @equal.land_conv(x3306)
      fn(x3308 : @kernel.Term) -> @kernel.Thm raise {
        s3307(x3308)
      }
    })((fn(x3309 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3310 = @equal.top_depth_conv(x3309)
      fn(x3311 : @kernel.Term) -> @kernel.Thm raise {
        s3310(x3311)
      }
    })(x3312))
  }, @list.List([@analysis.real_mul_lzero(), @realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_rid(), @realax.real_mul_lid()]))
  let t3302 = @tactics.match_mp_tac(overpower_lemma())
  let t3300 = @term_syntax.parse_term("(x : Real)")
  let t3301 = @tactics.spec_tac(@term_syntax.parse_term("real_of_num(ISQRT((n : Num)))"), t3300)
  let t3298 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @arith.exp_mono_lt(), @nums.not_suc()]))
  let t3296 = @tactics.undisch_tac(@term_syntax.parse_term("50 <= (n : Num)"))
  let t3295 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3294 = @simp.rewrite_tac(@list.List([isqrt_works()]))
  let t3293 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t3297 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.let_trans()), t3293), t3294), t3295), t3296), @int.arith_tac), @tactics.all_tac])
  let t3292 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(7, 2) < EXP(ISQRT((n : Num)) + 1, 2)"), fn(x3289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3290 = @tactics.mp_tac(x3289)
    fn(x3291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3290(x3291)
    }
  })
  let t3299 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t3292), t3297), t3298), @int.arith_tac), @tactics.all_tac])
  let t3288 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(7) <= real_of_num(ISQRT((n : Num)))"), fn(x3285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3286 = @tactics.mp_tac(x3285)
    fn(x3287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3286(x3287)
    }
  })
  let t3283 = @int.arith_rule(@term_syntax.parse_term("(0 < (n : Num)) == !(n == 0)"))
  let t3284 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_le_ldiv_eq(), @real.real_of_num_lt(), t3283]))
  let t3282 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3281 = @simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3280 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t3279 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t3278 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3277 = @simp.asm_simp_tac(@list.List([@transc.ln_le(), @analysis.real_pos(), @real.real_le_inv_eq()]))
  let t3276 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(ISQRT((n : Num))))"))
  let t3275 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3274 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_of_num_eq(), @calc_num.arith(), @realax.real_mul_lid()]))
  let t3273 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_add_rdistrib()]))
  let t3270 = @int.arith_rule(@term_syntax.parse_term("(0 < (n : Num)) == !(n == 0)"))
  let t3271 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < x + real_of_num(1)"))
  let t3272 = @simp.asm_simp_tac(@list.List([@equal.gsym(@transc.ln_div()), t3271, @real.real_of_num_lt(), t3270]))
  let t3269 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (b : Real) <= b * ((d : Real) - real_of_num(1)) → a <= b * d")))
  let t3268 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3267 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3266 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3265 = @simp.gen_rewrite_tac(fn(x3262 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3263 = @equal.land_conv(x3262)
    fn(x3264 : @kernel.Term) -> @kernel.Thm raise {
      s3263(x3264)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t3261 = @simp.simp_tac(@list.List([@transc.ln_pow(), @analysis.real_pos(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < x + real_of_num(1)"))]))
  let t3259 = @tactics.undisch_tac(@term_syntax.parse_term("50 <= (n : Num)"))
  let t3258 = @simp.simp_tac(@list.List([isqrt_works(), @arith.lt_imp_le()]))
  let t3257 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add(), @calc_int.real_of_num_pow(), @realax.real_of_num_le(), @real.real_of_num_lt()]))
  let t3260 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) && real_of_num(n) <= pow(real_of_num(ISQRT(n)) + real_of_num(1), 2)"), fn(x3255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3255
    @meson.meson_tac(@list.List([th, @analysis.real_lte_trans(), @transc.ln_mono_le()]))
  }), t3257), t3258), t3259), @int.arith_tac), @tactics.all_tac])
  let t3254 = @tactics.exists_tac(@term_syntax.parse_term("ln(pow(real_of_num(ISQRT((n : Num))) + real_of_num(1), 2))"))
  let t3253 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3252 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3251 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t3250 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3249 = @simp.rewrite_tac(@list.List([pii_pos()]))
  let t3248 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t3247 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (p : Real) <= (ls : Real) * p → ls * (p - (ps : Real)) <= (an : Real) → a * p <= an + ls * ps")))
  let t3246 = @simp.asm_rewrite_tac(@list.List([]))
  let t3244 = @tactics.undisch_tac(@term_syntax.parse_term("50 <= (n : Num)"))
  let t3243 = @simp.simp_tac(@list.List([@calc_num.arith()]))
  let t3242 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.contrapos_thm())]))
  let t3245 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), isqrt_works())), t3242), t3243), @tactics.disch_tac), t3244), @int.arith_tac), @tactics.all_tac])
  let t3241 = @tactics.subgoal_then(@term_syntax.parse_term("!(ISQRT((n : Num)) == 0)"), fn(x3238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3239 = @tactics.assume_tac(x3238)
    fn(x3240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3239(x3240)
    }
  })
  let t3236 = @term_syntax.parse_term("(n : Num)")
  let t3237 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("ISQRT((n : Num))"), t3236]), pii_change()))
  let t3235 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t3234 = @simp.gen_rewrite_tac(fn(x3231 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3232 = @equal.land_conv(x3231)
    fn(x3233 : @kernel.Term) -> @kernel.Thm raise {
      s3232(x3233)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t3230 = @simp.gen_rewrite_tac(fn(x3227 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3228 = @equal.land_conv(x3227)
    fn(x3229 : @kernel.Term) -> @kernel.Thm raise {
      s3228(x3229)
    }
  }, @list.List([@realax.real_div()]))
  let t3226 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_ldiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3225 = @simp.gen_rewrite_tac(fn(x3222 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3223 = @equal.rand_conv(x3222)
    fn(x3224 : @kernel.Term) -> @kernel.Thm raise {
      s3223(x3224)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t3331 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3225), t3226), t3230), t3234), t3235), t3237), t3241), t3245), t3246), t3247), t3248), t3249), t3250), t3251), t3252), t3253), t3254), @tactics.conj_tac), t3260), t3261), t3265), t3266), t3267), t3268), t3269), t3272), t3273), t3274), t3275), t3276), t3277), t3278), t3279), t3280), t3281), t3282), t3284), t3288), t3299), t3301), t3302), fn(x3305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl, w) = x3303
      let th_1 = @transc.diff_conv(@equal.lhand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(@kernel.rand(@basics.body(@kernel.rand(w))))))))))
      @tactics.mp_tac(th_1)
    })(x3305)(x3305)
  }), t3313), t3314), fn(x3318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (asl_1, w_1) = x3315
      let t3317 = @kernel.rand(@kernel.rator(@kernel.rand(@basics.body(@kernel.rand(@equal.lhand(w_1))))))
      let tm = @kernel.mk_abs(@term_syntax.parse_term("(x : Real)"), t3317)
      @tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(tm))
    })(x3318)(x3318)
  }), @tactics.conj_tac), t3322), t3323), @tactics.conj_tac), t3327), t3328), t3329), t3330)
  pii_isqrt_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 50 <= n → ln(real_of_num(n)) * pii(n) <= real_of_num(9) / real_of_num(4) * (real_of_num(3) / real_of_num(2) * real_of_num(n) + ln(real_of_num(ISQRT(n))) * pii(ISQRT(n)))"), t3331))
}

///|
let pii_isqrt_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_ISQRT_INDUCT")

///|
/// `PII_ISQRT_INDUCT`
pub fn pii_isqrt_induct() -> @kernel.Thm {
  pii_isqrt_induct_c.get()
}

///|
/// PII_UBOUND_5
fn step_87() -> Unit raise {
  let t3412 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_2()), isqrt_works()]))
  let t3413 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.le_mult_lcancel()])), t3412])
  let t3411 = @tactics.exists_tac(@term_syntax.parse_term("ISQRT((n : Num)) * ISQRT(n)"))
  let t3410 = @tactics.match_mp_tac(@arith.le_trans())
  let t3409 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_le()]))
  let t3407 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3406 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t3408 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), t3406), t3407), @tactics.all_tac])
  let t3405 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(ISQRT((n : Num))) * real_of_num(7)"))
  let t3404 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3403 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3402 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t3401 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_le_ldiv_eq()), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t3400 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3399 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(i : Real) * ((a : Real) * (c : Real)) <= (n : Real) * ((d : Real) - a * (b : Real)) → a * (b * n + c * i) <= d * n")))
  let t3397 = @simp.asm_rewrite_tac(@list.List([@analysis.real_le_ladd()]))
  let t3396 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3398 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_lmul()), t3396), t3397), @tactics.all_tac])
  let t3395 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(9) / real_of_num(4) * (real_of_num(3) / real_of_num(2) * real_of_num((n : Num)) + real_of_num(5) * real_of_num(ISQRT(n)))"))
  let t3394 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t3393 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → (x : Real) <= a → x <= b")))
  let t3390 = @drule.match_mp(pii_isqrt_induct())
  let t3392 = @tactics.first_assum(fn(x3391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3388 = @tactics.mp_tac(x3387)
      fn(x3389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3388(x3389)
      }
    })(t3390(x3391))
  })
  let t3385 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @arith.exp_mono_lt(), @nums.not_suc()]))
  let t3383 = @tactics.undisch_tac(@term_syntax.parse_term("50 <= (n : Num)"))
  let t3382 = @simp.rewrite_tac(@list.List([@arith.lt_mult_rcancel()]))
  let t3381 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 * (n : Num) < (m : Num) → n < m")))
  let t3380 = @simp.rewrite_tac(@list.List([@arith.exp_2()]))
  let t3379 = @simp.rewrite_tac(@list.List([isqrt_works()]))
  let t3378 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t3384 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.let_trans()), t3378), t3379), t3380), t3381), t3382), t3383), @int.arith_tac), @tactics.all_tac])
  let t3386 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("EXP(ISQRT((n : Num)), 2) < EXP(n, 2)"), fn(x3375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3376 = @tactics.mp_tac(x3375)
    fn(x3377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3376(x3377)
    }
  }), t3384), t3385), @tactics.all_tac])
  let t3373 = @int.arith_rule(@term_syntax.parse_term("50 <= (n : Num) → 3 <= n"))
  let t3374 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("7 <= (n : Num) → 3 <= n")), t3373]))
  let t3371 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @arith.exp_mono_lt(), @nums.not_suc()]))
  let t3369 = @tactics.undisch_tac(@term_syntax.parse_term("50 <= (n : Num)"))
  let t3368 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3367 = @simp.rewrite_tac(@list.List([isqrt_works()]))
  let t3366 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t3370 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.let_trans()), t3366), t3367), t3368), t3369), @int.arith_tac), @tactics.all_tac])
  let t3365 = @tactics.subgoal_then(@term_syntax.parse_term("EXP(7, 2) < EXP(ISQRT((n : Num)) + 1, 2)"), fn(x3362 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3363 = @tactics.mp_tac(x3362)
    fn(x3364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3363(x3364)
    }
  })
  let t3372 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_le()])), t3365), t3370), t3371), @int.arith_tac), @tactics.all_tac])
  let t3361 = @tactics.subgoal_then(@term_syntax.parse_term("7 <= ISQRT((n : Num))"), fn(x3358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s3359 = @tactics.assume_tac(x3358)
    fn(x3360 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3359(x3360)
    }
  })
  let t3357 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.not_lt()])))
  let t3353 = @term_syntax.parse_term("ISQRT((n : Num))")
  let t3356 = @tactics.disch_then(fn(x3355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s3351 = @tactics.mp_tac(x3350)
      fn(x3352 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3351(x3352)
      }
    })(((x3354 : @kernel.Thm) => @bool.spec(t3353, x3354))(x3355))
  })
  let t3349 = @simp.asm_simp_tac(@list.List([pii_ubound_cases_50()]))
  let t3348 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < 50"))
  let t3347 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3346 = @tactics.match_mp_tac(@arith.num_wf())
  let t3345 = @simp.gen_rewrite_tac(fn(x3344 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x3340 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x3334 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s3335 = @equal.binder_conv(x3334)
        fn(x3336 : @kernel.Term) -> @kernel.Thm raise {
          s3335(x3336)
        }
      })((fn(x3337 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s3338 = @equal.rand_conv(x3337)
        fn(x3339 : @kernel.Term) -> @kernel.Thm raise {
          s3338(x3339)
        }
      })(x3340))
    })((fn(x3341 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s3342 = @equal.land_conv(x3341)
      fn(x3343 : @kernel.Term) -> @kernel.Thm raise {
        s3342(x3343)
      }
    })(x3344))
  }, @list.List([@realax.real_mul_sym()]))
  let t3332 = @int.arith_rule(@term_syntax.parse_term("3 <= (n : Num) → 1 < n"))
  let t3333 = @simp.simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_le_rdiv_eq(), @transc.ln_pos_lt(), @real.real_of_num_lt(), t3332]))
  let t3414 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc()])), t3333), t3345), t3346), t3347), t3348), t3349), t3356), t3357), t3361), t3372), t3374), @tactics.ants_tac), t3386), @tactics.disch_tac), t3392), t3393), t3394), t3395), @tactics.conj_tac), t3398), t3399), t3400), t3401), t3402), t3403), t3404), t3405), @tactics.conj_tac), t3408), t3409), t3410), t3411), @tactics.conj_tac), t3413)
  pii_ubound_5_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, 3 <= n → pii(n) <= real_of_num(5) * (real_of_num(n) / ln(real_of_num(n)))"), t3414))
}

///|
let pii_ubound_5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PII_UBOUND_5")

///|
/// `PII_UBOUND_5`
pub fn pii_ubound_5() -> @kernel.Thm {
  pii_ubound_5_c.get()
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
}
