// Translated from upstream Formal_ineqs/trig/matan.hl; edit this file directly.

///|
/// Formal_ineqs/trig/matan.hl:19
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// matan
fn step_2() -> Unit raise {
  matan_c.set(@pair.new_definition(@term_syntax.parse_term("(matan : (Real) -> Real)((x : Real)) == (if x == real_of_num(0) { real_of_num(1) } else { if x > real_of_num(0) { atn(sqrt(x)) / sqrt(x) } else { log((real_of_num(1) + sqrt(-x)) / (real_of_num(1) - sqrt(-x))) / (real_of_num(2) * sqrt(-x)) } })")))
}

///|
let matan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan")

///|
/// `Matan.matan`
pub fn matan() -> @kernel.Thm {
  matan_c.get()
}

///|
/// dmatan
fn step_3() -> Unit raise {
  dmatan_c.set(@pair.new_definition(@term_syntax.parse_term("(dmatan : (Real) -> Real) == real_derivative(matan)")))
}

///|
let dmatan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("dmatan")

///|
/// `Matan.dmatan`
pub fn dmatan() -> @kernel.Thm {
  dmatan_c.get()
}

///|
/// ddmatan
fn step_4() -> Unit raise {
  ddmatan_c.set(@pair.new_definition(@term_syntax.parse_term("(ddmatan : (Real) -> Real) == real_derivative(real_derivative(matan))")))
}

///|
let ddmatan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ddmatan")

///|
/// `Matan.ddmatan`
pub fn ddmatan() -> @kernel.Thm {
  ddmatan_c.get()
}

///|
/// log_matan_series
fn step_5() -> Unit raise {
  let t52 = @simp.rewrite_tac(@list.List([]))
  let t51 = @simp.expand_tac("f")
  let t49 = @simp.rewrite_tac(@list.List([@calc_int.real_add_rid(), @real.real_sub_rzero(), @realax.real_div(), @realax.real_mul_lid(), @real.real_inv_1(), @transcendentals.log_1(), @calc_int.real_mul_lzero()]))
  let t50 = @list.List([@tactics.then_tac(@simp.expand_tac("f"), t49), @tactics.all_tac])
  let t48 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Real) -> Real)(real_of_num(0)) == real_of_num(0)"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x46
    @simp.rewrite_tac(@list.List([th, @real.real_sub_rzero()]))
  })
  let t45 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @calc_int.real_mul_lzero(), @series.real_sums_image_even(), @realax.real_mul_lid()]))
  let t44 = @simp.asm_rewrite_tac(@list.List([]))
  let t40 = @term_syntax.parse_term("(x : Real)")
  let t43 = @tactics.disch_then(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s38 = @tactics.mp_tac(x37)
      fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s38(x39)
      }
    })(((x41 : @kernel.Thm) => @bool.spec(t40, x41))(x42))
  })
  let t35 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_div(), @realax.real_mul_lid(), @real.real_pow_pow(), @misc.from_0(), @arith.mult_0()]))
  let t33 = @simp.asm_rewrite_tac(@list.List([@misc.abs_square_lt_1(), @real.real_abs_abs()]))
  let t34 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow(), @calc_rat.real_arith(@term_syntax.parse_term("abs(-real_of_num(1)) == real_of_num(1)")), @realax.real_mul_lid()])), t33), @tactics.all_tac])
  let t31 = @term_syntax.parse_term("pow((t : Real), 2)")
  let t32 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t31]), @realanalysis.real_sums_gp()))
  let t30 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @calc_int.real_mul_lzero(), @series.real_sums_image_even(), @misc.from_0()]))
  let t28 = @tactics.conv_tac(@calc_rat.real_field)
  let t27 = @tactics.pop_assum(fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.mp_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  })
  let t22 = @tactics.pop_assum(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s20 = @tactics.mp_tac(x19)
    fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s20(x21)
    }
  })
  let t18 = @tactics.match_mp_tac(@real.real_lt_div())
  let t23 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((t : Real)) < real_of_num(1) → !(real_of_num(1) - t == real_of_num(0))"))])), t18), t22), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t29 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), @realanalysis.real_diff_tac), @tactics.conj_tac), t23), t27), t28), @tactics.all_tac])
  let t17 = @simp.rewrite_tac(@list.List([]))
  let t36 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))), @tactics.disch_tac), t17), t29), t30), t32), @tactics.ants_tac), t34), t35), @tactics.all_tac])
  let t12 = @term_syntax.parse_term("real_of_num(1)")
  let t13 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t14 = @term_syntax.parse_term("(i : Num) => if EVEN(i) { real_of_num(1) } else { real_of_num(0) }")
  let t15 = @term_syntax.parse_term("(x : Real) => inv(real_of_num(1) - pow(x, 2))")
  let t16 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t15, t14, t13, t12]), @series.power_series_integral2()))
  let t11 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Real) -> Real) == ((x : Real) => log((real_of_num(1) + x) / (real_of_num(1) - x)) / real_of_num(2))"))
  let t10 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t9 = @tactics.match_mp_tac(@realanalysis.real_series_rmul())
  let t8 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @realax.real_mul_assoc()]))
  let t6 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realax.real_mul_lid()]))
  let t5 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (x : Real) / (b : Real) * inv(x) == x * inv(x) * (a / b)"))]))
  let t4 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1()]))
  let t7 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t4), t5), t6), @tactics.all_tac])
  let t3 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => pow((x : Real), 2 * k + 1) / real_of_num(2 * k + 1) * inv(x)"))
  let t2 = @simp.rewrite_tac(@list.List([@sets.in_univ()]))
  let t1 = @tactics.match_mp_tac(@realanalysis.real_sums_eq())
  let t53 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), t2), t3), @tactics.conj_tac), t7), t8), t9), t10), t11), t16), @tactics.ants_tac), t36), t43), t44), t45), t48), t50), t51), t52)
  log_matan_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) && !(x == real_of_num(0)) → real_sums((k : Num) => pow(x, 2 * k) / real_of_num(2 * k + 1), log((real_of_num(1) + x) / (real_of_num(1) - x)) / (real_of_num(2) * x), UNIV)"), t53))
}

///|
let log_matan_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_matan_series")

///|
/// `Matan.log_matan_series`
pub fn log_matan_series() -> @kernel.Thm {
  log_matan_series_c.get()
}

