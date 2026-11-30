// Translated from upstream Examples/machin.ml; edit this file directly.

///|
/// REAL_LE_1_POW2
fn step_1() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@calc_int.real_of_num_pow(), @realax.real_of_num_le(), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == (0 < n)")), @arith.exp_lt_0(), @calc_num.arith()]))
  real_le_1_pow2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(1) <= pow(real_of_num(2), n)"), t1))
}

///|
let real_le_1_pow2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_LE_1_POW2")

///|
/// `REAL_LE_1_POW2`
pub fn real_le_1_pow2() -> @kernel.Thm {
  real_le_1_pow2_c.get()
}

///|
/// REAL_LT_1_POW2
fn step_2() -> Unit raise {
  let t10 = @tactics.pop_assum(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s8 = @tactics.mp_tac(x7)
    fn(x9 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s8(x9)
    }
  })
  let t6 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t5 = @tactics.match_mp_tac(@real.real_pow_mono_lt())
  let t4 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("pow(real_of_num(2), 0)"))))
  let t3 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2 = @simp.asm_rewrite_tac(@list.List([]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))), t2), t3), t4), t5), t6), t10), @int.arith_tac)
  real_lt_1_pow2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (real_of_num(1) < pow(real_of_num(2), n)) == !(n == 0)"), t11))
}

///|
let real_lt_1_pow2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_LT_1_POW2")

///|
/// `REAL_LT_1_POW2`
pub fn real_lt_1_pow2() -> @kernel.Thm {
  real_lt_1_pow2_c.get()
}

///|
/// REAL_POW2_CLAUSES
fn step_3() -> Unit raise {
  let t19 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t18 = @simp.asm_simp_tac(@list.List([@real.real_le_inv2(), @real.real_pow_mono(), @real.real_pow_lt(), @real.real_of_num_lt(), @calc_num.arith(), @realax.real_of_num_le(), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t17 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), 1))"))
  let t16 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t15 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t14 = @simp.asm_rewrite_tac(@list.List([]))
  let t13 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t12 = @simp.simp_tac(@list.List([@real.real_le_inv_eq(), @real.real_lt_inv_eq(), @real.real_pow_lt(), @real.real_pow_le(), @realax.real_of_num_le(), @real.real_of_num_lt(), @calc_num.arith(), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (x : Real) <= real_of_num(1)) == (real_of_num(0) <= x)"))]))
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([real_le_1_pow2(), real_lt_1_pow2(), @analysis.real_sub_le(), @analysis.real_sub_lt(), @real.real_inv_le_1()])), t12), @tactics.gen_tac), t13), t14), t15), t16), t17), t18), t19)
  real_pow2_clauses_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, real_of_num(0) <= pow(real_of_num(2), n)) && (∀ n : Num, real_of_num(0) < pow(real_of_num(2), n)) && (∀ n : Num, real_of_num(0) <= inv(pow(real_of_num(2), n))) && (∀ n : Num, real_of_num(0) < inv(pow(real_of_num(2), n))) && (∀ n : Num, inv(pow(real_of_num(2), n)) <= real_of_num(1)) && (∀ n : Num, real_of_num(1) - inv(pow(real_of_num(2), n)) <= real_of_num(1)) && (∀ n : Num, real_of_num(1) <= pow(real_of_num(2), n)) && (∀ n : Num, (real_of_num(1) < pow(real_of_num(2), n)) == !(n == 0)) && (∀ n : Num, real_of_num(0) <= real_of_num(1) - inv(pow(real_of_num(2), n))) && (∀ n : Num, real_of_num(0) <= pow(real_of_num(2), n) - real_of_num(1)) && (∀ n : Num, (real_of_num(0) < real_of_num(1) - inv(pow(real_of_num(2), n))) == !(n == 0))"), t20))
}

///|
let real_pow2_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_POW2_CLAUSES")

///|
/// `REAL_POW2_CLAUSES`
pub fn real_pow2_clauses() -> @kernel.Thm {
  real_pow2_clauses_c.get()
}

///|
/// REAL_POW2_THM
fn step_4() -> Unit raise {
  let t37 = @simp.simp_tac(@list.List([@analysis.real_not_le(), @real.real_lt_inv2(), real_pow2_clauses()]))
  let t36 = @tactics.conv_tac(@class.contrapos_conv)
  let t35 = @simp.simp_tac(@list.List([@real.real_le_inv2(), real_pow2_clauses()]))
  let t34 = @tactics.repeat_tac(@tactics.gen_tac)
  let t33 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (inv(pow(real_of_num(2), m)) <= inv(pow(real_of_num(2), n))) == (pow(real_of_num(2), n) <= pow(real_of_num(2), m))"), fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x31
    @simp.asm_rewrite_tac(@list.List([th]))
  })
  let t30 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_le())]))
  let t29 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@analysis.real_not_le())]))
  let t27 = @simp.simp_tac(@list.List([@analysis.real_not_le(), @analysis.real_not_lt(), @real.real_pow_mono_lt(), @real.real_of_num_lt(), @arith.not_le(), @calc_num.arith()]))
  let t26 = @tactics.conv_tac(@class.contrapos_conv)
  let t25 = @simp.simp_tac(@list.List([@real.real_pow_mono(), @realax.real_of_num_le(), @calc_num.arith()]))
  let t28 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t25), t26), t27), @tactics.all_tac])
  let t24 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (pow(real_of_num(2), m) <= pow(real_of_num(2), n)) == (m <= n)"), fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s22 = @tactics.assume_tac(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  })
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([real_pow2_clauses()])), t24), t28), t29), t30), t33), t34), @tactics.eq_tac), t35), t36), t37)
  real_pow2_thm_c.set(@tactics.prove(@term_syntax.parse_term("real_of_num(0) < pow(real_of_num(2), (n : Num)) && real_of_num(1) <= pow(real_of_num(2), n) && (real_of_num(1) < pow(real_of_num(2), n)) == !(n == 0) && (pow(real_of_num(2), (m : Num)) <= pow(real_of_num(2), n)) == (m <= n) && (pow(real_of_num(2), m) < pow(real_of_num(2), n)) == (m < n) && (inv(pow(real_of_num(2), m)) <= inv(pow(real_of_num(2), n))) == (n <= m) && (inv(pow(real_of_num(2), m)) < inv(pow(real_of_num(2), n))) == (n < m)"), t38))
}

///|
let real_pow2_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_POW2_THM")

///|
/// `REAL_POW2_THM`
pub fn real_pow2_thm() -> @kernel.Thm {
  real_pow2_thm_c.get()
}

///|
/// BOUND_SUMPROD_RULE
fn step_5() -> Unit raise {
  let pth_add = @calc_rat.real_arith(@term_syntax.parse_term("abs((x1 : Real)) <= (b1 : Real) && abs((x2 : Real)) <= (b2 : Real) → abs(x1 + x2) <= b1 + b2"))
  let pth_sub = @calc_rat.real_arith(@term_syntax.parse_term("abs((x1 : Real)) <= (b1 : Real) && abs((x2 : Real)) <= (b2 : Real) → abs(x1 - x2) <= b1 + b2"))
  let t39 = @simp.simp_tac(@list.List([@real.real_le_mul2(), @real.real_abs_pos()]))
  let t40 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul()])), t39)
  let pth_mul = @tactics.prove(@term_syntax.parse_term("abs((x1 : Real)) <= (b1 : Real) && abs((x2 : Real)) <= (b2 : Real) → abs(x1 * x2) <= b1 * b2"), t40)
  let pth_neg = @calc_rat.real_arith(@term_syntax.parse_term("abs((x1 : Real)) <= (b1 : Real) → abs(-x1) <= b1"))
  let t43 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t42 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t41 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pow()]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t41), t42), t43)
  let pth_pow = @tactics.prove(@term_syntax.parse_term("abs((x : Real)) <= (b1 : Real) → abs(pow(x, (n : Num))) <= pow(b1, n)"), t44)
  let pth_abs = @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (b : Real) → abs(abs(x)) <= b"))
  let pth_triv = @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= abs(x)"))
  let n_tm = @term_syntax.parse_term("(n : Num)")
  bound_sumprod_rule_c.set(fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
    ((x45, x46) => bound_sumprod_rule_1_l(pth_neg, pth_abs, n_tm, pth_pow, pth_add, pth_sub, pth_mul, pth_triv, x45, x46))(x54.0, x54.1)
  })
}

///|
let bound_sumprod_rule_c : @lib.Cell[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise] = @lib.Cell::new("BOUND_SUMPROD_RULE")

///|
/// `BOUND_SUMPROD_RULE`
pub fn bound_sumprod_rule(x : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
  (bound_sumprod_rule_c.get())(x)
}

///|
fn[TA] bound_sumprod_rule_1_l(pth_neg : @kernel.Thm, pth_abs : @kernel.Thm, n_tm : @kernel.Term, pth_pow : @kernel.Thm, pth_add : @kernel.Thm, pth_sub : @kernel.Thm, pth_mul : @kernel.Thm, pth_triv : @kernel.Thm, x45 : @list.List[(TA, @kernel.Thm)], x46 : @kernel.Term) -> @kernel.Thm raise {
  let bound_sumprod_rule_1 = (x45 : @list.List[(TA, @kernel.Thm)], x46 : @kernel.Term) => bound_sumprod_rule_1_l(pth_neg, pth_abs, n_tm, pth_pow, pth_add, pth_sub, pth_mul, pth_triv, x45, x46)
  let (asl, w) = (x45, x46)
  let tm = @kernel.rator(w)
  try {
    @lib.tryfind(fn(x47 : (TA, @kernel.Thm)) -> @kernel.Thm raise {
      let (_, th) = x47
      if (@kernel.rator(@kernel.concl(th)) == tm) {
        th
      } else {
        @lib.failure()
      }
    }, asl)
  } catch {
    Failure(_) => {
      try {
        let (pth_1, th_1) = @lib.tryfind(fn(x48 : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
          let pth = x48
          (pth, @drule.part_match(fn(x49 : @kernel.Term) -> @kernel.Term raise {
            @kernel.rator(@kernel.rand(x49))
          }, pth)(tm))
        }, @list.List([pth_neg, pth_abs]))
        let th1 = bound_sumprod_rule_1(asl, @equal.lhand(@kernel.concl(th_1)))
        @drule.match_mp(pth_1)(th1)
      } catch {
        Failure(_) => {
          try {
            let pth_2 = @kernel.inst_rule(@list.List([(@lib.funpow(3, @kernel.rand, tm), n_tm)]), pth_pow)
            let th_2 = @drule.part_match(fn(x50 : @kernel.Term) -> @kernel.Term raise {
              @kernel.rator(@kernel.rand(x50))
            }, pth_2)(tm)
            let th1_1 = bound_sumprod_rule_1(asl, @equal.lhand(@kernel.concl(th_2)))
            @drule.match_mp(@kernel.inst_rule(@list.List([(@lib.funpow(3, @kernel.rand, tm), n_tm)]), pth_pow))(th1_1)
          } catch {
            Failure(_) => {
              try {
                let (pth_4, th_3) = @lib.tryfind(fn(x51 : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
                  let pth_3 = x51
                  (pth_3, @drule.part_match(fn(x52 : @kernel.Term) -> @kernel.Term raise {
                    @kernel.rator(@kernel.rand(x52))
                  }, pth_3)(tm))
                }, @list.List([pth_add, pth_sub, pth_mul]))
                let trm = @equal.lhand(@kernel.concl(th_3))
                let th1_2 = bound_sumprod_rule_1(asl, @equal.lhand(trm))
                let th2 = bound_sumprod_rule_1(asl, @kernel.rand(trm))
                let t53 = @bool.conj(th1_2, th2)
                @drule.match_mp(pth_4)(t53)
              } catch {
                Failure(_) => @drule.part_match(@kernel.rator, pth_triv)(tm)
                e => raise e
              }
            }
            e => raise e
          }
        }
        e => raise e
      }
    }
    e => raise e
  }
}

