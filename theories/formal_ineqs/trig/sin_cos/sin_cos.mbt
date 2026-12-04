// Translated from upstream Formal_ineqs/trig/sin_cos.hl; edit this file directly.

///|
/// Formal_ineqs/trig/sin_cos.hl:15
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// cos_pi_2
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@transcendentals.cos_sin(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - ((b : Real) + a) == -b")), @transcendentals.sin_neg()]))
  cos_pi_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x + pi / real_of_num(2)) == -sin(x)"), t1))
}

///|
let cos_pi_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_pi_2")

///|
/// `Sin_cos.cos_pi_2`
pub fn cos_pi_2() -> @kernel.Thm {
  cos_pi_2_c.get()
}

///|
/// cos_derivatives
fn step_3() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([cos_pi_2()]))
  let t4 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + ((a : Real) + real_of_num(1)) * (t : Real) == x + a * t + t"))]))
  let t3 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t2 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) + real_of_num(0)) * -(a : Real) == -a"))]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @realanalysis.real_diff_tac), t2), t3), t4), t5)
  cos_derivatives_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, has_real_derivative((x : Real) => cos(x + real_of_num(n) * (pi / real_of_num(2))), cos(x + real_of_num(n + 1) * (pi / real_of_num(2))), atreal(x))"), t6))
}

///|
let cos_derivatives_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_derivatives")

///|
/// `Sin_cos.cos_derivatives`
pub fn cos_derivatives() -> @kernel.Thm {
  cos_derivatives_c.get()
}

///|
/// taylor_cos_raw
fn step_4() -> Unit raise {
  let t46 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero()]))
  let t44 = @simp.asm_rewrite_tac(@list.List([]))
  let t43 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t45 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.cos_zero()])), @tactics.disj1_tac), t43), t44), @tactics.all_tac])
  let t42 = @tactics.subgoal_then(@term_syntax.parse_term("cos(real_of_num((i : Num)) * (pi / real_of_num(2))) == real_of_num(0)"), fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x40
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t38 = @simp.rewrite_tac(@list.List([@transcendentals.cos_npi()]))
  let t37 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (a : Real) * ((b : Real) / real_of_num(2)) == a * b"))]))
  let t36 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t35 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@arith.div_mult()), @int.arith_tac), @tactics.all_tac])
  let t34 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(2 * (m : Num), 2) == m"), fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x32
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t31 = @simp.asm_rewrite_tac(@list.List([]))
  let t30 = @simp.rewrite_tac(@list.List([@arith.even_exists()]))
  let t39 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s28 = @tactics.mp_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  }), t30), @tactics.strip_tac), t31), t34), t35), t36), t37), t38), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t25 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((i : Num))"))
  let t24 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, cos(real_of_num(i) * (pi / real_of_num(2))) * (pow((x : Real), i) / real_of_num(FACT(i))) == (if EVEN(i) { pow(-real_of_num(1), DIV(i, 2)) * pow(x, i) / real_of_num(FACT(i)) } else { real_of_num(0) })"), fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x22
    @simp.simp_tac(@list.List([th]))
  })
  let t21 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_add_rid(), @realax.real_add_lid(), @real.real_sub_rzero(), @realax.real_mul_lid()]))
  let t16 = @term_syntax.parse_term("(x : Real)")
  let t17 = @list.List([@term_syntax.parse_term("real_of_num(0)"), t16])
  let t20 = @tactics.disch_then(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s14 = @tactics.mp_tac(x13)
      fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s14(x15)
      }
    })(((x18 : @kernel.Thm) => @bool.specl(t17, x18))(x19))
  })
  let t12 = @simp.rewrite_tac(@list.List([@sets.in_univ()]))
  let t11 = @list.List([@simp.rewrite_tac(@list.List([@misc.is_realinterval(), @sets.in_univ(), @realanalysis.withinreal_univ(), cos_derivatives(), @transcendentals.cos_bound()])), @tactics.all_tac])
  let t7 = @term_syntax.parse_term("real_of_num(1)")
  let t8 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t9 = @term_syntax.parse_term("(n : Num)")
  let t10 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => (x : Real) => cos(x + real_of_num(i) * (pi / real_of_num(2)))"), t9, t8, t7]), @realanalysis.real_taylor()))
  let t47 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t10), @tactics.ants_tac), t11), t12), t20), t21), t24), @tactics.gen_tac), t25), t26), t39), t42), t45), t46)
  taylor_cos_raw_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(cos(x) - sum(op_dot_dot(0, n), (k : Num) => if EVEN(k) { pow(-real_of_num(1), DIV(k, 2)) * pow(x, k) / real_of_num(FACT(k)) } else { real_of_num(0) })) <= pow(abs(x), n + 1) / real_of_num(FACT(n + 1))"), t47))
}

