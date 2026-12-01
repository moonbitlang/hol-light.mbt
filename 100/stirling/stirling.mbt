// Translated from upstream 100/stirling.ml; edit this file directly.

///|
/// 100/stirling.ml:8
fn step_1() -> Unit raise {
  @preterm.override_interface("-->", @term_syntax.parse_term("tends_num_real"))
}

///|
/// ODDEVEN_INDUCT
fn step_2() -> Unit raise {
  let t5 = @simp.asm_simp_tac(@list.List([@calc_num.arith()]))
  let t4 = @simp.asm_simp_tac(@list.List([@arith.add1(), @equal.gsym(@arith.add_assoc())]))
  let t3 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (P : (Num) -> Bool)(n) && P(n + 1)"), fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1
    @meson.meson_tac(@list.List([th]))
  })
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t3), @nums.induct_tac), t4), t5)
  oddeven_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && P(1) && (∀ n : Num, P(n) → P(n + 2)) → (∀ n : Num, P(n))"), t6))
}

///|
let oddeven_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ODDEVEN_INDUCT")

///|
/// `ODDEVEN_INDUCT`
pub fn oddeven_induct() -> @kernel.Thm {
  oddeven_induct_c.get()
}

///|
/// LN_LIM_BOUND
fn step_3() -> Unit raise {
  let t39 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (t : Real)"))
  let t38 = @simp.rewrite_tac(@list.List([@analysis.real_pos()]))
  let t37 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t36 = @simp.gen_rewrite_tac(fn(x33 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s34 = @equal.land_conv(x33)
    fn(x35 : @kernel.Term) -> @kernel.Thm raise {
      s34(x35)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t32 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t31 = @tactics.match_mp_tac(@real.real_inv_le_1())
  let t30 = @simp.rewrite_tac(@list.List([@real.real_abs_inv()]))
  let t29 = @simp.asm_simp_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_le_inv_eq(), @analysis.real_pos()]))
  let t28 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t27 = @simp.gen_rewrite_tac(fn(x24 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s25 = @equal.rand_conv(x24)
    fn(x26 : @kernel.Term) -> @kernel.Thm raise {
      s25(x26)
    }
  }, @list.List([@equal.gsym(@realax.real_mul_lid())]))
  let t23 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t22 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t21 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t20 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t19 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t18 = @simp.once_rewrite_tac(@list.List([@real.real_inv_mul()]))
  let t17 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_neg(), @real.real_abs_mul()]))
  let t16 = @simp.asm_simp_tac(@list.List([@analysis.real_mul_rinv(), @realax.real_of_num_eq(), @calc_num.arith(), @realax.real_mul_lid()]))
  let t15 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * -((i : Real) * i * (a : Real)) == -(n * i * (a * i))"))]))
  let t14 = @simp.asm_simp_tac(@list.List([@realax.real_of_num_eq(), @calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → x * (inv(x) + (a : Real)) - real_of_num(1) == x * a"))]))
  let t13 = @simp.rewrite_tac(@list.List([@real.real_pow_1(), @realarith.real_pow_2(), @calc_int.real_mul_lneg(), @calc_int.real_mul_rneg(), @analysis.real_neg_neg(), @realax.real_mul_lid(), @real.real_inv_1(), @calc_int.real_pow_neg(), @real.real_pow_one(), @calc_num.arith(), @analysis.real_mul_rid()]))
  let t12 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_inv_0(), @analysis.real_mul_rzero(), @realax.real_add_lid()]))
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Real)"))(@tactics.strip_assume_tac))
  let t9 = @simp.asm_simp_tac(@list.List([@analysis.sum_2(), @real.real_lt_div(), @real.real_of_num_lt(), @arith.lt_nz(), @calc_num.arith()]))
  let t7 = @term_syntax.parse_term("2")
  let t8 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(1) / real_of_num((n : Num))"), t7]), @transc.mclaurin_ln_pos()))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t8), t9), t10), t11), t12), t13), t14), t15), t16), t17), t18), t19), t20), t21), t22), t23), t27), t28), t29), t30), t31), t32), t36), t37), t38), t39), @calc_rat.real_arith_tac)
  ln_lim_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → abs(real_of_num(n) * ln(real_of_num(1) + real_of_num(1) / real_of_num(n)) - real_of_num(1)) <= real_of_num(1) / (real_of_num(2) * real_of_num(n))"), t40))
}

///|
let ln_lim_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_LIM_BOUND")

///|
/// `LN_LIM_BOUND`
pub fn ln_lim_bound() -> @kernel.Thm {
  ln_lim_bound_c.get()
}

///|
/// LN_LIM_LEMMA
fn step_4() -> Unit raise {
  let t66 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t65 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t64 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t63 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_abs_inv()]))
  let t62 = @simp.asm_simp_tac(@list.List([ln_lim_bound()]))
  let t61 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / (real_of_num(2) * real_of_num((n : Num)))"))
  let t60 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t59 = @tactics.repeat_tac(@tactics.strip_tac)
  let t58 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) >= 1) == !(n == 0)"))]))
  let t57 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t56 = @simp.rewrite_tac(@list.List([@analysis.seq_harmonic()]))
  let t55 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(1) / real_of_num(n)"))
  let t54 = @tactics.match_mp_tac(@analysis.seq_le_0())
  let t53 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t52 = @tactics.match_mp_tac(@analysis.seq_add())
  let t51 = @simp.gen_rewrite_tac(fn(x48 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s49 = @equal.rand_conv(x48)
    fn(x50 : @kernel.Term) -> @kernel.Thm raise {
      s49(x50)
    }
  }, @list.List([@equal.gsym(@realax.real_add_lid())]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x47 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x41 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s42 = @equal.land_conv(x41)
      fn(x43 : @kernel.Term) -> @kernel.Thm raise {
        s42(x43)
      }
    })((fn(x44 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s45 = @equal.binder_conv(x44)
      fn(x46 : @kernel.Term) -> @kernel.Thm raise {
        s45(x46)
      }
    })(x47))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == a - real_of_num(1) + real_of_num(1)"))])), t51), t52), t53), t54), t55), t56), t57), t58), t59), t60), t61), t62), t63), t64), t65), t66), @calc_rat.real_arith_tac)
  ln_lim_lemma_c.set(@tactics.prove(@term_syntax.parse_term("tends_num_real((n : Num) => real_of_num(n) * ln(real_of_num(1) + real_of_num(1) / real_of_num(n)), real_of_num(1))"), t67))
}

///|
let ln_lim_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_LIM_LEMMA")

///|
/// `LN_LIM_LEMMA`
pub fn ln_lim_lemma() -> @kernel.Thm {
  ln_lim_lemma_c.get()
}

///|
/// POSITIVE_DIFF_LEMMA
fn step_5() -> Unit raise {
  let t123 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t122 = @simp.asm_rewrite_tac(@list.List([]))
  let t121 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) < real_of_num(0) && (z : Real) < y → abs(z) < -y → false")))
  let t117 = @term_syntax.parse_term("(n : Num) + ((p : Num) + 2)")
  let t120 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s115 = @tactics.mp_tac(x114)
      fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s115(x116)
      }
    })(((x118 : @kernel.Thm) => @bool.spec(t117, x118))(x119))
  }))
  let t113 = @simp.asm_rewrite_tac(@list.List([@analysis.real_sub_rzero(), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < -(x : Real)) == (x < real_of_num(0))"))]))
  let t109 = @term_syntax.parse_term("-(f : (Real) -> Real)(real_of_num((n : Num) + 1))")
  let t112 = @tactics.disch_then(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s107 = @tactics.mp_tac(x106)
      fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s107(x108)
      }
    })(((x110 : @kernel.Thm) => @bool.spec(t109, x110))(x111))
  })
  let t103 = @simp.gen_rewrite_rule(fn(x102 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x102
  }, @list.List([@analysis.seq()]))
  let t105 = @tactics.first_x_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t103(x104))
  })
  let t97 = @list.List([@int.arith_tac, @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(f : (Real) -> Real)(real_of_num((n : Num))) <= real_of_num(0)")), @calc_rat.real_arith_tac)])
  let t93 = @term_syntax.parse_term("(n : Num) + 1")
  let t94 = @list.List([@term_syntax.parse_term("(n : Num)"), t93])
  let t98 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.first_assum(fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s91 = @tactics.mp_tac(x90)
      fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s91(x92)
      }
    })(((x95 : @kernel.Thm) => @bool.specl(t94, x95))(x96))
  }), @tactics.ants_tac), t97), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Real) -> Real)(real_of_num((n : Num) + 1)) < real_of_num(0)"), fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s87 = @tactics.assume_tac(x86)
    fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s87(x88)
    }
  })
  let t84 = @meson.asm_meson_tac(@list.List([@arith.lt_nz(), @arith.lte_trans(), @real.real_of_num_lt(), @realarith.real_lt_trans()]))
  let t83 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < -(x : Real)) == (x < real_of_num(0))"))]))
  let t82 = @simp.asm_rewrite_tac(@list.List([@analysis.real_sub_lt(), @real.real_of_num_lt()]))
  let t81 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t80 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (z : Real) * -(y : Real) → z * y + (a : Real) < a")))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t78 = @simp.rewrite_tac(@list.List([@real.real_eq_sub_radd()]))
  let t77 = @list.List([@meson.asm_meson_tac(@list.List([@arith.lt_nz(), @arith.lte_trans(), @real.real_of_num_lt(), @analysis.real_lte_trans()])), @tactics.all_tac])
  let t73 = @term_syntax.parse_term("real_of_num((p : Num))")
  let t74 = @term_syntax.parse_term("real_of_num((m : Num))")
  let t75 = @term_syntax.parse_term("(f' : (Real) -> Real)")
  let t76 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t75, t74, t73]), @analysis.mvt_alt()))
  let t85 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t76), @tactics.ants_tac), t77), t78), @tactics.strip_tac), t79), t80), t81), t82), t83), t84), @tactics.all_tac])
  let t72 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ p : Num, (n : Num) <= m && m < p → (f : (Real) -> Real)(real_of_num(p)) < f(real_of_num(m))"), fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s70 = @tactics.assume_tac(x69)
    fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s70(x71)
    }
  })
  let t68 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_not_le())]))
  let t124 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t68), @tactics.disch_tac), t72), t85), t89), t98), t105), t112), t113), t120), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t121), t122), t123), @int.arith_tac)
  positive_diff_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ f' : (Real) -> Real, (∀ x : Real, real_of_num(0) < x → diffl(f, f'(x), x) && f'(x) < real_of_num(0)) && tends_num_real((n : Num) => f(real_of_num(n)), real_of_num(0)) → (∀ n : Num, !(n == 0) → real_of_num(0) < f(real_of_num(n)))"), t124))
}