///|
/// BOUND_SUMPROD_TAC
fn step_6() -> Unit raise {
  let pth = @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (a : Real) → (∀ b : Real, a <= b → x <= b) && (∀ b : Real, a < b → x < b)"))
  let tac : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise = fn(x55 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x55
    let (th1, th2) = @bool.conj_pair(@drule.match_mp(pth)(th))
    let t57 = @tactics.match_mp_tac(th2)
    @tactics.orelse_tac(@tactics.match_mp_tac(th1), t57)
  }
  let le_tm = @term_syntax.parse_term("real_le")
  bound_sumprod_tac_c.set(fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let (asl, w) as gl = x58
    let (l, r) = @kernel.dest_comb(w)
    let gv = @basics.genvar(@kernel.type_of(r))
    let tm = @kernel.mk_comb(@kernel.mk_comb(le_tm, @kernel.rand(l)), gv)
    let th_1 = bound_sumprod_rule((asl, tm))
    tac(th_1)(gl)
  })
}

///|
let bound_sumprod_tac_c : @lib.Cell[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise] = @lib.Cell::new("BOUND_SUMPROD_TAC")

///|
/// `BOUND_SUMPROD_TAC`
pub fn bound_sumprod_tac(x : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  (bound_sumprod_tac_c.get())(x)
}

///|
/// REAL_ATN_POWSER_SUMMABLE
fn step_7() -> Unit raise {
  let t82 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_abs()]))
  let t81 = @tactics.match_mp_tac(@analysis.gp())
  let t80 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) - abs((x : Real)))"))
  let t79 = @simp.rewrite_tac(@list.List([@analysis.summable()]))
  let t77 = @meson.asm_meson_tac(@list.List([@realax.real_of_num_le(), @arith.even(), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t76 = @simp.simp_tac(@list.List([@real.real_pow_le(), @real.real_abs_pos()]))
  let t75 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t74 = @simp.gen_rewrite_tac(fn(x71 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s72 = @equal.land_conv(x71)
    fn(x73 : @kernel.Term) -> @kernel.Thm raise {
      s72(x73)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t70 = @list.List([@meson.asm_meson_tac(@list.List([@real.real_of_num_lt(), @arith.even(), @arith.lt_nz()])), @tactics.all_tac])
  let t69 = @tactics.match_mp_tac(@analysis.real_le_ldiv())
  let t68 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t67 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t66 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t65 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_pow_one(), @realax.real_mul_lid()]))
  let t64 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @calc_int.real_abs_neg(), @real.real_abs_pow()]))
  let t63 = @simp.simp_tac(@list.List([@real.real_pow_le(), @analysis.real_mul_lzero(), @real.real_abs_pos(), @calc_int.real_abs_num()]))
  let t62 = @simp.rewrite_tac(@list.List([]))
  let t61 = @tactics.repeat_tac(@tactics.strip_tac)
  let t78 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t61), t62), @class.cond_cases_tac), t63), t64), t65), t66), t67), t68), t69), @tactics.conj_tac), t70), t74), t75), t76), t77), @tactics.all_tac])
  let t60 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs((x : Real)), n)"))
  let t59 = @tactics.match_mp_tac(@analysis.ser_compar())
  let t83 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t59), t60), @tactics.conj_tac), t78), t79), t80), t81), t82)
  real_atn_powser_summable_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → summable((n : Num) => (if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }) * pow(x, n))"), t83))
}

///|
let real_atn_powser_summable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ATN_POWSER_SUMMABLE")

///|
/// `REAL_ATN_POWSER_SUMMABLE`
pub fn real_atn_powser_summable() -> @kernel.Thm {
  real_atn_powser_summable_c.get()
}

///|
/// REAL_ATN_POWSER_DIFFS_SUMMABLE
fn step_8() -> Unit raise {
  let t97 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_abs()]))
  let t96 = @tactics.match_mp_tac(@analysis.gp())
  let t95 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) - abs((x : Real)))"))
  let t94 = @simp.rewrite_tac(@list.List([@analysis.summable()]))
  let t92 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_pow_one(), @realax.real_mul_lid(), @analysis.real_le_refl()]))
  let t91 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @calc_int.real_abs_neg(), @real.real_abs_pow()]))
  let t90 = @simp.simp_tac(@list.List([@realax.real_mul_assoc(), @real.real_div_lmul(), @realax.real_of_num_eq(), @nums.not_suc()]))
  let t89 = @simp.simp_tac(@list.List([@real.real_pow_le(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero(), @real.real_abs_pos(), @calc_int.real_abs_num()]))
  let t88 = @simp.rewrite_tac(@list.List([]))
  let t87 = @tactics.repeat_tac(@tactics.strip_tac)
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t87), t88), @class.cond_cases_tac), t89), t90), t91), t92), @tactics.all_tac])
  let t86 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs((x : Real)), n)"))
  let t85 = @tactics.match_mp_tac(@analysis.ser_compar())
  let t84 = @simp.rewrite_tac(@list.List([@transc.diffs()]))
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t84), t85), t86), @tactics.conj_tac), t93), t94), t95), t96), t97)
  real_atn_powser_diffs_summable_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → summable((n : Num) => diffs((n : Num) => if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }, n) * pow(x, n))"), t98))
}

///|
let real_atn_powser_diffs_summable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ATN_POWSER_DIFFS_SUMMABLE")

///|
/// `REAL_ATN_POWSER_DIFFS_SUMMABLE`
pub fn real_atn_powser_diffs_summable() -> @kernel.Thm {
  real_atn_powser_diffs_summable_c.get()
}

///|
/// REAL_ATN_POWSER_DIFFS_SUM
fn step_9() -> Unit raise {
  let t133 = @meson.meson_tac(@list.List([@analysis.sum_uniq()]))
  let t131 = @simp.asm_simp_tac(@list.List([@realarith.real_pow_2(), @real.real_lt_mul2(), @real.real_abs_pos()]))
  let t130 = @simp.gen_rewrite_tac(fn(x127 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s128 = @equal.rand_conv(x127)
    fn(x129 : @kernel.Term) -> @kernel.Thm raise {
      s128(x129)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t126 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_neg(), @real.real_abs_pow()]))
  let t125 = @tactics.match_mp_tac(@analysis.gp())
  let t132 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (x : Real) == real_of_num(1) - -x"))])), t125), t126), t130), t131), @tactics.all_tac])
  let t124 = @tactics.subgoal_then(@term_syntax.parse_term("sums((n : Num) => pow(-pow((x : Real), 2), n), inv(real_of_num(1) + pow(x, 2)))"), fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s122 = @tactics.mp_tac(x121)
    fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s122(x123)
    }
  })
  let t119 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lneg(), @realax.real_mul_lid()]))
  let t118 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_mul())]))
  let t117 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t116 = @simp.simp_tac(@list.List([@realax.real_mul_assoc(), @real.real_div_lmul(), @realax.real_of_num_eq(), @nums.not_suc()]))
  let t115 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) - 1 == n")), @arith.div_mult(), @calc_num.arith_eq()]))
  let t114 = @simp.rewrite_tac(@list.List([@realax.real_add_lid(), @calc_int.real_add_rid(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero()]))
  let t113 = @simp.rewrite_tac(@list.List([@analysis.sum(), @transc.diffs(), @arith.add_clauses(), @arith.even_mult(), @calc_num.arith_even(), @arith.even()]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.abs_tac, @tactics.conv_tac(@equal.land_conv(@equal.land_conv(@equal.rand_conv(@equal.top_depth_conv(@calc_num.num_conv)))))), t113), t114), t115), t116), t117), t118), t119), @tactics.all_tac])
  let t112 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => sum((2 * n, 2), (n : Num) => diffs((n : Num) => if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }, n) * pow((x : Real), n))) == ((n : Num) => pow(-pow(x, 2), n))"), fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s110 = @tactics.subst1_tac(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  })
  let t108 = @tactics.disch_then(fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x105
    let t107 = @tactics.mp_tac(@drule.match_mp(@analysis.ser_pair())(th))
    @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(@analysis.summable_sum())(th)), t107)
  })
  let t102 = @drule.match_mp(real_atn_powser_diffs_summable())
  let t104 = @tactics.first_assum(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t102(x103))
  })
  let t134 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t104), t108), t112), t120), t124), t132), t133)
  real_atn_powser_diffs_sum_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → sums((n : Num) => diffs((n : Num) => if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }, n) * pow(x, n), inv(real_of_num(1) + pow(x, 2)))"), t134))
}

///|
let real_atn_powser_diffs_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ATN_POWSER_DIFFS_SUM")

///|
/// `REAL_ATN_POWSER_DIFFS_SUM`
pub fn real_atn_powser_diffs_sum() -> @kernel.Thm {
  real_atn_powser_diffs_sum_c.get()
}

///|
/// REAL_ATN_POWSER_DIFFS_DIFFS_SUMMABLE
fn step_10() -> Unit raise {
  let t191 = @equal.gsym(@real.real_abs_nz())
  let t192 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_le_ldiv_eq()), @analysis.real_lt_sub_ladd(), @realax.real_add_lid(), @real.real_lt_rdiv_eq(), t191, @realax.real_mul_lid(), @analysis.real_arch_simple()]))
  let t189 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @equal.gsym(@real.real_abs_nz()), @realax.real_mul_lid(), @analysis.real_lt_imp_le()]))
  let t188 = @simp.rewrite_tac(@list.List([@analysis.real_le_sub_ladd(), @realax.real_add_lid()]))
  let t187 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → a <= b + real_of_num(1)")), @realax.real_of_num_le(), @analysis.real_le_radd()]))
  let t186 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t183 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → x <= (y : Real) → real_of_num(1) <= y")))
  let t185 = @tactics.first_assum(fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t183(x184))
  })
  let t182 = @tactics.repeat_tac(@tactics.strip_tac)
  let t181 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t190 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(N : Num)")), t181), t182), t185), t186), t187), t188), t189)])
  let t180 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, real_of_num(1) <= real_of_num(N) * ((c : Real) / abs((x : Real)) - real_of_num(1))"), @tactics.strip_assume_tac)
  let t179 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_ldistrib())]))
  let t178 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + real_of_num(1) <= (y : Real)) == (real_of_num(1) <= y - x * real_of_num(1))"))]))
  let t177 = @simp.rewrite_tac(@list.List([@arith.add1(), @equal.gsym(@realax.real_of_num_add())]))
  let t176 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t175 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t173 = @equal.gsym(@real.real_abs_nz())
  let t174 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_le_rdiv_eq()), t173]))
  let t171 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (c : Real)"))
  let t170 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t169 = @tactics.match_mp_tac(@analysis.real_le_mul())
  let t168 = @tactics.repeat_tac(@tactics.strip_tac)
  let t167 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t172 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.real_abs_num(), @analysis.real_mul_rzero()])), t167), t168), t169), t170), t171), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t166 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t164 = @simp.asm_simp_tac(@list.List([]))
  let t163 = @simp.gen_rewrite_tac(fn(x160 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s161 = @equal.rand_conv(x160)
    fn(x162 : @kernel.Term) -> @kernel.Thm raise {
      s161(x162)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t159 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_abs_abs()]))
  let t158 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t157 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t156 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_abs_mul(), @realax.real_mul_assoc()]))
  let t155 = @tactics.repeat_tac(@tactics.strip_tac)
  let t165 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(N : Num)")), t155), t156), t157), t158), t159), t163), t164)])
  let t154 = @tactics.subgoal_then(@term_syntax.parse_term("∃ N : Num, ∀ n : Num, n >= N → real_of_num(SUC(SUC(n))) * abs((x : Real)) <= real_of_num(SUC(n)) * (c : Real)"), @tactics.strip_assume_tac)
  let t153 = @simp.asm_rewrite_tac(@list.List([]))
  let t152 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real)"))
  let t150 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"))
  let t149 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_lt_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t151 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(real_of_num(1) + abs((x : Real))) / real_of_num(2)")), t149), t150), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t148 = @tactics.subgoal_then(@term_syntax.parse_term("∃ c : Real, abs((x : Real)) < c && c < real_of_num(1)"), @tactics.strip_assume_tac)
  let t147 = @tactics.match_mp_tac(@analysis.ser_ratio())
  let t145 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @calc_int.real_abs_neg(), @real.real_pow_one(), @realax.real_mul_lid(), @calc_int.real_abs_num(), @analysis.real_le_refl()]))
  let t144 = @simp.simp_tac(@list.List([@real.real_div_lmul(), @realax.real_of_num_eq(), @nums.not_suc()]))
  let t143 = @simp.rewrite_tac(@list.List([@real.real_abs_div(), @calc_int.real_abs_num(), @realax.real_mul_assoc()]))
  let t142 = @simp.simp_tac(@list.List([@real.real_pow_le(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero(), @real.real_abs_pos(), @calc_int.real_abs_num()]))
  let t141 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t140 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t139 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_abs_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t138 = @tactics.repeat_tac(@tactics.strip_tac)
  let t146 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t138), t139), t140), t141), @class.cond_cases_tac), t142), t143), t144), t145), @tactics.all_tac])
  let t137 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(SUC(n)) * pow(abs((x : Real)), n)"))
  let t136 = @tactics.match_mp_tac(@analysis.ser_compar())
  let t135 = @simp.rewrite_tac(@list.List([@transc.diffs()]))
  let t193 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t135), t136), t137), @tactics.conj_tac), t146), t147), t148), t151), t152), t153), t154), t165), t166), t172), t174), t175), t176), t177), t178), t179), t180), t190), t192)
  real_atn_powser_diffs_diffs_summable_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → summable((n : Num) => diffs(diffs((n : Num) => if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }), n) * pow(x, n))"), t193))
}