///|
/// matan_power_series
fn step_6() -> Unit raise {
  let t135 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @real.real_pow_one(), @realarith.real_mul_rid(), @realax.real_div(), @real.real_mul_ac()]))
  let t134 = @simp.once_rewrite_tac(@list.List([@real.real_neg_minus1()]))
  let t133 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) > real_of_num(0)) → abs(-x) == -x"))]))
  let t132 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), @real.real_sqrt_pow_2()]))
  let t130 = @tactics.repeat_tac(@tactics.pop_assum(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s128 = @tactics.mp_tac(x127)
    fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s128(x129)
    }
  }))
  let t126 = @simp.rewrite_tac(@list.List([@real.real_sqrt_pow_2()]))
  let t125 = @simp.rewrite_tac(@list.List([@real.real_lt_square_abs()]))
  let t124 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) == abs(real_of_num(1))"))]))
  let t131 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.sqrt_eq_0(), @real.real_neg_eq_0()])), t124), t125), t126), t130), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t123 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("sqrt(-(x : Real))"), log_matan_series()))
  let t122 = @simp.asm_rewrite_tac(@list.List([]))
  let t120 = @tactics.pop_assum(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s118 = @tactics.mp_tac(x117)
    fn(x119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s118(x119)
    }
  })
  let t116 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_pow2()]))
  let t115 = @tactics.subgoal_then(@term_syntax.parse_term("pow(sqrt((x : Real)), 2) == x"), fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x113
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t111 = @tactics.repeat_tac(@tactics.pop_assum(fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s109 = @tactics.mp_tac(x108)
    fn(x110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s109(x110)
    }
  }))
  let t107 = @tactics.match_mp_tac(@real.real_lt_lsqrt())
  let t112 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realax.real_gt(), @real.sqrt_lt_0(), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (x > real_of_num(0))"))])), t107), t111), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t103 = @term_syntax.parse_term("sqrt((x : Real))")
  let t106 = @tactics.disch_then(fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s101 = @tactics.mp_tac(x100)
      fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s101(x102)
      }
    })(((x104 : @kernel.Thm) => @bool.spec(t103, x104))(x105))
  })
  let t98 = @tactics.pop_assum(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s96 = @tactics.mp_tac(x95)
    fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s96(x97)
    }
  })
  let t94 = @tactics.pop_assum(fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s92 = @tactics.mp_tac(x91)
    fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s92(x93)
    }
  })
  let t90 = @tactics.match_mp_tac(@series.atn_series())
  let t89 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t88 = @tactics.match_mp_tac(@realanalysis.real_series_rmul())
  let t87 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t85 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) > real_of_num(0) → !(y == real_of_num(0))")), @real.real_mul_rinv(), @realarith.real_mul_rid()]))
  let t84 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_pow_1(), @equal.gsym(@realax.real_mul_assoc()), @real.real_pow_pow()]))
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t84), t85), @tactics.all_tac])
  let t83 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow((y : Real), 2 * k + 1) * inv(y)"))
  let t82 = @simp.rewrite_tac(@list.List([@sets.in_univ()]))
  let t81 = @tactics.match_mp_tac(@realanalysis.real_sums_eq())
  let t99 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t81), t82), t83), @tactics.conj_tac), t86), t87), t88), t89), t90), t94), t98), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t80 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Real, y > real_of_num(0) && y < real_of_num(1) → real_sums((k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow(pow(y, 2), k), atn(y) / y, UNIV)"), fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s78 = @tactics.mp_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  })
  let t121 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t80), t99), t106), @tactics.ants_tac), t112), t115), t116), t120), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t76 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) > real_of_num(0)"))
  let t74 = @simp.asm_simp_tac(@list.List([@realanalysis.real_series_0(), @misc.in_from()]))
  let t73 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => real_of_num(0)"))
  let t72 = @tactics.match_mp_tac(@realanalysis.real_sums_eq())
  let t71 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < 1"))]))
  let t70 = @tactics.match_mp_tac(@realanalysis.real_sums_offset_rev())
  let t69 = @simp.rewrite_tac(@list.List([@equal.gsym(@misc.from_0())]))
  let t68 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.sub_refl(), @iterate.sum_sing_numseg(), @realax.real_add_lid()])), @tactics.all_tac])
  let t67 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == real_of_num(0) + sum(op_dot_dot(0, 1 - 1), (h : (Num) -> Real))"), fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x65
    @simp.rewrite_tac(@list.List([th]))
  })
  let t62 = @int.arith_rule(@term_syntax.parse_term("!(1 <= 0)"))
  let t63 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (i : Num) → !(i == 0)")), t62, @calc_int.real_mul_rzero()]))
  let t61 = @simp.rewrite_tac(@list.List([@real.real_pow_zero(), @realax.real_pow(), @arith.mult_0(), @arith.add()]))
  let t64 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("h"), t61), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), @tactics.gen_tac), @class.cond_cases_tac), t63), @tactics.all_tac])
  let t60 = @tactics.subgoal_then(@term_syntax.parse_term("(h : (Num) -> Real)(0) == real_of_num(1) && (∀ i : Num, 1 <= i → h(i) == real_of_num(0))"), fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s58 = @tactics.assume_tac(x57)
    fn(x59 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s58(x59)
    }
  })
  let t75 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(h : (Num) -> Real) == ((k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow(real_of_num(0), k))")), t60), t64), t67), t68), t69), t70), t71), t72), t73), t74), @tactics.all_tac])
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t55 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t54 = @simp.rewrite_tac(@list.List([matan()]))
  let t136 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t54), t55), t56), t75), t76), t121), t122), t123), @tactics.ants_tac), t131), t132), t133), t134), t135)
  matan_power_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow(x, k), matan(x), UNIV)"), t136))
}

///|
let matan_power_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_power_series")

///|
/// `Matan.matan_power_series`
pub fn matan_power_series() -> @kernel.Thm {
  matan_power_series_c.get()
}

///|
/// matan_abs1_bound
fn step_7() -> Unit raise {
  let t162 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t161 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t160 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @real.real_abs_inv(), @calc_int.real_abs_num(), @int.arith_rule(@term_syntax.parse_term("2 * SUC((m : Num)) + 1 == 2 * m + 3"))]))
  let t159 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @calc_rat.real_arith(@term_syntax.parse_term("abs(-real_of_num(1)) == real_of_num(1)")), @calc_int.real_abs_num(), @class.cond_id()]))
  let t158 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_abs_mul(), @calc_int.real_pow_neg(), @real.real_pow_one()]))
  let t157 = @tactics.repeat_tac(@tactics.strip_tac)
  let t156 = @list.List([@simp.asm_simp_tac(@list.List([matan_power_series(), @misc.from_0()])), @tactics.all_tac])
  let t155 = @tactics.disch_then(@tactics.match_mp_tac)
  let t154 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))"))]))
  let t149 = @term_syntax.parse_term("SUC((m : Num))")
  let t150 = @term_syntax.parse_term("0")
  let t151 = @term_syntax.parse_term("(x : Real)")
  let t152 = @term_syntax.parse_term("matan((x : Real))")
  let t153 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1)"), t152, t151, t150, t149]), @series.real_sums_simple_bound2()))
  let t147 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @real.real_abs_inv(), @calc_int.real_abs_num(), @int.arith_rule(@term_syntax.parse_term("2 * SUC((m : Num)) + 1 == 2 * m + 3"))]))
  let t146 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @calc_rat.real_arith(@term_syntax.parse_term("abs(-real_of_num(1)) == real_of_num(1)")), @calc_int.real_abs_num(), @class.cond_id()]))
  let t148 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_abs_mul(), @calc_int.real_pow_neg(), @real.real_pow_one()])), t146), t147), @tactics.all_tac])
  let t145 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num(2 * (m : Num) + 3)) == abs(((k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1))(SUC(m)))"), fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x143
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t142 = @list.List([@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num)) - 1 == m"))])), @tactics.all_tac])
  let t141 = @tactics.subgoal_then(@term_syntax.parse_term("∀ f : (Num) -> Real, sum(op_dot_dot(0, (m : Num)), f) == sum(op_dot_dot(0, SUC(m) - 1), f)"), fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x139
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t138 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t137 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (inv((c : Real)) * (b : Real)) == inv(c) * (a * b)"))]))
  let t163 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t137), t138), t141), t142), t145), t148), t153), t154), t155), @tactics.conj_tac), t156), t157), t158), t159), t160), t161), t162), @int.arith_tac)
  matan_abs1_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ x : Real, abs(x) < real_of_num(1) → abs(matan(x) - sum(op_dot_dot(0, m), (k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow(x, k))) <= pow(abs(x), SUC(m)) / (real_of_num(2 * m + 3) * (real_of_num(1) - abs(x)))"), t163))
}

///|
let matan_abs1_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_abs1_bound")

///|
/// `Matan.matan_abs1_bound`
pub fn matan_abs1_bound() -> @kernel.Thm {
  matan_abs1_bound_c.get()
}

///|
/// matan_has_derivative_gt0
fn step_8() -> Unit raise {
  let t192 = @tactics.conv_tac(@calc_rat.real_field)
  let t191 = @tactics.repeat_tac(@tactics.pop_assum(fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s189 = @tactics.mp_tac(x188)
    fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s189(x190)
    }
  }))
  let t187 = @simp.asm_simp_tac(@list.List([@real.sqrt_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x"))]))
  let t186 = @list.List([@simp.asm_simp_tac(@list.List([@real.sqrt_eq_0(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))"))])), @tactics.all_tac])
  let t185 = @tactics.subgoal_then(@term_syntax.parse_term("!(sqrt((x : Real)) == real_of_num(0))"), fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s183 = @tactics.assume_tac(x182)
    fn(x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s183(x184)
    }
  })
  let t180 = @simp.asm_rewrite_tac(@list.List([matan()]))
  let t179 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s177 = @tactics.mp_tac(x176)
    fn(x178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s177(x178)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t175 = @tactics.subgoal_then(@term_syntax.parse_term("!((x' : Real) == real_of_num(0)) && x' > real_of_num(0)"), fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s173 = @tactics.assume_tac(x172)
    fn(x174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s173(x174)
    }
  })
  let t181 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t175), t179), t180), @tactics.all_tac])
  let t171 = @simp.asm_rewrite_tac(@list.List([]))
  let t170 = @tactics.repeat_tac(@tactics.conj_tac)
  let t168 = @term_syntax.parse_term("(x : Real)")
  let t169 = @tactics.map_every(fn(x165 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s166 = @tactics.exists_tac(x165)
    fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s166(x167)
    }
  }, @list.List([@term_syntax.parse_term("(x : Real) => atn(sqrt(x)) / sqrt(x)"), t168]))
  let t164 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_transform_atreal())
  let t193 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t164), t169), t170), t171), t181), @realanalysis.real_diff_tac), t185), t186), t187), t191), t192)
  matan_has_derivative_gt0_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → has_real_derivative(matan, inv(real_of_num(2) * (x * (x + real_of_num(1)))) - atn(sqrt(x)) / (real_of_num(2) * (x * sqrt(x))), atreal(x))"), t193))
}