///|
let positive_diff_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_DIFF_LEMMA")

///|
/// `POSITIVE_DIFF_LEMMA`
pub fn positive_diff_lemma() -> @kernel.Thm {
  positive_diff_lemma_c.get()
}

///|
/// stirling
fn step_6() -> Unit raise {
  stirling_c.set(@pair.new_definition(@term_syntax.parse_term("(stirling : (Num) -> Real)((n : Num)) == ln(real_of_num(FACT(n))) - ((real_of_num(n) + real_of_num(1) / real_of_num(2)) * ln(real_of_num(n)) - real_of_num(n))")))
}

///|
let stirling_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("stirling")

///|
/// `stirling`
pub fn stirling() -> @kernel.Thm {
  stirling_c.get()
}

///|
/// STIRLING_DIFF
fn step_7() -> Unit raise {
  let t132 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t131 = @simp.asm_simp_tac(@list.List([@transc.ln_div(), @real.real_of_num_lt(), @arith.add_eq_0(), @calc_num.arith(), @arith.lt_nz()]))
  let t130 = @simp.simp_tac(@list.List([@transc.ln_mul(), @arith.fact_lt(), @arith.add_eq_0(), @calc_num.arith(), @arith.lt_nz(), @real.real_of_num_lt()]))
  let t128 = @equal.gsym(@realax.real_of_num_mul())
  let t129 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@arith.add1()]))(@arith.fact()), t128]))
  let t127 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add()]))
  let t126 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(f' : Real) - (f : Real) + (x : Real) == (nl' : Real) - (nl : Real) && (n' : Real) == (n : Real) + real_of_num(1) → f - (nl - n) - (f' - (nl' - n')) == x - real_of_num(1)")))
  let t125 = @simp.rewrite_tac(@list.List([stirling()]))
  let t133 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t125), t126), t127), t129), t130), t131), t132), @calc_rat.real_arith_tac)
  stirling_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → stirling(n) - stirling(n + 1) == (real_of_num(n) + real_of_num(1) / real_of_num(2)) * ln((real_of_num(n) + real_of_num(1)) / real_of_num(n)) - real_of_num(1)"), t133))
}

///|
let stirling_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_DIFF")

///|
/// `STIRLING_DIFF`
pub fn stirling_diff() -> @kernel.Thm {
  stirling_diff_c.get()
}

///|
/// STIRLING_DELTA_DERIV
fn step_8() -> Unit raise {
  let t152 = @tactics.conv_tac(@calc_rat.real_field)
  let t151 = @tactics.pop_assum(fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s149 = @tactics.mp_tac(x148)
    fn(x150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s149(x150)
    }
  })
  let t147 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t146 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t144 = @tactics.conv_tac(@calc_rat.real_field)
  let t143 = @tactics.pop_assum(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s141 = @tactics.mp_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  })
  let t139 = @tactics.try_tac(@tactics.match_mp_tac(@real.real_lt_div()))
  let t145 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t139), t143), t144), @tactics.all_tac])
  let t138 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x134
      let t136 = @transc.diff_conv(@equal.lhand(@kernel.rator(w)))
      @tactics.mp_tac(@bool.spec(@kernel.rand(w), t136))
    })(x137)(x137)
  }), t138), @tactics.ants_tac), t145), t146), @tactics.ap_thm_tac), @tactics.ap_term_tac), t147), t151), t152)
  stirling_delta_deriv_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → diffl((x : Real) => ln((x + real_of_num(1)) / x) - real_of_num(1) / (x + real_of_num(1) / real_of_num(2)), -real_of_num(1) / (x * ((x + real_of_num(1)) * pow(real_of_num(2) * x + real_of_num(1), 2))), x)"), t153))
}

///|
let stirling_delta_deriv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_DELTA_DERIV")

///|
/// `STIRLING_DELTA_DERIV`
pub fn stirling_delta_deriv() -> @kernel.Thm {
  stirling_delta_deriv_c.get()
}

///|
/// STIRLING_DELTA_LIMIT
fn step_9() -> Unit raise {
  let t172 = @tactics.pop_assum(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s170 = @tactics.mp_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  })
  let t168 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t173 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()])), t168), t172), @calc_rat.real_arith_tac)
  let t174 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_le_div()), @calc_rat.real_arith_tac)
  let t167 = @simp.asm_simp_tac(@list.List([@real.real_le_div(), @analysis.real_pos()]))
  let t166 = @tactics.match_mp_tac(@transc.ln_le())
  let t175 = @tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → (x + real_of_num(1)) / x == real_of_num(1) + real_of_num(1) / x"))])), t166), t167)
  let t165 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x"))]))
  let t176 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transc.ln_pos()), t165), @calc_rat.real_arith_tac), t175, t174, t173])
  let t164 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (y : Real) → abs(x) <= abs(y)")))
  let t163 = @simp.rewrite_tac(@list.List([@arith.ge(), @equal.gsym(@realax.real_of_num_le())]))
  let t162 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t161 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t160 = @simp.rewrite_tac(@list.List([@analysis.seq_harmonic()]))
  let t159 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(1) / real_of_num(n)"))
  let t158 = @tactics.match_mp_tac(@analysis.seq_le_0())
  let t157 = @tactics.match_mp_tac(@analysis.seq_sub())
  let t177 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x154 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s155 = @equal.rand_conv(x154)
    fn(x156 : @kernel.Term) -> @kernel.Thm raise {
      s155(x156)
    }
  }, @list.List([@equal.gsym(@analysis.real_sub_rzero())])), t157), @tactics.conj_tac), t158), t159), t160), t161), t162), t163), @tactics.disch_tac), t164), @tactics.conj_tac), t176)
  stirling_delta_limit_c.set(@tactics.prove(@term_syntax.parse_term("tends_num_real((n : Num) => ln((real_of_num(n) + real_of_num(1)) / real_of_num(n)) - real_of_num(1) / (real_of_num(n) + real_of_num(1) / real_of_num(2)), real_of_num(0))"), t177))
}

///|
let stirling_delta_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_DELTA_LIMIT")

///|
/// `STIRLING_DELTA_LIMIT`
pub fn stirling_delta_limit() -> @kernel.Thm {
  stirling_delta_limit_c.get()
}

///|
/// STIRLING_DECREASES
fn step_10() -> Unit raise {
  let t195 = @tactics.pop_assum(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s193 = @tactics.mp_tac(x192)
    fn(x194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s193(x194)
    }
  })
  let t191 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_mul()), @tactics.conj_tac))
  let t190 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t189 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) < real_of_num(0)) == (real_of_num(0) < x)")), @real.real_lt_inv_eq()]))
  let t188 = @simp.rewrite_tac(@list.List([@realax.real_div(), @calc_int.real_mul_lneg(), @realax.real_mul_lid()]))
  let t187 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t186 = @simp.simp_tac(@list.List([stirling_delta_deriv(), stirling_delta_limit()]))
  let t185 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => -real_of_num(1) / (x * ((x + real_of_num(1)) * pow(real_of_num(2) * x + real_of_num(1), 2)))"))
  let t184 = @tactics.match_mp_tac(positive_diff_lemma())
  let t183 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_lt())]))
  let t181 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1) / real_of_num(2)"))
  let t182 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_lt_ldiv_eq()), t181]))
  let t180 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t179 = @simp.rewrite_tac(@list.List([@analysis.real_sub_lt()]))
  let t178 = @simp.simp_tac(@list.List([stirling_diff()]))
  let t196 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_lt())])), t178), t179), t180), t182), t183), t184), t185), t186), t187), @tactics.disch_tac), t188), t189), t190), t191), t195), @calc_rat.real_arith_tac)
  stirling_decreases_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → stirling(n + 1) < stirling(n)"), t196))
}