///|
let taylor_cos_raw_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("taylor_cos_raw")

///|
/// `Sin_cos.taylor_cos_raw`
pub fn taylor_cos_raw() -> @kernel.Thm {
  taylor_cos_raw_c.get()
}

///|
/// sum_pair_from_0
fn step_5() -> Unit raise {
  let t51 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * 0 == 0"))]))
  let t48 = @term_syntax.parse_term("(n : Num)")
  let t49 = @term_syntax.parse_term("0")
  let t50 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t49, t48]), @iterate.sum_pair()))
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t50), t51)
  sum_pair_from_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ n : Num, sum(op_dot_dot(0, 2 * n + 1), f) == sum(op_dot_dot(0, n), (i : Num) => f(2 * i) + f(2 * i + 1))"), t52))
}

///|
let sum_pair_from_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sum_pair_from_0")

///|
/// `Sin_cos.sum_pair_from_0`
pub fn sum_pair_from_0() -> @kernel.Thm {
  sum_pair_from_0_c.get()
}

///|
/// taylor_cos
fn step_6() -> Unit raise {
  let t74 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) / (c : Real) == a / c * b"))]))
  let t73 = @tactics.disch_then(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x71
    @simp.rewrite_tac(@list.List([th_1, @calc_int.real_add_rid()]))
  })
  let t69 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t70 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@arith.div_mult())), t69), @tactics.all_tac])
  let t68 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, DIV(2 * i, 2) == i"), fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s66 = @tactics.mp_tac(x65)
    fn(x67 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s66(x67)
    }
  })
  let t64 = @tactics.disch_then(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x62
    @simp.simp_tac(@list.List([th]))
  })
  let t60 = @simp.rewrite_tac(@list.List([@calc_num.arith_odd(), @arith.odd_add(), @arith.odd_mult()]))
  let t61 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@arith.not_even()]))), t60), @tactics.all_tac])
  let t59 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, !EVEN(2 * i + 1)"), fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s57 = @tactics.mp_tac(x56)
    fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s57(x58)
    }
  })
  let t55 = @simp.rewrite_tac(@list.List([sum_pair_from_0(), @arith.even_double(), @int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 1 + 1 == 2 * n + 2"))]))
  let t53 = @term_syntax.parse_term("2 * (n : Num) + 1")
  let t54 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t53]), taylor_cos_raw()))
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t54), t55), t59), t61), t64), t68), t70), t73), t74)
  taylor_cos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(cos(x) - sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i)) * pow(x, 2 * i))) <= pow(abs(x), 2 * n + 2) / real_of_num(FACT(2 * n + 2))"), t75))
}

///|
let taylor_cos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("taylor_cos")

///|
/// `Sin_cos.taylor_cos`
pub fn taylor_cos() -> @kernel.Thm {
  taylor_cos_c.get()
}