///|
let matan_has_derivative_gt0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_has_derivative_gt0")

///|
/// `Matan.matan_has_derivative_gt0`
pub fn matan_has_derivative_gt0() -> @kernel.Thm {
  matan_has_derivative_gt0_c.get()
}

///|
/// matan_real_derivative_gt0
fn step_9() -> Unit raise {
  let t195 = @simp.asm_simp_tac(@list.List([matan_has_derivative_gt0()]))
  let t194 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_derivative())
  let t196 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t194), t195)
  matan_real_derivative_gt0_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → real_derivative(matan, x) == inv(real_of_num(2) * (x * (x + real_of_num(1)))) - atn(sqrt(x)) / (real_of_num(2) * (x * sqrt(x)))"), t196))
}

///|
let matan_real_derivative_gt0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_real_derivative_gt0")

///|
/// `Matan.matan_real_derivative_gt0`
pub fn matan_real_derivative_gt0() -> @kernel.Thm {
  matan_real_derivative_gt0_c.get()
}

///|
/// matan_real_derivative_abs1
fn step_10() -> Unit raise {
  let t216 = @simp.asm_rewrite_tac(@list.List([]))
  let t215 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) / (c : Real)) == b * (a / c)"))]))
  let t214 = @simp.rewrite_tac(@list.List([@misc.from_0(), @int.arith_rule(@term_syntax.parse_term("2 * (i : Num) + 3 == 2 * SUC(i) + 1"))]))
  let t212 = @simp.asm_rewrite_tac(@list.List([]))
  let t213 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.has_real_derivative_derivative()), t212), @tactics.all_tac])
  let t211 = @tactics.subgoal_then(@term_syntax.parse_term("real_derivative(matan, (x : Real)) == (f' : (Real) -> Real)(x)"), fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x209
    @simp.rewrite_tac(@list.List([th]))
  })
  let t207 = @simp.asm_rewrite_tac(@list.List([]))
  let t206 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Real) -> Real)((x : Real))"))
  let t208 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_differentiable()])), t206), t207), @tactics.all_tac])
  let t205 = @simp.asm_rewrite_tac(@list.List([]))
  let t201 = @term_syntax.parse_term("(x : Real)")
  let t204 = @tactics.pop_assum(fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s199 = @tactics.mp_tac(x198)
      fn(x200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s199(x200)
      }
    })(((x202 : @kernel.Thm) => @bool.spec(t201, x202))(x203))
  })
  let t197 = @tactics.mp_tac(@drule.match_mp(@series.power_series_has_derivative2())(matan_power_series()))
  let t217 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t197), @tactics.strip_tac), t204), t205), @tactics.strip_tac), @tactics.conj_tac), t208), t211), t213), t214), t215), t216)
  matan_real_derivative_abs1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_differentiable(matan, atreal(x)) && real_sums((i : Num) => pow(-real_of_num(1), SUC(i)) * (real_of_num(SUC(i)) / real_of_num(2 * i + 3)) * pow(x, i), real_derivative(matan, x), from(0))"), t217))
}

///|
let matan_real_derivative_abs1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_real_derivative_abs1")

///|
/// `Matan.matan_real_derivative_abs1`
pub fn matan_real_derivative_abs1() -> @kernel.Thm {
  matan_real_derivative_abs1_c.get()
}

///|
/// matan_real_derivative_abs1_bound
fn step_11() -> Unit raise {
  let t238 = @simp.rewrite_tac(@list.List([@arith.add1(), @equal.gsym(@realax.real_of_num_add()), @real.real_le_ladd()]))
  let t237 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("inv(real_of_num(2)) * (real_of_num(2) * (a : Real) + (b : Real)) == a + inv(real_of_num(2)) * b"))]))
  let t235 = @equal.gsym(@realax.real_of_num_mul())
  let t236 = @simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq(), @calc_int.real_abs_num(), @equal.gsym(@realax.real_of_num_add()), t235]))
  let t234 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_of_num_lt()])), @int.arith_tac), @tactics.all_tac])
  let t233 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs(real_of_num(2 * (i : Num) + 3))"), fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s231 = @tactics.assume_tac(x230)
    fn(x232 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s231(x232)
    }
  })
  let t229 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs(-real_of_num(1)) == real_of_num(1) && abs(real_of_num(1)) == real_of_num(1)")), @class.cond_id(), @realax.real_mul_lid()]))
  let t228 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_int.real_pow_neg(), @real.real_pow_one(), @class.cond_rand(), @real.real_abs_div()]))
  let t227 = @tactics.repeat_tac(@tactics.strip_tac)
  let t226 = @list.List([@simp.asm_simp_tac(@list.List([matan_real_derivative_abs1()])), @tactics.all_tac])
  let t225 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < SUC((m : Num))"))]))
  let t224 = @tactics.match_mp_tac(@series.real_sums_simple_bound())
  let t223 = @list.List([@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num)) - 1 == m"))])), @tactics.all_tac])
  let t222 = @tactics.subgoal_then(@term_syntax.parse_term("∀ f : (Num) -> Real, sum(op_dot_dot(0, (m : Num)), f) == sum(op_dot_dot(0, SUC(m) - 1), f)"), fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x220
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t219 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t218 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (inv(real_of_num(2)) * (b : Real)) == inv(real_of_num(2)) * (a * b)"))]))
  let t239 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t218), t219), t222), t223), t224), t225), @tactics.conj_tac), t226), t227), t228), t229), t233), t234), t236), t237), t238), @calc_rat.real_arith_tac)
  matan_real_derivative_abs1_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ m : Num, abs(x) < real_of_num(1) → abs(real_derivative(matan, x) - sum(op_dot_dot(0, m), (i : Num) => pow(-real_of_num(1), SUC(i)) * (real_of_num(SUC(i)) / real_of_num(2 * i + 3)) * pow(x, i))) <= pow(abs(x), SUC(m)) / (real_of_num(2) * (real_of_num(1) - abs(x)))"), t239))
}

///|
let matan_real_derivative_abs1_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_real_derivative_abs1_bound")

///|
/// `Matan.matan_real_derivative_abs1_bound`
pub fn matan_real_derivative_abs1_bound() -> @kernel.Thm {
  matan_real_derivative_abs1_bound_c.get()
}

///|
/// matan_has_derivative2_gt0
fn step_12() -> Unit raise {
  let t271 = @tactics.conv_tac(@calc_rat.real_field)
  let t270 = @tactics.repeat_tac(@tactics.pop_assum(fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s268 = @tactics.mp_tac(x267)
    fn(x269 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s268(x269)
    }
  }))
  let t265 = @tactics.conv_tac(@calc_rat.real_field)
  let t264 = @tactics.repeat_tac(@tactics.pop_assum(fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s262 = @tactics.mp_tac(x261)
    fn(x263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s262(x263)
    }
  }))
  let t260 = @simp.asm_simp_tac(@list.List([@real.sqrt_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x"))]))
  let t259 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) * ((x : Real) * inv((t : Real)) + s) == s * (x * inv(t)) + pow(s, 2)"))]))
  let t258 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((x : Real))"))
  let t266 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_eq_lcancel_imp()), t258), t259), t260), t264), t265), @tactics.all_tac])
  let t257 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) * inv(real_of_num(2) * sqrt(x)) + sqrt(x) == real_of_num(3) / real_of_num(2) * (x / sqrt(x))"), fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x255
    @simp.rewrite_tac(@list.List([th]))
  })
  let t254 = @simp.rewrite_tac(@list.List([@calc_int.real_add_rid(), @realax.real_mul_lid(), @realarith.real_mul_rid()]))
  let t253 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s251 = @tactics.mp_tac(x250)
    fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s251(x252)
    }
  })), @calc_rat.real_arith_tac), @calc_rat.real_arith_tac, @tactics.all_tac])
  let t249 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire()]))
  let t248 = @tactics.repeat_tac(@tactics.conj_tac)
  let t247 = @simp.asm_simp_tac(@list.List([@real.sqrt_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")), @real.real_pow_mul()]))
  let t246 = @list.List([@simp.asm_simp_tac(@list.List([@real.sqrt_eq_0()])), @tactics.all_tac])
  let t245 = @tactics.subgoal_then(@term_syntax.parse_term("!(sqrt((x : Real)) == real_of_num(0))"), fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s243 = @tactics.assume_tac(x242)
    fn(x244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s243(x244)
    }
  })
  let t241 = @simp.asm_rewrite_tac(@list.List([]))
  let t240 = @tactics.mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))")))
  let t272 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t240), t241), @tactics.disch_tac), @realanalysis.real_diff_tac), t245), t246), t247), t248), t249), t253), t254), t257), t266), t270), t271)
  matan_has_derivative2_gt0_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → has_real_derivative((x : Real) => inv(real_of_num(2) * (x * (x + real_of_num(1)))) - atn(sqrt(x)) / (real_of_num(2) * (x * sqrt(x))), real_of_num(3) / real_of_num(4) * (atn(sqrt(x)) / (pow(x, 2) * sqrt(x))) - real_of_num(3) / real_of_num(4) * inv(pow(x, 2) * (x + real_of_num(1))) - real_of_num(1) / real_of_num(2) * inv(x * pow(x + real_of_num(1), 2)), atreal(x))"), t272))
}