///|
let stirling_decreases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_DECREASES")

///|
/// `STIRLING_DECREASES`
pub fn stirling_decreases() -> @kernel.Thm {
  stirling_decreases_c.get()
}

///|
/// OTHER_DERIV_LEMMA
fn step_11() -> Unit raise {
  let t213 = @tactics.conv_tac(@calc_rat.real_field)
  let t212 = @tactics.pop_assum(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s210 = @tactics.mp_tac(x209)
    fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s210(x211)
    }
  })
  let t208 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t207 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t205 = @tactics.pop_assum(fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s203 = @tactics.mp_tac(x202)
    fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s203(x204)
    }
  })
  let t206 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.real_entire()])), t205), @int.arith_tac), @tactics.all_tac])
  let t201 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t214 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x197
      let t199 = @transc.diff_conv(@equal.lhand(@kernel.rator(w)))
      @tactics.mp_tac(@bool.spec(@kernel.rand(w), t199))
    })(x200)(x200)
  }), t201), @tactics.ants_tac), t206), t207), @tactics.ap_thm_tac), @tactics.ap_term_tac), t208), t212), t213)
  other_deriv_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → diffl((x : Real) => real_of_num(1) / (real_of_num(12) * (x * ((x + real_of_num(1)) * (x + real_of_num(1) / real_of_num(2))))), -(real_of_num(3) * pow(x, 2) + (real_of_num(3) * x + real_of_num(1) / real_of_num(2))) / (real_of_num(12) * pow(x * ((x + real_of_num(1)) * (x + real_of_num(1) / real_of_num(2))), 2)), x)"), t214))
}

///|
let other_deriv_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OTHER_DERIV_LEMMA")

///|
/// `OTHER_DERIV_LEMMA`
pub fn other_deriv_lemma() -> @kernel.Thm {
  other_deriv_lemma_c.get()
}

///|
/// STIRLING_INCREASES
fn step_12() -> Unit raise {
  let t285 = @tactics.pop_assum(fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s283 = @tactics.mp_tac(x282)
    fn(x284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s283(x284)
    }
  })
  let t281 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_mul()), @tactics.conj_tac))
  let t280 = @simp.rewrite_tac(@list.List([@real.real_lt_inv_eq(), @realarith.real_pow_2()]))
  let t279 = @tactics.match_mp_tac(@real.real_lt_rmul())
  let t278 = @simp.once_rewrite_tac(@list.List([@realax.real_div()]))
  let t276 = @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(1) / (x * ((x + real_of_num(1)) * pow(real_of_num(2) * x + real_of_num(1), 2))) == real_of_num(3) * (x * (x + real_of_num(1))) / (real_of_num(12) * (x * ((x + real_of_num(1)) * (x + real_of_num(1) / real_of_num(2))) * (x * ((x + real_of_num(1)) * (x + real_of_num(1) / real_of_num(2))))))"))
  let t277 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), t276]))
  let t275 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) < real_of_num(0)) == (a < b)"))]))
  let t273 = @simp.asm_simp_tac(@list.List([stirling_delta_deriv(), other_deriv_lemma()]))
  let t272 = @tactics.match_mp_tac(@analysis.diff_sub())
  let t274 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x269 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s270 = @equal.land_conv(x269)
    fn(x271 : @kernel.Term) -> @kernel.Thm raise {
      s270(x271)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / (x : Real) - (y : Real) / (z : Real) == -y / z - -real_of_num(1) / x"))])), t272), t273), @tactics.all_tac])
  let t268 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t266 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add(), @realax.real_of_num_mul(), @calc_num.arith(), @arith.mult_clauses()]))
  let t260 = @term_syntax.parse_term("6")
  let t261 = @list.List([@term_syntax.parse_term("12"), t260])
  let t264 = @tactics.disch_then(fn(x263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x257 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s258 = @tactics.mp_tac(x257)
      fn(x259 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s258(x259)
      }
    })(((x262 : @kernel.Thm) => @bool.specl(t261, x262))(x263))
  })
  let t253 = @term_syntax.parse_term("1")
  let t254 = @list.List([@term_syntax.parse_term("1"), t253])
  let t265 = @list.List([@tactics.disch_then(fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s251 = @tactics.mp_tac(x250)
      fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s251(x252)
      }
    })(((x255 : @kernel.Thm) => @bool.specl(t254, x255))(x256))
  }), t264])
  let t247 = @drule.match_mp(@analysis.seq_subseq())
  let t249 = @tactics.disch_then(fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x244 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s245 = @tactics.mp_tac(x244)
      fn(x246 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s245(x246)
      }
    })(t247(x248))
  })
  let t243 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t242 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(1)"), @analysis.seq_harmonic()))
  let t241 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.seq_mul()), @tactics.conj_tac))
  let t240 = @simp.gen_rewrite_tac(fn(x237 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s238 = @equal.rand_conv(x237)
    fn(x239 : @kernel.Term) -> @kernel.Thm raise {
      s238(x239)
    }
  }, @list.List([@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("real_of_num(0) * (real_of_num(0) * real_of_num(0))")))]))
  let t236 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("inv(real_of_num(12)) * ((x : Real) * ((y : Real) * inv(real_of_num((n : Num)) + inv(real_of_num(2))))) == x * (y * inv(real_of_num(12) * real_of_num(n) + real_of_num(6)))"))]))
  let t235 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @realax.real_mul_lid()]))
  let t234 = @simp.rewrite_tac(@list.List([stirling_delta_limit()]))
  let t233 = @tactics.match_mp_tac(@analysis.seq_sub())
  let t267 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x230 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s231 = @equal.rand_conv(x230)
    fn(x232 : @kernel.Term) -> @kernel.Thm raise {
      s231(x232)
    }
  }, @list.List([@equal.gsym(@analysis.real_sub_rzero())])), t233), t234), t235), t236), t240), t241), t242), t243), t249), t265), t266)])
  let t229 = @simp.rewrite_tac(@list.List([]))
  let t228 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => real_of_num(1) / (x * ((x + real_of_num(1)) * pow(real_of_num(2) * x + real_of_num(1), 2))) - (real_of_num(3) * pow(x, 2) + (real_of_num(3) * x + real_of_num(1) / real_of_num(2))) / (real_of_num(12) * pow(x * ((x + real_of_num(1)) * (x + real_of_num(1) / real_of_num(2))), 2))"))
  let t227 = @tactics.match_mp_tac(positive_diff_lemma())
  let t226 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t224 = @equal.gsym(@real.real_inv_mul())
  let t225 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc()), t224]))
  let t223 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < (b : Real) + (c : Real)) == (real_of_num(0) < b - (a - c))"))]))
  let t222 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) / (x : Real) + real_of_num(1)) / (y : Real) == real_of_num(1) / x / y + real_of_num(1) / y"))]))
  let t220 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1) / real_of_num(2)"))
  let t221 = @simp.simp_tac(@list.List([@equal.gsym(@real.real_lt_rdiv_eq()), t220]))
  let t219 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (b : Real) - real_of_num(1) < (c : Real)) == (b * a < c + real_of_num(1))"))]))
  let t218 = @simp.simp_tac(@list.List([@realax.real_of_num_eq(), stirling_diff()]))
  let t217 = @simp.simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!(real_of_num((n : Num)) == real_of_num(0)) → real_of_num(1) / (real_of_num(12) * real_of_num(n)) - real_of_num(1) / (real_of_num(12) * (real_of_num(n) + real_of_num(1))) == real_of_num(1) / (real_of_num(12) * (real_of_num(n) * (real_of_num(n) + real_of_num(1))))"))]))
  let t216 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) > (c : Real) - (d : Real)) == (c - a < d - b)"))]))
  let t215 = @equal.gsym(@realax.real_of_num_add())
  let t286 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq()), t215])), t216), t217), t218), t219), t221), t222), t223), t225), t226), t227), t228), t229), @tactics.conj_tac), t267), t268), @tactics.disch_tac), @tactics.conj_tac), t274), t275), t277), t278), t279), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t280), t281), t285), @calc_rat.real_arith_tac)
  stirling_increases_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → stirling(n + 1) - real_of_num(1) / (real_of_num(12) * real_of_num(n + 1)) > stirling(n) - real_of_num(1) / (real_of_num(12) * real_of_num(n))"), t286))
}

///|
let stirling_increases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_INCREASES")

///|
/// `STIRLING_INCREASES`
pub fn stirling_increases() -> @kernel.Thm {
  stirling_increases_c.get()
}