///|
let real_atn_powser_diffs_diffs_summable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ATN_POWSER_DIFFS_DIFFS_SUMMABLE")

///|
/// `REAL_ATN_POWSER_DIFFS_DIFFS_SUMMABLE`
pub fn real_atn_powser_diffs_diffs_summable() -> @kernel.Thm {
  real_atn_powser_diffs_diffs_summable_c.get()
}

///|
/// REAL_ATN_POWSER_DIFFL
fn step_11() -> Unit raise {
  let t213 = @simp.asm_simp_tac(@list.List([real_atn_powser_summable(), real_atn_powser_diffs_summable(), real_atn_powser_diffs_diffs_summable()]))
  let t212 = @simp.asm_rewrite_tac(@list.List([]))
  let t211 = @tactics.exists_tac(@term_syntax.parse_term("(K : Real)"))
  let t209 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"))
  let t208 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), @real.real_abs_div(), @calc_int.real_abs_num(), @real.real_lt_rdiv_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t210 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(real_of_num(1) + abs((x : Real))) / real_of_num(2)")), t208), t209), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t207 = @tactics.subgoal_then(@term_syntax.parse_term("∃ K : Real, abs((x : Real)) < abs(K) && abs(K) < real_of_num(1)"), @tactics.strip_assume_tac)
  let t206 = @tactics.match_mp_tac(@transc.termdiff())
  let t203 = @drule.match_mp(@analysis.sum_uniq())
  let t205 = @tactics.disch_then(fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s201 = @tactics.subst1_tac(x200)
      fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s201(x202)
      }
    })(t203(x204))
  })
  let t197 = @drule.match_mp(real_atn_powser_diffs_sum())
  let t199 = @tactics.first_assum(fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s195 = @tactics.mp_tac(x194)
      fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s195(x196)
      }
    })(t197(x198))
  })
  let t214 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t199), t205), t206), t207), t210), t211), t212), t213)
  real_atn_powser_diffl_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → diffl((x : Real) => suminf((n : Num) => (if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }) * pow(x, n)), inv(real_of_num(1) + pow(x, 2)), x)"), t214))
}

///|
let real_atn_powser_diffl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ATN_POWSER_DIFFL")

///|
/// `REAL_ATN_POWSER_DIFFL`
pub fn real_atn_powser_diffl() -> @kernel.Thm {
  real_atn_powser_diffl_c.get()
}

///|
/// REAL_ATN_POWSER
fn step_12() -> Unit raise {
  let t325 = @simp.rewrite_tac(@list.List([@analysis.real_sub_refl()]))
  let t322 = @drule.match_mp(@analysis.diff_sub())
  let t324 = @tactics.disch_then(fn(x323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s320 = @tactics.mp_tac(x319)
      fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s320(x321)
      }
    })(t322(x323))
  })
  let t315 = @bool.spec(@term_syntax.parse_term("(u : Real)"), @transc.diff_atn())
  let t318 = @tactics.disch_then(fn(x317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s311 = @tactics.mp_tac(x310)
      fn(x312 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s311(x312)
      }
    })((fn(x316 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x313 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x314 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x313, x314)
        }
      })(x316)(t315)
    })(x317))
  })
  let t309 = @list.List([@tactics.then_tac(@tactics.pop_assum_list(fn(x308 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s305 = @tactics.mp_tac(x304)
      fn(x306 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s305(x306)
      }
    })(((x307 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x307))(x308))
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t301 = @drule.match_mp(real_atn_powser_diffl())
  let t303 = @tactics.subgoal_then(@term_syntax.parse_term("abs((u : Real)) < real_of_num(1)"), fn(x302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s299 = @tactics.mp_tac(x298)
      fn(x300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s299(x300)
      }
    })(t301(x302))
  })
  let t297 = @tactics.repeat_tac(@tactics.strip_tac)
  let t296 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t295 = @simp.asm_rewrite_tac(@list.List([]))
  let t294 = @tactics.disch_then(@tactics.match_mp_tac)
  let t326 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t294), t295), t296), t297), t303), t309), t318), t324), t325)
  let t287 = @term_syntax.parse_term("real_of_num(0)")
  let t288 = @list.List([@term_syntax.parse_term("(x : Real)"), t287])
  let t291 = @tactics.disch_then(fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s285 = @tactics.mp_tac(x284)
      fn(x286 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s285(x286)
      }
    })(((x289 : @kernel.Thm) => @bool.specl(t288, x289))(x290))
  })
  let t292 = @tactics.then_tac(@tactics.conv_tac(@equal.rand_conv(@equal.sym_conv)), t291)
  let t280 = @term_syntax.parse_term("(x : Real)")
  let t281 = @list.List([@term_syntax.parse_term("real_of_num(0)"), t280])
  let t293 = @list.List([@tactics.disch_then(fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s278 = @tactics.mp_tac(x277)
      fn(x279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s278(x279)
      }
    })(((x282 : @kernel.Thm) => @bool.specl(t281, x282))(x283))
  }), t292])
  let t274 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → real_of_num(0) < x || x < real_of_num(0)")))
  let t276 = @tactics.first_assum(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t274(x275))
  })
  let t273 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) => suminf((n : Num) => (if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }) * pow(x, n)) - atn(x)"), @analysis.diff_isconst_end_simple()))
  let t272 = @tactics.disch_then(fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x267
    @simp.gen_rewrite_tac(fn(x269 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s270 = @equal.rand_conv(x269)
      fn(x271 : @kernel.Term) -> @kernel.Thm raise {
        s270(x271)
      }
    }, @list.List([@equal.sym(th_1)]))
  })
  let t266 = @simp.asm_rewrite_tac(@list.List([]))
  let t265 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t261 = @simp.simp_tac(@list.List([@transc.pi2_bounds(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → -x < real_of_num(0)"))]))
  let t260 = @tactics.match_mp_tac(@transc.tan_atn())
  let t262 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x259 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x253 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s254 = @equal.land_conv(x253)
      fn(x255 : @kernel.Term) -> @kernel.Thm raise {
        s254(x255)
      }
    })((fn(x256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s257 = @equal.rand_conv(x256)
      fn(x258 : @kernel.Term) -> @kernel.Thm raise {
        s257(x258)
      }
    })(x259))
  }, @list.List([@equal.gsym(@transc.tan_0())])), t260), t261)
  let t252 = @meson.asm_meson_tac(@list.List([@arith.even()]))
  let t251 = @simp.rewrite_tac(@list.List([@realarith.real_entire(), @real.real_pow_eq_0()]))
  let t250 = @tactics.conv_tac(@equal.sym_conv)
  let t249 = @simp.asm_rewrite_tac(@list.List([@analysis.real_mul_lzero()]))
  let t248 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → a → b")))
  let t247 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero()]))
  let t244 = @drule.match_mp(@analysis.ser_cmul())
  let t241 = @term_syntax.parse_term("real_of_num(0)")
  let t246 = @tactics.disch_then(fn(x245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s239 = @tactics.mp_tac(x238)
        fn(x240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s239(x240)
        }
      })(((x242 : @kernel.Thm) => @bool.spec(t241, x242))(x243))
    })(t244(x245))
  })
  let t237 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t236 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(0)"), @analysis.gp()))
  let t235 = @tactics.match_mp_tac(@analysis.sum_uniq())
  let t263 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t235), t236), t237), t246), t247), t248), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.abs_tac), @class.cond_cases_tac), t249), t250), t251), t252), t262])
  let t264 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == real_of_num(0) && (b : Real) == real_of_num(0) → a - b == real_of_num(0)"))), @tactics.conj_tac), t263), @tactics.all_tac])
  let t234 = @tactics.subgoal_then(@term_syntax.parse_term("suminf((n : Num) => (if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }) * pow(real_of_num(0), n)) - atn(real_of_num(0)) == real_of_num(0)"), fn(x231 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s232 = @tactics.mp_tac(x231)
    fn(x233 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s232(x233)
    }
  })
  let t230 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (b : Real)) == (a - b == real_of_num(0))"))]))
  let t229 = @tactics.subgoal_then(@term_syntax.parse_term("suminf((n : Num) => (if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }) * pow((x : Real), n)) == atn(x)"), fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x227
    @simp.rewrite_tac(@list.List([th]))
  })
  let t224 = @drule.match_mp(@analysis.summable_sum())
  let t226 = @tactics.disch_then(fn(x225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s222 = @tactics.mp_tac(x221)
      fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s222(x223)
      }
    })(t224(x225))
  })
  let t218 = @drule.match_mp(real_atn_powser_summable())
  let t220 = @tactics.first_assum(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s216 = @tactics.mp_tac(x215)
      fn(x217 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s216(x217)
      }
    })(t218(x219))
  })
  let t327 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t220), t226), t229), t230), t234), t264), t265), t266), t272), t273), t276), t293), t326)
  real_atn_powser_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → sums((n : Num) => (if EVEN(n) { real_of_num(0) } else { pow(-real_of_num(1), DIV(n - 1, 2)) / real_of_num(n) }) * pow(x, n), atn(x))"), t327))
}

///|
let real_atn_powser_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ATN_POWSER")

///|
/// `REAL_ATN_POWSER`
pub fn real_atn_powser() -> @kernel.Thm {
  real_atn_powser_c.get()
}