///|
/// cos_poly_upper_bound
fn step_7() -> Unit raise {
  let t95 = @list.List([@simp.rewrite_tac(@list.List([@real.real_pow_eq_eq(), @arith.even_double(), @real.real_abs_abs()])), @tactics.all_tac])
  let t94 = @tactics.subgoal_then(@term_syntax.parse_term("pow(abs((x : Real)), 2 * (n : Num)) == pow(x, 2 * n)"), fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x92
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t91 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / (a : Real) * (b : Real) == b / a"))]))
  let t90 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 2 * (n - 1) + 2 == 2 * n"))]))
  let t89 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @real.real_pow_one()])), @tactics.all_tac])
  let t88 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) == real_of_num(1)"), fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x86
    @simp.rewrite_tac(@list.List([th]))
  })
  let t84 = @term_syntax.parse_term("(n : Num) - 1")
  let t85 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t84]), taylor_cos()))
  let t82 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t83 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 0 < n")), t82, @iterate.sum_clauses_right()]))
  let t80 = @simp.rewrite_tac(@list.List([@transcendentals.cos_bounds()]))
  let t79 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t78 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t77 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t81 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@iterate.sum_sing_numseg()])), t77), t78), t79), t80), @tactics.all_tac])
  let t76 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t96 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t76), t81), t83), t85), t88), t89), t90), t91), t94), t95), @calc_rat.real_arith_tac)
  cos_poly_upper_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, EVEN(n) → cos(x) <= sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i)) * pow(x, 2 * i))"), t96))
}

///|
let cos_poly_upper_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_poly_upper_bound")

///|
/// `Sin_cos.cos_poly_upper_bound`
pub fn cos_poly_upper_bound() -> @kernel.Thm {
  cos_poly_upper_bound_c.get()
}

///|
/// cos_poly_lower_bound
fn step_8() -> Unit raise {
  let t114 = @list.List([@simp.rewrite_tac(@list.List([@real.real_pow_eq_eq(), @arith.even_double(), @real.real_abs_abs()])), @tactics.all_tac])
  let t113 = @tactics.subgoal_then(@term_syntax.parse_term("pow(abs((x : Real)), 2 * (n : Num)) == pow(x, 2 * n)"), fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x111
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t110 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) / (a : Real) * (b : Real) == -b / a"))]))
  let t109 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 2 * (n - 1) + 2 == 2 * n"))]))
  let t108 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @real.real_pow_one()])), @tactics.all_tac])
  let t107 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) == -real_of_num(1)"), fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x105
    @simp.rewrite_tac(@list.List([th]))
  })
  let t103 = @term_syntax.parse_term("(n : Num) - 1")
  let t104 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t103]), taylor_cos()))
  let t101 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t102 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 0 < n")), t101, @iterate.sum_clauses_right()]))
  let t99 = @simp.asm_rewrite_tac(@list.List([@arith.even()]))
  let t100 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!EVEN((n : Num))")), t99), @tactics.all_tac])
  let t98 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t97 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_even())])), t97), t98), t100), t102), t104), t107), t108), t109), t110), t113), t114), @calc_rat.real_arith_tac)
  cos_poly_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ODD(n) → sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i)) * pow(x, 2 * i)) <= cos(x)"), t115))
}

///|
let cos_poly_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_poly_lower_bound")

///|
/// `Sin_cos.cos_poly_lower_bound`
pub fn cos_poly_lower_bound() -> @kernel.Thm {
  cos_poly_lower_bound_c.get()
}

///|
/// sin_pi_2
fn step_9() -> Unit raise {
  let t116 = @simp.rewrite_tac(@list.List([@transcendentals.sin_cos(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - ((b : Real) + a) == -b")), @transcendentals.cos_neg()]))
  sin_pi_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(x + pi / real_of_num(2)) == cos(x)"), t116))
}

///|
let sin_pi_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_pi_2")

///|
/// `Sin_cos.sin_pi_2`
pub fn sin_pi_2() -> @kernel.Thm {
  sin_pi_2_c.get()
}

///|
/// sin_derivatives
fn step_10() -> Unit raise {
  let t120 = @simp.rewrite_tac(@list.List([sin_pi_2()]))
  let t119 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + ((a : Real) + real_of_num(1)) * (t : Real) == x + a * t + t"))]))
  let t118 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t117 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) + real_of_num(0)) * (a : Real) == a"))]))
  let t121 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @realanalysis.real_diff_tac), t117), t118), t119), t120)
  sin_derivatives_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, has_real_derivative((x : Real) => sin(x + real_of_num(n) * (pi / real_of_num(2))), sin(x + real_of_num(n + 1) * (pi / real_of_num(2))), atreal(x))"), t121))
}