///|
/// STIRLING_UPPERBOUND
fn step_13() -> Unit raise {
  let t295 = @tactics.match_mp_tac(stirling_decreases())
  let t294 = @tactics.match_mp_tac(@analysis.real_lt_imp_le())
  let t293 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == SUC(n) + 1"))]))
  let t292 = @simp.asm_rewrite_tac(@list.List([]))
  let t291 = @tactics.exists_tac(@term_syntax.parse_term("stirling(SUC((n : Num)))"))
  let t290 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t289 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t288 = @simp.rewrite_tac(@list.List([@transc.ln_1()]))
  let t287 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t296 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([stirling()])), t287), t288), t289), @tactics.all_tac])), t290), t291), t292), t293), t294), t295), @int.arith_tac)
  stirling_upperbound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, stirling(SUC(n)) <= real_of_num(1)"), t296))
}

///|
let stirling_upperbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_UPPERBOUND")

///|
/// `STIRLING_UPPERBOUND`
pub fn stirling_upperbound() -> @kernel.Thm {
  stirling_upperbound_c.get()
}

///|
/// STIRLING_LOWERBOUND
fn step_14() -> Unit raise {
  let t312 = @tactics.match_mp_tac(stirling_increases())
  let t311 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) > (a : Real) → a <= b")))
  let t310 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == SUC(n) + 1"))]))
  let t309 = @simp.asm_rewrite_tac(@list.List([]))
  let t308 = @tactics.exists_tac(@term_syntax.parse_term("stirling(SUC((n : Num))) - real_of_num(1) / (real_of_num(12) * real_of_num(SUC(n)))"))
  let t307 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t305 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t304 = @simp.rewrite_tac(@list.List([@transc.ln_1()]))
  let t303 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t306 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([stirling()])), t303), t304), t305), @tactics.all_tac])
  let t301 = @term_syntax.parse_term("(n : Num)")
  let t302 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t301)
  let t299 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @analysis.real_pos()]))
  let t298 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_le_inv_eq()]))
  let t300 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) <= a) == (real_of_num(0) <= b)"))])), t298), t299)])
  let t297 = @tactics.exists_tac(@term_syntax.parse_term("stirling(SUC((n : Num))) - real_of_num(1) / (real_of_num(12) * real_of_num(SUC(n)))"))
  let t313 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@analysis.real_le_trans())), t297), @tactics.conj_tac), t300), t302), @nums.induct_tac), t306), t307), t308), t309), t310), t311), t312), @int.arith_tac)
  stirling_lowerbound_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, -real_of_num(1) <= stirling(SUC(n))"), t313))
}

///|
let stirling_lowerbound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_LOWERBOUND")

///|
/// `STIRLING_LOWERBOUND`
pub fn stirling_lowerbound() -> @kernel.Thm {
  stirling_lowerbound_c.get()
}

///|
/// STIRLING_MONO
fn step_15() -> Unit raise {
  let t330 = @simp.asm_simp_tac(@list.List([@arith.add1(), @analysis.real_lt_imp_le(), stirling_decreases(), @arith.add_eq_0()]))
  let t329 = @tactics.exists_tac(@term_syntax.parse_term("stirling((m : Num) + (d : Num))"))
  let t328 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t327 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @analysis.real_le_refl()]))
  let t325 = @term_syntax.parse_term("(d : Num)")
  let t326 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t325)
  let t324 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s322 = @tactics.subst1_tac(x321)
    fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s322(x323)
    }
  }))
  let t318 = @simp.gen_rewrite_rule(fn(x317 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x317
  }, @list.List([@arith.le_exists()]))
  let t320 = @tactics.first_x_assum(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x314 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s315 = @tactics.mp_tac(x314)
      fn(x316 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s315(x316)
      }
    })(t318(x319))
  })
  let t331 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t320), t324), t326), @nums.induct_tac), t327), t328), t329), t330)
  stirling_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m == 0) && m <= n → stirling(n) <= stirling(m)"), t331))
}

///|
let stirling_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_MONO")

///|
/// `STIRLING_MONO`
pub fn stirling_mono() -> @kernel.Thm {
  stirling_mono_c.get()
}

///|
/// STIRLING_CONVERGES
fn step_16() -> Unit raise {
  let t348 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) <= (x : Real) && x <= real_of_num(1) → abs(x) < real_of_num(2)")), stirling_upperbound(), stirling_lowerbound()]))
  let t347 = @simp.rewrite_tac(@list.List([@arith.le_0()]))
  let t345 = @term_syntax.parse_term("0")
  let t346 = @tactics.map_every(fn(x342 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s343 = @tactics.exists_tac(x342)
    fn(x344 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s343(x344)
    }
  }, @list.List([@term_syntax.parse_term("real_of_num(2)"), t345]))
  let t341 = @simp.rewrite_tac(@list.List([@analysis.mr1_bounded(), @arith.ge(), @arith.le_refl()]))
  let t339 = @tactics.pop_assum(fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s337 = @tactics.mp_tac(x336)
    fn(x338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s337(x338)
    }
  })
  let t335 = @tactics.match_mp_tac(stirling_mono())
  let t334 = @tactics.repeat_tac(@tactics.gen_tac)
  let t340 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.mono(), @realax.real_ge()])), @tactics.disj2_tac), t334), @tactics.disch_tac), t335), t339), @int.arith_tac)])
  let t333 = @tactics.match_mp_tac(@analysis.seq_bconv())
  let t332 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.convergent())]))
  let t349 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@analysis.seq_suc()])), t332), t333), @tactics.conj_tac), t340), t341), t346), t347), t348)
  stirling_converges_c.set(@tactics.prove(@term_syntax.parse_term("∃ c : Real, tends_num_real(stirling, c)"), t349))
}

///|
let stirling_converges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING_CONVERGES")

///|
/// `STIRLING_CONVERGES`
pub fn stirling_converges() -> @kernel.Thm {
  stirling_converges_c.get()
}

///|
let pi2_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PI2_LT")

///|
/// `PI2_LT`
pub fn pi2_lt() -> @kernel.Thm {
  pi2_lt_c.get()
}

///|
let pi2_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PI2_LE")

///|
/// `PI2_LE`
pub fn pi2_le() -> @kernel.Thm {
  pi2_le_c.get()
}

///|
let pi2_nz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PI2_NZ")

///|
/// `PI2_NZ`
pub fn pi2_nz() -> @kernel.Thm {
  pi2_nz_c.get()
}

///|
/// PI2_LT, PI2_LE, PI2_NZ
fn step_17() -> Unit raise {
  let t351 = @tactics.then_tac(@tactics.mp_tac(@transc.pi_pos()), @calc_rat.real_arith_tac)
  let t352 = (@term_syntax.parse_term("real_of_num(0) < pi / real_of_num(2) && real_of_num(0) <= pi / real_of_num(2) && !(pi / real_of_num(2) == real_of_num(0))"), t351)
  match @bool.conjuncts_rule((fn(x350 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x350.0, x350.1)
  })(t352)) {
    More(pi2_lt, tail=More(pi2_le, tail=More(pi2_nz, tail=Empty))) => {
      pi2_lt_c.set(pi2_lt)
      pi2_le_c.set(pi2_le)
      pi2_nz_c.set(pi2_nz)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:310:4")
  }
}