///|
let matan_has_derivative2_gt0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_has_derivative2_gt0")

///|
/// `Matan.matan_has_derivative2_gt0`
pub fn matan_has_derivative2_gt0() -> @kernel.Thm {
  matan_has_derivative2_gt0_c.get()
}

///|
/// matan_second_derivative_gt0
fn step_13() -> Unit raise {
  let t292 = @simp.asm_simp_tac(@list.List([matan_has_derivative2_gt0()]))
  let t290 = @simp.asm_simp_tac(@list.List([matan_real_derivative_gt0()]))
  let t289 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s287 = @tactics.mp_tac(x286)
    fn(x288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s287(x288)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t285 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x' : Real)"), fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s283 = @tactics.assume_tac(x282)
    fn(x284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s283(x284)
    }
  })
  let t291 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t285), t289), t290), @tactics.all_tac])
  let t281 = @simp.asm_rewrite_tac(@list.List([]))
  let t280 = @tactics.repeat_tac(@tactics.conj_tac)
  let t278 = @term_syntax.parse_term("(x : Real)")
  let t279 = @tactics.map_every(fn(x275 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s276 = @tactics.exists_tac(x275)
    fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s276(x277)
    }
  }, @list.List([@term_syntax.parse_term("(x : Real) => inv(real_of_num(2) * (x * (x + real_of_num(1)))) - atn(sqrt(x)) / (real_of_num(2) * (x * sqrt(x)))"), t278]))
  let t274 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_transform_atreal())
  let t273 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_derivative())
  let t293 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t273), t274), t279), t280), t281), t291), t292)
  matan_second_derivative_gt0_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → real_derivative(real_derivative(matan), x) == real_of_num(3) / real_of_num(4) * (atn(sqrt(x)) / (pow(x, 2) * sqrt(x))) - real_of_num(3) / real_of_num(4) * inv(pow(x, 2) * (x + real_of_num(1))) - real_of_num(1) / real_of_num(2) * inv(x * pow(x + real_of_num(1), 2))"), t293))
}

///|
let matan_second_derivative_gt0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_second_derivative_gt0")

///|
/// `Matan.matan_second_derivative_gt0`
pub fn matan_second_derivative_gt0() -> @kernel.Thm {
  matan_second_derivative_gt0_c.get()
}

///|
/// matan_second_derivative_abs1
fn step_14() -> Unit raise {
  let t319 = @simp.asm_rewrite_tac(@list.List([]))
  let t318 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (d : Real) / (c : Real)) == b * (a * (d / c))"))]))
  let t317 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t316 = @simp.rewrite_tac(@list.List([@misc.from_0(), @int.arith_rule(@term_syntax.parse_term("(i : Num) + 2 == SUC(SUC(i)) && 2 * i + 5 == 2 * SUC(i) + 3 && i + 1 == SUC(i)"))]))
  let t314 = @simp.asm_rewrite_tac(@list.List([]))
  let t315 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.has_real_derivative_derivative()), t314), @tactics.all_tac])
  let t313 = @tactics.subgoal_then(@term_syntax.parse_term("real_derivative(real_derivative(matan), (x : Real)) == (f' : (Real) -> Real)(x)"), fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x311
    @simp.rewrite_tac(@list.List([th]))
  })
  let t309 = @simp.asm_rewrite_tac(@list.List([]))
  let t308 = @tactics.exists_tac(@term_syntax.parse_term("(f' : (Real) -> Real)((x : Real))"))
  let t310 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_differentiable()])), t308), t309), @tactics.all_tac])
  let t307 = @simp.asm_rewrite_tac(@list.List([]))
  let t303 = @term_syntax.parse_term("(x : Real)")
  let t306 = @tactics.pop_assum(fn(x305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s301 = @tactics.mp_tac(x300)
      fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s301(x302)
      }
    })(((x304 : @kernel.Thm) => @bool.spec(t303, x304))(x305))
  })
  let t298 = @simp.asm_simp_tac(@list.List([@misc.from_0()]))
  let t297 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x' : Real)")]), matan_real_derivative_abs1()))
  let t299 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t297), t298), @tactics.all_tac])
  let t294 = @term_syntax.parse_term("real_of_num(1)")
  let t295 = @term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), SUC(i)) * (real_of_num(SUC(i)) / real_of_num(2 * i + 3))")
  let t296 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_derivative(matan)"), t295, t294]), @series.power_series_has_derivative2()))
  let t320 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t296), @tactics.ants_tac), t299), @tactics.strip_tac), t306), t307), @tactics.strip_tac), @tactics.conj_tac), t310), t313), t315), t316), t317), t318), t319)
  matan_second_derivative_abs1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_differentiable(real_derivative(matan), atreal(x)) && real_sums((i : Num) => pow(-real_of_num(1), i + 2) * (real_of_num((i + 1) * (i + 2)) / real_of_num(2 * i + 5)) * pow(x, i), real_derivative(real_derivative(matan), x), from(0))"), t320))
}

///|
let matan_second_derivative_abs1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_second_derivative_abs1")

///|
/// `Matan.matan_second_derivative_abs1`
pub fn matan_second_derivative_abs1() -> @kernel.Thm {
  matan_second_derivative_abs1_c.get()
}