///|
/// MCLAURIN_ATN_SIMPLE
fn step_13() -> Unit raise {
  let t457 = @meson.asm_meson_tac(@list.List([@analysis.sum_summable()]))
  let t455 = @simp.asm_rewrite_tac(@list.List([]))
  let t454 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => pow(abs((x : Real)), m + (n : Num))"))
  let t456 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.ser_compara()), t454), t455), @tactics.all_tac])
  let t453 = @simp.asm_rewrite_tac(@list.List([]))
  let t452 = @tactics.match_mp_tac(@analysis.ser_le())
  let t450 = @meson.asm_meson_tac(@list.List([@analysis.sum_summable()]))
  let t449 = @simp.asm_rewrite_tac(@list.List([]))
  let t448 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => pow(abs((x : Real)), m + (n : Num))"))
  let t447 = @tactics.match_mp_tac(@analysis.ser_compara())
  let t451 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.ser_abs()), t447), t448), t449), t450), @tactics.all_tac])
  let t446 = @tactics.exists_tac(@term_syntax.parse_term("suminf((m : Num) => abs((if EVEN(m + (n : Num)) { real_of_num(0) } else { pow(-real_of_num(1), DIV(m + n - 1, 2)) / real_of_num(m + n) }) * pow((x : Real), m + n)))"))
  let t445 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t443 = @meson.asm_meson_tac(@list.List([@arith.even()]))
  let t442 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le(), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t441 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t440 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t439 = @simp.gen_rewrite_tac(fn(x436 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s437 = @equal.rand_conv(x436)
    fn(x438 : @kernel.Term) -> @kernel.Thm raise {
      s437(x438)
    }
  }, @list.List([@equal.gsym(@real.real_inv_1())]))
  let t435 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t434 = @simp.simp_tac(@list.List([@real.real_pow_le(), @real.real_abs_pos()]))
  let t433 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t432 = @simp.gen_rewrite_tac(fn(x429 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s430 = @equal.rand_conv(x429)
    fn(x431 : @kernel.Term) -> @kernel.Thm raise {
      s430(x431)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t428 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_pow_one(), @realax.real_mul_lid()]))
  let t427 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_neg()]))
  let t426 = @simp.simp_tac(@list.List([@analysis.real_mul_lzero(), @calc_int.real_abs_num(), @real.real_pow_le(), @real.real_abs_pos()]))
  let t444 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t426), t427), t428), t432), t433), t434), t435), t439), t440), t441), t442), t443), @tactics.all_tac])
  let t425 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, abs((if EVEN(m + (n : Num)) { real_of_num(0) } else { pow(-real_of_num(1), DIV(m + n - 1, 2)) / real_of_num(m + n) }) * pow((x : Real), m + n)) <= pow(abs(x), m + n)"), fn(x422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s423 = @tactics.assume_tac(x422)
    fn(x424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s423(x424)
    }
  })
  let t420 = @simp.asm_simp_tac(@list.List([@real.real_pow_mono(), @realax.real_of_num_le(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("!((k : Num) == 0) → 1 <= k"))]))
  let t419 = @simp.gen_rewrite_tac(fn(x416 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s417 = @equal.land_conv(x416)
    fn(x418 : @kernel.Term) -> @kernel.Thm raise {
      s417(x418)
    }
  }, @list.List([@equal.gsym(@real.real_pow_1())]))
  let t415 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t414 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t413 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t412 = @simp.asm_rewrite_tac(@list.List([]))
  let t411 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t410 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t409 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t408 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= real_of_num(1) - (b : Real)) == (b <= real_of_num(1) - a)"))]))
  let t407 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t406 = @simp.gen_rewrite_tac(fn(x403 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s404 = @equal.rand_conv(x403)
    fn(x405 : @kernel.Term) -> @kernel.Thm raise {
      s404(x405)
    }
  }, @list.List([@equal.gsym(@real.real_inv_inv())]))
  let t402 = @simp.simp_tac(@list.List([@real.real_abs_pos(), @real.real_pow_le()]))
  let t401 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t400 = @simp.gen_rewrite_tac(fn(x397 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s398 = @equal.rand_conv(x397)
    fn(x399 : @kernel.Term) -> @kernel.Thm raise {
      s398(x399)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t395 = @drule.match_mp(@analysis.sum_uniq())
  let t421 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x394 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s392 = @tactics.subst1_tac(x391)
        fn(x393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s392(x393)
        }
      })(@equal.sym(x394))
    })(t395(x396))
  }), t400), t401), t402), t406), t407), t408), t409), t410), t411), t412), t413), t414), t415), t419), t420)])
  let t390 = @tactics.exists_tac(@term_syntax.parse_term("suminf((m : Num) => pow(abs((x : Real)), m + (n : Num)))"))
  let t389 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t387 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t386 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t383 = @drule.match_mp(@analysis.ser_cmul())
  let t380 = @term_syntax.parse_term("pow(abs((x : Real)), (n : Num))")
  let t385 = @tactics.disch_then(fn(x384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x377 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s378 = @tactics.mp_tac(x377)
        fn(x379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s378(x379)
        }
      })(((x381 : @kernel.Thm) => @bool.spec(t380, x381))(x382))
    })(t383(x384))
  })
  let t375 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1) → abs(abs(x)) < real_of_num(1)")))
  let t373 = @drule.match_mp(@analysis.gp())
  let t388 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x376 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s371 = @tactics.mp_tac(x370)
        fn(x372 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s371(x372)
        }
      })(t373(x374))
    })(t375(x376))
  }), t385), t386), t387), @tactics.all_tac])
  let t369 = @tactics.subgoal_then(@term_syntax.parse_term("sums((m : Num) => pow(abs((x : Real)), m + (n : Num)), pow(abs(x), n) * inv(real_of_num(1) - abs(x)))"), fn(x366 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s367 = @tactics.assume_tac(x366)
    fn(x368 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s367(x368)
    }
  })
  let t365 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((r : Real)) <= (e : Real) → (f : Real) - (s : Real) == r → abs(f - s) <= e")))
  let t362 = @drule.match_mp(@analysis.sum_uniq())
  let t364 = @tactics.disch_then(fn(x363 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s360 = @tactics.mp_tac(x359)
      fn(x361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s360(x361)
      }
    })(t362(x363))
  })
  let t358 = @simp.asm_rewrite_tac(@list.List([]))
  let t354 = @term_syntax.parse_term("(n : Num)")
  let t357 = @tactics.disch_then(fn(x356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s352 = @tactics.mp_tac(x351)
      fn(x353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s352(x353)
      }
    })(((x355 : @kernel.Thm) => @bool.spec(t354, x355))(x356))
  })
  let t348 = @drule.match_mp(@analysis.ser_offset())
  let t350 = @tactics.disch_then(fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s346 = @tactics.mp_tac(x345)
      fn(x347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s346(x347)
      }
    })(t348(x349))
  })
  let t344 = @tactics.disch_then(fn(x341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x341
    let t343 = @tactics.mp_tac(@drule.match_mp(@analysis.sum_summable())(th))
    @tactics.then_tac(@tactics.assume_tac(@equal.sym(@drule.match_mp(@analysis.sum_uniq())(th))), t343)
  })
  let t338 = @drule.match_mp(real_atn_powser())
  let t340 = @tactics.first_assum(fn(x339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x335 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s336 = @tactics.mp_tac(x335)
      fn(x337 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s336(x337)
      }
    })(t338(x339))
  })
  let t333 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < real_of_num(1)) == (real_of_num(0) < real_of_num(1) - a)")), real_pow2_clauses()]))
  let t332 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_let_trans()), t332), t333), @tactics.all_tac])
  let t331 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"), fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s329 = @tactics.assume_tac(x328)
    fn(x330 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s329(x330)
    }
  })
  let t458 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t331), t334), t340), t344), t350), t357), t358), t364), t365), t369), t388), t389), t390), @tactics.conj_tac), t421), t425), t444), t445), t446), @tactics.conj_tac), t451), t452), t453), @tactics.conj_tac), t456), t457)
  mclaurin_atn_simple_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && !(k == 0) → abs(atn(x) - sum((0, n), (m : Num) => (if EVEN(m) { real_of_num(0) } else { pow(-real_of_num(1), DIV(m - 1, 2)) / real_of_num(m) }) * pow(x, m))) <= real_of_num(2) * pow(abs(x), n)"), t458))
}

///|
let mclaurin_atn_simple_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCLAURIN_ATN_SIMPLE")

///|
/// `MCLAURIN_ATN_SIMPLE`
pub fn mclaurin_atn_simple() -> @kernel.Thm {
  mclaurin_atn_simple_c.get()
}

///|
/// MCLAURIN_ATN_APPROX
fn step_14() -> Unit raise {
  let t505 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t504 = @tactics.match_mp_tac(@real.real_pow_le2())
  let t503 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_pow_inv())]))
  let t502 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow())]))
  let t501 = @simp.once_rewrite_tac(@list.List([@arith.mult_sym()]))
  let t500 = @simp.simp_tac(@list.List([@real.real_le_lmul_eq(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t499 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t498 = @simp.rewrite_tac(@list.List([@real.real_inv_div(), @real.real_pow_1()]))
  let t497 = @simp.asm_simp_tac(@list.List([@real.real_pow_sub(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @int.arith_rule(@term_syntax.parse_term("(1 <= (x : Num)) == !(x == 0)")), @arith.mult_eq_0()]))
  let t495 = @meson.asm_meson_tac(@list.List([]))
  let t496 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(mclaurin_atn_simple()), t495), @tactics.all_tac])
  let t494 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * pow(abs((x : Real)), (n : Num))"))
  let t493 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t491 = @simp.asm_simp_tac(@list.List([@real.real_le_lmul_eq(), @real.real_of_num_lt(), @calc_num.arith(), @real.real_pow_le2(), @realax.real_of_num_le(), @real.real_abs_pos()]))
  let t490 = @simp.asm_rewrite_tac(@list.List([]))
  let t489 = @tactics.match_mp_tac(@real.real_le_add2())
  let t488 = @simp.rewrite_tac(@list.List([@real.real_pow_1()]))
  let t487 = @tactics.conv_tac(@equal.rand_conv(@calc_rat.real_rat_reduce_conv))
  let t486 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(2)) + real_of_num(2) * pow(inv(real_of_num(2)), 2)"))
  let t485 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t483 = @simp.asm_simp_tac(@list.List([@real.real_pow_mono(), @realax.real_of_num_le(), @calc_num.arith(), @int.arith_rule(@term_syntax.parse_term("!((k : Num) == 0) → 1 <= k"))]))
  let t482 = @simp.gen_rewrite_tac(fn(x479 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s480 = @equal.land_conv(x479)
    fn(x481 : @kernel.Term) -> @kernel.Thm raise {
      s480(x481)
    }
  }, @list.List([@equal.gsym(@real.real_pow_1())]))
  let t478 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t477 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t476 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t475 = @simp.asm_rewrite_tac(@list.List([]))
  let t474 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(real_of_num(2), (k : Num)))"))
  let t484 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.real_le_trans()), t474), t475), t476), t477), t478), t482), t483), @tactics.all_tac])
  let t473 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= inv(real_of_num(2))"), fn(x470 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s471 = @tactics.assume_tac(x470)
    fn(x472 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s471(x472)
    }
  })
  let t469 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_inv_1(), @realax.real_add_lid()]))
  let t468 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t467 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t466 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_1()]))
  let t465 = @tactics.conv_tac(@equal.once_depth_conv(@analysis.real_sum_conv))
  let t464 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((y : Real)) + (d : Real) <= (e : Real) → abs((x : Real) - y) <= d → abs(x) <= e")))
  let t463 = @simp.asm_rewrite_tac(@list.List([]))
  let t460 = @term_syntax.parse_term("(k : Num)")
  let t461 = @term_syntax.parse_term("2")
  let t462 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t461, t460]), mclaurin_atn_simple()))
  let t492 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@analysis.sum(), @analysis.real_sub_rzero(), @arith.mult_clauses(), @arith.sub_0()])), t462), t463), t464), t465), t466), t467), t468), t469), t473), t484), t485), t486), t487), t488), t489), t490), t491), @tactics.all_tac])
  let t459 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t506 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t459), t492), t493), t494), @tactics.conj_tac), t496), t497), t498), t499), t500), t501), t502), t503), t504), t505)
  mclaurin_atn_approx_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ k : Num, abs(x) <= inv(pow(real_of_num(2), k)) && !(k == 0) → abs(atn(x) - sum((0, n), (m : Num) => (if EVEN(m) { real_of_num(0) } else { pow(-real_of_num(1), DIV(m - 1, 2)) / real_of_num(m) }) * pow(x, m))) <= inv(pow(real_of_num(2), n * k - 1))"), t506))
}