///|
/// WALLIS_PARTS
fn step_18() -> Unit raise {
  let t383 = @simp.simp_tac(@list.List([pi2_le()]))
  let t382 = @tactics.conv_tac(@equal.once_depth_conv(@transc.integrable_conv))
  let t380 = @tactics.then_tac(@tactics.ap_term_tac, @tactics.match_mp_tac(@transc.integral_sub()))
  let t381 = @list.List([@tactics.match_mp_tac(@transc.integral_cmul()), t380])
  let t379 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num((n : Num)) + real_of_num(1)) * integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 2) - pow(sin(x), n))"))
  let t378 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t377 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.real_sub_ldistrib())]))
  let t376 = @tactics.subgoal_then(@term_syntax.parse_term("integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => (real_of_num((n : Num)) + real_of_num(1)) * pow(sin(x), n + 2) - (real_of_num(n) + real_of_num(1)) * pow(sin(x), n)) == (real_of_num(n) + real_of_num(1)) * (integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 2)) - integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)))"), fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x374
    @tactics.then_tac(@tactics.subst1_tac(th), @calc_rat.real_arith_tac)
  })
  let t373 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t371 = @equal.gsym(@real.real_pow_add())
  let t372 = @simp.rewrite_tac(@list.List([@analysis.real_sub_ldistrib(), @equal.gsym(@realax.real_mul_assoc()), t371]))
  let t368 = @calc_rat.real_ring(@term_syntax.parse_term("pow(sin((x : Real)), 2) + pow(cos(x), 2) == real_of_num(1) → (n : Real) * ((sn : Real) * cos(x)) * -cos(x) == n * sn * (pow(sin(x), 2) - real_of_num(1))"))
  let t369 = @bool.spec_all(@transc.sin_circle())
  let t370 = @simp.rewrite_tac(@list.List([@drule.match_mp(t368)(t369)]))
  let t367 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @realax.real_pow(), @analysis.real_mul_lzero(), @analysis.real_mul_rzero(), @analysis.real_neg_0(), @analysis.real_sub_lzero()]))
  let t365 = @int.arith_rule(@term_syntax.parse_term("SUC((n : Num) + 1) == n + 2"))
  let t366 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow())), t365]))
  let t364 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((s : Real), (k : Num)) * s == s * pow(s, k)"))]))
  let t363 = @simp.rewrite_tac(@list.List([@transc.sin_pi2(), @transc.cos_pi2(), @transc.sin_0(), @transc.cos_0()]))
  let t361 = @simp.rewrite_tac(@list.List([@realax.real_of_num_add(), @arith.add_sub()]))
  let t360 = @simp.rewrite_tac(@list.List([]))
  let t359 = @tactics.conv_tac(@equal.once_depth_conv(@transc.integrable_conv))
  let t362 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@analysis.real_lt_imp_le(), @transc.pi_pos(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()])), t359), t360), @tactics.conj_tac), @tactics.gen_tac), @tactics.strip_tac), @transc.diff_tac), t361), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t358 = @simp.rewrite_tac(@list.List([]))
  let t353 = @term_syntax.parse_term("pi / real_of_num(2)")
  let t354 = @term_syntax.parse_term("real_of_num(0)")
  let t355 = @term_syntax.parse_term("(x : Real) => sin(x)")
  let t356 = @term_syntax.parse_term("(x : Real) => (real_of_num((n : Num)) + real_of_num(1)) * (pow(sin(x), n) * cos(x))")
  let t357 = @term_syntax.parse_term("(x : Real) => -cos(x)")
  let t384 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => pow(sin(x), (n : Num) + 1)"), t357, t356, t355, t354, t353]), @transc.integral_by_parts()))), t358), @tactics.ants_tac), t362), t363), t364), t366), t367), t370), t372), t373), t376), t377), t378), t379), @tactics.conj_tac), t381), t382), t383)
  wallis_parts_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, (real_of_num(n) + real_of_num(2)) * integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 2)) == (real_of_num(n) + real_of_num(1)) * integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n))"), t384))
}

///|
let wallis_parts_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_PARTS")

///|
/// `WALLIS_PARTS`
pub fn wallis_parts() -> @kernel.Thm {
  wallis_parts_c.get()
}

///|
/// WALLIS_PARTS'
fn step_19() -> Unit raise {
  let t386 = @tactics.conv_tac(@calc_rat.real_field)
  let t385 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t387 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(wallis_parts()), t385), t386)
  wallis_parts_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 2)) == (real_of_num(n) + real_of_num(1)) / (real_of_num(n) + real_of_num(2)) * integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n))"), t387))
}

///|
let wallis_parts_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_PARTS'")

///|
/// `WALLIS_PARTS'`
pub fn wallis_parts_p() -> @kernel.Thm {
  wallis_parts_p_c.get()
}

///|
/// WALLIS_0
fn step_20() -> Unit raise {
  let t388 = @simp.simp_tac(@list.List([@transc.integral_const(), @analysis.real_lt_imp_le(), @transc.pi_pos(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith(), @realax.real_mul_lid(), @analysis.real_sub_rzero()]))
  let t389 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_div_1(), @realax.real_mul_lid()])), t388)
  wallis_0_c.set(@tactics.prove(@term_syntax.parse_term("integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 0)) == pi / real_of_num(2)"), t389))
}

///|
let wallis_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_0")

///|
/// `WALLIS_0`
pub fn wallis_0() -> @kernel.Thm {
  wallis_0_c.get()
}

///|
/// WALLIS_1
fn step_21() -> Unit raise {
  let t399 = @tactics.repeat_tac(@tactics.strip_tac)
  let t398 = @simp.rewrite_tac(@list.List([pi2_le()]))
  let t397 = @tactics.disch_then(@tactics.match_mp_tac)
  let t396 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t395 = @simp.rewrite_tac(@list.List([@transc.cos_0(), @transc.cos_pi2()]))
  let t391 = @term_syntax.parse_term("pi / real_of_num(2)")
  let t392 = @term_syntax.parse_term("real_of_num(0)")
  let t393 = @term_syntax.parse_term("(x : Real) => sin(x)")
  let t394 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => -cos(x)"), t393, t392, t391]), @transc.ftc1()))
  let t390 = @simp.rewrite_tac(@list.List([pi2_le(), @real.real_pow_1()]))
  let t400 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transc.defint_integral()), t390), t394), t395), t396), t397), t398), t399), @transc.diff_tac), @calc_rat.real_arith_tac)
  wallis_1_c.set(@tactics.prove(@term_syntax.parse_term("integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 1)) == real_of_num(1)"), t400))
}

///|
let wallis_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_1")

///|
/// `WALLIS_1`
pub fn wallis_1() -> @kernel.Thm {
  wallis_1_c.get()
}

///|
/// WALLIS_EVEN
fn step_22() -> Unit raise {
  let t419 = @tactics.conv_tac(@calc_rat.real_field)
  let t417 = @equal.gsym(@realax.real_of_num_mul())
  let t418 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc()), @realarith.real_pow_2(), @arith.fact(), t417]))
  let t416 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 2 == SUC(SUC(2 * n))"))]))
  let t415 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @realax.real_mul_assoc()]))
  let t414 = @simp.gen_rewrite_tac(fn(x413 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x407 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s408 = @equal.rand_conv(x407)
      fn(x409 : @kernel.Term) -> @kernel.Thm raise {
        s408(x409)
      }
    })((fn(x410 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s411 = @equal.once_depth_conv(x410)
      fn(x412 : @kernel.Term) -> @kernel.Thm raise {
        s411(x412)
      }
    })(x413))
  }, @list.List([@real.real_pow_mul()]))
  let t406 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) * ((y : Real) * (z : Real)) == real_of_num(2) * y * (x * z)"))]))
  let t405 = @simp.rewrite_tac(@list.List([@arith.fact(), @realax.real_pow(), @equal.gsym(@realax.real_of_num_mul())]))
  let t404 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t403 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * SUC((n : Num)) == 2 * n + 2")), wallis_parts_p()]))
  let t402 = @simp.rewrite_tac(@list.List([wallis_0()]))
  let t401 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t420 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_num.num_reduce_conv), t401), t402), @calc_rat.real_arith_tac), @tactics.all_tac])), t403), t404), @tactics.ap_thm_tac), @tactics.ap_term_tac), t405), t406), t414), t415), @tactics.ap_thm_tac), @tactics.ap_term_tac), t416), t418), t419)
  wallis_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 2 * n)) == real_of_num(FACT(2 * n)) / pow(pow(real_of_num(2), n) * real_of_num(FACT(n)), 2) * (pi / real_of_num(2))"), t420))
}

///|
let wallis_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_EVEN")

///|
/// `WALLIS_EVEN`
pub fn wallis_even() -> @kernel.Thm {
  wallis_even_c.get()
}

///|
/// WALLIS_ODD
fn step_23() -> Unit raise {
  let t450 = @tactics.conv_tac(@calc_rat.real_field)
  let t449 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_lt())]))
  let t448 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("2 * (n : Num) + 1"), @arith.fact_lt()))
  let t445 = @equal.gsym(@realax.real_of_num_mul())
  let t446 = @equal.gsym(@realax.real_of_num_add())
  let t447 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc()), @realarith.real_pow_2(), @arith.fact(), t446, t445]))
  let t444 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == SUC(SUC(n))"))]))
  let t443 = @simp.gen_rewrite_tac(fn(x440 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s441 = @equal.rand_conv(x440)
    fn(x442 : @kernel.Term) -> @kernel.Thm raise {
      s441(x442)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t439 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@realax.real_mul_assoc())]))
  let t438 = @simp.gen_rewrite_tac(fn(x437 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x431 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s432 = @equal.rand_conv(x431)
      fn(x433 : @kernel.Term) -> @kernel.Thm raise {
        s432(x433)
      }
    })((fn(x434 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s435 = @equal.once_depth_conv(x434)
      fn(x436 : @kernel.Term) -> @kernel.Thm raise {
        s435(x436)
      }
    })(x437))
  }, @list.List([@real.real_pow_mul()]))
  let t430 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) * ((y : Real) * (z : Real)) == x * z * (real_of_num(2) * y)"))]))
  let t429 = @simp.rewrite_tac(@list.List([@arith.fact(), @realax.real_pow(), @equal.gsym(@realax.real_of_num_mul())]))
  let t428 = @simp.gen_rewrite_tac(fn(x425 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s426 = @equal.land_conv(x425)
    fn(x427 : @kernel.Term) -> @kernel.Thm raise {
      s426(x427)
    }
  }, @list.List([@realax.real_mul_sym()]))
  let t424 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * SUC((n : Num)) + 1 == 2 * n + 1 + 2")), wallis_parts_p()]))
  let t423 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t422 = @simp.rewrite_tac(@list.List([wallis_1()]))
  let t421 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t451 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@calc_num.num_reduce_conv), t421), t422), t423), @tactics.all_tac])), t424), t428), t429), t430), t438), t439), @tactics.ap_term_tac), t443), t444), t447), t448), t449), t450)
  wallis_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 2 * n + 1)) == pow(pow(real_of_num(2), n) * real_of_num(FACT(n)), 2) / real_of_num(FACT(2 * n + 1))"), t451))
}