///|
let sin_derivatives_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_derivatives")

///|
/// `Sin_cos.sin_derivatives`
pub fn sin_derivatives() -> @kernel.Thm {
  sin_derivatives_c.get()
}

///|
/// taylor_sin_raw
fn step_11() -> Unit raise {
  let t164 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero()]))
  let t162 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_odd())]))
  let t161 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t163 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.sin_zero()])), @tactics.disj1_tac), t161), t162), @tactics.all_tac])
  let t160 = @tactics.subgoal_then(@term_syntax.parse_term("sin(real_of_num((i : Num)) * (pi / real_of_num(2))) == real_of_num(0)"), fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x158
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t156 = @simp.rewrite_tac(@list.List([@transcendentals.cos_npi()]))
  let t155 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) * (a : Real) + real_of_num(1)) * ((b : Real) / real_of_num(2)) == a * b + b / real_of_num(2)")), sin_pi_2()]))
  let t153 = @equal.gsym(@real.real_of_num_suc())
  let t154 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), t153]))
  let t150 = @int.arith_rule(@term_syntax.parse_term("1 < 2"))
  let t151 = @simp.simp_tac(@list.List([@arith.div_mult_add(), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)")), @arith.div_lt(), t150, @arith.add_0()]))
  let t152 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.add1(), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) == m * 2"))])), t151), @tactics.all_tac])
  let t149 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(SUC(2 * (m : Num)), 2) == m"), fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x147
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t146 = @simp.asm_rewrite_tac(@list.List([]))
  let t145 = @simp.rewrite_tac(@list.List([@arith.odd_exists()]))
  let t157 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s143 = @tactics.mp_tac(x142)
    fn(x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s143(x144)
    }
  }), t145), @tactics.strip_tac), t146), t149), t152), t154), t155), t156), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t141 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @class.asm_cases_tac(@term_syntax.parse_term("ODD((i : Num))"))
  let t139 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, sin(real_of_num(i) * (pi / real_of_num(2))) * (pow((x : Real), i) / real_of_num(FACT(i))) == (if ODD(i) { pow(-real_of_num(1), DIV(i, 2)) * pow(x, i) / real_of_num(FACT(i)) } else { real_of_num(0) })"), fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x137
    @simp.simp_tac(@list.List([th]))
  })
  let t136 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_add_rid(), @realax.real_add_lid(), @real.real_sub_rzero(), @realax.real_mul_lid()]))
  let t131 = @term_syntax.parse_term("(x : Real)")
  let t132 = @list.List([@term_syntax.parse_term("real_of_num(0)"), t131])
  let t135 = @tactics.disch_then(fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s129 = @tactics.mp_tac(x128)
      fn(x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s129(x130)
      }
    })(((x133 : @kernel.Thm) => @bool.specl(t132, x133))(x134))
  })
  let t127 = @simp.rewrite_tac(@list.List([@sets.in_univ()]))
  let t126 = @list.List([@simp.rewrite_tac(@list.List([@misc.is_realinterval(), @sets.in_univ(), @realanalysis.withinreal_univ(), sin_derivatives(), @transcendentals.sin_bound()])), @tactics.all_tac])
  let t122 = @term_syntax.parse_term("real_of_num(1)")
  let t123 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t124 = @term_syntax.parse_term("(n : Num)")
  let t125 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => (x : Real) => sin(x + real_of_num(i) * (pi / real_of_num(2)))"), t124, t123, t122]), @realanalysis.real_taylor()))
  let t165 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t125), @tactics.ants_tac), t126), t127), t135), t136), t139), @tactics.gen_tac), t140), t141), t157), t160), t163), t164)
  taylor_sin_raw_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(sin(x) - sum(op_dot_dot(0, n), (k : Num) => if ODD(k) { pow(-real_of_num(1), DIV(k, 2)) * pow(x, k) / real_of_num(FACT(k)) } else { real_of_num(0) })) <= pow(abs(x), n + 1) / real_of_num(FACT(n + 1))"), t165))
}