///|
let mclaurin_atn_approx_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCLAURIN_ATN_APPROX")

///|
/// `MCLAURIN_ATN_APPROX`
pub fn mclaurin_atn_approx() -> @kernel.Thm {
  mclaurin_atn_approx_c.get()
}

///|
let mclaurin_atn_rule_c : @lib.Cell[(Int64) -> ((Int64) -> @list.List[@num.Num] raise) raise] = @lib.Cell::new("mclaurin_atn_rule")

///|
/// `mclaurin_atn_rule`
pub fn mclaurin_atn_rule(x : Int64) -> ((Int64) -> @list.List[@num.Num] raise) raise {
  (mclaurin_atn_rule_c.get())(x)
}

///|
let mclaurin_atn_rule_v1_c : @lib.Cell[(Int64) -> ((Int64) -> @kernel.Thm raise) raise] = @lib.Cell::new("MCLAURIN_ATN_RULE")

///|
/// `MCLAURIN_ATN_RULE`
pub fn mclaurin_atn_rule_v1(x : Int64) -> ((Int64) -> @kernel.Thm raise) raise {
  (mclaurin_atn_rule_v1_c.get())(x)
}

///|
/// mclaurin_atn_rule, MCLAURIN_ATN_RULE
fn step_15() -> Unit raise {
  let x_tm = @term_syntax.parse_term("(x : Real)")
  let n_tm = @term_syntax.parse_term("(n : Num)")
  let k_tm = @term_syntax.parse_term("(k : Num)")
  let inv_tm = @term_syntax.parse_term("inv")
  let le_tm = @term_syntax.parse_term("real_le")
  let pow2_tm = @term_syntax.parse_term("pow(real_of_num(2))")
  let pth = @bool.specl(@list.List([x_tm, n_tm, k_tm]), mclaurin_atn_approx())
  let clean_rule : (@kernel.Thm) -> @kernel.Thm raise = @simp.rewrite_rule(@list.List([@realax.real_pow()]))
  let match_real_le_trans : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(@analysis.real_le_trans())
  let num_0 = @num.num_of_int64(0L)
  let num_1 = @num.num_of_int64(1L)
  let mclaurin_atn_rule : (Int64) -> ((Int64) -> @list.List[@num.Num] raise) raise = fn(x507 : Int64) -> ((Int64) -> @list.List[@num.Num] raise) raise {
    let k0 = x507
    fn(x508 : Int64) -> @list.List[@num.Num] raise {
      let p0 = x508
      if (k0 == 0L) {
        raise Failure("mclaurin_atn_rule: must have |x| <= 1/2")
      } else {
        let k = @num.num_of_int64(k0)
        let p = @num.num_of_int64(p0)
        let n = @num.int64_of_num(@num.ceiling_num(@num.div_num(@num.add_num(p, k), k)))
        let ns = if (@lib.mod_int64(n, 2L) == 0L) {
          @lib.range(0L, (n - 1L))
        } else {
          @lib.range(0L, (n - 2L))
        }
        @lib.map(fn(x509 : Int64) -> @num.Num raise {
          let m = x509
          if (@lib.mod_int64(m, 2L) == 0L) {
            num_0
          } else {
            let t512 = @num.div_num(num_1, @num.num_of_int64(m))
            (if (@lib.mod_int64((m - 1L), 4L) == 0L) {
              fn(x510 : @num.Num) -> @num.Num raise {
                x510
              }
            } else {
              fn(x511 : @num.Num) -> @num.Num raise {
                @num.minus_num(x511)
              }
            })(t512)
          }
        }, ns)
      }
    }
  }
  let mclaurin_atn_rule_1 : (Int64) -> ((Int64) -> @kernel.Thm raise) raise = fn(x513 : Int64) -> ((Int64) -> @kernel.Thm raise) raise {
    let k0_1 = x513
    fn(x514 : Int64) -> @kernel.Thm raise {
      let p0_1 = x514
      if (k0_1 == 0L) {
        raise Failure("MCLAURIN_ATN_RULE: must have |x| <= 1/2")
      } else {
        let k_1 = @num.num_of_int64(k0_1)
        let p_1 = @num.num_of_int64(p0_1)
        let n_1 = @num.ceiling_num(@num.div_num(@num.add_num(p_1, k_1), k_1))
        let t515 = (@nums.mk_numeral(n_1), n_tm)
        let th1 = @kernel.inst_rule(@list.List([(@nums.mk_numeral(k_1), k_tm), t515]), pth)
        let th2 = @kernel.assume_rule(@equal.lhand(@equal.lhand(@kernel.concl(th1))))
        let th3 = @bool.eqf_elim(@calc_num.num_reduce_conv(@kernel.rand(@kernel.rand(@equal.lhand(@kernel.concl(th1))))))
        let th4 = @bool.mp(th1, @bool.conj(th2, th3))
        let th5 = @equal.conv_rule(@equal.once_depth_conv(@analysis.real_horner_sum_conv), th4)
        let th6 = clean_rule(th5)
        let t516 = @equal.beta_rule(th6)
        let th7 = @equal.conv_rule(@equal.thenc(@calc_num.num_reduce_conv, @equal.land_conv(@calc_rat.real_rat_reduce_conv)), t516)
        let tm1 = @kernel.mk_comb(inv_tm, @kernel.mk_comb(pow2_tm, @nums.mk_numeral(p_1)))
        let tm2 = @kernel.mk_comb(@kernel.mk_comb(le_tm, @kernel.rand(@kernel.concl(th7))), tm1)
        let th8 = @bool.eqt_elim(@equal.thenc(@calc_num.num_reduce_conv, @calc_rat.real_rat_reduce_conv)(tm2))
        let th9 = match_real_le_trans(@bool.conj(th7, th8))
        @bool.gen(x_tm, @bool.disch_all(th9))
      }
    }
  }
  let (mclaurin_atn_rule_2, mclaurin_atn_rule_3) = (mclaurin_atn_rule, mclaurin_atn_rule_1)
  mclaurin_atn_rule_c.set(mclaurin_atn_rule_2)
  mclaurin_atn_rule_v1_c.set(mclaurin_atn_rule_3)
}

///|
/// TAN_ADD_ATN_SIDECOND
fn step_16() -> Unit raise {
  let t536 = @equal.gsym(@realax.real_div())
  let t537 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@transc.tan()), t536, @transc.atn_tan()]))
  let t534 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * (d : Real))) == c * b * (d * a)")
  let t535 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.real_mul_ac())(t534)]))
  let t533 = @simp.simp_tac(@list.List([@realax.real_mul_linv(), @transc.cos_atn_nz(), @realax.real_mul_lid(), @equal.gsym(@realax.real_mul_assoc())]))
  let t529 = @term_syntax.parse_term("op_star(inv(cos(atn((y : Real)))))")
  let t532 = @tactics.disch_then(fn(x531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x526 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s527 = @tactics.mp_tac(x526)
      fn(x528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s527(x528)
      }
    })(((x530 : @kernel.Thm) => @equal.ap_term(t529, x530))(x531))
  })
  let t525 = @simp.simp_tac(@list.List([@realax.real_mul_assoc(), @realax.real_mul_linv(), @transc.cos_atn_nz(), @realax.real_mul_lid()]))
  let t521 = @term_syntax.parse_term("op_star(inv(cos(atn((x : Real)))))")
  let t524 = @tactics.disch_then(fn(x523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s519 = @tactics.mp_tac(x518)
      fn(x520 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s519(x520)
      }
    })(((x522 : @kernel.Thm) => @equal.ap_term(t521, x522))(x523))
  })
  let t517 = @simp.rewrite_tac(@list.List([@transc.cos_add(), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) == real_of_num(0)) == (a == b)"))]))
  let t538 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t517), t524), t525), t532), t533), t535), t537)
  tan_add_atn_sidecond_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(x * y == real_of_num(1)) → !(cos(atn(x) + atn(y)) == real_of_num(0))"), t538))
}

///|
let tan_add_atn_sidecond_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAN_ADD_ATN_SIDECOND")

///|
/// `TAN_ADD_ATN_SIDECOND`
pub fn tan_add_atn_sidecond() -> @kernel.Thm {
  tan_add_atn_sidecond_c.get()
}

///|
/// ATN_ADD
fn step_17() -> Unit raise {
  let t548 = @simp.asm_simp_tac(@list.List([@transc.tan_atn(), @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < (e : Real) → -e < x && x < e"))]))
  let t547 = @tactics.conv_tac(@equal.sym_conv)
  let t549 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s544 = @tactics.subst1_tac(x543)
      fn(x545 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s544(x545)
      }
    })(@equal.sym(x546))
  }), t547), t548)
  let t550 = @list.List([@simp.asm_simp_tac(@list.List([@transc.atn_tan(), @transc.tan_add(), @transc.cos_atn_nz(), tan_add_atn_sidecond()])), t549])
  let t542 = @tactics.subgoal_then(@term_syntax.parse_term("tan(atn((x : Real)) + atn((y : Real))) == (x + y) / (real_of_num(1) - x * y)"), fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s540 = @tactics.mp_tac(x539)
    fn(x541 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s540(x541)
    }
  })
  let t551 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t542), t550)
  atn_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, !(x * y == real_of_num(1)) && abs(atn(x) + atn(y)) < pi / real_of_num(2) → atn(x) + atn(y) == atn((x + y) / (real_of_num(1) - x * y))"), t551))
}

///|
let atn_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATN_ADD")

///|
/// `ATN_ADD`
pub fn atn_add() -> @kernel.Thm {
  atn_add_c.get()
}

///|
/// ATN_ADD_SMALL_LEMMA_POS
fn step_18() -> Unit raise {
  let t570 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_div()), @real.real_lt_rdiv_eq(), @analysis.real_lt_imp_nz()]))
  let t569 = @simp.gen_rewrite_tac(fn(x566 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s567 = @equal.rand_conv(x566)
    fn(x568 : @kernel.Term) -> @kernel.Thm raise {
      s567(x568)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t565 = @simp.rewrite_tac(@list.List([@transc.tan_cot(), @transc.atn_tan()]))
  let t571 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transc.atn_mono_lt()), t565), t569), t570)
  let t564 = @simp.asm_simp_tac(@list.List([@transc.atn_mono_lt()]))
  let t563 = @simp.gen_rewrite_tac(fn(x560 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s561 = @equal.land_conv(x560)
    fn(x562 : @kernel.Term) -> @kernel.Thm raise {
      s561(x562)
    }
  }, @list.List([@equal.gsym(@transc.atn_0())]))
  let t559 = @simp.rewrite_tac(@list.List([@transc.atn_bounds()]))
  let t558 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) && x < (a : Real) → -a < a - x && a - x < a")))
  let t557 = @tactics.match_mp_tac(@transc.tan_atn())
  let t572 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t557), t558), t559), t563), t564), t571])
  let t556 = @tactics.subgoal_then(@term_syntax.parse_term("pi / real_of_num(2) - atn((y : Real)) == atn(tan(pi / real_of_num(2) - atn(y)))"), fn(x553 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s554 = @tactics.subst1_tac(x553)
    fn(x555 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s554(x555)
    }
  })
  let t552 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_lt_sub_ladd())]))
  let t573 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t552), t556), t572)
  atn_add_small_lemma_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < y && x * y < real_of_num(1) → atn(x) + atn(y) < pi / real_of_num(2)"), t573))
}