///|
/// matan_second_derivative_abs1_alt
fn step_15() -> Unit raise {
  let t406 = @simp.asm_simp_tac(@list.List([]))
  let t403 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t405 = @tactics.remove_then("b", fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s401 = @tactics.mp_tac(x400)
      fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s401(x402)
      }
    })(t403(x404))
  })
  let t397 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t399 = @tactics.remove_then("a", fn(x398 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x394 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s395 = @tactics.mp_tac(x394)
      fn(x396 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s395(x396)
      }
    })(t397(x398))
  })
  let t393 = @simp.asm_simp_tac(@list.List([@realanalysis.real_infsum_lmul()]))
  let t392 = @simp.asm_simp_tac(@list.List([@realanalysis.real_infsum_add(), @realanalysis.real_summable_add(), @realanalysis.real_summable_lmul(), @class.eta_ax()]))
  let t389 = @equal.gsym(@realax.real_of_num_mul())
  let t390 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t389]))
  let t388 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t387 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) / (a : Real) <= real_of_num(1)) == (inv(a) <= inv(real_of_num(1)))"))]))
  let t386 = @simp.rewrite_tac(@list.List([@real.real_abs_div(), @real.real_abs_1()]))
  let t385 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le()), @calc_rat.real_arith_tac)])
  let t384 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t383 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= (b : Real)) == (a <= real_of_num(1) * b)"))]))
  let t382 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @series.abs_neg_one_pow_v1(), @real.real_abs_pow(), @realax.real_mul_lid()]))
  let t381 = @tactics.repeat_tac(@tactics.strip_tac)
  let t380 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t378 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_abs()]))
  let t379 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_summable_gp()), t378), @tactics.all_tac])
  let t377 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => pow(abs((x : Real)), i)"))
  let t376 = @tactics.match_mp_tac(@realanalysis.real_summable_comparison())
  let t375 = @simp.expand_tac("h")
  let t374 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.real_summable())]))
  let t371 = @simp.asm_rewrite_tac(@list.List([]))
  let t372 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-((x : Real) / pow(real_of_num(1) + x, 2))")), t371)
  let t370 = @simp.asm_rewrite_tac(@list.List([]))
  let t373 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / (real_of_num(1) + (x : Real))")), t370), t372, @tactics.all_tac])
  let t369 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable()]))
  let t391 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t369), t373), t374), t375), t376), t377), @tactics.conj_tac), t379), t380), t381), t382), t383), t384), @tactics.conj_tac), t385), t386), t387), t388), t390), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t368 = @tactics.subgoal_then(@term_syntax.parse_term("real_summable(UNIV, (f : (Num) -> Real)) && real_summable(UNIV, (g : (Num) -> Real)) && real_summable(UNIV, (h : (Num) -> Real))"), @tactics.strip_assume_tac)
  let t367 = @tactics.disch_then(fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s365 = ((x363 : @kernel.Thm) => @tactics.label_tac("b", x363))(x364)
    fn(x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s365(x366)
    }
  })
  let t362 = @tactics.disch_then(fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s360 = ((x358 : @kernel.Thm) => @tactics.label_tac("a", x358))(x359)
    fn(x361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s360(x361)
    }
  })
  let t357 = @simp.asm_rewrite_tac(@list.List([]))
  let t356 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @series.real_sums_neg_i_xi()))
  let t355 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @series.real_sums_neg_xi()))
  let t353 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t354 = @list.List([@tactics.then_tac(@simp.expand_tac("h"), t353), @tactics.all_tac])
  let t352 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, pow(-real_of_num(1), i) / real_of_num(2 * i + 5) * pow((x : Real), i) == (h : (Num) -> Real)(i)"), fn(x350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x350
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t348 = @tactics.conv_tac(@calc_rat.real_field)
  let t346 = @equal.gsym(@realax.real_of_num_add())
  let t347 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), t346]))
  let t349 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.map_every(fn(x343 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s344 = @simp.expand_tac(x343)
    fn(x345 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s344(x345)
    }
  }, @list.List(["f", "g", "h"]))), t347), t348), @tactics.all_tac])
  let t342 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, pow(-real_of_num(1), i) * (real_of_num((i + 1) * (i + 2)) / real_of_num(2 * i + 5)) * pow((x : Real), i) == real_of_num(1) / real_of_num(4) * (f : (Num) -> Real)(i) + (real_of_num(1) / real_of_num(2) * (g : (Num) -> Real)(i) + real_of_num(3) / real_of_num(4) * (h : (Num) -> Real)(i))"), fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x340
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t339 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Num) -> Real) == ((i : Num) => pow(-real_of_num(1), i) * (real_of_num(1) / real_of_num(2 * i + 5)) * pow((x : Real), i))"))
  let t338 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Num) -> Real) == ((i : Num) => pow(-real_of_num(1), i) * real_of_num(i) * pow((x : Real), i))"))
  let t337 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num) -> Real) == ((i : Num) => pow(-real_of_num(1), i) * pow((x : Real), i))"))
  let t336 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1) → (real_of_num(1) - x) / (real_of_num(4) * pow(real_of_num(1) + x, 2)) == real_of_num(1) / real_of_num(4) * (real_of_num(1) / (real_of_num(1) + x)) - real_of_num(1) / real_of_num(2) * (x / pow(real_of_num(1) + x, 2))"))]))
  let t335 = @list.List([@simp.rewrite_tac(@list.List([@real.real_pow_add(), @calc_rat.real_arith(@term_syntax.parse_term("pow(-real_of_num(1), 2) == real_of_num(1)")), @realarith.real_mul_rid()])), @tactics.all_tac])
  let t334 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, pow(-real_of_num(1), i + 2) == pow(-real_of_num(1), i)"), fn(x332 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x332
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t329 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t331 = @tactics.first_assum(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let th = x327
      @simp.rewrite_tac(@list.List([@equal.gsym(th), @misc.from_0()]))
    })(t329(x330))
  })
  let t324 = @drule.match_mp(matan_second_derivative_abs1())
  let t326 = @tactics.first_assum(fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s322 = @tactics.mp_tac(x321)
      fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s322(x323)
      }
    })(t324(x325))
  })
  let t407 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t326), @tactics.strip_tac), t331), t334), t335), t336), t337), t338), t339), t342), t349), t352), t354), t355), t356), t357), t362), t367), t368), t391), t392), t393), t399), t405), t406), @calc_rat.real_arith_tac)
  matan_second_derivative_abs1_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_derivative(real_derivative(matan), x) == (real_of_num(1) - x) / (real_of_num(4) * pow(real_of_num(1) + x, 2)) + real_of_num(3) / real_of_num(4) * real_infsum(UNIV, (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 5) * pow(x, i)) && real_summable(UNIV, (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 5) * pow(x, i))"), t407))
}

///|
let matan_second_derivative_abs1_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_second_derivative_abs1_alt")

///|
/// `Matan.matan_second_derivative_abs1_alt`
pub fn matan_second_derivative_abs1_alt() -> @kernel.Thm {
  matan_second_derivative_abs1_alt_c.get()
}