///|
let taylor_sin_raw_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("taylor_sin_raw")

///|
/// `Sin_cos.taylor_sin_raw`
pub fn taylor_sin_raw() -> @kernel.Thm {
  taylor_sin_raw_c.get()
}

///|
/// taylor_sin
fn step_12() -> Unit raise {
  let t194 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * (n : Num) + 2 + 1 == 2 * n + 3"))]))
  let t193 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) / (c : Real) == a / c * b"))]))
  let t192 = @tactics.disch_then(fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x190
    @simp.rewrite_tac(@list.List([th_3, @realax.real_add_lid()]))
  })
  let t187 = @int.arith_rule(@term_syntax.parse_term("1 < 2"))
  let t188 = @simp.simp_tac(@list.List([@arith.div_mult_add(), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)")), @arith.div_lt(), t187, @arith.add_0()]))
  let t189 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.add1(), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) == m * 2"))])), t188), @tactics.all_tac])
  let t186 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, DIV(SUC(2 * i), 2) == i"), fn(x183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s184 = @tactics.mp_tac(x183)
    fn(x185 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s184(x185)
    }
  })
  let t182 = @list.List([@simp.rewrite_tac(@list.List([@arith.not_odd(), @arith.even_double()])), @tactics.all_tac])
  let t181 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, !ODD(2 * i)"), fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x179
    @simp.simp_tac(@list.List([th_2]))
  })
  let t178 = @simp.rewrite_tac(@list.List([sum_pair_from_0(), @int.arith_rule(@term_syntax.parse_term("2 * (i : Num) + 1 == SUC(2 * i)")), @arith.odd_double()]))
  let t176 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t175 = @simp.rewrite_tac(@list.List([@arith.odd(), @arith.odd_exists()]))
  let t174 = @tactics.subgoal_then(@term_syntax.parse_term("!ODD(SUC(2 * (n : Num) + 1))"), fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x172
    @simp.rewrite_tac(@list.List([th_1, @calc_int.real_add_rid()]))
  })
  let t171 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @int.arith_rule(@term_syntax.parse_term("0 <= SUC((k : Num))"))]))
  let t177 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) + 2 == SUC(a + 1)"))]))), t171), t174), t175), t176), @int.arith_tac), @tactics.all_tac])
  let t170 = @tactics.subgoal_then(@term_syntax.parse_term("∀ f : (Num) -> Real, sum(op_dot_dot(0, 2 * (n : Num) + 2), (k : Num) => if ODD(k) { f(k) } else { real_of_num(0) }) == sum(op_dot_dot(0, 2 * n + 1), (k : Num) => if ODD(k) { f(k) } else { real_of_num(0) })"), fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x168
    @simp.rewrite_tac(@list.List([th]))
  })
  let t166 = @term_syntax.parse_term("2 * (n : Num) + 2")
  let t167 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t166]), taylor_sin_raw()))
  let t195 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t167), t170), t177), t178), t181), t182), t186), t189), t192), t193), t194)
  taylor_sin_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(sin(x) - sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i + 1)) * pow(x, 2 * i + 1))) <= pow(abs(x), 2 * n + 3) / real_of_num(FACT(2 * n + 3))"), t195))
}

///|
let taylor_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("taylor_sin")