///|
let wallis_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_ODD")

///|
/// `WALLIS_ODD`
pub fn wallis_odd() -> @kernel.Thm {
  wallis_odd_c.get()
}

///|
/// WALLIS_QUOTIENT
fn step_24() -> Unit raise {
  let t452 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @equal.gsym(@real.real_pow_inv()), @real.real_inv_inv()]))
  let t453 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([wallis_even(), wallis_odd()]))), t452), @calc_rat.real_arith_tac)
  wallis_quotient_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 2 * n)) / integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 2 * n + 1)) == real_of_num(FACT(2 * n)) * real_of_num(FACT(2 * n + 1)) / pow(pow(real_of_num(2), n) * real_of_num(FACT(n)), 4) * (pi / real_of_num(2))"), t453))
}

///|
let wallis_quotient_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_QUOTIENT")

///|
/// `WALLIS_QUOTIENT`
pub fn wallis_quotient() -> @kernel.Thm {
  wallis_quotient_c.get()
}

///|
/// WALLIS_QUOTIENT'
fn step_25() -> Unit raise {
  let t469 = @tactics.conv_tac(@calc_rat.real_field)
  let t468 = @tactics.mp_tac(pi2_nz())
  let t467 = @tactics.match_mp_tac(@real.real_div_rmul())
  let t466 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t465 = @simp.gen_rewrite_tac(fn(x464 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x460 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x454 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s455 = @equal.land_conv(x454)
        fn(x456 : @kernel.Term) -> @kernel.Thm raise {
          s455(x456)
        }
      })((fn(x457 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s458 = @equal.land_conv(x457)
        fn(x459 : @kernel.Term) -> @kernel.Thm raise {
          s458(x459)
        }
      })(x460))
    })((fn(x461 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s462 = @equal.rand_conv(x461)
      fn(x463 : @kernel.Term) -> @kernel.Thm raise {
        s462(x463)
      }
    })(x464))
  }, @list.List([@equal.gsym(@real.real_inv_div())]))
  let t470 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([wallis_quotient()]))), t465), t466), t467), t468), t469)
  wallis_quotient_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 2 * n)) / integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), 2 * n + 1)) * (real_of_num(2) / pi) == real_of_num(FACT(2 * n)) * real_of_num(FACT(2 * n + 1)) / pow(pow(real_of_num(2), n) * real_of_num(FACT(n)), 4)"), t470))
}

///|
let wallis_quotient_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_QUOTIENT'")

///|
/// `WALLIS_QUOTIENT'`
pub fn wallis_quotient_p() -> @kernel.Thm {
  wallis_quotient_p_c.get()
}

///|
/// WALLIS_MONO
fn step_26() -> Unit raise {
  let t490 = @tactics.mp_tac(pi2_lt())
  let t489 = @tactics.repeat_tac(@tactics.pop_assum(fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s487 = @tactics.mp_tac(x486)
    fn(x488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s487(x488)
    }
  }))
  let t491 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @transc.sin_pos_pi_le())), @tactics.ants_tac), @list.List([@tactics.all_tac, @calc_rat.real_arith_tac])), t489), t490), @calc_rat.real_arith_tac)
  let t485 = @simp.rewrite_tac(@list.List([@transc.sin_bounds()]))
  let t483 = @tactics.match_mp_tac(@real.real_pow_1_le())
  let t484 = @list.List([@tactics.match_mp_tac(@real.real_pow_le()), t483])
  let t482 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t481 = @simp.gen_rewrite_tac(fn(x478 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s479 = @equal.rand_conv(x478)
    fn(x480 : @kernel.Term) -> @kernel.Thm raise {
      s479(x480)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t477 = @simp.rewrite_tac(@list.List([@real.real_pow_add()]))
  let t476 = @tactics.repeat_tac(@tactics.strip_tac)
  let t475 = @simp.rewrite_tac(@list.List([pi2_le()]))
  let t474 = @tactics.conv_tac(@equal.once_depth_conv(@transc.integrable_conv))
  let t473 = @tactics.match_mp_tac(@transc.integral_le())
  let t472 = @simp.asm_rewrite_tac(@list.List([]))
  let t471 = @tactics.repeat_tac(@tactics.strip_tac)
  let t492 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.le_exists()])), t471), t472), t473), t474), t475), t476), t477), t481), t482), @tactics.conj_tac), t484), t485), t491)
  wallis_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)) <= integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), m))"), t492))
}

///|
let wallis_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_MONO")

///|
/// `WALLIS_MONO`
pub fn wallis_mono() -> @kernel.Thm {
  wallis_mono_c.get()
}

///|
/// WALLIS_LT
fn step_27() -> Unit raise {
  let t498 = @tactics.match_mp_tac(@real.real_lt_div())
  let t497 = @simp.asm_rewrite_tac(@list.List([]))
  let t496 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t495 = @simp.asm_rewrite_tac(@list.List([wallis_parts_p()]))
  let t494 = @tactics.repeat_tac(@tactics.strip_tac)
  let t493 = @simp.rewrite_tac(@list.List([wallis_0(), wallis_1(), pi2_lt(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t499 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(oddeven_induct()), t493), t494), t495), t496), t497), t498), @calc_rat.real_arith_tac)
  wallis_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(0) < integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n))"), t499))
}

///|
let wallis_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_LT")

///|
/// `WALLIS_LT`
pub fn wallis_lt() -> @kernel.Thm {
  wallis_lt_c.get()
}

///|
/// WALLIS_NZ
fn step_28() -> Unit raise {
  let t500 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t501 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(wallis_lt()), t500), @calc_rat.real_arith_tac)
  wallis_nz_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)) == real_of_num(0))"), t501))
}

///|
let wallis_nz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_NZ")

///|
/// `WALLIS_NZ`
pub fn wallis_nz() -> @kernel.Thm {
  wallis_nz_c.get()
}

///|
/// WALLIS_BOUNDS
fn step_29() -> Unit raise {
  let t509 = @tactics.match_mp_tac(@real.real_le_div())
  let t508 = @simp.simp_tac(@list.List([wallis_mono(), @int.arith_rule(@term_syntax.parse_term("(n : Num) + 1 <= n + 2"))]))
  let t507 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t505 = @tactics.conv_tac(@calc_rat.real_field)
  let t504 = @tactics.match_mp_tac(@real.real_eq_imp_le())
  let t506 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([wallis_parts_p()])), t504), t505), @tactics.all_tac])
  let t503 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num((n : Num)) + real_of_num(2)) / (real_of_num(n) + real_of_num(1)) * integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 2))"))
  let t502 = @tactics.match_mp_tac(@analysis.real_le_trans())
  let t510 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.simp_tac(@list.List([wallis_mono(), @arith.le_add()]))), t502), t503), @tactics.conj_tac), t506), t507), t508), t509), @calc_rat.real_arith_tac)
  wallis_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 1)) <= integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)) && integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)) <= (real_of_num(n) + real_of_num(2)) / (real_of_num(n) + real_of_num(1)) * integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 1))"), t510))
}

///|
let wallis_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_BOUNDS")

///|
/// `WALLIS_BOUNDS`
pub fn wallis_bounds() -> @kernel.Thm {
  wallis_bounds_c.get()
}

///|
/// WALLIS_RATIO_BOUNDS
fn step_30() -> Unit raise {
  let t511 = @simp.simp_tac(@list.List([@real.real_le_ldiv_eq(), wallis_lt(), wallis_bounds()]))
  let t512 = @list.List([@simp.simp_tac(@list.List([@real.real_le_rdiv_eq(), wallis_lt(), @realax.real_mul_lid(), wallis_bounds()])), t511])
  let t513 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.conj_tac), t512)
  wallis_ratio_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(1) <= integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)) / integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 1)) && integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n)) / integral((real_of_num(0), pi / real_of_num(2)), (x : Real) => pow(sin(x), n + 1)) <= (real_of_num(n) + real_of_num(2)) / (real_of_num(n) + real_of_num(1))"), t513))
}

///|
let wallis_ratio_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS_RATIO_BOUNDS")

///|
/// `WALLIS_RATIO_BOUNDS`
pub fn wallis_ratio_bounds() -> @kernel.Thm {
  wallis_ratio_bounds_c.get()
}