///|
/// matan_d2_bound_ge1_high
fn step_16() -> Unit raise {
  let t511 = @tactics.mp_tac(@transcendentals.pi_approx_32())
  let t510 = @simp.rewrite_tac(@list.List([@transcendentals.atn_1()]))
  let t508 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@transcendentals.atn_1()), @transcendentals.atn_mono_le_eq()]))
  let t507 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_approx_32()), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t506 = @tactics.exists_tac(@term_syntax.parse_term("pi / real_of_num(4)"))
  let t505 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t504 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) <= real_of_num(5) * (x : Real)) == (real_of_num(1) / real_of_num(5) <= x)"))]))
  let t502 = @simp.asm_rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t501 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (t : Real) && real_of_num(0) <= pow(t - real_of_num(1), 2) → t <= pow(t, 2) + real_of_num(1)")))
  let t500 = @simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq(), @equal.gsym(@realax.real_div()), @realax.real_mul_lid()]))
  let t498 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(1) <= (t : Real)"))
  let t497 = @simp.rewrite_tac(@list.List([@real.real_lt_pow_2()]))
  let t499 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_add()), t497), t498), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t503 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pow((t : Real), 2) + real_of_num(1)"), fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s495 = @tactics.assume_tac(x494)
    fn(x496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s495(x496)
    }
  }), t499), t500), t501), t502), @tactics.all_tac])
  let t493 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t492 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t491 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("inv(pow((t : Real), 5)) * pow(t, 6) == t"))]))
  let t490 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * c * b"))]))
  let t489 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) → !(a == real_of_num(0))")), @realarith.real_mul_rid()]))
  let t488 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t487 = @simp.asm_rewrite_tac(@list.List([]))
  let t486 = @tactics.exists_tac(@term_syntax.parse_term("pow((t : Real), 6)"))
  let t485 = @tactics.match_mp_tac(@real.real_le_rcancel_imp())
  let t483 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (t : Real) → real_of_num(0) < t"))]))
  let t484 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.real_pow_lt())), t483), @tactics.all_tac])
  let t482 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(0) < pow((t : Real), n)"), fn(x479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s480 = @tactics.assume_tac(x479)
    fn(x481 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s480(x481)
    }
  })
  let t478 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (a : Real) - (b : Real)) == (b <= a)"))]))
  let t477 = @tactics.repeat_tac(@tactics.strip_tac)
  let t476 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t474 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("pow(inv((x' : Real)), 5) * pow(x', 10) == pow(x', 5)"))]))
  let t473 = @simp.rewrite_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("pow(inv((x' : Real)), 6) * pow(x', 10) == pow(x', 4)"))]))
  let t472 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(5) * ((a : Real) * (p6 : Real)) - (ip5 : Real) * (t : Real)) * (p10 : Real) == real_of_num(5) * (a * (p6 * p10)) - ip5 * p10 * t"))]))
  let t471 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @real.real_inv_mul(), @real.real_inv_pow()]))
  let t469 = @equal.gsym(@realax.real_mul_assoc())
  let t470 = @simp.asm_rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@calc_int.real_mul_lneg()), t469]))
  let t468 = @tactics.exists_tac(@term_syntax.parse_term("pow((x' : Real), 10)"))
  let t467 = @tactics.match_mp_tac(@real.real_eq_rcancel_imp())
  let t465 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(1) <= (x' : Real)"))
  let t466 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.real_pow_nz())), t465), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t464 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, !(pow((x' : Real), n) == real_of_num(0))"), fn(x461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s462 = @tactics.assume_tac(x461)
    fn(x463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s462(x463)
    }
  })
  let t460 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("5 - 1 == 4 && 5 * 2 == 10")), @real.real_pow_pow()]))
  let t459 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x' : Real) → !(x' == real_of_num(0))")), @real.real_pow_nz()]))
  let t458 = @simp.expand_tac("f")
  let t457 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t475 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t457), t458), @realanalysis.real_diff_tac), t459), t460), t464), t466), t467), t468), t470), t471), t472), t473), t474), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t456 = @simp.asm_rewrite_tac(@list.List([@misc.is_realinterval_interval(), @misc.in_real_interval(), @realax.real_le_refl()]))
  let t455 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(real_of_num(1), (y : Real))])"))
  let t454 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real) => real_of_num(5) * (atn(y) / pow(y, 6)) - inv(pow(y, 5) * (pow(y, 2) + real_of_num(1)))"))
  let t453 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_increasing_imp())
  let t451 = @simp.rewrite_tac(@list.List([]))
  let t452 = @list.List([@tactics.then_tac(@simp.expand_tac("f"), t451), @tactics.all_tac])
  let t450 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, -(atn(x) / pow(x, 5)) == (f : (Real) -> Real)(x)"), fn(x448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x448
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t447 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Real) -> Real) == ((y : Real) => -(atn(y) / pow(y, 5)))"))
  let t509 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_le_neg2())])), t447), t450), t452), t453), t454), t455), t456), @tactics.conj_tac), t475), t476), t477), t478), t482), t484), t485), t486), t487), t488), t489), t490), t491), t492), t493), @tactics.conj_tac), t503), t504), t505), t506), @tactics.conj_tac), t507), t508), @tactics.all_tac])
  let t446 = @tactics.exists_tac(@term_syntax.parse_term("atn(real_of_num(1)) / pow(real_of_num(1), 5)"))
  let t445 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t443 = @simp.asm_rewrite_tac(@list.List([@real.real_pow_one()]))
  let t442 = @tactics.match_mp_tac(@real.real_le_rsqrt())
  let t444 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t442), t443), @tactics.all_tac])
  let t441 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) <= (y : Real)"), fn(x438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s439 = @tactics.assume_tac(x438)
    fn(x440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s439(x440)
    }
  })
  let t437 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t436 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("DECIMAL(65, 100) == real_of_num(3) / real_of_num(4) * (DECIMAL(65, 100) * (real_of_num(4) / real_of_num(3)))"))]))
  let t434 = @tactics.conv_tac(@calc_rat.real_ring)
  let t433 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) <= x"))]))
  let t435 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.sqrt_pow_2())), t433), t434), @tactics.all_tac])
  let t432 = @tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), 2) * (y : Real) == pow(y, 5)"), fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x430
    @simp.rewrite_tac(@list.List([th]))
  })
  let t429 = @simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == sqrt((x : Real))"))
  let t425 = @tactics.pop_assum(fn(x422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s423 = @tactics.mp_tac(x422)
    fn(x424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s423(x424)
    }
  })
  let t421 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t420 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t426 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), t420), t421), t425), @calc_rat.real_arith_tac)
  let t419 = @tactics.pop_assum(fn(x416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s417 = @tactics.mp_tac(x416)
    fn(x418 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s417(x418)
    }
  })
  let t415 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t414 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t427 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv()), t414), t415), t419), @calc_rat.real_arith_tac), t426])
  let t413 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t412 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t411 = @tactics.match_mp_tac(@realarith.real_le_add())
  let t428 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) - (c : Real) <= a) == (real_of_num(0) <= b + c)"))])), t411), @tactics.conj_tac), t412), @tactics.conj_tac), t413), t427), @tactics.all_tac])
  let t410 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) / real_of_num(4) * (atn(sqrt((x : Real))) / (pow(x, 2) * sqrt(x)))"))
  let t409 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t408 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x")), matan_second_derivative_gt0()]))
  let t512 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t408), t409), t410), @tactics.conj_tac), t428), t429), t432), t435), t436), t437), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t441), t444), t445), t446), @tactics.conj_tac), t509), t510), t511), @calc_rat.real_arith_tac)
  matan_d2_bound_ge1_high_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) <= x → real_derivative(real_derivative(matan), x) <= DECIMAL(65, 100)"), t512))
}

///|
let matan_d2_bound_ge1_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_d2_bound_ge1_high")

///|
/// `Matan.matan_d2_bound_ge1_high`
pub fn matan_d2_bound_ge1_high() -> @kernel.Thm {
  matan_d2_bound_ge1_high_c.get()
}

///|
/// matan_d2_bound_ge1_low
fn step_17() -> Unit raise {
  let t544 = @simp.asm_simp_tac(@list.List([@real.real_le_pow_2(), @real.sqrt_pos_le(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) <= x"))]))
  let t543 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t542 = @simp.asm_simp_tac(@list.List([@transcendentals.atn_pos_le(), @real.sqrt_pos_le(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) <= x"))]))
  let t541 = @tactics.match_mp_tac(@real.real_le_div())
  let t540 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t539 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(real_of_num(3) / real_of_num(4)) * (a : Real) - (b : Real) <= (c : Real) - real_of_num(3) / real_of_num(4) * a - b) == (real_of_num(0) <= c)"))]))
  let t537 = @tactics.pop_assum(fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s535 = @tactics.mp_tac(x534)
    fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s535(x536)
    }
  })
  let t533 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t532 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2()]))
  let t531 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) == real_of_num(2) * real_of_num(1)"))]))
  let t529 = @tactics.pop_assum(fn(x526 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s527 = @tactics.mp_tac(x526)
    fn(x528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s527(x528)
    }
  })
  let t530 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_pow_le_1()])), t529), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t525 = @simp.asm_rewrite_tac(@list.List([@realarith.real_pos()]))
  let t524 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t523 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) == real_of_num(1) * real_of_num(2)"))]))
  let t522 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t521 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t520 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t519 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t518 = @tactics.match_mp_tac(@real.real_le_add2())
  let t517 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3) * inv(real_of_num(2)) + real_of_num(2) * inv(real_of_num(2))"))
  let t516 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t538 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-DECIMAL(65, 100) <= -(real_of_num(3) / real_of_num(4)) * (a : Real) - real_of_num(1) / real_of_num(2) * (b : Real)) == (real_of_num(3) * a + real_of_num(2) * b <= DECIMAL(26, 10))"))])), t516), t517), @tactics.conj_tac), @list.List([@tactics.all_tac, @calc_rat.real_arith_tac])), t518), @tactics.conj_tac), t519), t520), t521), t522), t523), t524), t525), t530), t531), t532), t533), t537), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t515 = @tactics.exists_tac(@term_syntax.parse_term("-(real_of_num(3) / real_of_num(4)) * inv(pow((x : Real), 2) * (x + real_of_num(1))) - real_of_num(1) / real_of_num(2) * inv(x * pow(x + real_of_num(1), 2))"))
  let t514 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t513 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (x : Real) → real_of_num(0) < x")), matan_second_derivative_gt0()]))
  let t545 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t513), t514), t515), @tactics.conj_tac), t538), t539), t540), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t541), t542), t543), t544)
  matan_d2_bound_ge1_low_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) <= x → -DECIMAL(65, 100) <= real_derivative(real_derivative(matan), x)"), t545))
}

///|
let matan_d2_bound_ge1_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_d2_bound_ge1_low")

///|
/// `Matan.matan_d2_bound_ge1_low`
pub fn matan_d2_bound_ge1_low() -> @kernel.Thm {
  matan_d2_bound_ge1_low_c.get()
}