///|
let atn_add_small_lemma_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATN_ADD_SMALL_LEMMA_POS")

///|
/// `ATN_ADD_SMALL_LEMMA_POS`
pub fn atn_add_small_lemma_pos() -> @kernel.Thm {
  atn_add_small_lemma_pos_c.get()
}

///|
/// ATN_ADD_SMALL_LEMMA
fn step_19() -> Unit raise {
  let t594 = @simp.simp_tac(@list.List([@transc.atn_mono_lt()]))
  let t593 = @simp.gen_rewrite_tac(fn(x592 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x586 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s587 = @equal.rand_conv(x586)
      fn(x588 : @kernel.Term) -> @kernel.Thm raise {
        s587(x588)
      }
    })((fn(x589 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s590 = @equal.rand_conv(x589)
      fn(x591 : @kernel.Term) -> @kernel.Thm raise {
        s590(x591)
      }
    })(x592))
  }, @list.List([@equal.gsym(@transc.atn_0())]))
  let t585 = @simp.simp_tac(@list.List([@transc.atn_0(), @equal.gsym(@transc.atn_neg())]))
  let t584 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("((y : Real) < real_of_num(0) → (z : Real) < real_of_num(0)) && (y == real_of_num(0) → z == real_of_num(0)) → y <= real_of_num(0) → z <= real_of_num(0)")))
  let t581 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (y : Real) → ((z : Real) <= real_of_num(0) → y <= real_of_num(0)) → real_of_num(0) < z")))
  let t583 = @tactics.first_assum(fn(x582 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t581(x582))
  })
  let t579 = @calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) * -(y : Real) == x * y"))
  let t580 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1) → x < real_of_num(1)")), t579]))
  let t578 = @tactics.match_mp_tac(atn_add_small_lemma_pos())
  let t577 = @simp.rewrite_tac(@list.List([@equal.gsym(@transc.atn_neg())]))
  let t576 = @tactics.repeat_tac(@tactics.strip_tac)
  let t575 = @simp.rewrite_tac(@list.List([@transc.atn_bounds()]))
  let t574 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("-(a : Real) < (x : Real) && x < a && -a < (y : Real) && y < a && (real_of_num(0) < y → x + y < a) && (real_of_num(0) < -y → -x + -y < a) → abs(x + y) < a")))
  let t595 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t574), t575), @tactics.conj_tac), t576), t577), t578), t580), t583), t584), t585), t593), t594)
  atn_add_small_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x * y) < real_of_num(1) → abs(atn(x) + atn(y)) < pi / real_of_num(2)"), t595))
}

///|
let atn_add_small_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATN_ADD_SMALL_LEMMA")

///|
/// `ATN_ADD_SMALL_LEMMA`
pub fn atn_add_small_lemma() -> @kernel.Thm {
  atn_add_small_lemma_c.get()
}

///|
/// ATN_ADD_SMALL
fn step_20() -> Unit raise {
  let t601 = @tactics.pop_assum(fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s599 = @tactics.mp_tac(x598)
    fn(x600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s599(x600)
    }
  })
  let t597 = @simp.asm_simp_tac(@list.List([atn_add_small_lemma()]))
  let t596 = @tactics.match_mp_tac(atn_add())
  let t602 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t596), t597), t601), @calc_rat.real_arith_tac)
  atn_add_small_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, abs(x * y) < real_of_num(1) → atn(x) + atn(y) == atn((x + y) / (real_of_num(1) - x * y))"), t602))
}

///|
let atn_add_small_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATN_ADD_SMALL")

///|
/// `ATN_ADD_SMALL`
pub fn atn_add_small() -> @kernel.Thm {
  atn_add_small_c.get()
}

///|
/// ATN_ADD_CONV
fn step_21() -> Unit raise {
  let match_fn : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(fn(x603 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x603))
  }, atn_add_small())
  let t607 = @equal.comb2_conv(@calc_rat.real_rat_reduce_conv, @equal.rand_conv(@calc_rat.real_rat_reduce_conv))
  let overall_fn : (@kernel.Term) -> @kernel.Thm raise = fn(x610 : @kernel.Term) -> @kernel.Thm raise {
    (fn(x609 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x606 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x604 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x605 : @kernel.Thm) -> @kernel.Thm raise {
            @bool.mp(x604, x605)
          }
        })(x606)(@bool.truth())
      })(((x608 : @kernel.Thm) => @equal.conv_rule(t607, x608))(x609))
    })(match_fn(x610))
  }
  atn_add_conv_c.set(fn(x611 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x611
    if (@calc_int.is_ratconst(@kernel.rand(@kernel.rand(tm))) && @calc_int.is_ratconst(@kernel.rand(@equal.lhand(tm)))) {
      overall_fn(tm)
    } else {
      raise Failure("ATN_ADD_CONV: Atn of nonconstant")
    }
  })
}

///|
let atn_add_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("ATN_ADD_CONV")

///|
/// `ATN_ADD_CONV`
pub fn atn_add_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (atn_add_conv_c.get())(x)
}

///|
/// ATN_CMUL_CONV
fn step_22() -> Unit raise {
  let t612 = @simp.rewrite_tac(@list.List([@analysis.real_mul_lzero(), @realax.real_mul_lid()]))
  let pth_base = @tactics.prove(@term_syntax.parse_term("real_of_num(0) * atn((x : Real)) == real_of_num(0) && real_of_num(1) * atn(x) == atn(x)"), t612)
  let t615 = @equal.gsym(@real.real_of_num_suc())
  let t616 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t615]))
  let t614 = @simp.rewrite_tac(@list.List([@nums.numeral(), @arith.bit0(), @arith.bit1()]))
  let t617 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.real_mul_lzero(), @realax.real_mul_lid()])), t614), t616), @calc_rat.real_arith_tac)
  let t618 = (@term_syntax.parse_term("real_of_num(NUMERAL(BIT0((n : Num)))) * atn((x : Real)) == real_of_num(NUMERAL(n)) * atn(x) + real_of_num(NUMERAL(n)) * atn(x) && real_of_num(NUMERAL(BIT1(n))) * atn(x) == atn(x) + (real_of_num(NUMERAL(n)) * atn(x) + real_of_num(NUMERAL(n)) * atn(x))"), t617)
  let (pth_0, pth_1) = @bool.conj_pair((fn(x613 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x613.0, x613.1)
  })(t618))
  let rewr_base : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x619 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x619
  }, @list.List([pth_base]))
  let rewr_0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x620 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x620
  }, @list.List([pth_0]))
  let rewr_1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x621 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x621
  }, @list.List([pth_1]))
  fn atn_cmul_conv_1(x622 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x622
    if !@calc_int.is_ratconst(@kernel.rand(@kernel.rand(tm))) {
      raise Failure("ATN_CMUL_CONV")
    } else {
      try {
        rewr_base(tm)
      } catch {
        Failure(_) => {
          try {
            let th1 = rewr_0(tm)
            let tm1 = @kernel.rand(@kernel.concl(th1))
            let th2 = atn_cmul_conv_1(@kernel.rand(tm1))
            let th3 = @kernel.mk_comb_rule(@equal.ap_term(@kernel.rator(@kernel.rator(tm1)), th2), th2)
            let th4 = @kernel.trans(th3, atn_add_conv(@kernel.rand(@kernel.concl(th3))))
            @kernel.trans(th1, th4)
          } catch {
            Failure(_) => {
              let th1_1 = rewr_1(tm)
              let tm1_1 = @kernel.rand(@kernel.rand(@kernel.concl(th1_1)))
              let th2_1 = atn_cmul_conv_1(@kernel.rand(tm1_1))
              let th3_1 = @kernel.mk_comb_rule(@equal.ap_term(@kernel.rator(@kernel.rator(tm1_1)), th2_1), th2_1)
              let th4_1 = @kernel.trans(th3_1, atn_add_conv(@kernel.rand(@kernel.concl(th3_1))))
              let th5 = @equal.ap_term(@kernel.rator(@kernel.rand(@kernel.concl(th1_1))), th4_1)
              let th6 = @kernel.trans(th5, atn_add_conv(@kernel.rand(@kernel.concl(th5))))
              @kernel.trans(th1_1, th6)
            }
            e => raise e
          }
        }
        e => raise e
      }
    }
  }
  atn_cmul_conv_c.set(atn_cmul_conv_1)
}

///|
let atn_cmul_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("ATN_CMUL_CONV")

///|
/// `ATN_CMUL_CONV`
pub fn atn_cmul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (atn_cmul_conv_c.get())(x)
}

///|
/// ATN_SUB_CONV
fn step_23() -> Unit raise {
  let t623 = @simp.rewrite_tac(@list.List([@realax.real_sub(), @transc.atn_neg()]))
  let pth = @tactics.prove(@term_syntax.parse_term("atn((x : Real)) - atn((y : Real)) == atn(x) + atn(-y)"), t623)
  let t625 = @equal.rand_conv(@equal.rand_conv(@calc_rat.real_rat_neg_conv))
  atn_sub_conv_c.set(@equal.thenc(@equal.thenc(@simp.gen_rewrite_conv(fn(x624 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x624
  }, @list.List([pth])), t625), atn_add_conv))
}

///|
let atn_sub_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("ATN_SUB_CONV")

///|
/// `ATN_SUB_CONV`
pub fn atn_sub_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (atn_sub_conv_c.get())(x)
}

///|
/// MACHIN_CONV
fn step_24() -> Unit raise {
  machin_conv_c.set(@equal.depth_conv(@equal.orelsec(@equal.orelsec(atn_add_conv, atn_sub_conv), atn_cmul_conv)))
}

///|
let machin_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("MACHIN_CONV")

///|
/// `MACHIN_CONV`
pub fn machin_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (machin_conv_c.get())(x)
}

///|
/// `MACHIN_RULE`
pub fn machin_rule(x626 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x626
  @equal.sym(@kernel.trans(machin_conv(tm), @transc.atn_1()))
}

///|
/// MACHIN_1
fn step_25() -> Unit raise {
  machin_1_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(4) * atn(real_of_num(1) / real_of_num(5)) - atn(real_of_num(1) / real_of_num(239))")))
}

///|
let machin_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHIN_1")

///|
/// `MACHIN_1`
pub fn machin_1() -> @kernel.Thm {
  machin_1_c.get()
}

///|
/// MACHIN_2
fn step_26() -> Unit raise {
  machin_2_c.set(@lib.time(machin_rule, @term_syntax.parse_term("atn(real_of_num(1) / real_of_num(2)) + atn(real_of_num(1) / real_of_num(3))")))
}

///|
let machin_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHIN_2")

///|
/// `MACHIN_2`
pub fn machin_2() -> @kernel.Thm {
  machin_2_c.get()
}

///|
/// MACHIN_3
fn step_27() -> Unit raise {
  machin_3_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(2) * atn(real_of_num(1) / real_of_num(2)) - atn(real_of_num(1) / real_of_num(7))")))
}

///|
let machin_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHIN_3")

///|
/// `MACHIN_3`
pub fn machin_3() -> @kernel.Thm {
  machin_3_c.get()
}

///|
/// MACHIN_4
fn step_28() -> Unit raise {
  machin_4_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(2) * atn(real_of_num(1) / real_of_num(3)) + atn(real_of_num(1) / real_of_num(7))")))
}

///|
let machin_4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHIN_4")

///|
/// `MACHIN_4`
pub fn machin_4() -> @kernel.Thm {
  machin_4_c.get()
}

///|
/// EULER
fn step_29() -> Unit raise {
  euler_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(5) * atn(real_of_num(1) / real_of_num(7)) + real_of_num(2) * atn(real_of_num(3) / real_of_num(79))")))
}

///|
let euler_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EULER")