///|
/// WALLIS
fn step_31() -> Unit raise {
  let t556 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t555 = @tactics.pop_assum(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s553 = @tactics.mp_tac(x552)
    fn(x554 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s553(x554)
    }
  })
  let t551 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t550 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @real.real_abs_inv(), @calc_int.real_abs_num()]))
  let t549 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("(real_of_num(2) * real_of_num((n : Num)) + real_of_num(2)) / (real_of_num(2) * real_of_num(n) + real_of_num(1)) - real_of_num(1) == real_of_num(1) / (real_of_num(2) * real_of_num(n) + real_of_num(1))"))]))
  let t548 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t547 = @simp.rewrite_tac(@list.List([wallis_ratio_bounds()]))
  let t546 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num(2 * (n : Num)) + real_of_num(2)) / (real_of_num(2 * n) + real_of_num(1))"))
  let t545 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ d : Real, real_of_num(1) <= (x : Real) && x <= d && d - real_of_num(1) <= (e : Real) → abs(x - real_of_num(1)) <= e")))
  let t544 = @tactics.repeat_tac(@tactics.strip_tac)
  let t543 = @simp.rewrite_tac(@list.List([@arith.ge()]))
  let t542 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t541 = @simp.rewrite_tac(@list.List([@analysis.seq_harmonic()]))
  let t540 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(1) / real_of_num(n)"))
  let t539 = @tactics.match_mp_tac(@analysis.seq_le_0())
  let t538 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t537 = @tactics.match_mp_tac(@analysis.seq_add())
  let t536 = @simp.gen_rewrite_tac(fn(x533 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s534 = @equal.rand_conv(x533)
    fn(x535 : @kernel.Term) -> @kernel.Thm raise {
      s534(x535)
    }
  }, @list.List([@equal.gsym(@realax.real_add_lid())]))
  let t532 = @simp.gen_rewrite_tac(fn(x531 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x525 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s526 = @equal.land_conv(x525)
      fn(x527 : @kernel.Term) -> @kernel.Thm raise {
        s526(x527)
      }
    })((fn(x528 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s529 = @equal.abs_conv(x528)
      fn(x530 : @kernel.Term) -> @kernel.Thm raise {
        s529(x530)
      }
    })(x531))
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == x - real_of_num(1) + real_of_num(1)"))]))
  let t524 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t523 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t522 = @simp.gen_rewrite_tac(fn(x519 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s520 = @equal.rand_conv(x519)
    fn(x521 : @kernel.Term) -> @kernel.Thm raise {
      s520(x521)
    }
  }, @list.List([@equal.gsym(@analysis.real_mul_rid())]))
  let t518 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t517 = @simp.rewrite_tac(@list.List([@equal.gsym(wallis_quotient_p())]))
  let t515 = @tactics.conv_tac(@calc_rat.real_field)
  let t516 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.mp_tac(pi2_nz()), t515)])
  let t514 = @tactics.match_mp_tac(@analysis.seq_inv())
  let t557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_inv_div())])), t514), @tactics.conj_tac), t516), t517), t518), t522), t523), t524), t532), t536), t537), t538), t539), t540), t541), t542), t543), t544), t545), t546), t547), t548), t549), t550), t551), t555), t556), @calc_rat.real_arith_tac)
  wallis_c.set(@tactics.prove(@term_syntax.parse_term("tends_num_real((n : Num) => pow(pow(real_of_num(2), n) * real_of_num(FACT(n)), 4) / (real_of_num(FACT(2 * n)) * real_of_num(FACT(2 * n + 1))), pi / real_of_num(2))"), t557))
}

///|
let wallis_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WALLIS")

///|
/// `WALLIS`
pub fn wallis() -> @kernel.Thm {
  wallis_c.get()
}