///|
/// matan_d2_bound_01
fn step_18() -> Unit raise {
  let t651 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_1_over_n()]))
  let t649 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < real_of_num(1)"))
  let t648 = @tactics.match_mp_tac(@real.real_pow_1_le())
  let t647 = @simp.rewrite_tac(@list.List([@real.real_abs_pow()]))
  let t645 = @tactics.pop_assum(fn(x642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s643 = @tactics.mp_tac(x642)
    fn(x644 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s643(x644)
    }
  })
  let t641 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t640 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t646 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_inv(), @calc_int.real_abs_num()])), t640), t641), t645), @int.arith_tac), @tactics.all_tac])
  let t639 = @simp.rewrite_tac(@list.List([@real.real_abs_pos(), @real.real_abs_1(), @realarith.real_mul_rid()]))
  let t638 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t637 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_abs()]))
  let t636 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("inv(real_of_num((n : Num))) == inv(real_of_num(n)) * real_of_num(1)"))]))
  let t635 = @tactics.repeat_tac(@tactics.strip_tac)
  let t634 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t650 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.eventually_sequentially()])), t634), t635), t636), t637), t638), t639), @tactics.conj_tac), t646), t647), t648), t649), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t633 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => inv(real_of_num(n))"))
  let t632 = @tactics.match_mp_tac(@realanalysis.reallim_null_comparison())
  let t631 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @realax.real_div(), @real.real_abs_inv(), @series.abs_neg_one_pow_v1(), @calc_int.real_abs_num(), @realax.real_mul_lid()]))
  let t630 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.reallim_null_abs())]))
  let t628 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_le(), @arith.le_0()]))
  let t627 = @tactics.match_mp_tac(@real.real_le_inv())
  let t626 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul())]))
  let t624 = @simp.asm_rewrite_tac(@list.List([]))
  let t625 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le()), t624), @tactics.all_tac])
  let t623 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t621 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @calc_int.real_pow_neg(), @arith.even_double(), @real.real_pow_one(), @real.real_le_01()]))
  let t622 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num) + 1 + n) == 2 * (n + 1)"))])), t621), @tactics.all_tac])
  let t620 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t618 = @equal.gsym(@realax.real_pow())
  let t619 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add()), t618]))
  let t617 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (b : Real) <= real_of_num(0)) == (real_of_num(0) <= -real_of_num(1) * a * b)"))]))
  let t616 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) * ((d : Real) * (e : Real) * (f : Real)) == a * d * (c * f * (b * e))"))]))
  let t614 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < real_of_num(1)"))
  let t613 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t612 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t611 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= y) == (x * y <= real_of_num(1) * y)"))]))
  let t610 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @realax.real_pow(), @real.real_abs_mul()]))
  let t608 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t607 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t609 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_inv()])), t607), t608), @int.arith_tac), @tactics.all_tac])
  let t606 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t615 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_mul2()), t606), @tactics.conj_tac), t609), t610), t611), t612), t613), t614), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t605 = @tactics.repeat_tac(@tactics.strip_tac)
  let t629 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @series.abs_neg_one_pow_v1(), @realax.real_div(), @realax.real_mul_lid()])), t605), t615), t616), t617), t619), t620), @tactics.conj_tac), t622), t623), @tactics.conj_tac), t625), t626), t627), t628), @tactics.all_tac])
  let t604 = @tactics.match_mp_tac(@series.alt_sign_bound())
  let t603 = @simp.pure_rewrite_tac(@list.List([@equal.gsym(@misc.from_0())]))
  let t602 = @list.List([@simp.rewrite_tac(@list.List([@realax.real_pow(), @arith.mult_0(), @arith.add(), @real.real_abs_div(), @calc_int.real_abs_num(), @realarith.real_mul_rid()])), @tactics.all_tac])
  let t601 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) / real_of_num(5) == abs(((i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 5) * pow((x : Real), i))(0))"), fn(x599 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x599
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t598 = @simp.expand_tac("r")
  let t597 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t596 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(3) / real_of_num(20) == abs(real_of_num(3) / real_of_num(4)) * (real_of_num(1) / real_of_num(5))"))]))
  let t594 = @tactics.pop_assum(fn(x591 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s592 = @tactics.mp_tac(x591)
    fn(x593 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s592(x593)
    }
  })
  let t590 = @simp.rewrite_tac(@list.List([@real.sqrt_1()]))
  let t589 = @tactics.match_mp_tac(@real.real_lsqrt_le())
  let t588 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= (a : Real) → real_of_num(1) <= abs(a)")))
  let t587 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s585 = @tactics.mp_tac(x584)
    fn(x586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s585(x586)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t583 = @tactics.disch_then(fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s581 = ((x579 : @kernel.Thm) => @tactics.label_tac("h", x579))(x580)
    fn(x582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s581(x582)
    }
  })
  let t578 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < real_of_num(1)"))
  let t577 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t576 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t575 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t574 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t573 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t572 = @simp.asm_simp_tac(@list.List([@calc_rat.rat_lemma4(), @realax.real_mul_lid()]))
  let t570 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < real_of_num(1)"))
  let t569 = @simp.rewrite_tac(@list.List([@real.real_lt_pow_2()]))
  let t568 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) < abs(x)")))
  let t567 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t566 = @tactics.match_mp_tac(@real.real_lt_mul())
  let t571 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.try_tac(@calc_rat.real_arith_tac)), t566), @tactics.conj_tac), t567), t568), t569), t570), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t565 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(4) && real_of_num(0) < real_of_num(4) * abs(pow(real_of_num(1) + (x : Real), 2))"), fn(x562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s563 = @tactics.assume_tac(x562)
    fn(x564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s563(x564)
    }
  })
  let t561 = @simp.rewrite_tac(@list.List([@real.real_abs_div(), @real.real_abs_mul(), @calc_int.real_abs_num()]))
  let t595 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t561), t565), t571), t572), t573), t574), @tactics.conj_tac), t575), t576), t577), t578), t583), @tactics.conj_tac), t587), t588), t589), t590), t594), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t560 = @tactics.match_mp_tac(@real.real_le_add2())
  let t559 = @simp.rewrite_tac(@list.List([@real.real_abs_triangle()]))
  let t558 = @tactics.exists_tac(@term_syntax.parse_term("abs((f : Real)) + abs(real_of_num(3) / real_of_num(4) * (r : Real))"))
  let t557 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t556 = @simp.abbrev_tac(@term_syntax.parse_term("(r : Real) == real_infsum(UNIV, (i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 5) * pow((x : Real), i))"))
  let t555 = @simp.abbrev_tac(@term_syntax.parse_term("(f : Real) == (real_of_num(1) - (x : Real)) / (real_of_num(4) * pow(real_of_num(1) + x, 2))"))
  let t554 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t553 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / real_of_num(4) + real_of_num(3) / real_of_num(20)"))
  let t552 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t551 = @simp.asm_rewrite_tac(@list.List([]))
  let t550 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x547 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s548 = @tactics.mp_tac(x547)
    fn(x549 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s548(x549)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t546 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_second_derivative_abs1_alt()))
  let t652 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t546), @tactics.ants_tac), t550), @tactics.strip_tac), t551), t552), t553), @tactics.conj_tac), t554), t555), t556), t557), t558), t559), t560), @tactics.conj_tac), t595), t596), t597), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t598), t601), t602), t603), t604), @tactics.conj_tac), t629), t630), t631), t632), t633), @tactics.conj_tac), t650), t651)
  matan_d2_bound_01_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x < real_of_num(1) → abs(real_derivative(real_derivative(matan), x)) <= DECIMAL(65, 100)"), t652))
}

///|
let matan_d2_bound_01_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_d2_bound_01")

///|
/// `Matan.matan_d2_bound_01`
pub fn matan_d2_bound_01() -> @kernel.Thm {
  matan_d2_bound_01_c.get()
}

///|
/// matan_d2_bound_neg_low
fn step_19() -> Unit raise {
  let t687 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t686 = @tactics.match_mp_tac(@real.real_le_div())
  let t684 = @tactics.remove_then("x", fn(x681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s682 = @tactics.mp_tac(x681)
    fn(x683 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s682(x683)
    }
  })
  let t680 = @tactics.match_mp_tac(@real.real_pow_le())
  let t679 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even_double(), @real.real_pow_one(), @real.real_le_01()])), @tactics.all_tac])
  let t678 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t676 = @int.arith_rule(@term_syntax.parse_term("(i : Num) + 2 + i == 2 * (i + 1)"))
  let t677 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc(), @equal.gsym(@real.real_pow_add()), t676]))
  let t674 = @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * -(x : Real) == x"))
  let t675 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_mul()), t674])), @tactics.all_tac])
  let t685 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), (i : Num)) == pow(-real_of_num(1), i) * pow(-x, i)"), fn(x672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x672
    @simp.rewrite_tac(@list.List([th]))
  }), t675), t677), t678), @tactics.conj_tac), t679), t680), t684), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t671 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t670 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * pow((x : Real), (i : Num)) == a * pow(x, i) * b"))]))
  let t669 = @tactics.repeat_tac(@tactics.strip_tac)
  let t668 = @simp.asm_rewrite_tac(@list.List([]))
  let t666 = @term_syntax.parse_term("from(0)")
  let t667 = @tactics.map_every(fn(x663 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s664 = @tactics.exists_tac(x663)
    fn(x665 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s664(x665)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i + 2) * (real_of_num((i + 1) * (i + 2)) / real_of_num(2 * i + 5)) * pow((x : Real), i)"), t666]))
  let t662 = @tactics.match_mp_tac(@realanalysis.real_series_pos())
  let t661 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s659 = @tactics.mp_tac(x658)
    fn(x660 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s659(x660)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t657 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_second_derivative_abs1()))
  let t688 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x654 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s655 = ((x653 : @kernel.Thm) => @tactics.label_tac("x", x653))(x654)
    fn(x656 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s655(x656)
    }
  })), t657), @tactics.ants_tac), t661), @tactics.strip_tac), t662), t667), t668), t669), t670), t671), @tactics.conj_tac), t685), t686), t687)
  matan_d2_bound_neg_low_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, -real_of_num(1) < x && x < real_of_num(0) → real_of_num(0) <= real_derivative(real_derivative(matan), x)"), t688))
}