///|
/// `EULER`
pub fn euler() -> @kernel.Thm {
  euler_c.get()
}

///|
/// GAUSS_MACHIN
fn step_30() -> Unit raise {
  gauss_machin_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(12) * atn(real_of_num(1) / real_of_num(18)) + (real_of_num(8) * atn(real_of_num(1) / real_of_num(57)) - real_of_num(5) * atn(real_of_num(1) / real_of_num(239)))")))
}

///|
let gauss_machin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GAUSS_MACHIN")

///|
/// `GAUSS_MACHIN`
pub fn gauss_machin() -> @kernel.Thm {
  gauss_machin_c.get()
}

///|
/// STRASSNITZKY_MACHIN
fn step_31() -> Unit raise {
  strassnitzky_machin_c.set(@lib.time(machin_rule, @term_syntax.parse_term("atn(real_of_num(1) / real_of_num(2)) + (atn(real_of_num(1) / real_of_num(5)) + atn(real_of_num(1) / real_of_num(8)))")))
}

///|
let strassnitzky_machin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STRASSNITZKY_MACHIN")

///|
/// `STRASSNITZKY_MACHIN`
pub fn strassnitzky_machin() -> @kernel.Thm {
  strassnitzky_machin_c.get()
}

///|
/// MACHINLIKE_1
fn step_32() -> Unit raise {
  machinlike_1_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(6) * atn(real_of_num(1) / real_of_num(8)) + (real_of_num(2) * atn(real_of_num(1) / real_of_num(57)) + atn(real_of_num(1) / real_of_num(239)))")))
}

///|
let machinlike_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHINLIKE_1")

///|
/// `MACHINLIKE_1`
pub fn machinlike_1() -> @kernel.Thm {
  machinlike_1_c.get()
}

///|
/// MACHINLIKE_2
fn step_33() -> Unit raise {
  machinlike_2_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(4) * atn(real_of_num(1) / real_of_num(5)) - real_of_num(1) * atn(real_of_num(1) / real_of_num(70)) + atn(real_of_num(1) / real_of_num(99))")))
}

///|
let machinlike_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHINLIKE_2")

///|
/// `MACHINLIKE_2`
pub fn machinlike_2() -> @kernel.Thm {
  machinlike_2_c.get()
}

///|
/// MACHINLIKE_3
fn step_34() -> Unit raise {
  machinlike_3_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(1) * atn(real_of_num(1) / real_of_num(2)) + (real_of_num(1) * atn(real_of_num(1) / real_of_num(5)) + atn(real_of_num(1) / real_of_num(8)))")))
}

///|
let machinlike_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHINLIKE_3")

///|
/// `MACHINLIKE_3`
pub fn machinlike_3() -> @kernel.Thm {
  machinlike_3_c.get()
}

///|
/// MACHINLIKE_4
fn step_35() -> Unit raise {
  machinlike_4_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(8) * atn(real_of_num(1) / real_of_num(10)) - real_of_num(1) * atn(real_of_num(1) / real_of_num(239)) - real_of_num(4) * atn(real_of_num(1) / real_of_num(515))")))
}

///|
let machinlike_4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHINLIKE_4")

///|
/// `MACHINLIKE_4`
pub fn machinlike_4() -> @kernel.Thm {
  machinlike_4_c.get()
}

///|
/// MACHINLIKE_5
fn step_36() -> Unit raise {
  machinlike_5_c.set(@lib.time(machin_rule, @term_syntax.parse_term("real_of_num(5) * atn(real_of_num(1) / real_of_num(7)) + (real_of_num(4) * atn(real_of_num(1) / real_of_num(53)) + real_of_num(2) * atn(real_of_num(1) / real_of_num(4443)))")))
}

///|
let machinlike_5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MACHINLIKE_5")

///|
/// `MACHINLIKE_5`
pub fn machinlike_5() -> @kernel.Thm {
  machinlike_5_c.get()
}

///|
/// `POLY`
pub fn poly(x627 : @list.List[@num.Num], x628 : @num.Num) -> @num.Num raise {
  let l = x627
  let x = x628
  if @list.List::is_empty(l) {
    @num.num_0
  } else {
    let t629 = @num.mult_num(x, poly(@lib.tl(l), x))
    @num.add_num(@lib.hd(l), t629)
  }
}

///|
let atn_approx_conv_c : @lib.Cell[(Int64) -> ((@num.Num) -> @num.Num raise) raise] = @lib.Cell::new("atn_approx_conv")

///|
/// `atn_approx_conv`
pub fn atn_approx_conv(x : Int64) -> ((@num.Num) -> @num.Num raise) raise {
  (atn_approx_conv_c.get())(x)
}

///|
let atn_approx_conv_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("ATN_APPROX_CONV")

///|
/// `ATN_APPROX_CONV`
pub fn atn_approx_conv_v1(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (atn_approx_conv_v1_c.get())(x)
}

///|
/// atn_approx_conv, ATN_APPROX_CONV
fn step_37() -> Unit raise {
  let atn_tm = @term_syntax.parse_term("atn")
  let num_0 = @num.num_of_int64(0L)
  let num_1 = @num.num_of_int64(1L)
  let num_2 = @num.num_of_int64(2L)
  fn log_2(x630 : @num.Num) -> @num.Num raise {
    let x = x630
    if @num.le_num(x, num_1) {
      @num.sub_num(log_2(@num.mult_num(num_2, x)), num_1)
    } else {
      if @num.gt_num(x, num_2) {
        @num.add_num(log_2(@num.div_num(x, num_2)), num_1)
      } else {
        num_1
      }
    }
  }
  let t631 = @simp.simp_tac(@list.List([@transc.atn_0(), @analysis.real_sub_refl(), @calc_int.real_abs_num(), @real.real_le_inv_eq(), @real.real_pow_le(), @analysis.real_pos()]))
  let pth = @tactics.prove(@term_syntax.parse_term("∀ p : Num, abs(atn(real_of_num(0)) - real_of_num(0)) <= inv(pow(real_of_num(2), p))"), t631)
  let atn_approx_conv : (Int64) -> ((@num.Num) -> @num.Num raise) raise = fn(x632 : Int64) -> ((@num.Num) -> @num.Num raise) raise {
    let p = x632
    fn(x633 : @num.Num) -> @num.Num raise {
      let r = x633
      if @num.eq_num(r, num_0) {
        num_0
      } else {
        let k = @num.int64_of_num(@num.minus_num(log_2(@num.abs_num(r))))
        if (k < 1L) {
          raise Failure("atn_approx_conv: argument too big")
        } else {
          let rats = mclaurin_atn_rule(k)(p)
          poly(rats, r)
        }
      }
    }
  }
  let atn_approx_conv_1 : (Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(x634 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let p_1 = x634
    fn(x635 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x635
      let (atm, rtm) = @kernel.dest_comb(tm)
      if (atm != atn_tm) {
        raise Failure("ATN_APPROX_CONV")
      } else {
        let r_1 = @calc_int.rat_of_term(rtm)
        if @num.eq_num(r_1, num_0) {
          @bool.spec(@nums.mk_small_numeral(p_1), pth)
        } else {
          let k_1 = @num.int64_of_num(@num.minus_num(log_2(@num.abs_num(r_1))))
          if (k_1 < 1L) {
            raise Failure("ATN_APPROX_CONV: argument too big")
          } else {
            let th1 = mclaurin_atn_rule_v1(k_1)(p_1)
            let th2 = @bool.spec(rtm, th1)
            let th3 = @bool.mp(th2, @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(@equal.lhand(@kernel.concl(th2)))))
            @equal.conv_rule(@equal.land_conv(@equal.rand_conv(@equal.rand_conv(@calc_rat.real_rat_reduce_conv))), th3)
          }
        }
      }
    }
  }
  let (atn_approx_conv_2, atn_approx_conv_3) = (atn_approx_conv, atn_approx_conv_1)
  atn_approx_conv_c.set(atn_approx_conv_2)
  atn_approx_conv_v1_c.set(atn_approx_conv_3)
}

///|
let pi_approx_rule_c : @lib.Cell[(Int64) -> @num.Num raise] = @lib.Cell::new("pi_approx_rule")

///|
/// `pi_approx_rule`
pub fn pi_approx_rule(x : Int64) -> @num.Num raise {
  (pi_approx_rule_c.get())(x)
}

///|
let pi_approx_rule_v1_c : @lib.Cell[(Int64) -> @kernel.Thm raise] = @lib.Cell::new("PI_APPROX_RULE")

///|
/// `PI_APPROX_RULE`
pub fn pi_approx_rule_v1(x : Int64) -> @kernel.Thm raise {
  (pi_approx_rule_v1_c.get())(x)
}