///|
/// `Sin_cos.taylor_sin`
pub fn taylor_sin() -> @kernel.Thm {
  taylor_sin_c.get()
}

///|
/// sin_pos_poly_upper_bound
fn step_13() -> Unit raise {
  let t218 = @list.List([@simp.asm_rewrite_tac(@list.List([@real.real_pow_eq_eq(), @equal.gsym(@arith.add1()), @arith.even(), @arith.even_double(), @real.real_abs_refl()])), @tactics.all_tac])
  let t217 = @tactics.subgoal_then(@term_syntax.parse_term("pow(abs((x : Real)), 2 * (n : Num) + 1) == pow(x, 2 * n + 1)"), fn(x215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x215
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t214 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / (a : Real) * (b : Real) == b / a"))]))
  let t213 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 2 * (n - 1) + 3 == 2 * n + 1"))]))
  let t212 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @real.real_pow_one()])), @tactics.all_tac])
  let t211 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) == real_of_num(1)"), fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x209
    @simp.rewrite_tac(@list.List([th]))
  })
  let t207 = @term_syntax.parse_term("(n : Num) - 1")
  let t208 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t207]), taylor_sin()))
  let t205 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t206 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 0 < n")), t205, @iterate.sum_clauses_right()]))
  let t203 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t202 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @real.real_div_1()]))
  let t201 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t200 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_1()]))
  let t199 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t198 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_sing_numseg(), @arith.odd()]))
  let t197 = @term_syntax.parse_term("0")
  let t204 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t197]), taylor_sin_raw())), t198), t199), t200), t201), t202), t203), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t196 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t219 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t196), t204), t206), t208), t211), t212), t213), t214), t217), t218), @calc_rat.real_arith_tac)
  sin_pos_poly_upper_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, real_of_num(0) <= x && EVEN(n) → sin(x) <= sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i + 1)) * pow(x, 2 * i + 1))"), t219))
}

///|
let sin_pos_poly_upper_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_pos_poly_upper_bound")

///|
/// `Sin_cos.sin_pos_poly_upper_bound`
pub fn sin_pos_poly_upper_bound() -> @kernel.Thm {
  sin_pos_poly_upper_bound_c.get()
}

///|
/// sin_pos_poly_lower_bound
fn step_14() -> Unit raise {
  let t237 = @list.List([@simp.asm_rewrite_tac(@list.List([@real.real_pow_eq_eq(), @equal.gsym(@arith.add1()), @arith.even(), @arith.even_double(), @real.real_abs_refl()])), @tactics.all_tac])
  let t236 = @tactics.subgoal_then(@term_syntax.parse_term("pow(abs((x : Real)), 2 * (n : Num) + 1) == pow(x, 2 * n + 1)"), fn(x234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x234
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t233 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) / (a : Real) * (b : Real) == -b / a"))]))
  let t232 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 2 * (n - 1) + 3 == 2 * n + 1"))]))
  let t231 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_int.real_pow_neg(), @real.real_pow_one()])), @tactics.all_tac])
  let t230 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-real_of_num(1), (n : Num)) == -real_of_num(1)"), fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x228
    @simp.rewrite_tac(@list.List([th]))
  })
  let t226 = @term_syntax.parse_term("(n : Num) - 1")
  let t227 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t226]), taylor_sin()))
  let t224 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t225 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 0 < n")), t224, @iterate.sum_clauses_right()]))
  let t222 = @simp.asm_rewrite_tac(@list.List([@arith.even()]))
  let t223 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!EVEN((n : Num))")), t222), @tactics.all_tac])
  let t221 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t220 = @tactics.repeat_tac(@tactics.strip_tac)
  let t238 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_even())])), t220), t221), t223), t225), t227), t230), t231), t232), t233), t236), t237), @calc_rat.real_arith_tac)
  sin_pos_poly_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, real_of_num(0) <= x && ODD(n) → sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i + 1)) * pow(x, 2 * i + 1)) <= sin(x)"), t238))
}