///|
let matan_d2_bound_neg_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_d2_bound_neg_low")

///|
/// `Matan.matan_d2_bound_neg_low`
pub fn matan_d2_bound_neg_low() -> @kernel.Thm {
  matan_d2_bound_neg_low_c.get()
}

///|
/// matan_d2_bound_neg_high
fn step_20() -> Unit raise {
  let t750 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * 1 + 5 == 7"))]))
  let t746 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t745 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num()]))
  let t744 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t747 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @series.abs_neg_one_pow_v1(), @realax.real_div(), @realax.real_mul_lid(), @real.real_abs_inv()])), t744), t745), t746), @int.arith_tac)
  let t743 = @simp.asm_rewrite_tac(@list.List([@misc.from_0()]))
  let t742 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t748 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_summable_from_elsewhere()), t742), t743), t747, @tactics.all_tac])
  let t741 = @simp.rewrite_tac(@list.List([]))
  let t749 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t741), t748), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t738 = @term_syntax.parse_term("1")
  let t739 = @term_syntax.parse_term("-DECIMAL(2, 10)")
  let t740 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 5)"), t739, t738]), @series.power_series_simple_bound2()))
  let t737 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @arith.mult_0(), @arith.add(), @realarith.real_mul_rid(), @real.real_le_ladd()]))
  let t736 = @tactics.disch_then(fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x734
    @simp.rewrite_tac(@list.List([th_1, @arith.sub_refl(), @iterate.sum_sing_numseg()]))
  })
  let t733 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < 1")), @misc.from_0()]))
  let t730 = @term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i) / real_of_num(2 * i + 5) * pow(-DECIMAL(2, 10), i)")
  let t731 = @term_syntax.parse_term("1")
  let t732 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t731, t730]), @series.real_infsum_offset_alt()))
  let t729 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= real_of_num(15) / real_of_num(32) && (b : Real) <= real_of_num(1) / real_of_num(5) + real_of_num(1) / real_of_num(28) → a + real_of_num(3) / real_of_num(4) * b <= DECIMAL(65, 100)")))
  let t728 = @simp.asm_rewrite_tac(@list.List([]))
  let t727 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-DECIMAL(2, 10)"), matan_second_derivative_abs1_alt()))
  let t725 = @simp.rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t721 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t722 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_div()), t721), @int.arith_tac)
  let t720 = @tactics.remove_then("x", fn(x717 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s718 = @tactics.mp_tac(x717)
    fn(x719 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s718(x719)
    }
  })
  let t723 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le2()), t720), @calc_rat.real_arith_tac)
  let t716 = @tactics.remove_then("x", fn(x713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s714 = @tactics.mp_tac(x713)
    fn(x715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s714(x715)
    }
  })
  let t724 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le()), t716), @calc_rat.real_arith_tac), t723, t722, @tactics.all_tac])
  let t712 = @tactics.repeat_tac(@tactics.strip_tac)
  let t711 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t708 = @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * (y : Real) == -y"))
  let t709 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_mul()), t708]))
  let t710 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_add(), @calc_rat.real_arith(@term_syntax.parse_term("pow(-real_of_num(1), 2) == real_of_num(1)")), @realarith.real_mul_rid()])), t709), @tactics.all_tac])
  let t707 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Real, pow(-real_of_num(1), (i : Num) + 2) * pow(y, i) == pow(-y, i)"), fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x705
    @simp.rewrite_tac(@list.List([th]))
  })
  let t704 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * pow((x : Real), (i : Num)) == a * pow(x, i) * b"))]))
  let t703 = @tactics.repeat_tac(@tactics.strip_tac)
  let t701 = @calc_rat.real_arith(@term_syntax.parse_term("abs(-DECIMAL(2, 10)) < real_of_num(1)"))
  let t702 = @simp.asm_simp_tac(@list.List([matan_second_derivative_abs1(), @calc_rat.real_arith(@term_syntax.parse_term("-DECIMAL(2, 10) <= (x : Real) && x < real_of_num(0) → abs(x) < real_of_num(1)")), t701]))
  let t698 = @term_syntax.parse_term("from(0)")
  let t699 = @term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i + 2) * (real_of_num((i + 1) * (i + 2)) / real_of_num(2 * i + 5)) * pow(-DECIMAL(2, 10), i)")
  let t700 = @tactics.map_every(fn(x695 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s696 = @tactics.exists_tac(x695)
    fn(x697 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s696(x697)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num) => pow(-real_of_num(1), i + 2) * (real_of_num((i + 1) * (i + 2)) / real_of_num(2 * i + 5)) * pow((x : Real), i)"), t699, t698]))
  let t726 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_series_le()), t700), t702), t703), t704), t707), t710), t711), t712), t724), t725), @tactics.all_tac])
  let t694 = @tactics.exists_tac(@term_syntax.parse_term("real_derivative(real_derivative(matan), -DECIMAL(2, 10))"))
  let t693 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t751 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x690 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s691 = ((x689 : @kernel.Thm) => @tactics.label_tac("x", x689))(x690)
    fn(x692 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s691(x692)
    }
  })), t693), t694), @tactics.conj_tac), t726), t727), @tactics.ants_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), @tactics.strip_tac), t728), t729), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t732), t733), t736), t737), t740), @tactics.ants_tac), t749), t750), @calc_rat.real_arith_tac)
  matan_d2_bound_neg_high_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, -DECIMAL(2, 10) <= x && x < real_of_num(0) → real_derivative(real_derivative(matan), x) <= DECIMAL(65, 100)"), t751))
}

///|
let matan_d2_bound_neg_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_d2_bound_neg_high")

///|
/// `Matan.matan_d2_bound_neg_high`
pub fn matan_d2_bound_neg_high() -> @kernel.Thm {
  matan_d2_bound_neg_high_c.get()
}

///|
/// matan_d2_bound
fn step_21() -> Unit raise {
  let t770 = @tactics.repeat_tac(@tactics.pop_assum(fn(x767 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s768 = @tactics.mp_tac(x767)
    fn(x769 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s768(x769)
    }
  }))
  let t766 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_d2_bound_ge1_high()))
  let t765 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_d2_bound_ge1_low()))
  let t763 = @tactics.repeat_tac(@tactics.pop_assum(fn(x760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s761 = @tactics.mp_tac(x760)
    fn(x762 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s761(x762)
    }
  }))
  let t764 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_d2_bound_01())), t763), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t759 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) < real_of_num(1)"))
  let t757 = @tactics.repeat_tac(@tactics.pop_assum(fn(x754 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s755 = @tactics.mp_tac(x754)
    fn(x756 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s755(x756)
    }
  }))
  let t753 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_d2_bound_neg_high()))
  let t758 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), matan_d2_bound_neg_low())), t753), t757), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t752 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) < real_of_num(0)"))
  let t771 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t752), t758), t759), t764), t765), t766), t770), @calc_rat.real_arith_tac)
  matan_d2_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, -DECIMAL(2, 10) <= x → abs(real_derivative(real_derivative(matan), x)) <= DECIMAL(65, 100)"), t771))
}

///|
let matan_d2_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_d2_bound")

///|
/// `Matan.matan_d2_bound`
pub fn matan_d2_bound() -> @kernel.Thm {
  matan_d2_bound_c.get()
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