///|
/// pi_approx_rule, PI_APPROX_RULE
fn step_38() -> Unit raise {
  let t636 = @num.num_of_int64(8L)
  let const_1_8 = @num.div_num(@num.num_of_int64(1L), t636)
  let t637 = @num.num_of_int64(57L)
  let const_1_57 = @num.div_num(@num.num_of_int64(1L), t637)
  let t638 = @num.num_of_int64(239L)
  let const_1_239 = @num.div_num(@num.num_of_int64(1L), t638)
  let const_24 = @num.num_of_int64(24L)
  let const_8 = @num.num_of_int64(8L)
  let const_4 = @num.num_of_int64(4L)
  let tm_1_8 = @term_syntax.parse_term("atn(real_of_num(1) / real_of_num(8))")
  let tm_1_57 = @term_syntax.parse_term("atn(real_of_num(1) / real_of_num(57))")
  let tm_1_239 = @term_syntax.parse_term("atn(real_of_num(1) / real_of_num(239))")
  let q1_tm = @term_syntax.parse_term("(q1 : Num)")
  let q2_tm = @term_syntax.parse_term("(q2 : Num)")
  let p_tm = @term_syntax.parse_term("(p : Num)")
  let t691 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t690 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_add_rdistrib()), @analysis.real_le_rmul_eq(), real_pow2_clauses()]))
  let t689 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_inv_mul(), @realax.real_mul_assoc()]))
  let t688 = @simp.gen_rewrite_tac(fn(x687 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x681 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s682 = @equal.land_conv(x681)
      fn(x683 : @kernel.Term) -> @kernel.Thm raise {
        s682(x683)
      }
    })((fn(x684 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s685 = @equal.once_depth_conv(x684)
      fn(x686 : @kernel.Term) -> @kernel.Thm raise {
        s685(x686)
      }
    })(x687))
  }, @list.List([@arith.add_sym()]))
  let t680 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_ldistrib())]))
  let t679 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x1 : Real) + ((x2 : Real) + (x3 : Real)) - ((y1 : Real) + ((y2 : Real) + (y3 : Real))) == x1 - y1 + (x2 - y2 + (x3 - y3))"))]))
  let t678 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div()), machinlike_1()]))
  let t677 = @simp.gen_rewrite_tac(fn(x676 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x672 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x666 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s667 = @equal.land_conv(x666)
        fn(x668 : @kernel.Term) -> @kernel.Thm raise {
          s667(x668)
        }
      })((fn(x669 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s670 = @equal.rand_conv(x669)
        fn(x671 : @kernel.Term) -> @kernel.Thm raise {
          s670(x671)
        }
      })(x672))
    })((fn(x673 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s674 = @equal.land_conv(x673)
      fn(x675 : @kernel.Term) -> @kernel.Thm raise {
        s674(x675)
      }
    })(x676))
  }, @list.List([@realax.real_mul_sym()]))
  let t665 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t664 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t663 = @simp.rewrite_tac(@list.List([@analysis.real_sub_ldistrib(), @realax.real_add_ldistrib(), @realax.real_mul_assoc()]))
  let t662 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t660 = @equal.gsym(@real.real_pow_add())
  let t661 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul()), t660]))
  let t659 = @simp.rewrite_tac(@list.List([@real.real_abs_inv(), @real.real_abs_pow(), @calc_int.real_abs_num()]))
  let t658 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul())]))
  let t657 = @simp.simp_tac(@list.List([real_pow2_clauses(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)"))]))
  let t656 = @tactics.exists_tac(@term_syntax.parse_term("abs(inv(pow(real_of_num(2), 2)))"))
  let t655 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t654 = @tactics.pop_assum_list(fn(x653 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t652 = @simp.asm_rewrite_tac(@list.List([]))
  let t651 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s646 = @tactics.assume_tac(x645)
    fn(x647 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s646(x647)
    }
  }, fn(x648 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s649 = @tactics.mp_tac(x648)
    fn(x650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s649(x650)
    }
  }))
  let t692 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s640 = @tactics.assume_tac(x639)
    fn(x641 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s640(x641)
    }
  }, fn(x642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s643 = @tactics.mp_tac(x642)
    fn(x644 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s643(x644)
    }
  })), t651), t652), t654), @tactics.strip_tac), t655), t656), t657), t658), t659), t661), t662), t663), t664), t665), t677), t678), t679), t680), bound_sumprod_tac), t688), t689), t690), t691)
  let pth = @tactics.prove(@term_syntax.parse_term("(q1 : Num) == (p : Num) + 5 && (q2 : Num) == p + 6 && abs(atn(real_of_num(1) / real_of_num(8)) - (a1 : Real)) <= inv(pow(real_of_num(2), q1)) && abs(atn(real_of_num(1) / real_of_num(57)) - (a2 : Real)) <= inv(pow(real_of_num(2), q2)) && abs(atn(real_of_num(1) / real_of_num(239)) - (a3 : Real)) <= inv(pow(real_of_num(2), q2)) → abs(pi - (real_of_num(24) * a1 + (real_of_num(8) * a2 + real_of_num(4) * a3))) <= inv(pow(real_of_num(2), p))"), t692)
  let pi_approx_rule : (Int64) -> @num.Num raise = fn(x693 : Int64) -> @num.Num raise {
    let p = x693
    let q1 = (p + 5L)
    let q2 = (p + 6L)
    let a1 = atn_approx_conv(q1)(const_1_8)
    let a2 = atn_approx_conv(q2)(const_1_57)
    let a3 = atn_approx_conv(q2)(const_1_239)
    let t695 = @num.mult_num(const_4, a3)
    let t694 = @num.mult_num(const_8, a2)
    @num.add_num(@num.add_num(@num.mult_num(const_24, a1), t694), t695)
  }
  let pi_approx_rule_1 : (Int64) -> @kernel.Thm raise = fn(x696 : Int64) -> @kernel.Thm raise {
    let p_1 = x696
    let q1_1 = (p_1 + 5L)
    let q2_1 = (p_1 + 6L)
    let th1 = atn_approx_conv_v1(q1_1)(tm_1_8)
    let th2 = atn_approx_conv_v1(q2_1)(tm_1_57)
    let th3 = atn_approx_conv_v1(q2_1)(tm_1_239)
    let t697 = (@nums.mk_small_numeral(q2_1), q2_tm)
    let t698 = (@nums.mk_small_numeral(q1_1), q1_tm)
    let th4 = @kernel.inst_rule(@list.List([(@nums.mk_small_numeral(p_1), p_tm), t698, t697]), pth)
    let th5 = @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@equal.lhand(@kernel.concl(th4)))))
    let th6 = @bool.eqt_elim(@calc_num.num_reduce_conv(@equal.lhand(@kernel.rand(@equal.lhand(@kernel.concl(th4))))))
    let t699 = @lib.end_itlist(@bool.conj, @list.List([th5, th6, th1, th2, th3]))
    let th7 = @drule.match_mp(th4)(t699)
    @equal.conv_rule(@equal.land_conv(@equal.rand_conv(@equal.rand_conv(@calc_rat.real_rat_reduce_conv))), th7)
  }
  let (pi_approx_rule_2, pi_approx_rule_3) = (pi_approx_rule, pi_approx_rule_1)
  pi_approx_rule_c.set(pi_approx_rule_2)
  pi_approx_rule_v1_c.set(pi_approx_rule_3)
}

///|
let pi_approx_binary_rule_c : @lib.Cell[(Int64) -> @num.Num raise] = @lib.Cell::new("pi_approx_binary_rule")

///|
/// `pi_approx_binary_rule`
pub fn pi_approx_binary_rule(x : Int64) -> @num.Num raise {
  (pi_approx_binary_rule_c.get())(x)
}

///|
let pi_approx_binary_rule_v1_c : @lib.Cell[(Int64) -> @kernel.Thm raise] = @lib.Cell::new("PI_APPROX_BINARY_RULE")

///|
/// `PI_APPROX_BINARY_RULE`
pub fn pi_approx_binary_rule_v1(x : Int64) -> @kernel.Thm raise {
  (pi_approx_binary_rule_v1_c.get())(x)
}

///|
/// pi_approx_binary_rule, PI_APPROX_BINARY_RULE
fn step_39() -> Unit raise {
  let t712 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t711 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t710 = @tactics.undisch_tac(@term_syntax.parse_term("abs(pow(real_of_num(2), (p : Num)) * (r : Real) - (a : Real)) <= inv(real_of_num(2))"))
  let t707 = @int.arith_rule(@term_syntax.parse_term("SUC((p : Num)) - p == 1"))
  let t708 = @int.arith_rule(@term_syntax.parse_term("!(SUC((p : Num)) <= p)"))
  let t709 = @simp.simp_tac(@list.List([@real.real_abs_pow(), @calc_int.real_abs_num(), @equal.gsym(@realax.real_div()), @real.real_div_lmul(), @analysis.real_lt_imp_nz(), real_pow2_clauses(), @real.real_div_pow2(), @realax.real_of_num_eq(), @calc_num.arith_eq(), @arith.le_refl(), t708, t707, @arith.sub_refl()]))
  let t706 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_abs_mul()), @analysis.real_sub_ldistrib()]))
  let t705 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)")), real_pow2_thm()]))
  let t704 = @tactics.exists_tac(@term_syntax.parse_term("abs(pow(real_of_num(2), (p : Num)))"))
  let t703 = @tactics.match_mp_tac(@real.real_le_lcancel_imp())
  let t700 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - (r : Real)) <= (q : Real) → abs(r - (r' : Real)) <= (p : Real) - q → abs(x - r') <= p")))
  let t702 = @tactics.first_assum(fn(x701 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t700(x701))
  })
  let t713 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t702), t703), t704), t705), t706), t709), t710), t711), t712)
  let pth = @tactics.prove(@term_syntax.parse_term("abs((x : Real) - (r : Real)) <= inv(pow(real_of_num(2), SUC((p : Num)))) → (∀ a : Real, abs(pow(real_of_num(2), p) * r - a) <= inv(real_of_num(2)) → abs(x - a / pow(real_of_num(2), p)) <= inv(pow(real_of_num(2), p)))"), t713)
  let num_2 = @num.num_of_int64(2L)
  let pi_approx_binary_rule : (Int64) -> @num.Num raise = fn(x714 : Int64) -> @num.Num raise {
    let p = x714
    let ppow = @num.power_num(num_2, @num.num_of_int64(p))
    let r = pi_approx_rule((p + 1L))
    let a = @num.round_num(@num.mult_num(ppow, r))
    @num.div_num(a, ppow)
  }
  let pi_approx_binary_rule_1 : (Int64) -> @kernel.Thm raise = fn(x715 : Int64) -> @kernel.Thm raise {
    let p_1 = x715
    let ppow_1 = @num.power_num(num_2, @num.num_of_int64(p_1))
    let th1 = pi_approx_rule_v1((p_1 + 1L))
    let th2 = @equal.conv_rule(@lib.funpow(3, fn(x716 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s717 = @equal.rand_conv(x716)
      fn(x718 : @kernel.Term) -> @kernel.Thm raise {
        s717(x718)
      }
    }, @calc_num.num_conv), th1)
    let r_1 = @calc_int.rat_of_term(@kernel.rand(@kernel.rand(@equal.lhand(@kernel.concl(th2)))))
    let t719 = @drule.match_mp(pth)(th2)
    let th3 = @bool.spec(@calc_int.mk_realintconst(@num.round_num(@num.mult_num(ppow_1, r_1))), t719)
    let th4 = @bool.mp(th3, @bool.eqt_elim(@calc_rat.real_rat_reduce_conv(@equal.lhand(@kernel.concl(th3)))))
    @equal.conv_rule(@equal.land_conv(@equal.rand_conv(@equal.rand_conv(@calc_rat.real_rat_reduce_conv))), th4)
  }
  let (pi_approx_binary_rule_2, pi_approx_binary_rule_3) = (pi_approx_binary_rule, pi_approx_binary_rule_1)
  pi_approx_binary_rule_c.set(pi_approx_binary_rule_2)
  pi_approx_binary_rule_v1_c.set(pi_approx_binary_rule_3)
}

///|
/// ATN_EXPAND_CONV
fn step_40() -> Unit raise {
  let num_0 = @num.num_of_int64(0L)
  let num_1 = @num.num_of_int64(1L)
  let num_2 = @num.num_of_int64(2L)
  let t720 = @num.num_of_int64(8L)
  let eighth = @num.div_num(@num.num_of_int64(1L), t720)
  let atn_tm = @term_syntax.parse_term("atn")
  let eighth_tm = @term_syntax.parse_term("real_of_num(1) / real_of_num(8)")
  let t721 = @term_syntax.parse_term("real_mul")
  let mk_mul : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(x724 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise {
    fn(x725 : @kernel.Term) -> @kernel.Term raise {
      ((x722 : @kernel.Term, x723 : @kernel.Term) => @basics.mk_binop(t721, x722, x723))(x724, x725)
    }
  }
  let t726 = @term_syntax.parse_term("real_add")
  let mk_add : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(x729 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise {
    fn(x730 : @kernel.Term) -> @kernel.Term raise {
      ((x727 : @kernel.Term, x728 : @kernel.Term) => @basics.mk_binop(t726, x727, x728))(x729, x730)
    }
  }
  let amp_tm = @term_syntax.parse_term("real_of_num")
  fn homein(x731 : Int64, x732 : @num.Num) -> ((@num.Num, Int64)) raise {
    let n = x731
    let x = x732
    let t733 = @num.add_num(num_1, @num.mult_num(x, eighth))
    let x_p = @num.div_num(@num.sub_num(x, eighth), t733)
    if @num.lt_num(x_p, num_0) {
      let t734 = @num.abs_num(x)
      if @num.lt_num(@num.abs_num(x_p), t734) {
        (x_p, (n + 1L))
      } else {
        (x, n)
      }
    } else {
      homein((n + 1L), x_p)
    }
  }
  let home_in : (@num.Num) -> (@num.Num, Int64) raise = (x735 : @num.Num) => homein(0L, x735)
  atn_expand_conv_c.set(fn(x736 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x736
    let (ltm, rtm) = @kernel.dest_comb(tm)
    if (ltm != atn_tm) {
      raise Failure("ATN_EXPAND_CONV")
    } else {
      let r = @calc_int.rat_of_term(rtm)
      let (x_1, n_1) = home_in(r)
      let t738 = @kernel.mk_comb(atn_tm, @calc_int.term_of_rat(x_1))
      let t737 = @kernel.mk_comb(atn_tm, eighth_tm)
      let xtm = mk_add(mk_mul(@kernel.mk_comb(amp_tm, @nums.mk_small_numeral(n_1)))(t737))(t738)
      @equal.sym(machin_conv(xtm))
    }
  })
}

///|
let atn_expand_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("ATN_EXPAND_CONV")

///|
/// `ATN_EXPAND_CONV`
pub fn atn_expand_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (atn_expand_conv_c.get())(x)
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
}