///|
let sin_pos_poly_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_pos_poly_lower_bound")

///|
/// `Sin_cos.sin_pos_poly_lower_bound`
pub fn sin_pos_poly_lower_bound() -> @kernel.Thm {
  sin_pos_poly_lower_bound_c.get()
}

///|
/// sin_neg_poly_upper_bound
fn step_15() -> Unit raise {
  let t259 = @simp.rewrite_tac(@list.List([@iterate.sum_neg(), @calc_int.real_le_neg2()]))
  let t258 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * -(b : Real) == -(a * b)"))]))
  let t257 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @equal.gsym(@arith.add1()), @arith.even(), @arith.even_double()])), @tactics.all_tac])
  let t256 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ i : Num, pow(-x, 2 * i + 1) == -pow(x, 2 * i + 1)"), fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x254
    @simp.rewrite_tac(@list.List([th]))
  })
  let t253 = @simp.asm_rewrite_tac(@list.List([@transcendentals.sin_neg()]))
  let t251 = @term_syntax.parse_term("(n : Num)")
  let t252 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-(x : Real)"), t251]), sin_pos_poly_lower_bound()))
  let t249 = @tactics.pop_assum(fn(x246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s247 = @tactics.mp_tac(x246)
    fn(x248 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s247(x248)
    }
  })
  let t250 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s244 = @tactics.mp_tac(x243)
    fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s244(x245)
    }
  }), t249), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t242 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= -(x : Real)"), fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s240 = @tactics.assume_tac(x239)
    fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s240(x241)
    }
  })
  let t260 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t242), t250), t252), t253), t256), t257), t258), t259)
  sin_neg_poly_upper_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, x <= real_of_num(0) && ODD(n) → sin(x) <= sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i + 1)) * pow(x, 2 * i + 1))"), t260))
}

///|
let sin_neg_poly_upper_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_neg_poly_upper_bound")

///|
/// `Sin_cos.sin_neg_poly_upper_bound`
pub fn sin_neg_poly_upper_bound() -> @kernel.Thm {
  sin_neg_poly_upper_bound_c.get()
}

///|
/// sin_neg_poly_lower_bound
fn step_16() -> Unit raise {
  let t281 = @simp.rewrite_tac(@list.List([@iterate.sum_neg(), @calc_int.real_le_neg2()]))
  let t280 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * -(b : Real) == -(a * b)"))]))
  let t279 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @equal.gsym(@arith.add1()), @arith.even(), @arith.even_double()])), @tactics.all_tac])
  let t278 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ i : Num, pow(-x, 2 * i + 1) == -pow(x, 2 * i + 1)"), fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x276
    @simp.rewrite_tac(@list.List([th]))
  })
  let t275 = @simp.asm_rewrite_tac(@list.List([@transcendentals.sin_neg()]))
  let t273 = @term_syntax.parse_term("(n : Num)")
  let t274 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-(x : Real)"), t273]), sin_pos_poly_upper_bound()))
  let t271 = @tactics.pop_assum(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s269 = @tactics.mp_tac(x268)
    fn(x270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s269(x270)
    }
  })
  let t272 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s266 = @tactics.mp_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  }), t271), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t264 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= -(x : Real)"), fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s262 = @tactics.assume_tac(x261)
    fn(x263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s262(x263)
    }
  })
  let t282 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t264), t272), t274), t275), t278), t279), t280), t281)
  sin_neg_poly_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, x <= real_of_num(0) && EVEN(n) → sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) / real_of_num(FACT(2 * i + 1)) * pow(x, 2 * i + 1)) <= sin(x)"), t282))
}

///|
let sin_neg_poly_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_neg_poly_lower_bound")

///|
/// `Sin_cos.sin_neg_poly_lower_bound`
pub fn sin_neg_poly_lower_bound() -> @kernel.Thm {
  sin_neg_poly_lower_bound_c.get()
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
}