///|
/// LN_WALLIS
fn step_32() -> Unit raise {
  let t571 = @simp.rewrite_tac(@list.List([@analysis.real_mul_rid()]))
  let t570 = @simp.simp_tac(@list.List([@class.eta_ax(), pi2_lt(), @real.real_lt_div(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t568 = @transc.diff_conv(@term_syntax.parse_term("(x : Real) => ln(x)"))
  let t569 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pi / real_of_num(2)"), t568))
  let t567 = @tactics.exists_tac(@term_syntax.parse_term("inv(pi / real_of_num(2))"))
  let t566 = @tactics.match_mp_tac(@analysis.diff_cont())
  let t565 = @simp.rewrite_tac(@list.List([wallis()]))
  let t564 = @tactics.match_mp_tac(@analysis.contl_seq())
  let t563 = @simp.simp_tac(@list.List([@real.real_pow_lt(), @real.real_of_num_lt(), @calc_num.arith()]))
  let t562 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(0) < pow(real_of_num(2), n)"), fn(x558 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x558
    let t560 = @equal.gsym(@transc.ln_div())
    let t561 = @equal.gsym(@transc.ln_mul())
    @simp.simp_tac(@list.List([th, @equal.gsym(@transc.ln_pow()), @real.real_of_num_lt(), @calc_num.arith(), t561, @arith.fact_lt(), @real.real_pow_lt(), @real.real_lt_mul(), t560]))
  })
  let t572 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(4) * (x : Real) + (real_of_num(4) * (y : Real) - (z : Real)) == real_of_num(4) * (x + y) - z"))])), t562), t563), t564), t565), t566), t567), t569), t570), t571)
  ln_wallis_c.set(@tactics.prove(@term_syntax.parse_term("tends_num_real((n : Num) => real_of_num(4) * (real_of_num(n) * ln(real_of_num(2))) + (real_of_num(4) * ln(real_of_num(FACT(n))) - (ln(real_of_num(FACT(2 * n))) + ln(real_of_num(FACT(2 * n + 1))))), ln(pi / real_of_num(2)))"), t572))
}

///|
let ln_wallis_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LN_WALLIS")

///|
/// `LN_WALLIS`
pub fn ln_wallis() -> @kernel.Thm {
  ln_wallis_c.get()
}

///|
/// STIRLING
fn step_33() -> Unit raise {
  let t728 = @simp.simp_tac(@list.List([@realax.real_div(), @realax.real_mul_lid(), @realax.real_mul_assoc(), @realax.real_mul_linv(), @analysis.real_mul_rid(), @realax.real_of_num_eq(), @nums.not_suc()]))
  let t727 = @simp.once_rewrite_tac(@list.List([@analysis.seq_suc()]))
  let t726 = @simp.rewrite_tac(@list.List([]))
  let t723 = @drule.match_mp(@analysis.seq_mul())
  let t725 = @tactics.disch_then(fn(x724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s721 = @tactics.mp_tac(x720)
      fn(x722 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s721(x722)
      }
    })(t723(x724))
  })
  let t719 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t718 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(1)"), @analysis.seq_harmonic()))
  let t717 = @tactics.mp_tac(ln_lim_lemma())
  let t716 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t715 = @tactics.match_mp_tac(@analysis.seq_mul())
  let t714 = @simp.rewrite_tac(@list.List([ln_lim_lemma()]))
  let t713 = @tactics.match_mp_tac(@analysis.seq_add())
  let t712 = @simp.gen_rewrite_tac(fn(x709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s710 = @equal.rand_conv(x709)
    fn(x711 : @kernel.Term) -> @kernel.Thm raise {
      s710(x711)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) == real_of_num(1) + real_of_num(3) / real_of_num(2) * real_of_num(0)"))]))
  let t708 = @simp.rewrite_tac(@list.List([@real.real_add_rdistrib()]))
  let t707 = @tactics.conv_tac(@equal.land_conv(@equal.gen_alpha_conv(@term_syntax.parse_term("(n : Num)"))))
  let t706 = @tactics.disch_then(@tactics.match_mp_tac)
  let t705 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @calc_num.arith(), @realax.real_of_num_mul()]))
  let t698 = @term_syntax.parse_term("0")
  let t699 = @term_syntax.parse_term("2")
  let t700 = @term_syntax.parse_term("(l : Real)")
  let t701 = @list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t700, t699, t698])
  let t694 = @term_syntax.parse_term("(l : Real)")
  let t695 = @list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t694])
  let t704 = @tactics.disch_then(fn(x703 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x691 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s692 = @tactics.mp_tac(x691)
        fn(x693 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s692(x693)
        }
      })(((x696 : @kernel.Thm) => @bool.genl(t695, x696))(x697))
    })(((x702 : @kernel.Thm) => @bool.specl(t701, x702))(x703))
  })
  let t690 = @simp.rewrite_tac(@list.List([@theorems.right_imp_forall_thm()]))
  let t689 = @tactics.mp_tac(@analysis.seq_subseq())
  let t688 = @tactics.conv_tac(@equal.land_conv(@equal.gen_alpha_conv(@term_syntax.parse_term("(n : Num)"))))
  let t687 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.seq_suc())]))
  let t686 = @simp.simp_tac(@list.List([@real.real_of_num_lt(), @arith.lt_0(), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (x : Real) → (real_of_num(2) * x + real_of_num(1)) / (real_of_num(2) * x) == real_of_num(1) + real_of_num(1) / (real_of_num(2) * x)"))]))
  let t684 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) * real_of_num((n : Num)) + real_of_num(1)"))
  let t685 = @simp.simp_tac(@list.List([@equal.gsym(@transc.ln_div()), @real.real_lt_mul(), @real.real_of_num_lt(), @arith.lt_0(), @calc_num.arith(), t684]))
  let t683 = @simp.once_rewrite_tac(@list.List([@analysis.seq_suc()]))
  let t682 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.seq_neg())]))
  let t681 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) - (c : Real)) == -(a * (c - b))"))]))
  let t680 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t679 = @tactics.match_mp_tac(@analysis.seq_add())
  let t678 = @simp.gen_rewrite_tac(fn(x675 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s676 = @equal.rand_conv(x675)
    fn(x677 : @kernel.Term) -> @kernel.Thm raise {
      s676(x677)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == -real_of_num(1) + real_of_num(1)"))]))
  let t674 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * (n : Real) + real_of_num(3) / real_of_num(2)) * (l : Real) + (real_of_num(1) - (real_of_num(2) * n + real_of_num(1) + real_of_num(1) / real_of_num(2)) * (l' : Real)) == (real_of_num(2) * n + real_of_num(3) / real_of_num(2)) * (l - l') + real_of_num(1)"))]))
  let t673 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(4) * (n : Real) + real_of_num(2)) * (l : Real) + real_of_num(1) - ((real_of_num(2) * n + real_of_num(1) / real_of_num(2)) * l + (z : Real)) == (real_of_num(2) * n + real_of_num(3) / real_of_num(2)) * l + (real_of_num(1) - z)"))]))
  let t672 = @tactics.conv_tac(@equal.land_conv(@equal.gen_alpha_conv(@term_syntax.parse_term("(n : Num)"))))
  let t671 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.seq_suc())]))
  let t670 = @simp.simp_tac(@list.List([@equal.gsym(@transc.ln_mul()), @real.real_of_num_lt(), @calc_num.arith(), @arith.lt_0()]))
  let t669 = @simp.once_rewrite_tac(@list.List([@analysis.seq_suc()]))
  let t668 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (l : Real) + (real_of_num(4) * ((n : Real) * l) + (real_of_num(4) * ((n + real_of_num(1) / real_of_num(2)) * (x : Real)) + real_of_num(1))) == (real_of_num(4) * n + real_of_num(2)) * (l + x) + real_of_num(1)"))]))
  let t667 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + ((b : Real) + real_of_num(4) * ((c : Real) - (x : Real)) - ((d : Real) - real_of_num(2) * x + ((e : Real) - (real_of_num(2) * x + real_of_num(1))))) == a + (b + (real_of_num(4) * c + real_of_num(1))) - (d + e)"))]))
  let t665 = @equal.gsym(@realax.real_of_num_mul())
  let t666 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t665]))
  let t664 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (b → a → c)"))]))(@analysis.seq_uniq()))
  let t663 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((C : Real) == ((l : Real) + (p : Real)) / real_of_num(2)) == (l + p - real_of_num(2) * C == real_of_num(0))"))]))
  let t662 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (l : Real) + ((p : Real) - l - (real_of_num(4) * (C : Real) - (C + C))) == l + p - real_of_num(2) * C"))]))
  let t661 = @simp.simp_tac(@list.List([@transc.ln_div(), @transc.pi_pos(), @real.real_of_num_lt(), @calc_num.arith(), @transc.ln_mul()]))
  let t658 = @drule.match_mp(@analysis.seq_add())
  let t660 = @tactics.disch_then(fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x655 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s656 = @tactics.mp_tac(x655)
      fn(x657 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s656(x657)
      }
    })(t658(x659))
  })
  let t651 = @bool.spec(@term_syntax.parse_term("real_of_num(2) * ln(real_of_num(2))"), @analysis.seq_const())
  let t654 = @tactics.pop_assum(fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x648 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s649 = @tactics.mp_tac(x648)
      fn(x650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s649(x650)
      }
    })(((x652 : @kernel.Thm) => @bool.conj(t651, x652))(x653))
  })
  let t647 = @tactics.subgoal_then(@term_syntax.parse_term("(C : Real) == ln(real_of_num(2) * pi) / real_of_num(2)"), fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x645
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t644 = @tactics.disch_then(fn(x638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x638
    let t643 = @tactics.assume_tac(th)
    @tactics.then_tac(@tactics.pop_assum(fn(x640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s641 = @tactics.mp_tac(x640)
      fn(x642 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s641(x642)
      }
    }), t643)
  })
  let t637 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Real) + (real_of_num(4) * (x : Real) - ((y : Real) + (z : Real))) - (real_of_num(4) * (x - (b : Real)) - (y - (c : Real) + (z - (d : Real)))) == a + real_of_num(4) * b - (c + d)"))]))
  let t634 = @drule.match_mp(@analysis.seq_sub())
  let t636 = @tactics.disch_then(fn(x635 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s632 = @tactics.mp_tac(x631)
      fn(x633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s632(x633)
      }
    })(t634(x635))
  })
  let t630 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t629 = @tactics.mp_tac(ln_wallis())
  let t626 = @drule.match_mp(@analysis.seq_sub())
  let t628 = @tactics.disch_then(fn(x627 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x623 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s624 = @tactics.mp_tac(x623)
      fn(x625 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s624(x625)
      }
    })(t626(x627))
  })
  let t622 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t618 = @bool.spec(@term_syntax.parse_term("real_of_num(4)"), @analysis.seq_const())
  let t616 = @drule.match_mp(@analysis.seq_mul())
  let t621 = @tactics.first_assum(fn(x620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x617 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s614 = @tactics.mp_tac(x613)
        fn(x615 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s614(x615)
        }
      })(t616(x617))
    })(((x619 : @kernel.Thm) => @bool.conj(t618, x619))(x620))
  })
  let t610 = @drule.match_mp(@analysis.seq_add())
  let t612 = @tactics.disch_then(fn(x611 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s608 = @tactics.mp_tac(x607)
      fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s608(x609)
      }
    })(t610(x611))
  })
  let t606 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @arith.add_clauses(), @theorems.imp_imp()]))
  let t603 = @drule.match_mp(@analysis.seq_subseq())
  let t599 = @term_syntax.parse_term("0")
  let t600 = @list.List([@term_syntax.parse_term("2"), t599])
  let t605 = @tactics.first_assum(fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x596 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s597 = @tactics.mp_tac(x596)
        fn(x598 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s597(x598)
        }
      })(((x601 : @kernel.Thm) => @bool.specl(t600, x601))(x602))
    })(t603(x604))
  })
  let t593 = @drule.match_mp(@analysis.seq_subseq())
  let t589 = @term_syntax.parse_term("1")
  let t590 = @list.List([@term_syntax.parse_term("2"), t589])
  let t595 = @tactics.first_assum(fn(x594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x586 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s587 = @tactics.mp_tac(x586)
        fn(x588 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s587(x588)
        }
      })(((x591 : @kernel.Thm) => @bool.specl(t590, x591))(x592))
    })(t593(x594))
  })
  let t585 = @simp.rewrite_tac(@list.List([stirling()]))
  let t584 = @simp.gen_rewrite_tac((x583 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x580 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s581 = @equal.land_conv(x580)
    fn(x582 : @kernel.Term) -> @kernel.Thm raise {
      s581(x582)
    }
  }, x583), @list.List([@equal.gsym(@class.eta_ax())]))
  let t579 = @tactics.x_choose_then(@term_syntax.parse_term("(C : Real)"))(fn(x576 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s577 = @tactics.mp_tac(x576)
    fn(x578 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s577(x578)
    }
  })(stirling_converges())
  let t575 = @simp.rewrite_tac(@list.List([@analysis.seq_const()]))
  let t574 = @tactics.match_mp_tac(@analysis.seq_sub())
  let t573 = @tactics.subst1_tac(@equal.sym(@bool.spec(@term_syntax.parse_term("ln(real_of_num(2) * pi) / real_of_num(2)"), @analysis.real_sub_refl())))
  let t729 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - ((b : Real) - (c : Real) + (d : Real)) == a - (b - c) - d"))])), t573), t574), t575), t579), t584), t585), @tactics.disch_tac), t595), t605), t606), t612), t621), t622), t628), t629), t630), t636), t637), t644), t647), t654), t660), t661), t662), t663), t664), t666), t667), t668), t669), t670), t671), t672), t673), t674), t678), t679), t680), t681), t682), t683), t685), t686), t687), t688), t689), t690), t704), t705), t706), t707), t708), t712), t713), t714), t715), t716), t717), t718), t719), t725), t726), t727), t728)
  stirling_v1_c.set(@tactics.prove(@term_syntax.parse_term("tends_num_real((n : Num) => ln(real_of_num(FACT(n))) - ((real_of_num(n) + real_of_num(1) / real_of_num(2)) * ln(real_of_num(n)) - real_of_num(n) + ln(real_of_num(2) * pi) / real_of_num(2)), real_of_num(0))"), t729))
}

///|
let stirling_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STIRLING")

///|
/// `STIRLING`
pub fn stirling_v1() -> @kernel.Thm {
  stirling_v1_c.get()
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
}
