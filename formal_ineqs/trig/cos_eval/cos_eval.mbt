// Translated from upstream Formal_ineqs/trig/cos_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/cos_eval.hl:35
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// two_pi_array
fn step_2() -> Unit raise {
  let n = Int::to_int64(@lib.array_length(@atn_eval.pi_approx_array()))
  let pi = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int((n - 1L)))
  let two_pi = @arith_float.float_interval_mul(n)(@more_float.two_interval())(pi)
  two_pi_array_c.set(@lib.array_init((n - 1L), fn(x1 : Int64) -> (@kernel.Thm, @kernel.Thm, (@kernel.Term, @kernel.Term)) raise {
    let i = x1
    let th = @arith_float.float_interval_round(i, two_pi)
    let (_, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(th))
    let (lo_tm, hi_tm) = @pair.dest_pair(bounds)
    (th, @arith_float.float_sub_hi_v1(i)(hi_tm)(lo_tm), (lo_tm, hi_tm))
  }))
}

///|
let two_pi_array_c : @lib.Cell[FixedArray[(@kernel.Thm, @kernel.Thm, (@kernel.Term, @kernel.Term))]] = @lib.Cell::new("two_pi_array")

///|
/// `two_pi_array` (not in the signature of its module)
pub fn two_pi_array() -> FixedArray[(@kernel.Thm, @kernel.Thm, (@kernel.Term, @kernel.Term))] {
  two_pi_array_c.get()
}

///|
/// pi32_array
fn step_3() -> Unit raise {
  let n = Int::to_int64(@lib.array_length(@atn_eval.pi_approx_array()))
  let pi = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int((n - 1L)))
  let three = @arith_float.mk_float_interval_small_num(3L)
  let pi32 = @arith_float.float_interval_div(n, @arith_float.float_interval_mul(n)(three)(pi), @more_float.two_interval())
  pi32_array_c.set(@lib.array_init((n - 1L), fn(x2 : Int64) -> (@kernel.Thm, (@kernel.Term, @kernel.Term)) raise {
    let i = x2
    let th = @arith_float.float_interval_round(i, pi32)
    let (_, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(th))
    let (lo_tm, hi_tm) = @pair.dest_pair(bounds)
    (th, (lo_tm, hi_tm))
  }))
}

///|
let pi32_array_c : @lib.Cell[FixedArray[(@kernel.Thm, (@kernel.Term, @kernel.Term))]] = @lib.Cell::new("pi32_array")

///|
/// `pi32_array` (not in the signature of its module)
pub fn pi32_array() -> FixedArray[(@kernel.Thm, (@kernel.Term, @kernel.Term))] {
  pi32_array_c.get()
}

///|
/// neg_pi_array
fn step_4() -> Unit raise {
  let n = Int::to_int64(@lib.array_length(@atn_eval.pi_approx_array()))
  neg_pi_array_c.set(@lib.array_init(n, fn(x3 : Int64) -> @kernel.Thm raise {
    let i = x3
    @arith_float.float_interval_neg_v1(@lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(i)))
  }))
}

///|
let neg_pi_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("neg_pi_array")

///|
/// `neg_pi_array` (not in the signature of its module)
pub fn neg_pi_array() -> FixedArray[@kernel.Thm] {
  neg_pi_array_c.get()
}

///|
/// neg_pi_le_pi_lo_array
fn step_5() -> Unit raise {
  let t4 = @tactics.then_tac(@tactics.mp_tac(@transcendentals.pi_pos_le()), @calc_rat.real_arith_tac)
  let th = @tactics.prove(@term_syntax.parse_term("(real_of_num(0) <= (lo : Real)) == true → -pi <= lo"), t4)
  let n = Int::to_int64(@lib.array_length(@atn_eval.pi_approx_array()))
  neg_pi_le_pi_lo_array_c.set(@lib.array_init(n, fn(x5 : Int64) -> @kernel.Thm raise {
    let i = x5
    let t9 = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(i))
    let lo = (fn(x7 : @kernel.Term) -> @kernel.Term raise {
      (fn(x6 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x6))
      })(@kernel.rand(x7))
    })((fn(x8 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x8)
    })(t9))
    let lo_ge0 = @arith_float.float_ge0_v1(lo)
    @drule.match_mp(th)(lo_ge0)
  }))
}

///|
let neg_pi_le_pi_lo_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("neg_pi_le_pi_lo_array")

///|
/// `neg_pi_le_pi_lo_array` (not in the signature of its module)
pub fn neg_pi_le_pi_lo_array() -> FixedArray[@kernel.Thm] {
  neg_pi_le_pi_lo_array_c.get()
}

///|
let two_pi_high_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("two_pi_high")

///|
/// `two_pi_high` (not in the signature of its module)
pub fn two_pi_high() -> FixedArray[@kernel.Thm] {
  two_pi_high_c.get()
}

///|
let two_pi_low_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("two_pi_low")

///|
/// `two_pi_low` (not in the signature of its module)
pub fn two_pi_low() -> FixedArray[@kernel.Thm] {
  two_pi_low_c.get()
}

///|
/// two_pi_high, two_pi_low
fn step_6() -> Unit raise {
  let t10 = @term_syntax.parse_term("(e : Num)")
  let t11 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t10]), @float_theory.float_f_pos()))
  let t12 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t11), @calc_rat.real_arith_tac)
  let interval_pos = @tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n : Num), (e : Num)), (f : Real))) → x <= f && real_of_num(0) <= float_num(false, n, e)"), t12)
  let two_pi_list = @lib.array_to_list(two_pi_array())
  let ths1 = @lib.map(fn(x13 : (@kernel.Thm, @kernel.Thm, (@kernel.Term, @kernel.Term))) -> @list.List[@kernel.Thm] raise {
    let (th, _, _) = x13
    @bool.conjuncts_rule(@drule.match_mp(interval_pos)(th))
  }, two_pi_list)
  let (list1, list2) = @lib.unzip(@lib.map(@misc_functions.pair_of_list, ths1))
  let t14 = @lib.array_of_list(list2)
  let (two_pi_high, two_pi_low) = (@lib.array_of_list(list1), t14)
  two_pi_high_c.set(two_pi_high)
  two_pi_low_c.set(two_pi_low)
}

///|
/// f_pi
fn step_7() -> Unit raise {
  f_pi_c.set(3.14159265358979323846)
}

///|
let f_pi_c : @lib.Cell[Double] = @lib.Cell::new("f_pi")

///|
/// `f_pi` (not in the signature of its module)
pub fn f_pi() -> Double {
  f_pi_c.get()
}

///|
/// f_2_pi
fn step_8() -> Unit raise {
  f_2_pi_c.set(6.28318530717958647693)
}

///|
let f_2_pi_c : @lib.Cell[Double] = @lib.Cell::new("f_2_pi")

///|
/// `f_2_pi` (not in the signature of its module)
pub fn f_2_pi() -> Double {
  f_2_pi_c.get()
}

///|
/// f_pi_2
fn step_9() -> Unit raise {
  f_pi_2_c.set(1.57079632679489661923)
}

///|
let f_pi_2_c : @lib.Cell[Double] = @lib.Cell::new("f_pi_2")

///|
/// `f_pi_2` (not in the signature of its module)
pub fn f_pi_2() -> Double {
  f_pi_2_c.get()
}

///|
/// th_rule
fn step_10() -> Unit raise {
  let t15 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  th_rule_c.set(fn(x17 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x16 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t15(x16))
    })(@bool.spec_all(x17))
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
/// case_rule
fn step_11() -> Unit raise {
  let t18 = @simp.pure_rewrite_rule(@list.List([@class.not_clauses(), @equal.gsym(@more_float.float1_eq()), @float_theory.float_neg()]))
  case_rule_c.set(fn(x19 : @kernel.Thm) -> @kernel.Thm raise {
    t18(th_rule(x19))
  })
}

///|
let case_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("case_rule")

///|
/// `case_rule`
pub fn case_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (case_rule_c.get())(x)
}

///|
/// cos_minus_pi
fn step_12() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([@transcendentals.cos_periodic_pi()]))
  let t20 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (b : Real) + real_of_num(2) * b == a + b"))]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("(x : Real) - pi"), @transcendentals.cos_periodic()))])), t20), t21)
  cos_minus_pi_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(x - pi) == -cos(x)"), t22))
}

///|
let cos_minus_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_minus_pi")

///|
/// `cos_minus_pi` (not in the signature of its module)
pub fn cos_minus_pi() -> @kernel.Thm {
  cos_minus_pi_c.get()
}

///|
/// cos_pi_minus
fn step_13() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([@transcendentals.cos_neg(), cos_minus_pi()]))
  let t24 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (b : Real) == -(b - a)"))])), t23)
  cos_pi_minus_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, cos(pi - x) == -cos(x)"), t24))
}

///|
let cos_pi_minus_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_pi_minus")

///|
/// `cos_pi_minus` (not in the signature of its module)
pub fn cos_pi_minus() -> @kernel.Thm {
  cos_pi_minus_c.get()
}

///|
/// cos_2pi_minus
fn step_14() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([@floor.integer_closed()]))
  let t25 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.cos_eq()])), t25), t26), @calc_rat.real_arith_tac)
  cos_2pi_minus_c.set(@tactics.prove(@term_syntax.parse_term("cos(real_of_num(2) * pi - (x : Real)) == cos(x)"), t27))
}

///|
let cos_2pi_minus_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_2pi_minus")

///|
/// `cos_2pi_minus` (not in the signature of its module)
pub fn cos_2pi_minus() -> @kernel.Thm {
  cos_2pi_minus_c.get()
}

///|
/// cos_full_interval
fn step_15() -> Unit raise {
  let t28 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @transcendentals.cos_bounds()]))
  cos_full_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(cos(x), (-real_of_num(1), real_of_num(1)))"), t28))
}

///|
let cos_full_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_full_interval")

///|
/// `cos_full_interval` (not in the signature of its module)
pub fn cos_full_interval() -> @kernel.Thm {
  cos_full_interval_c.get()
}

///|
/// cos_case_neg1
fn step_16() -> Unit raise {
  cos_case_neg1_c.set(case_rule(cos_full_interval()))
}

///|
let cos_case_neg1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case_neg1")

///|
/// `cos_case_neg1` (not in the signature of its module)
pub fn cos_case_neg1() -> @kernel.Thm {
  cos_case_neg1_c.get()
}

///|
/// cos_reduction_0_pi_1
fn step_17() -> Unit raise {
  let t44 = @tactics.repeat_tac(@tactics.pop_assum(fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s42 = @tactics.mp_tac(x41)
    fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s42(x43)
    }
  }))
  let t40 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t38 = @simp.asm_simp_tac(@list.List([@floor.integer_closed()]))
  let t37 = @tactics.exists_tac(@term_syntax.parse_term("-(k : Real)"))
  let t39 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.cos_eq()])), t37), t38), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t36 = @tactics.subgoal_then(@term_syntax.parse_term("cos((x : Real)) == cos(x + real_of_num(2) * pi * (k : Real))"), fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x34
    @simp.rewrite_tac(@list.List([th]))
  })
  let t33 = @simp.asm_rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t32 = @tactics.exists_tac(@term_syntax.parse_term("cos((a1 : Real))"))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("cos((b1 : Real))"))
  let t30 = @tactics.match_mp_tac(@interval_arith.approx_interval())
  let t29 = @simp.rewrite_tac(@list.List([@equal.gsym(@interval_arith.interval_arith())]))
  let t45 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t29), t30), t31), t32), t33), t36), t39), @tactics.conj_tac), t40), t44), @calc_rat.real_arith_tac)
  cos_reduction_0_pi_1_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (real_of_num(0), pi)) && b1 <= pi && cos(a1) <= (high : Real) && (low : Real) <= cos(b1) → interval_arith(cos(x), (low, high))"), t45))
}

///|
let cos_reduction_0_pi_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_0_pi_1")

///|
/// `cos_reduction_0_pi_1` (not in the signature of its module)
pub fn cos_reduction_0_pi_1() -> @kernel.Thm {
  cos_reduction_0_pi_1_c.get()
}

///|
/// cos_case0
fn step_18() -> Unit raise {
  cos_case0_c.set(case_rule(cos_reduction_0_pi_1()))
}

///|
let cos_case0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case0")

///|
/// `cos_case0` (not in the signature of its module)
pub fn cos_case0() -> @kernel.Thm {
  cos_case0_c.get()
}

///|
/// cos_reduction_0_pi_2
fn step_19() -> Unit raise {
  let t71 = @tactics.repeat_tac(@tactics.pop_assum(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s69 = @tactics.mp_tac(x68)
    fn(x70 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s69(x70)
    }
  }))
  let t67 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t66 = @simp.rewrite_tac(@list.List([@equal.gsym(cos_minus_pi())]))
  let t65 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_le_neg2())]))
  let t63 = @tactics.repeat_tac(@tactics.pop_assum(fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s61 = @tactics.mp_tac(x60)
    fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s61(x62)
    }
  }))
  let t64 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(@transcendentals.cos_mono_le())), t63), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t59 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) + real_of_num(2) * pi * (k : Real) <= pi"))
  let t57 = @simp.asm_simp_tac(@list.List([@floor.integer_closed()]))
  let t56 = @tactics.exists_tac(@term_syntax.parse_term("-(k : Real)"))
  let t58 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.cos_eq()])), t56), t57), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t55 = @tactics.subgoal_then(@term_syntax.parse_term("cos((x : Real)) == cos(x + real_of_num(2) * pi * (k : Real))"), fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x53
    @simp.rewrite_tac(@list.List([th]))
  })
  let t52 = @simp.rewrite_tac(@list.List([@real.real_le_max()]))
  let t51 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s49 = @tactics.mp_tac(x48)
    fn(x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s49(x50)
    }
  })), @calc_rat.real_arith_tac)])
  let t47 = @tactics.exists_tac(@term_syntax.parse_term("max(cos((a1 : Real)), cos((b1 : Real)))"))
  let t46 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @transcendentals.cos_bounds()])), @tactics.strip_tac), t46), t47), @tactics.conj_tac), t51), t52), t55), t58), t59), t64), @tactics.disj2_tac), t65), t66), t67), t71), @calc_rat.real_arith_tac)
  cos_reduction_0_pi_2_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (real_of_num(0), pi)) && b1 <= real_of_num(2) * pi && cos(a1) <= (high1 : Real) && cos(b1) <= (high2 : Real) && max(high1, high2) == (high : Real) → interval_arith(cos(x), (-real_of_num(1), high))"), t72))
}

///|
let cos_reduction_0_pi_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_0_pi_2")

///|
/// `cos_reduction_0_pi_2` (not in the signature of its module)
pub fn cos_reduction_0_pi_2() -> @kernel.Thm {
  cos_reduction_0_pi_2_c.get()
}

///|
/// cos_case1
fn step_20() -> Unit raise {
  cos_case1_c.set(case_rule(cos_reduction_0_pi_2()))
}

///|
let cos_case1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case1")

///|
/// `cos_case1` (not in the signature of its module)
pub fn cos_case1() -> @kernel.Thm {
  cos_case1_c.get()
}

///|
/// cos_reduction_0_pi_2a
fn step_21() -> Unit raise {
  let t113 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t112 = @tactics.repeat_tac(@tactics.pop_assum(fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s110 = @tactics.mp_tac(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  }))
  let t108 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t106 = @simp.rewrite_tac(@list.List([@transcendentals.cos_neg()]))
  let t107 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a1 : Real) - pi == -(pi - a1)"))])), t106), @tactics.all_tac])
  let t105 = @tactics.subgoal_then(@term_syntax.parse_term("cos((a1 : Real) - pi) == cos(pi - a1)"), fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x103
    @simp.rewrite_tac(@list.List([th]))
  })
  let t102 = @simp.rewrite_tac(@list.List([@equal.gsym(cos_minus_pi())]))
  let t101 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_le_neg2())]))
  let t99 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t98 = @tactics.repeat_tac(@tactics.pop_assum(fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s96 = @tactics.mp_tac(x95)
    fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s96(x97)
    }
  }))
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.cos_mono_le()), t98), t99), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t94 = @class.asm_cases_tac(@term_syntax.parse_term("(b1 : Real) <= pi"))
  let t93 = @simp.asm_rewrite_tac(@list.List([]))
  let t92 = @tactics.exists_tac(@term_syntax.parse_term("cos((a1 : Real))"))
  let t91 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t88 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t89 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s86 = @tactics.mp_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  })), t88), @calc_rat.real_arith_tac)
  let t84 = @simp.asm_rewrite_tac(@list.List([]))
  let t90 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(k : Real)")), t84), t89, @tactics.all_tac])
  let t83 = @tactics.repeat_tac(@tactics.conj_tac)
  let t82 = @simp.asm_rewrite_tac(@list.List([@real.real_max_aci()]))
  let t76 = @term_syntax.parse_term("(high : Real)")
  let t77 = @term_syntax.parse_term("(high : Real)")
  let t78 = @term_syntax.parse_term("(b1 : Real)")
  let t79 = @term_syntax.parse_term("(a1 : Real)")
  let t80 = @term_syntax.parse_term("(b : Real)")
  let t81 = @tactics.map_every(fn(x73 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s74 = @tactics.exists_tac(x73)
    fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s74(x75)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real)"), t80, t79, t78, t77, t76]))
  let t114 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.match_mp_tac(@bool.gen_all(cos_reduction_0_pi_2()))), t81), t82), t83), t90), t91), t92), t93), t94), t100), t101), t102), t105), t107), t108), t112), t113), @calc_rat.real_arith_tac)
  cos_reduction_0_pi_2a_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (real_of_num(0), pi)) && a1 + b1 <= real_of_num(2) * pi && cos(a1) <= (high : Real) → interval_arith(cos(x), (-real_of_num(1), high))"), t114))
}

///|
let cos_reduction_0_pi_2a_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_0_pi_2a")

///|
/// `cos_reduction_0_pi_2a` (not in the signature of its module)
pub fn cos_reduction_0_pi_2a() -> @kernel.Thm {
  cos_reduction_0_pi_2a_c.get()
}

///|
/// cos_case2
fn step_22() -> Unit raise {
  cos_case2_c.set(case_rule(cos_reduction_0_pi_2a()))
}

///|
let cos_case2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case2")

///|
/// `cos_case2` (not in the signature of its module)
pub fn cos_case2() -> @kernel.Thm {
  cos_case2_c.get()
}

///|
/// cos_reduction_0_pi_2b
fn step_23() -> Unit raise {
  let t143 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t142 = @tactics.repeat_tac(@tactics.pop_assum(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s140 = @tactics.mp_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  }))
  let t138 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t136 = @simp.rewrite_tac(@list.List([@transcendentals.cos_neg()]))
  let t137 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a1 : Real) - pi == -(pi - a1)"))])), t136), @tactics.all_tac])
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("cos((a1 : Real) - pi) == cos(pi - a1)"), fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x133
    @simp.rewrite_tac(@list.List([th]))
  })
  let t132 = @simp.rewrite_tac(@list.List([@equal.gsym(cos_minus_pi())]))
  let t131 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_le_neg2())]))
  let t130 = @simp.asm_rewrite_tac(@list.List([]))
  let t129 = @tactics.exists_tac(@term_syntax.parse_term("cos((b1 : Real))"))
  let t128 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t126 = @simp.asm_rewrite_tac(@list.List([]))
  let t127 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(k : Real)")), t126), @tactics.all_tac])
  let t125 = @tactics.repeat_tac(@tactics.conj_tac)
  let t124 = @simp.asm_rewrite_tac(@list.List([@real.real_max_aci()]))
  let t118 = @term_syntax.parse_term("(high : Real)")
  let t119 = @term_syntax.parse_term("(high : Real)")
  let t120 = @term_syntax.parse_term("(b1 : Real)")
  let t121 = @term_syntax.parse_term("(a1 : Real)")
  let t122 = @term_syntax.parse_term("(b : Real)")
  let t123 = @tactics.map_every(fn(x115 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s116 = @tactics.exists_tac(x115)
    fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s116(x117)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real)"), t122, t121, t120, t119, t118]))
  let t144 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.match_mp_tac(@bool.gen_all(cos_reduction_0_pi_2()))), t123), t124), t125), t127), t128), t129), t130), t131), t132), t135), t137), t138), t142), t143), @calc_rat.real_arith_tac)
  cos_reduction_0_pi_2b_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (real_of_num(0), pi)) && b1 <= real_of_num(2) * pi && real_of_num(2) * pi <= a1 + b1 && cos(b1) <= (high : Real) → interval_arith(cos(x), (-real_of_num(1), high))"), t144))
}

///|
let cos_reduction_0_pi_2b_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_0_pi_2b")

///|
/// `cos_reduction_0_pi_2b` (not in the signature of its module)
pub fn cos_reduction_0_pi_2b() -> @kernel.Thm {
  cos_reduction_0_pi_2b_c.get()
}

///|
/// cos_case3
fn step_24() -> Unit raise {
  cos_case3_c.set(case_rule(cos_reduction_0_pi_2b()))
}

///|
let cos_case3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case3")

///|
/// `cos_case3` (not in the signature of its module)
pub fn cos_case3() -> @kernel.Thm {
  cos_case3_c.get()
}

///|
/// cos_reduction_neg_pi_0_1
fn step_25() -> Unit raise {
  let t163 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()]))
  let t164 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()])), t163])
  let t162 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real)"))
  let t159 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t160 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s157 = @tactics.mp_tac(x156)
    fn(x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s157(x158)
    }
  })), t159), @calc_rat.real_arith_tac))
  let t155 = @tactics.repeat_tac(@tactics.conj_tac)
  let t154 = @simp.rewrite_tac(@list.List([@transcendentals.cos_periodic_pi()]))
  let t150 = @term_syntax.parse_term("(b1 : Real) + pi")
  let t151 = @term_syntax.parse_term("(a1 : Real) + pi")
  let t152 = @term_syntax.parse_term("(b : Real) + pi")
  let t153 = @tactics.map_every(fn(x147 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s148 = @tactics.exists_tac(x147)
    fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s148(x149)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real) + pi"), t152, t151, t150]))
  let t146 = @tactics.match_mp_tac(@bool.gen_all(cos_reduction_0_pi_1()))
  let t145 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cos_periodic_pi())]))
  let t165 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@interval_arith.interval_neg_eq())]))), t145), t146), t153), t154), t155), t160), t161), t162), @tactics.conj_tac), t164)
  cos_reduction_neg_pi_0_1_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (-pi, real_of_num(0))) && (b1 <= real_of_num(0)) == true && (low : Real) <= cos(a1) && cos(b1) <= (high : Real) → interval_arith(cos(x), (low, high))"), t165))
}

///|
let cos_reduction_neg_pi_0_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_neg_pi_0_1")

///|
/// `cos_reduction_neg_pi_0_1` (not in the signature of its module)
pub fn cos_reduction_neg_pi_0_1() -> @kernel.Thm {
  cos_reduction_neg_pi_0_1_c.get()
}

///|
/// cos_case4
fn step_26() -> Unit raise {
  cos_case4_c.set(case_rule(cos_reduction_neg_pi_0_1()))
}

///|
let cos_case4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case4")

///|
/// `cos_case4` (not in the signature of its module)
pub fn cos_case4() -> @kernel.Thm {
  cos_case4_c.get()
}

///|
/// cos_reduction_neg_pi_0_2
fn step_27() -> Unit raise {
  let t186 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()]))
  let t187 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()])), t186])
  let t185 = @simp.asm_rewrite_tac(@list.List([]))
  let t184 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real)"))
  let t182 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t183 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s180 = @tactics.mp_tac(x179)
    fn(x181 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s180(x181)
    }
  })), t182), @calc_rat.real_arith_tac))
  let t178 = @tactics.repeat_tac(@tactics.conj_tac)
  let t177 = @simp.rewrite_tac(@list.List([@transcendentals.cos_periodic_pi()]))
  let t171 = @term_syntax.parse_term("-(low2 : Real)")
  let t172 = @term_syntax.parse_term("-(low1 : Real)")
  let t173 = @term_syntax.parse_term("(b1 : Real) + pi")
  let t174 = @term_syntax.parse_term("(a1 : Real) + pi")
  let t175 = @term_syntax.parse_term("(b : Real) + pi")
  let t176 = @tactics.map_every(fn(x168 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s169 = @tactics.exists_tac(x168)
    fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s169(x170)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real) + pi"), t175, t174, t173, t172, t171]))
  let t167 = @tactics.match_mp_tac(@bool.gen_all(cos_reduction_0_pi_2()))
  let t166 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cos_periodic_pi())]))
  let t188 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@interval_arith.interval_neg_eq())]))), t166), t167), t176), t177), t178), t183), t184), t185), @tactics.conj_tac), t187)
  cos_reduction_neg_pi_0_2_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (-pi, real_of_num(0))) && b1 <= pi && (low1 : Real) <= cos(a1) && (low2 : Real) <= cos(b1) && min(low1, low2) == (low : Real) → interval_arith(cos(x), (low, real_of_num(1)))"), t188))
}

///|
let cos_reduction_neg_pi_0_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_neg_pi_0_2")

///|
/// `cos_reduction_neg_pi_0_2` (not in the signature of its module)
pub fn cos_reduction_neg_pi_0_2() -> @kernel.Thm {
  cos_reduction_neg_pi_0_2_c.get()
}

///|
/// cos_case5
fn step_28() -> Unit raise {
  cos_case5_c.set(case_rule(cos_reduction_neg_pi_0_2()))
}

///|
let cos_case5_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case5")

///|
/// `cos_case5` (not in the signature of its module)
pub fn cos_case5() -> @kernel.Thm {
  cos_case5_c.get()
}

///|
/// cos_reduction_neg_pi_0_2a
fn step_29() -> Unit raise {
  let t207 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()]))
  let t208 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()])), t207])
  let t206 = @simp.asm_rewrite_tac(@list.List([]))
  let t205 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real)"))
  let t203 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t204 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s201 = @tactics.mp_tac(x200)
    fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s201(x202)
    }
  })), t203), @calc_rat.real_arith_tac))
  let t199 = @tactics.repeat_tac(@tactics.conj_tac)
  let t198 = @simp.rewrite_tac(@list.List([@transcendentals.cos_periodic_pi()]))
  let t194 = @term_syntax.parse_term("(a1 : Real) + pi")
  let t195 = @term_syntax.parse_term("(b1 : Real) + pi")
  let t196 = @term_syntax.parse_term("(b : Real) + pi")
  let t197 = @tactics.map_every(fn(x191 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s192 = @tactics.exists_tac(x191)
    fn(x193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s192(x193)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real) + pi"), t196, t195, t194]))
  let t190 = @tactics.match_mp_tac(@bool.gen_all(cos_reduction_0_pi_2a()))
  let t189 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cos_periodic_pi())]))
  let t209 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@interval_arith.interval_neg_eq())]))), t189), t190), t197), t198), t199), t204), t205), t206), @tactics.conj_tac), t208)
  cos_reduction_neg_pi_0_2a_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (-pi, real_of_num(0))) && (b2 : Real) == -b1 && (a1 <= b2) == true && (low : Real) <= cos(a1) → interval_arith(cos(x), (low, real_of_num(1)))"), t209))
}

///|
let cos_reduction_neg_pi_0_2a_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_neg_pi_0_2a")

///|
/// `cos_reduction_neg_pi_0_2a` (not in the signature of its module)
pub fn cos_reduction_neg_pi_0_2a() -> @kernel.Thm {
  cos_reduction_neg_pi_0_2a_c.get()
}

///|
/// cos_case6
fn step_30() -> Unit raise {
  cos_case6_c.set(case_rule(cos_reduction_neg_pi_0_2a()))
}

///|
let cos_case6_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case6")

///|
/// `cos_case6` (not in the signature of its module)
pub fn cos_case6() -> @kernel.Thm {
  cos_case6_c.get()
}

///|
/// cos_reduction_neg_pi_0_2b
fn step_31() -> Unit raise {
  let t228 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()]))
  let t229 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + pi + (b : Real) == a + b + pi")), @real.real_le_radd()])), t228])
  let t227 = @simp.asm_rewrite_tac(@list.List([]))
  let t226 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real)"))
  let t224 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t225 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s222 = @tactics.mp_tac(x221)
    fn(x223 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s222(x223)
    }
  })), t224), @calc_rat.real_arith_tac))
  let t220 = @tactics.repeat_tac(@tactics.conj_tac)
  let t219 = @simp.rewrite_tac(@list.List([@transcendentals.cos_periodic_pi()]))
  let t215 = @term_syntax.parse_term("(b1 : Real) + pi")
  let t216 = @term_syntax.parse_term("(a1 : Real) + pi")
  let t217 = @term_syntax.parse_term("(b : Real) + pi")
  let t218 = @tactics.map_every(fn(x212 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s213 = @tactics.exists_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  }, @list.List([@term_syntax.parse_term("(a : Real) + pi"), t217, t216, t215]))
  let t211 = @tactics.match_mp_tac(@bool.gen_all(cos_reduction_0_pi_2b()))
  let t210 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cos_periodic_pi())]))
  let t230 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@interval_arith.interval_neg_eq())]))), t210), t211), t218), t219), t220), t225), t226), t227), @tactics.conj_tac), t229)
  cos_reduction_neg_pi_0_2b_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (∃ k : Real, integer(k) && (a1 : Real) <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= (b1 : Real)) && interval_arith(a1, (-pi, real_of_num(0))) && b1 <= pi && (b2 : Real) == -b1 && (a1 <= b2) == false && (low : Real) <= cos(b1) → interval_arith(cos(x), (low, real_of_num(1)))"), t230))
}

///|
let cos_reduction_neg_pi_0_2b_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_reduction_neg_pi_0_2b")

///|
/// `cos_reduction_neg_pi_0_2b` (not in the signature of its module)
pub fn cos_reduction_neg_pi_0_2b() -> @kernel.Thm {
  cos_reduction_neg_pi_0_2b_c.get()
}

///|
/// cos_case7
fn step_32() -> Unit raise {
  cos_case7_c.set(case_rule(cos_reduction_neg_pi_0_2b()))
}

///|
let cos_case7_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_case7")

///|
/// `cos_case7` (not in the signature of its module)
pub fn cos_case7() -> @kernel.Thm {
  cos_case7_c.get()
}

///|
/// cos_high_trivial
fn step_33() -> Unit raise {
  let t232 = @simp.rewrite_tac(@list.List([@transcendentals.cos_bounds()]))
  let t233 = (@term_syntax.parse_term("cos((x : Real)) <= real_of_num(1)"), t232)
  cos_high_trivial_c.set(case_rule((fn(x231 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x231.0, x231.1)
  })(t233)))
}

///|
let cos_high_trivial_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_high_trivial")

///|
/// `cos_high_trivial` (not in the signature of its module)
pub fn cos_high_trivial() -> @kernel.Thm {
  cos_high_trivial_c.get()
}

///|
/// cos_low_trivial
fn step_34() -> Unit raise {
  let t235 = @simp.rewrite_tac(@list.List([@transcendentals.cos_bounds()]))
  let t236 = (@term_syntax.parse_term("-real_of_num(1) <= cos((x : Real))"), t235)
  cos_low_trivial_c.set(case_rule((fn(x234 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x234.0, x234.1)
  })(t236)))
}

///|
let cos_low_trivial_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_low_trivial")

///|
/// `cos_low_trivial` (not in the signature of its module)
pub fn cos_low_trivial() -> @kernel.Thm {
  cos_low_trivial_c.get()
}

///|
/// interval_neg_pi_0
fn step_35() -> Unit raise {
  let t238 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t239 = (@term_syntax.parse_term("interval_arith((x : Real), (-pi, real_of_num(0))) && (y : Real) == -x → interval_arith(y, (real_of_num(0), pi))"), t238)
  interval_neg_pi_0_c.set(case_rule((fn(x237 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x237.0, x237.1)
  })(t239)))
}

///|
let interval_neg_pi_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("interval_neg_pi_0")

///|
/// `interval_neg_pi_0` (not in the signature of its module)
pub fn interval_neg_pi_0() -> @kernel.Thm {
  interval_neg_pi_0_c.get()
}

///|
/// reduction_high_neg
fn step_36() -> Unit raise {
  let t244 = @simp.asm_rewrite_tac(@list.List([@transcendentals.cos_neg()]))
  let t245 = @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s242 = @tactics.mp_tac(x241)
    fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s242(x243)
    }
  })), t244)
  let t246 = (@term_syntax.parse_term("(y : Real) == -(x : Real) && cos(y) <= (high : Real) → cos(x) <= high"), t245)
  reduction_high_neg_c.set(case_rule((fn(x240 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x240.0, x240.1)
  })(t246)))
}

///|
let reduction_high_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_high_neg")

///|
/// `reduction_high_neg` (not in the signature of its module)
pub fn reduction_high_neg() -> @kernel.Thm {
  reduction_high_neg_c.get()
}

///|
/// reduction_low_neg
fn step_37() -> Unit raise {
  let t251 = @simp.asm_rewrite_tac(@list.List([@transcendentals.cos_neg()]))
  let t252 = @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s249 = @tactics.mp_tac(x248)
    fn(x250 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s249(x250)
    }
  })), t251)
  let t253 = (@term_syntax.parse_term("(y : Real) == -(x : Real) && (low : Real) <= cos(y) → low <= cos(x)"), t252)
  reduction_low_neg_c.set(case_rule((fn(x247 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x247.0, x247.1)
  })(t253)))
}

///|
let reduction_low_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_low_neg")

///|
/// `reduction_low_neg` (not in the signature of its module)
pub fn reduction_low_neg() -> @kernel.Thm {
  reduction_low_neg_c.get()
}

///|
/// reduction_high_0_pi
fn step_38() -> Unit raise {
  let t265 = @tactics.repeat_tac(@tactics.pop_assum(fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s263 = @tactics.mp_tac(x262)
    fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s263(x264)
    }
  }))
  let t261 = @simp.asm_rewrite_tac(@list.List([]))
  let t260 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t259 = @simp.rewrite_tac(@list.List([@equal.gsym(cos_pi_minus())]))
  let t258 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t257 = @tactics.exists_tac(@term_syntax.parse_term("-cos((t : Real))"))
  let t256 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t255 = @tactics.repeat_tac(@tactics.strip_tac)
  let t266 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t255), t256), t257), t258), t259), t260), t261), t265), @calc_rat.real_arith_tac)
  let t267 = (@term_syntax.parse_term("interval_arith((x : Real), (real_of_num(0), pi)) && interval_arith(pi, ((lo : Real), (hi : Real))) && hi - x <= (t : Real) && t <= pi && (r : Real) <= cos(t) && (high : Real) == -r → cos(x) <= high"), t266)
  reduction_high_0_pi_c.set(case_rule((fn(x254 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x254.0, x254.1)
  })(t267)))
}

///|
let reduction_high_0_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_high_0_pi")

///|
/// `reduction_high_0_pi` (not in the signature of its module)
pub fn reduction_high_0_pi() -> @kernel.Thm {
  reduction_high_0_pi_c.get()
}

///|
/// reduction_low_0_pi
fn step_39() -> Unit raise {
  let t279 = @tactics.repeat_tac(@tactics.pop_assum(fn(x276 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s277 = @tactics.mp_tac(x276)
    fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s277(x278)
    }
  }))
  let t275 = @simp.asm_rewrite_tac(@list.List([]))
  let t274 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t273 = @simp.rewrite_tac(@list.List([@equal.gsym(cos_pi_minus())]))
  let t272 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t271 = @tactics.exists_tac(@term_syntax.parse_term("-cos((t : Real))"))
  let t270 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t269 = @tactics.repeat_tac(@tactics.strip_tac)
  let t280 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t269), t270), t271), t272), t273), t274), t275), t279), @calc_rat.real_arith_tac)
  let t281 = (@term_syntax.parse_term("interval_arith((x : Real), (real_of_num(0), pi)) && interval_arith(pi, ((lo : Real), (hi : Real))) && (t : Real) <= lo - x && (real_of_num(0) <= t) == true && cos(t) <= (r : Real) && (low : Real) == -r → low <= cos(x)"), t280)
  reduction_low_0_pi_c.set(case_rule((fn(x268 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x268.0, x268.1)
  })(t281)))
}

///|
let reduction_low_0_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_low_0_pi")

///|
/// `reduction_low_0_pi` (not in the signature of its module)
pub fn reduction_low_0_pi() -> @kernel.Thm {
  reduction_low_0_pi_c.get()
}

///|
/// reduction_high_pi_2pi_1
fn step_40() -> Unit raise {
  let t296 = @tactics.repeat_tac(@tactics.pop_assum(fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s294 = @tactics.mp_tac(x293)
    fn(x295 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s294(x295)
    }
  }))
  let t292 = @simp.asm_rewrite_tac(@list.List([]))
  let t291 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t290 = @list.List([@simp.rewrite_tac(@list.List([cos_2pi_minus()])), @tactics.all_tac])
  let t289 = @tactics.subgoal_then(@term_syntax.parse_term("cos((x : Real)) == cos(real_of_num(2) * pi - x)"), fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x287
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t286 = @simp.asm_rewrite_tac(@list.List([]))
  let t285 = @tactics.exists_tac(@term_syntax.parse_term("cos((t : Real))"))
  let t284 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t283 = @tactics.repeat_tac(@tactics.strip_tac)
  let t297 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t283), t284), t285), t286), t289), t290), t291), t292), t296), @calc_rat.real_arith_tac)
  let t298 = (@term_syntax.parse_term("interval_arith((x : Real), (pi, real_of_num(2) * pi)) && interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && (t : Real) <= lo - x && (real_of_num(0) <= t) == true && cos(t) <= (r : Real) → cos(x) <= r"), t297)
  reduction_high_pi_2pi_1_c.set(case_rule((fn(x282 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x282.0, x282.1)
  })(t298)))
}

///|
let reduction_high_pi_2pi_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_high_pi_2pi_1")

///|
/// `reduction_high_pi_2pi_1` (not in the signature of its module)
pub fn reduction_high_pi_2pi_1() -> @kernel.Thm {
  reduction_high_pi_2pi_1_c.get()
}

///|
/// reduction_low_pi_2pi_1
fn step_41() -> Unit raise {
  let t313 = @tactics.repeat_tac(@tactics.pop_assum(fn(x310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s311 = @tactics.mp_tac(x310)
    fn(x312 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s311(x312)
    }
  }))
  let t309 = @simp.asm_rewrite_tac(@list.List([]))
  let t308 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t307 = @list.List([@simp.rewrite_tac(@list.List([cos_2pi_minus()])), @tactics.all_tac])
  let t306 = @tactics.subgoal_then(@term_syntax.parse_term("cos((x : Real)) == cos(real_of_num(2) * pi - x)"), fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x304
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t303 = @simp.asm_rewrite_tac(@list.List([]))
  let t302 = @tactics.exists_tac(@term_syntax.parse_term("cos((t : Real))"))
  let t301 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t300 = @tactics.repeat_tac(@tactics.strip_tac)
  let t314 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t300), t301), t302), t303), t306), t307), t308), t309), t313), @calc_rat.real_arith_tac)
  let t315 = (@term_syntax.parse_term("interval_arith((x : Real), (pi, real_of_num(2) * pi)) && interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && hi - x <= (t : Real) && t <= pi && (r : Real) <= cos(t) → r <= cos(x)"), t314)
  reduction_low_pi_2pi_1_c.set(case_rule((fn(x299 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x299.0, x299.1)
  })(t315)))
}

///|
let reduction_low_pi_2pi_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_low_pi_2pi_1")

///|
/// `reduction_low_pi_2pi_1` (not in the signature of its module)
pub fn reduction_low_pi_2pi_1() -> @kernel.Thm {
  reduction_low_pi_2pi_1_c.get()
}

///|
/// reduction_high_pi_2pi_2
fn step_42() -> Unit raise {
  let t331 = @tactics.repeat_tac(@tactics.pop_assum(fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s329 = @tactics.mp_tac(x328)
    fn(x330 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s329(x330)
    }
  }))
  let t327 = @simp.asm_rewrite_tac(@list.List([]))
  let t326 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t325 = @simp.asm_rewrite_tac(@list.List([]))
  let t324 = @tactics.exists_tac(@term_syntax.parse_term("cos((t : Real))"))
  let t323 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t322 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t321 = @list.List([@simp.rewrite_tac(@list.List([cos_minus_pi(), @calc_int.real_neg_neg()])), @tactics.all_tac])
  let t320 = @tactics.subgoal_then(@term_syntax.parse_term("cos((x : Real)) == -cos(x - pi)"), fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x318
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t317 = @tactics.repeat_tac(@tactics.strip_tac)
  let t332 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t317), t320), t321), t322), t323), t324), t325), t326), t327), t331), @calc_rat.real_arith_tac)
  let t333 = (@term_syntax.parse_term("interval_arith((x : Real), (pi, real_of_num(2) * pi)) && interval_arith(pi, ((lo : Real), (hi : Real))) && x - lo <= (t : Real) && t <= pi && (r : Real) <= cos(t) && (high : Real) == -r → cos(x) <= high"), t332)
  reduction_high_pi_2pi_2_c.set(case_rule((fn(x316 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x316.0, x316.1)
  })(t333)))
}

///|
let reduction_high_pi_2pi_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_high_pi_2pi_2")

///|
/// `reduction_high_pi_2pi_2` (not in the signature of its module)
pub fn reduction_high_pi_2pi_2() -> @kernel.Thm {
  reduction_high_pi_2pi_2_c.get()
}

///|
/// reduction_low_pi_2pi_2
fn step_43() -> Unit raise {
  let t349 = @tactics.repeat_tac(@tactics.pop_assum(fn(x346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s347 = @tactics.mp_tac(x346)
    fn(x348 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s347(x348)
    }
  }))
  let t345 = @simp.asm_rewrite_tac(@list.List([]))
  let t344 = @tactics.match_mp_tac(@transcendentals.cos_mono_le())
  let t343 = @simp.asm_rewrite_tac(@list.List([]))
  let t342 = @tactics.exists_tac(@term_syntax.parse_term("cos((t : Real))"))
  let t341 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t340 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t339 = @list.List([@simp.rewrite_tac(@list.List([cos_minus_pi(), @calc_int.real_neg_neg()])), @tactics.all_tac])
  let t338 = @tactics.subgoal_then(@term_syntax.parse_term("cos((x : Real)) == -cos(x - pi)"), fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x336
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t335 = @tactics.repeat_tac(@tactics.strip_tac)
  let t350 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t335), t338), t339), t340), t341), t342), t343), t344), t345), t349), @calc_rat.real_arith_tac)
  let t351 = (@term_syntax.parse_term("interval_arith((x : Real), (pi, real_of_num(2) * pi)) && interval_arith(pi, ((lo : Real), (hi : Real))) && (t : Real) <= x - hi && (real_of_num(0) <= t) == true && cos(t) <= (r : Real) && (low : Real) == -r → low <= cos(x)"), t350)
  reduction_low_pi_2pi_2_c.set(case_rule((fn(x334 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x334.0, x334.1)
  })(t351)))
}

///|
let reduction_low_pi_2pi_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_low_pi_2pi_2")

///|
/// `reduction_low_pi_2pi_2` (not in the signature of its module)
pub fn reduction_low_pi_2pi_2() -> @kernel.Thm {
  reduction_low_pi_2pi_2_c.get()
}

///|
/// reduction_zero_th
fn step_44() -> Unit raise {
  let t353 = @simp.rewrite_tac(@list.List([@floor.integer_closed()]))
  let t354 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t353), @calc_rat.real_arith_tac)
  let t355 = (@term_syntax.parse_term("∃ k : Real, integer(k) && (a : Real) <= a + real_of_num(2) * pi * k && (b : Real) + real_of_num(2) * pi * k <= b"), t354)
  reduction_zero_th_c.set(th_rule((fn(x352 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x352.0, x352.1)
  })(t355)))
}

///|
let reduction_zero_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_zero_th")

///|
/// `reduction_zero_th` (not in the signature of its module)
pub fn reduction_zero_th() -> @kernel.Thm {
  reduction_zero_th_c.get()
}

///|
/// reduction_neg_th
fn step_45() -> Unit raise {
  let t383 = @tactics.mp_tac(@transcendentals.pi_pos_le())
  let t382 = @tactics.repeat_tac(@tactics.pop_assum(fn(x379 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s380 = @tactics.mp_tac(x379)
    fn(x381 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s380(x381)
    }
  }))
  let t378 = @simp.asm_rewrite_tac(@list.List([]))
  let t377 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t376 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi * (z : Real) == z * (real_of_num(2) * pi)"))]))
  let t375 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real) * (lo : Real)"))
  let t374 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t373 = @simp.asm_rewrite_tac(@list.List([@real.real_le_ladd(), @realax.real_sub(), @calc_int.real_mul_rneg(), @calc_int.real_le_neg2()]))
  let t372 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) - (n : Real)"))
  let t384 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t372), t373), t374), t375), t376), t377), t378), t382), t383), @calc_rat.real_arith_tac)
  let t371 = @tactics.mp_tac(@transcendentals.pi_pos_le())
  let t370 = @tactics.repeat_tac(@tactics.pop_assum(fn(x367 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s368 = @tactics.mp_tac(x367)
    fn(x369 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s368(x369)
    }
  }))
  let t366 = @simp.asm_rewrite_tac(@list.List([]))
  let t365 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t364 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi * (z : Real) == z * (real_of_num(2) * pi)"))]))
  let t363 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real) * (hi : Real)"))
  let t362 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t361 = @simp.asm_rewrite_tac(@list.List([@real.real_le_ladd(), @realax.real_sub(), @calc_int.real_mul_rneg(), @calc_int.real_le_neg2()]))
  let t360 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (m : Real)"))
  let t385 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t360), t361), t362), t363), t364), t365), t366), t370), t371), @calc_rat.real_arith_tac), t384])
  let t359 = @simp.simp_tac(@list.List([@floor.integer_closed()]))
  let t358 = @tactics.exists_tac(@term_syntax.parse_term("-real_of_num((i : Num))"))
  let t357 = @tactics.repeat_tac(@tactics.strip_tac)
  let t386 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t357), t358), t359), @tactics.conj_tac), t385)
  let t387 = (@term_syntax.parse_term("real_of_num((i : Num)) == (z : Real) && interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && real_of_num(0) <= lo && z * hi <= (m : Real) && (a1 : Real) <= (a : Real) - m && (n : Real) <= z * lo && (b : Real) - n <= (b1 : Real) → (∃ k : Real, integer(k) && a1 <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= b1)"), t386)
  reduction_neg_th_c.set(th_rule((fn(x356 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x356.0, x356.1)
  })(t387)))
}

///|
let reduction_neg_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_neg_th")

///|
/// `reduction_neg_th` (not in the signature of its module)
pub fn reduction_neg_th() -> @kernel.Thm {
  reduction_neg_th_c.get()
}

///|
/// reduction_pos_th
fn step_46() -> Unit raise {
  let t414 = @tactics.mp_tac(@transcendentals.pi_pos_le())
  let t413 = @tactics.repeat_tac(@tactics.pop_assum(fn(x410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s411 = @tactics.mp_tac(x410)
    fn(x412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s411(x412)
    }
  }))
  let t409 = @simp.asm_rewrite_tac(@list.List([]))
  let t408 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t407 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi * (z : Real) == z * (real_of_num(2) * pi)"))]))
  let t406 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real) * (hi : Real)"))
  let t405 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t404 = @simp.asm_rewrite_tac(@list.List([@real.real_le_ladd()]))
  let t403 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) + (n : Real)"))
  let t415 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t403), t404), t405), t406), t407), t408), t409), t413), t414), @calc_rat.real_arith_tac)
  let t402 = @tactics.repeat_tac(@tactics.pop_assum(fn(x399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s400 = @tactics.mp_tac(x399)
    fn(x401 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s400(x401)
    }
  }))
  let t398 = @simp.asm_rewrite_tac(@list.List([]))
  let t397 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t396 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * pi * (z : Real) == z * (real_of_num(2) * pi)"))]))
  let t395 = @tactics.exists_tac(@term_syntax.parse_term("(z : Real) * (lo : Real)"))
  let t394 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t393 = @simp.asm_rewrite_tac(@list.List([@real.real_le_ladd()]))
  let t392 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) + (m : Real)"))
  let t416 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t392), t393), t394), t395), t396), t397), t398), t402), @calc_rat.real_arith_tac), t415])
  let t391 = @simp.simp_tac(@list.List([@floor.integer_closed()]))
  let t390 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((i : Num))"))
  let t389 = @tactics.repeat_tac(@tactics.strip_tac)
  let t417 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t389), t390), t391), @tactics.conj_tac), t416)
  let t418 = (@term_syntax.parse_term("real_of_num((i : Num)) == (z : Real) && interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && real_of_num(0) <= lo && (m : Real) <= z * lo && (a1 : Real) <= (a : Real) + m && z * hi <= (n : Real) && (b : Real) + n <= (b1 : Real) → (∃ k : Real, integer(k) && a1 <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= b1)"), t417)
  reduction_pos_th_c.set(th_rule((fn(x388 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x388.0, x388.1)
  })(t418)))
}

///|
let reduction_pos_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("reduction_pos_th")

///|
/// `reduction_pos_th` (not in the signature of its module)
pub fn reduction_pos_th() -> @kernel.Thm {
  reduction_pos_th_c.get()
}

///|
/// a_neg_pi_correction
fn step_47() -> Unit raise {
  let t426 = @tactics.repeat_tac(@tactics.pop_assum(fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s424 = @tactics.mp_tac(x423)
    fn(x425 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s424(x425)
    }
  }))
  let t422 = @simp.asm_simp_tac(@list.List([@floor.integer_add_eq(), @floor.integer_closed()]))
  let t421 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real) + real_of_num(1)"))
  let t420 = @tactics.repeat_tac(@tactics.strip_tac)
  let t427 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t420), t421), t422), t426), @calc_rat.real_arith_tac)
  let t428 = (@term_syntax.parse_term("interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && (a2 : Real) <= (a1 : Real) + lo && (b1 : Real) + hi <= (b2 : Real) && (∃ k : Real, integer(k) && a1 <= (a : Real) + real_of_num(2) * pi * k && (b : Real) + real_of_num(2) * pi * k <= b1) → (∃ k : Real, integer(k) && a2 <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= b2)"), t427)
  a_neg_pi_correction_c.set(th_rule((fn(x419 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x419.0, x419.1)
  })(t428)))
}

///|
let a_neg_pi_correction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a_neg_pi_correction")

///|
/// `a_neg_pi_correction` (not in the signature of its module)
pub fn a_neg_pi_correction() -> @kernel.Thm {
  a_neg_pi_correction_c.get()
}

///|
let a_pi_correction1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a_pi_correction1")

///|
/// `a_pi_correction1` (not in the signature of its module)
pub fn a_pi_correction1() -> @kernel.Thm {
  a_pi_correction1_c.get()
}

///|
let a_pi_correction2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a_pi_correction2")

///|
/// `a_pi_correction2` (not in the signature of its module)
pub fn a_pi_correction2() -> @kernel.Thm {
  a_pi_correction2_c.get()
}

///|
/// a_pi_correction1, a_pi_correction2
fn step_48() -> Unit raise {
  let t432 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t433 = (@term_syntax.parse_term("interval_arith(pi, ((lo : Real), (hi : Real))) && ((a1 : Real) <= lo) == false → lo <= a1 && lo <= pi"), t432)
  let (a_pi_correction1, a_pi_correction2) = (fn(x430 : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
    (fn(x429 : @kernel.Thm) -> (@kernel.Thm, @kernel.Thm) raise {
      @misc_functions.pair_of_list(@bool.conjuncts_rule(x429))
    })(th_rule(x430))
  })((fn(x431 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x431.0, x431.1)
  })(t433))
  a_pi_correction1_c.set(a_pi_correction1)
  a_pi_correction2_c.set(a_pi_correction2)
}

///|
/// ab_sum1_correction
fn step_49() -> Unit raise {
  let t435 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t436 = (@term_syntax.parse_term("interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && (m : Real) <= (a1 : Real) + (b1 : Real) && (lo <= m) == true && hi - lo <= (t : Real) && b1 + t <= (b2 : Real) → b1 <= b2 && real_of_num(2) * pi <= a1 + b2"), t435)
  ab_sum1_correction_c.set(th_rule((fn(x434 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x434.0, x434.1)
  })(t436)))
}

///|
let ab_sum1_correction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ab_sum1_correction")

///|
/// `ab_sum1_correction` (not in the signature of its module)
pub fn ab_sum1_correction() -> @kernel.Thm {
  ab_sum1_correction_c.get()
}

///|
/// ab_sum2_correction
fn step_50() -> Unit raise {
  let t438 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t439 = (@term_syntax.parse_term("interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && (a1 : Real) + (b1 : Real) <= (n : Real) && (n <= lo) == true → a1 + b1 <= real_of_num(2) * pi"), t438)
  ab_sum2_correction_c.set(th_rule((fn(x437 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x437.0, x437.1)
  })(t439)))
}

///|
let ab_sum2_correction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ab_sum2_correction")

///|
/// `ab_sum2_correction` (not in the signature of its module)
pub fn ab_sum2_correction() -> @kernel.Thm {
  ab_sum2_correction_c.get()
}

///|
/// ab_sum3_correction
fn step_51() -> Unit raise {
  let t441 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t442 = (@term_syntax.parse_term("interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && hi - lo <= (t : Real) && (m : Real) <= (a1 : Real) + (b1 : Real) && a1 + b1 <= (n : Real) && n - m <= (r : Real) && (n <= lo) == false && r + t <= (z : Real) && b1 + z <= (b2 : Real) → b1 <= b2 && real_of_num(2) * pi <= a1 + b2"), t441)
  ab_sum3_correction_c.set(th_rule((fn(x440 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x440.0, x440.1)
  })(t442)))
}

///|
let ab_sum3_correction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ab_sum3_correction")

///|
/// `ab_sum3_correction` (not in the signature of its module)
pub fn ab_sum3_correction() -> @kernel.Thm {
  ab_sum3_correction_c.get()
}

///|
/// ab_sum4_correction
fn step_52() -> Unit raise {
  let t444 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t445 = (@term_syntax.parse_term("interval_arith(real_of_num(2) * pi, ((lo : Real), (hi : Real))) && (m : Real) <= (a1 : Real) + (b1 : Real) && (hi <= m) == true → real_of_num(2) * pi <= a1 + b1"), t444)
  ab_sum4_correction_c.set(th_rule((fn(x443 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x443.0, x443.1)
  })(t445)))
}

///|
let ab_sum4_correction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ab_sum4_correction")

///|
/// `ab_sum4_correction` (not in the signature of its module)
pub fn ab_sum4_correction() -> @kernel.Thm {
  ab_sum4_correction_c.get()
}

///|
/// a_b_correction
fn step_53() -> Unit raise {
  let t452 = @tactics.repeat_tac(@tactics.pop_assum(fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s450 = @tactics.mp_tac(x449)
    fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s450(x451)
    }
  }))
  let t448 = @simp.asm_rewrite_tac(@list.List([]))
  let t447 = @tactics.exists_tac(@term_syntax.parse_term("(k : Real)"))
  let t453 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t447), t448), t452), @calc_rat.real_arith_tac)
  let t454 = (@term_syntax.parse_term("(a2 : Real) <= (a1 : Real) && (b1 : Real) <= (b2 : Real) && (∃ k : Real, integer(k) && a1 <= (a : Real) + real_of_num(2) * pi * k && (b : Real) + real_of_num(2) * pi * k <= b1) → (∃ k : Real, integer(k) && a2 <= a + real_of_num(2) * pi * k && b + real_of_num(2) * pi * k <= b2)"), t453)
  a_b_correction_c.set(th_rule((fn(x446 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x446.0, x446.1)
  })(t454)))
}

///|
let a_b_correction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a_b_correction")

///|
/// `a_b_correction` (not in the signature of its module)
pub fn a_b_correction() -> @kernel.Thm {
  a_b_correction_c.get()
}

///|
/// a1_case1
fn step_54() -> Unit raise {
  let t456 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t457 = (@term_syntax.parse_term("(real_of_num(0) <= (a1 : Real)) == true && a1 <= pi → interval_arith(a1, (real_of_num(0), pi))"), t456)
  a1_case1_c.set(th_rule((fn(x455 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x455.0, x455.1)
  })(t457)))
}

///|
let a1_case1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a1_case1")

///|
/// `a1_case1` (not in the signature of its module)
pub fn a1_case1() -> @kernel.Thm {
  a1_case1_c.get()
}

///|
/// a1_case2
fn step_55() -> Unit raise {
  let t459 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t460 = (@term_syntax.parse_term("(real_of_num(0) <= (a1 : Real)) == false && -pi <= a1 → interval_arith(a1, (-pi, real_of_num(0)))"), t459)
  a1_case2_c.set(th_rule((fn(x458 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x458.0, x458.1)
  })(t460)))
}

///|
let a1_case2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("a1_case2")

///|
/// `a1_case2` (not in the signature of its module)
pub fn a1_case2() -> @kernel.Thm {
  a1_case2_c.get()
}

///|
/// b1_interval_0_pi_1
fn step_56() -> Unit raise {
  let t462 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t463 = (@term_syntax.parse_term("(real_of_num(0) <= (b1 : Real)) == true && b1 <= pi → interval_arith(b1, (real_of_num(0), pi))"), t462)
  b1_interval_0_pi_1_c.set(case_rule((fn(x461 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x461.0, x461.1)
  })(t463)))
}

///|
let b1_interval_0_pi_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b1_interval_0_pi_1")

///|
/// `b1_interval_0_pi_1` (not in the signature of its module)
pub fn b1_interval_0_pi_1() -> @kernel.Thm {
  b1_interval_0_pi_1_c.get()
}

///|
/// b1_interval_0_pi_2
fn step_57() -> Unit raise {
  let t465 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t466 = (@term_syntax.parse_term("(b1 : Real) <= pi && (real_of_num(0) <= (a1 : Real)) == false && (b2 : Real) == -b1 && (a1 <= b2) == false → interval_arith(b1, (real_of_num(0), pi))"), t465)
  b1_interval_0_pi_2_c.set(case_rule((fn(x464 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x464.0, x464.1)
  })(t466)))
}

///|
let b1_interval_0_pi_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b1_interval_0_pi_2")

///|
/// `b1_interval_0_pi_2` (not in the signature of its module)
pub fn b1_interval_0_pi_2() -> @kernel.Thm {
  b1_interval_0_pi_2_c.get()
}

///|
/// b1_interval_pi_2pi
fn step_58() -> Unit raise {
  let t468 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t469 = (@term_syntax.parse_term("real_of_num(2) * pi <= (a1 : Real) + (b1 : Real) && a1 <= pi && b1 <= real_of_num(2) * pi → interval_arith(b1, (pi, real_of_num(2) * pi))"), t468)
  b1_interval_pi_2pi_c.set(case_rule((fn(x467 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x467.0, x467.1)
  })(t469)))
}

///|
let b1_interval_pi_2pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b1_interval_pi_2pi")

///|
/// `b1_interval_pi_2pi` (not in the signature of its module)
pub fn b1_interval_pi_2pi() -> @kernel.Thm {
  b1_interval_pi_2pi_c.get()
}

///|
/// b1_interval_neg_pi_0
fn step_59() -> Unit raise {
  let t471 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t472 = (@term_syntax.parse_term("((b1 : Real) <= real_of_num(0)) == true && ((a1 : Real) <= b1) == true && -pi <= a1 → interval_arith(b1, (-pi, real_of_num(0)))"), t471)
  b1_interval_neg_pi_0_c.set(case_rule((fn(x470 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x470.0, x470.1)
  })(t472)))
}

///|
let b1_interval_neg_pi_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b1_interval_neg_pi_0")

///|
/// `b1_interval_neg_pi_0` (not in the signature of its module)
pub fn b1_interval_neg_pi_0() -> @kernel.Thm {
  b1_interval_neg_pi_0_c.get()
}

///|
/// `eval_high_0_pi`
pub fn eval_high_0_pi(x473 : Int64, x474 : @kernel.Thm, x475 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x473
  let x_0_pi = x474
  let x_tm = x475
  let pi2_th = @lib.array_get(@atn_eval.pi2_approx_array(), @lib.int64_to_int(pp))
  let (flag, ge_pi2) = @arith_float.float_prove_ge_interval(x_tm)(pi2_th)
  if !flag {
    @cos_bounds_eval.float_cos_high_raw(pp)(x_tm)
  } else {
    let pi_th = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
    let bounds = @kernel.rand(@kernel.concl(pi_th))
    let (ltm, hi_tm) = @kernel.dest_comb(bounds)
    let lo_tm = @kernel.rand(ltm)
    let hi_sub_x = @arith_float.float_sub_hi_v1(pp)(hi_tm)(x_tm)
    let t_tm = @kernel.rand(@kernel.concl(hi_sub_x))
    let (flag_1, t_le_pi) = @arith_float.float_prove_le_interval(t_tm)(pi_th)
    if !flag_1 {
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_high_trivial())
    } else {
      let cos_t = @cos_bounds_eval.float_cos_low_raw(pp)(t_tm)
      let r_tm = @kernel.rand(@kernel.rator(@kernel.concl(cos_t)))
      let high_eq = @more_float.float_neg(r_tm)
      let high_tm = @kernel.rand(@kernel.rator(@kernel.concl(high_eq)))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (high_tm, @misc_vars.high_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (r_tm, @misc_vars.r_var_real()), (t_tm, @misc_vars.t_var_real())]), reduction_high_0_pi())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([high_eq, pi_th, x_0_pi, cos_t, t_le_pi, hi_sub_x]), th0)
    }
  }
}

///|
/// `eval_low_0_pi`
pub fn eval_low_0_pi(x476 : Int64, x477 : @kernel.Thm, x478 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x476
  let x_0_pi = x477
  let x_tm = x478
  let pi2_th = @lib.array_get(@atn_eval.pi2_approx_array(), @lib.int64_to_int(pp))
  let (flag, ge_pi2) = @arith_float.float_prove_ge_interval(x_tm)(pi2_th)
  if !flag {
    @cos_bounds_eval.float_cos_low_raw(pp)(x_tm)
  } else {
    let pi_th = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
    let bounds = @kernel.rand(@kernel.concl(pi_th))
    let (ltm, hi_tm) = @kernel.dest_comb(bounds)
    let lo_tm = @kernel.rand(ltm)
    let lo_sub_x = @arith_float.float_sub_lo_v1(pp)(lo_tm)(x_tm)
    let t_tm = @kernel.rand(@kernel.rator(@kernel.concl(lo_sub_x)))
    let t_ge0 = @arith_float.float_ge0_v1(t_tm)
    if ((fn(x481 : @kernel.Term) -> String raise {
      (fn(x480 : @kernel.Term) -> String raise {
        (fn(x479 : (String, @kernel.HolType)) -> String raise {
          x479.0
        })(@kernel.dest_const(x480))
      })(@kernel.rand(x481))
    })((fn(x482 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x482)
    })(t_ge0)) == "F") {
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_low_trivial())
    } else {
      let cos_t = @cos_bounds_eval.float_cos_high_raw(pp)(t_tm)
      let r_tm = @kernel.rand(@kernel.concl(cos_t))
      let low_eq = @more_float.float_neg(r_tm)
      let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_eq)))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (low_tm, @misc_vars.low_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (r_tm, @misc_vars.r_var_real()), (t_tm, @misc_vars.t_var_real())]), reduction_low_0_pi())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([low_eq, pi_th, x_0_pi, cos_t, t_ge0, lo_sub_x]), th0)
    }
  }
}

///|
/// `eval_high_neg_pi_0`
pub fn eval_high_neg_pi_0(x483 : Int64, x484 : @kernel.Thm, x485 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x483
  let x_neg_pi_0 = x484
  let x_tm = x485
  let y_neg_x = @more_float.float_neg(x_tm)
  let y_tm = @kernel.rand(@kernel.rator(@kernel.concl(y_neg_x)))
  let y_th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real())]), interval_neg_pi_0())
  let y_int_th = @misc_functions.my_prove_hyp(y_neg_x, @misc_functions.my_prove_hyp(x_neg_pi_0, y_th0))
  let cos_y = eval_high_0_pi(pp, y_int_th, y_tm)
  let high_tm = @kernel.rand(@kernel.concl(cos_y))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (high_tm, @misc_vars.high_var_real())]), reduction_high_neg())
  @misc_functions.my_prove_hyp(y_neg_x, @misc_functions.my_prove_hyp(cos_y, th0))
}

///|
/// `eval_low_neg_pi_0`
pub fn eval_low_neg_pi_0(x486 : Int64, x487 : @kernel.Thm, x488 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x486
  let x_neg_pi_0 = x487
  let x_tm = x488
  let y_neg_x = @more_float.float_neg(x_tm)
  let y_tm = @kernel.rand(@kernel.rator(@kernel.concl(y_neg_x)))
  let y_th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real())]), interval_neg_pi_0())
  let y_int_th = @misc_functions.my_prove_hyp(y_neg_x, @misc_functions.my_prove_hyp(x_neg_pi_0, y_th0))
  let cos_y = eval_low_0_pi(pp, y_int_th, y_tm)
  let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(cos_y)))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (low_tm, @misc_vars.low_var_real())]), reduction_low_neg())
  @misc_functions.my_prove_hyp(y_neg_x, @misc_functions.my_prove_hyp(cos_y, th0))
}

///|
/// `eval_high_pi_2pi`
pub fn eval_high_pi_2pi(x489 : Int64, x490 : @kernel.Thm, x491 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x489
  let x_pi_2pi = x490
  let x_tm = x491
  let (_, (pi32_lo, _)) = @lib.array_get(pi32_array(), @lib.int64_to_int(pp))
  let (flag, le_pi32) = @arith_float.float_prove_le(x_tm, pi32_lo)
  if flag {
    let pi_th = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
    let bounds = @kernel.rand(@kernel.concl(pi_th))
    let (ltm, hi_tm) = @kernel.dest_comb(bounds)
    let lo_tm = @kernel.rand(ltm)
    let x_sub_lo = @arith_float.float_sub_hi_v1(pp)(x_tm)(lo_tm)
    let t_tm = @kernel.rand(@kernel.concl(x_sub_lo))
    let (flag_1, t_le_pi) = @arith_float.float_prove_le_interval(t_tm)(pi_th)
    if !flag_1 {
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_high_trivial())
    } else {
      let cos_t = @cos_bounds_eval.float_cos_low_raw(pp)(t_tm)
      let r_tm = @kernel.rand(@kernel.rator(@kernel.concl(cos_t)))
      let high_eq = @more_float.float_neg(r_tm)
      let high_tm = @kernel.rand(@kernel.rator(@kernel.concl(high_eq)))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (high_tm, @misc_vars.high_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (r_tm, @misc_vars.r_var_real()), (t_tm, @misc_vars.t_var_real())]), reduction_high_pi_2pi_2())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([high_eq, pi_th, x_pi_2pi, cos_t, t_le_pi, x_sub_lo]), th0)
    }
  } else {
    let (two_pi, _, (lo_tm_1, hi_tm_1)) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
    let lo_sub_x = @arith_float.float_sub_lo_v1(pp)(lo_tm_1)(x_tm)
    let t_tm_1 = @kernel.rand(@kernel.rator(@kernel.concl(lo_sub_x)))
    let t_ge0 = @arith_float.float_ge0_v1(t_tm_1)
    if ((fn(x494 : @kernel.Term) -> String raise {
      (fn(x493 : @kernel.Term) -> String raise {
        (fn(x492 : (String, @kernel.HolType)) -> String raise {
          x492.0
        })(@kernel.dest_const(x493))
      })(@kernel.rand(x494))
    })((fn(x495 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x495)
    })(t_ge0)) == "F") {
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_high_trivial())
    } else {
      let cos_t_1 = @cos_bounds_eval.float_cos_high_raw(pp)(t_tm_1)
      let r_tm_1 = @kernel.rand(@kernel.concl(cos_t_1))
      let th0_1 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm_1, @misc_vars.lo_var_real()), (hi_tm_1, @misc_vars.hi_var_real()), (r_tm_1, @misc_vars.r_var_real()), (t_tm_1, @misc_vars.t_var_real())]), reduction_high_pi_2pi_1())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([t_ge0, x_pi_2pi, two_pi, lo_sub_x, cos_t_1]), th0_1)
    }
  }
}

///|
/// `eval_low_pi_2pi`
pub fn eval_low_pi_2pi(x496 : Int64, x497 : @kernel.Thm, x498 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x496
  let x_pi_2pi = x497
  let x_tm = x498
  let (_, (pi32_lo, _)) = @lib.array_get(pi32_array(), @lib.int64_to_int(pp))
  let (flag, le_pi32) = @arith_float.float_prove_le(x_tm, pi32_lo)
  if flag {
    let pi_th = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
    let bounds = @kernel.rand(@kernel.concl(pi_th))
    let (ltm, hi_tm) = @kernel.dest_comb(bounds)
    let lo_tm = @kernel.rand(ltm)
    let x_sub_hi = @arith_float.float_sub_lo_v1(pp)(x_tm)(hi_tm)
    let t_tm = @kernel.rand(@kernel.rator(@kernel.concl(x_sub_hi)))
    let t_ge0 = @arith_float.float_ge0_v1(t_tm)
    if ((fn(x501 : @kernel.Term) -> String raise {
      (fn(x500 : @kernel.Term) -> String raise {
        (fn(x499 : (String, @kernel.HolType)) -> String raise {
          x499.0
        })(@kernel.dest_const(x500))
      })(@kernel.rand(x501))
    })((fn(x502 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x502)
    })(t_ge0)) == "F") {
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_low_trivial())
    } else {
      let cos_t = @cos_bounds_eval.float_cos_high_raw(pp)(t_tm)
      let r_tm = @kernel.rand(@kernel.concl(cos_t))
      let low_eq = @more_float.float_neg(r_tm)
      let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_eq)))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (low_tm, @misc_vars.low_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (r_tm, @misc_vars.r_var_real()), (t_tm, @misc_vars.t_var_real())]), reduction_low_pi_2pi_2())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([low_eq, pi_th, x_pi_2pi, cos_t, t_ge0, x_sub_hi]), th0)
    }
  } else {
    let (two_pi, _, (lo_tm_1, hi_tm_1)) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
    let pi_th_1 = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
    let hi_sub_x = @arith_float.float_sub_hi_v1(pp)(hi_tm_1)(x_tm)
    let t_tm_1 = @kernel.rand(@kernel.concl(hi_sub_x))
    let (flag_1, t_le_pi) = @arith_float.float_prove_le_interval(t_tm_1)(pi_th_1)
    if !flag_1 {
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_low_trivial())
    } else {
      let cos_t_1 = @cos_bounds_eval.float_cos_low_raw(pp)(t_tm_1)
      let r_tm_1 = @kernel.rand(@kernel.rator(@kernel.concl(cos_t_1)))
      let th0_1 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm_1, @misc_vars.lo_var_real()), (hi_tm_1, @misc_vars.hi_var_real()), (r_tm_1, @misc_vars.r_var_real()), (t_tm_1, @misc_vars.t_var_real())]), reduction_low_pi_2pi_1())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([t_le_pi, x_pi_2pi, two_pi, hi_sub_x, cos_t_1]), th0_1)
    }
  }
}

///|
/// `exception Correction_failed`
pub(all) suberror Correction_failed {
  Correction_failed
}

///|
/// `get_i`
pub fn get_i(x503 : @kernel.Term) -> Int64 raise {
  let f_tm = x503
  let x = @more_float.float_of_float_tm(f_tm)
  let k0 = (-((Double::to_int64((x / f_2_pi())))))
  let y = (x + (Int64::to_double(k0) * f_2_pi()))
  if (@lib.compare(y, @lib.float_neg(f_pi())) < 0) {
    (k0 + 1L)
  } else {
    if (@lib.compare(y, f_pi()) > 0) {
      (k0 - 1L)
    } else {
      k0
    }
  }
}

///|
/// `reduction_zero`
pub fn reduction_zero(x504 : @kernel.Term, x505 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Thm)) raise {
  let a_tm = x504
  let b_tm = x505
  let th0 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), reduction_zero_th())
  (a_tm, b_tm, th0)
}

///|
/// `reduction_neg`
pub fn reduction_neg(x506 : Int64, x507 : Int64, x508 : @kernel.Term, x509 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Thm)) raise {
  let pp = x506
  let i = x507
  let a_tm = x508
  let b_tm = x509
  let (i_eq_th, i_num_tm) = @more_float.float_eq_th_of_num(@num.num_of_int64((-(i))))
  let z_tm = @kernel.rand(@kernel.concl(i_eq_th))
  let (two_pi_th, _, (lo_tm, hi_tm)) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let lo_ge0_th = @lib.array_get(two_pi_low(), @lib.int64_to_int(pp))
  let z_hi_th = @arith_float.float_mul_hi_v1(pp)(z_tm)(hi_tm)
  let z_lo_th = @arith_float.float_mul_lo_v1(pp)(z_tm)(lo_tm)
  let m_tm = @kernel.rand(@kernel.concl(z_hi_th))
  let n_tm = @kernel.rand(@kernel.rator(@kernel.concl(z_lo_th)))
  let a_sub_m_th = @arith_float.float_sub_lo_v1(pp)(a_tm)(m_tm)
  let b_sub_n_th = @arith_float.float_sub_hi_v1(pp)(b_tm)(n_tm)
  let a1_tm = @kernel.rand(@kernel.rator(@kernel.concl(a_sub_m_th)))
  let b1_tm = @kernel.rand(@kernel.concl(b_sub_n_th))
  let th0 = @kernel.inst_rule(@list.List([(z_tm, @misc_vars.z_var_real()), (i_num_tm, @misc_vars.i_var_num()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (a1_tm, @misc_vars.a1_var_real()), (b_tm, @misc_vars.b_var_real()), (b1_tm, @misc_vars.b1_var_real()), (m_tm, @misc_vars.m_var_real()), (n_tm, @misc_vars.n_var_real())]), reduction_neg_th())
  let th1 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([i_eq_th, two_pi_th, lo_ge0_th, z_hi_th, z_lo_th, a_sub_m_th, b_sub_n_th]), th0)
  (a1_tm, b1_tm, th1)
}

///|
/// `reduction_pos`
pub fn reduction_pos(x510 : Int64, x511 : Int64, x512 : @kernel.Term, x513 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Thm)) raise {
  let pp = x510
  let i = x511
  let a_tm = x512
  let b_tm = x513
  let (i_eq_th, i_num_tm) = @more_float.float_eq_th_of_num(@num.num_of_int64(i))
  let z_tm = @kernel.rand(@kernel.concl(i_eq_th))
  let (two_pi_th, _, (lo_tm, hi_tm)) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let lo_ge0_th = @lib.array_get(two_pi_low(), @lib.int64_to_int(pp))
  let z_lo_th = @arith_float.float_mul_lo_v1(pp)(z_tm)(lo_tm)
  let z_hi_th = @arith_float.float_mul_hi_v1(pp)(z_tm)(hi_tm)
  let m_tm = @kernel.rand(@kernel.rator(@kernel.concl(z_lo_th)))
  let n_tm = @kernel.rand(@kernel.concl(z_hi_th))
  let a_add_m_th = @arith_float.float_add_lo_v1(pp)(a_tm)(m_tm)
  let b_add_n_th = @arith_float.float_add_hi_v1(pp)(b_tm)(n_tm)
  let a1_tm = @kernel.rand(@kernel.rator(@kernel.concl(a_add_m_th)))
  let b1_tm = @kernel.rand(@kernel.concl(b_add_n_th))
  let th0 = @kernel.inst_rule(@list.List([(z_tm, @misc_vars.z_var_real()), (i_num_tm, @misc_vars.i_var_num()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (a1_tm, @misc_vars.a1_var_real()), (b_tm, @misc_vars.b_var_real()), (b1_tm, @misc_vars.b1_var_real()), (m_tm, @misc_vars.m_var_real()), (n_tm, @misc_vars.n_var_real())]), reduction_pos_th())
  let th1 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([i_eq_th, two_pi_th, lo_ge0_th, z_hi_th, z_lo_th, a_add_m_th, b_add_n_th]), th0)
  (a1_tm, b1_tm, th1)
}

///|
/// `correct_neg_pi`
pub fn correct_neg_pi(x514 : Int64, x515 : @kernel.Thm, x516 : @kernel.Term, x517 : @kernel.Term, x518 : @kernel.Term, x519 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Thm)) raise {
  let pp = x514
  let red_th = x515
  let a_tm = x516
  let b_tm = x517
  let a1_tm = x518
  let b1_tm = x519
  let (two_pi_th, _, (lo_tm, hi_tm)) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let a1_add_lo_th = @arith_float.float_add_lo_v1(pp)(a1_tm)(lo_tm)
  let b1_add_hi_th = @arith_float.float_add_hi_v1(pp)(b1_tm)(hi_tm)
  let a2_tm = @kernel.rand(@kernel.rator(@kernel.concl(a1_add_lo_th)))
  let b2_tm = @kernel.rand(@kernel.concl(b1_add_hi_th))
  let th0 = @kernel.inst_rule(@list.List([(a1_tm, @misc_vars.a1_var_real()), (b1_tm, @misc_vars.b1_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (a2_tm, @misc_vars.a2_var_real()), (b2_tm, @misc_vars.b2_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), a_neg_pi_correction())
  let th1 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th, two_pi_th, a1_add_lo_th, b1_add_hi_th]), th0)
  (a2_tm, b2_tm, th1)
}

///|
/// `correct_pi`
pub fn correct_pi(x520 : Int64, x521 : @kernel.Term, x522 : @kernel.Thm) -> ((@list.List[@kernel.Thm], @kernel.Term, @kernel.Thm, @kernel.Thm)) raise {
  let pp = x520
  let a1_tm = x521
  let neg_pi_le_a1_th = x522
  let pi_th = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
  let (flag, le_th) = @arith_float.float_prove_le_interval(a1_tm)(pi_th)
  if flag {
    (@list.List([]), a1_tm, neg_pi_le_a1_th, le_th)
  } else {
    let bounds = @kernel.rand(@kernel.concl(pi_th))
    let (ltm, hi_tm) = @kernel.dest_comb(bounds)
    let lo_tm = @kernel.rand(ltm)
    let inst : (@kernel.Thm) -> @kernel.Thm raise = (x523 : @kernel.Thm) => @kernel.inst_rule(@list.List([(lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a1_tm, @misc_vars.a1_var_real())]), x523)
    let prove_hyp : (@kernel.Thm) -> @kernel.Thm raise = fn(x526 : @kernel.Thm) -> @kernel.Thm raise {
      ((x524 : @kernel.Thm) => @misc_functions.my_prove_hyp(pi_th, x524))(((x525 : @kernel.Thm) => @misc_functions.my_prove_hyp(le_th, x525))(x526))
    }
    let th1 = prove_hyp(inst(a_pi_correction1()))
    let th2 = prove_hyp(inst(a_pi_correction2()))
    (@list.List([th1]), lo_tm, @lib.array_get(neg_pi_le_pi_lo_array(), @lib.int64_to_int(pp)), th2)
  }
}

///|
/// `correct_ab_sum`
pub fn correct_ab_sum(x527 : Int64, x528 : @kernel.Term, x529 : @kernel.Term) -> ((Int64, @list.List[@kernel.Thm], @kernel.Term, @kernel.Thm)) raise {
  let pp = x527
  let a1_tm = x528
  let b1_tm = x529
  let (two_pi_th, sub_th, (lo_tm, hi_tm)) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let a1_add_b1_hi = @arith_float.float_add_hi_v1(pp)(a1_tm)(b1_tm)
  let n_tm = @kernel.rand(@kernel.concl(a1_add_b1_hi))
  let (flag, n_le_th) = @arith_float.float_prove_le(n_tm, lo_tm)
  if flag {
    let th0 = @kernel.inst_rule(@list.List([(lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (n_tm, @misc_vars.n_var_real()), (a1_tm, @misc_vars.a1_var_real()), (b1_tm, @misc_vars.b1_var_real())]), ab_sum2_correction())
    let th1 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([two_pi_th, a1_add_b1_hi, n_le_th]), th0)
    ((-1L), @list.List([]), b1_tm, th1)
  } else {
    let a1_add_b1_lo = @arith_float.float_add_lo_v1(pp)(a1_tm)(b1_tm)
    let m_tm = @kernel.rand(@kernel.rator(@kernel.concl(a1_add_b1_lo)))
    let (flag_1, m_ge_th) = @arith_float.float_prove_le(hi_tm, m_tm)
    if flag_1 {
      let th0_1 = @kernel.inst_rule(@list.List([(lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (m_tm, @misc_vars.m_var_real()), (a1_tm, @misc_vars.a1_var_real()), (b1_tm, @misc_vars.b1_var_real())]), ab_sum4_correction())
      let th1_1 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([two_pi_th, a1_add_b1_lo, m_ge_th]), th0_1)
      (1L, @list.List([]), b1_tm, th1_1)
    } else {
      let t_tm = @kernel.rand(@kernel.concl(sub_th))
      let n_sub_m = @arith_float.float_sub_hi_v1(pp)(n_tm)(m_tm)
      let r_tm = @kernel.rand(@kernel.concl(n_sub_m))
      let r_add_t = @arith_float.float_add_hi_v1(pp)(r_tm)(t_tm)
      let z_tm = @kernel.rand(@kernel.concl(r_add_t))
      let b1_add_z = @arith_float.float_add_hi_v1(pp)(b1_tm)(z_tm)
      let b2_tm = @kernel.rand(@kernel.concl(b1_add_z))
      let th0_2 = @kernel.inst_rule(@list.List([(lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (n_tm, @misc_vars.n_var_real()), (m_tm, @misc_vars.m_var_real()), (a1_tm, @misc_vars.a1_var_real()), (b1_tm, @misc_vars.b1_var_real()), (t_tm, @misc_vars.t_var_real()), (r_tm, @misc_vars.r_var_real()), (z_tm, @misc_vars.z_var_real()), (b2_tm, @misc_vars.b2_var_real())]), ab_sum3_correction())
      let th1_2 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([two_pi_th, a1_add_b1_hi, a1_add_b1_lo, sub_th, n_sub_m, r_add_t, b1_add_z, n_le_th]), th0_2)
      let (b1_le_b2, ge_2pi) = @misc_functions.pair_of_list(@bool.conjuncts_rule(th1_2))
      (1L, @list.List([b1_le_b2]), b2_tm, ge_2pi)
    }
  }
}

///|
/// correct_ab
fn step_60() -> Unit raise {
  let le_refl = @bool.spec_all(@realax.real_le_refl())
  correct_ab_c.set(fn(x530 : @kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise {
    let red_th = x530
    fn(x531 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise) raise) raise {
      let a_tm = x531
      fn(x532 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise) raise {
        let b_tm = x532
        fn(x533 : @kernel.Term) -> ((@kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
          let a1_tm = x533
          fn(x534 : @kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let b1_tm = x534
            fn(x535 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              let a1_le0 = x535
              fn(x536 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
                let b1_le0 = x536
                if (@list.List::is_empty(a1_le0) && @list.List::is_empty(b1_le0)) {
                  red_th
                } else {
                  let a2_le_a1 = match a1_le0 {
                    More(le_th, tail=_) => le_th
                    Empty => @kernel.inst_rule(@list.List([(a1_tm, @misc_vars.x_var_real())]), le_refl)
                  }
                  let b1_le_b2 = match b1_le0 {
                    More(le_th_1, tail=_) => le_th_1
                    Empty => @kernel.inst_rule(@list.List([(b1_tm, @misc_vars.x_var_real())]), le_refl)
                  }
                  let (a2_tm, a1_tm_1) = @basics.dest_binary("real_le", @kernel.concl(a2_le_a1))
                  let (b1_tm_1, b2_tm) = @basics.dest_binary("real_le", @kernel.concl(b1_le_b2))
                  let th0 = @kernel.inst_rule(@list.List([(a1_tm_1, @misc_vars.a1_var_real()), (b1_tm_1, @misc_vars.b1_var_real()), (a2_tm, @misc_vars.a2_var_real()), (b2_tm, @misc_vars.b2_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), a_b_correction())
                  @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th, a2_le_a1, b1_le_b2]), th0)
                }
              }
            }
          }
        }
      }
    }
  })
}

///|
let correct_ab_c : @lib.Cell[(@kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise] = @lib.Cell::new("correct_ab")

///|
/// `correct_ab`
pub fn correct_ab(x : @kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise {
  (correct_ab_c.get())(x)
}

///|
/// `float_interval_cos`
pub fn float_interval_cos(x537 : Int64, x538 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x537
  let x_th = x538
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let (ltm, b_tm) = @kernel.dest_comb(bounds)
  let a_tm = @kernel.rand(ltm)
  try {
    let i = get_i(a_tm)
    let (a1_tm, b1_tm, red_th) = if (i == 0L) {
      reduction_zero(a_tm, b_tm)
    } else {
      if (i < 0L) {
        reduction_neg(pp, i, a_tm, b_tm)
      } else {
        reduction_pos(pp, i, a_tm, b_tm)
      }
    }
    let neg_pi_th = @lib.array_get(neg_pi_array(), @lib.int64_to_int(pp))
    let (flag, le_th) = @arith_float.float_prove_ge_interval(a1_tm)(neg_pi_th)
    let (a1_tm_1, b1_tm_1, red_th_1, neg_pi_le_a1_th) = if flag {
      (a1_tm, b1_tm, red_th, le_th)
    } else {
      let (a1_tm_p, b1_tm_p, red_th_p) = correct_neg_pi(pp, red_th, a_tm, b_tm, a1_tm, b1_tm)
      let (flag_1, le_th_1) = @arith_float.float_prove_ge_interval(a1_tm_p)(neg_pi_th)
      let _ = if !flag_1 {
        raise Correction_failed::Correction_failed
      } else {
        ()
      }
      (a1_tm_p, b1_tm_p, red_th_p, le_th_1)
    }
    let (a1_le0, a1_tm_2, neg_pi_le_a1_th_1, a1_le_pi_th) = correct_pi(pp, a1_tm_1, neg_pi_le_a1_th)
    let a1_0_th = @arith_float.float_ge0_v1(a1_tm_2)
    let inst : (@kernel.Thm) -> @kernel.Thm raise = fn(x541 : @kernel.Thm) -> @kernel.Thm raise {
      ((x539 : @kernel.Thm) => @misc_functions.my_prove_hyp(a1_0_th, x539))(((x540 : @kernel.Thm) => @kernel.inst_rule(@list.List([(a1_tm_2, @misc_vars.a1_var_real())]), x540))(x541))
    }
    let (a1_case, a1_case_th) = if ((fn(x544 : @kernel.Term) -> String raise {
      (fn(x543 : @kernel.Term) -> String raise {
        (fn(x542 : (String, @kernel.HolType)) -> String raise {
          x542.0
        })(@kernel.dest_const(x543))
      })(@kernel.rand(x544))
    })((fn(x545 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x545)
    })(a1_0_th)) == "T") {
      (1L, @misc_functions.my_prove_hyp(a1_le_pi_th, inst(a1_case1())))
    } else {
      ((-1L), @misc_functions.my_prove_hyp(neg_pi_le_a1_th_1, inst(a1_case2())))
    }
    if (a1_case > 0L) {
      let (ab_sum_case, b1_le0, b1_tm_2, ab_sum_th) = correct_ab_sum(pp, a1_tm_2, b1_tm_1)
      let red_th_2 = correct_ab(red_th_1)(a_tm)(b_tm)(a1_tm_2)(b1_tm_2)(a1_le0)(b1_le0)
      let inst_tms = @list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (a1_tm_2, @misc_vars.a1_var_real()), (b1_tm_2, @misc_vars.b1_var_real())])
      let t546 = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
      let (flag_b_pi, b_le_pi) = @arith_float.float_prove_le_interval(b1_tm_2)(t546)
      let (two_pi_th, _, _) = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
      let (flag_b_2pi, b_le_2pi) = @arith_float.float_prove_le_interval(b1_tm_2)(two_pi_th)
      if flag_b_pi {
        let b1_ge0 = @arith_float.float_ge0_v1(b1_tm_2)
        let th0 = @kernel.inst_rule(@list.List([(b1_tm_2, @misc_vars.b1_var_real())]), b1_interval_0_pi_1())
        let b1_int = @misc_functions.my_prove_hyp(b1_ge0, @misc_functions.my_prove_hyp(b_le_pi, th0))
        let cos_b1 = eval_low_0_pi(pp, b1_int, b1_tm_2)
        let cos_a1 = eval_high_0_pi(pp, a1_case_th, a1_tm_2)
        let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(cos_b1)))
        let high_tm = @kernel.rand(@kernel.concl(cos_a1))
        let th0_1 = @kernel.inst_rule((@list.List([(low_tm, @misc_vars.low_var_real()), (high_tm, @misc_vars.high_var_real())])).concat(inst_tms), cos_case0())
        @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th_2, a1_case_th, b_le_pi, x_th, cos_b1, cos_a1]), th0_1)
      } else {
        if (ab_sum_case < 0L) {
          let cos_a1_1 = eval_high_0_pi(pp, a1_case_th, a1_tm_2)
          let high_tm_1 = @kernel.rand(@kernel.concl(cos_a1_1))
          let th0_2 = @kernel.inst_rule((@list.List([(high_tm_1, @misc_vars.high_var_real())])).concat(inst_tms), cos_case2())
          @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th_2, a1_case_th, ab_sum_th, x_th, cos_a1_1]), th0_2)
        } else {
          if ((ab_sum_case > 0L) && flag_b_2pi) {
            let th0_3 = @kernel.inst_rule(@list.List([(b1_tm_2, @misc_vars.b1_var_real()), (a1_tm_2, @misc_vars.a1_var_real())]), b1_interval_pi_2pi())
            let b1_int_1 = @misc_functions.my_prove_hyp(ab_sum_th, @misc_functions.my_prove_hyp(a1_le_pi_th, @misc_functions.my_prove_hyp(b_le_2pi, th0_3)))
            let cos_b1_1 = eval_high_pi_2pi(pp, b1_int_1, b1_tm_2)
            let high_tm_2 = @kernel.rand(@kernel.concl(cos_b1_1))
            let th0_4 = @kernel.inst_rule((@list.List([(high_tm_2, @misc_vars.high_var_real())])).concat(inst_tms), cos_case3())
            @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th_2, a1_case_th, b_le_2pi, ab_sum_th, x_th, cos_b1_1]), th0_4)
          } else {
            @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_case_neg1())
          }
        }
      }
    } else {
      let inst_tms_1 = @list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (a1_tm_2, @misc_vars.a1_var_real()), (b1_tm_1, @misc_vars.b1_var_real())])
      let b1_0 = @arith_float.float_le0_v1(b1_tm_1)
      if ((fn(x549 : @kernel.Term) -> String raise {
        (fn(x548 : @kernel.Term) -> String raise {
          (fn(x547 : (String, @kernel.HolType)) -> String raise {
            x547.0
          })(@kernel.dest_const(x548))
        })(@kernel.rand(x549))
      })((fn(x550 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x550)
      })(b1_0)) == "T") {
        let th0_5 = @kernel.inst_rule(@list.List([(b1_tm_1, @misc_vars.b1_var_real()), (a1_tm_2, @misc_vars.a1_var_real())]), b1_interval_neg_pi_0())
        let a1_le_b1 = @arith_float.float_le_v1(a1_tm_2)(b1_tm_1)
        let b1_int_2 = @misc_functions.my_prove_hyp(a1_le_b1, @misc_functions.my_prove_hyp(b1_0, @misc_functions.my_prove_hyp(neg_pi_le_a1_th_1, th0_5)))
        let cos_a1_2 = eval_low_neg_pi_0(pp, a1_case_th, a1_tm_2)
        let cos_b1_2 = eval_high_neg_pi_0(pp, b1_int_2, b1_tm_1)
        let low_tm_1 = @kernel.rand(@kernel.rator(@kernel.concl(cos_a1_2)))
        let high_tm_3 = @kernel.rand(@kernel.concl(cos_b1_2))
        let th0_6 = @kernel.inst_rule((@list.List([(low_tm_1, @misc_vars.low_var_real()), (high_tm_3, @misc_vars.high_var_real())])).concat(inst_tms_1), cos_case4())
        @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th_1, a1_case_th, b1_0, x_th, cos_a1_2, cos_b1_2]), th0_6)
      } else {
        let neg_b_eq = @more_float.float_neg(b1_tm_1)
        let b2_tm = @kernel.rand(@kernel.rator(@kernel.concl(neg_b_eq)))
        let ab_cmp = @arith_float.float_le_v1(a1_tm_2)(b2_tm)
        if ((fn(x553 : @kernel.Term) -> String raise {
          (fn(x552 : @kernel.Term) -> String raise {
            (fn(x551 : (String, @kernel.HolType)) -> String raise {
              x551.0
            })(@kernel.dest_const(x552))
          })(@kernel.rand(x553))
        })((fn(x554 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x554)
        })(ab_cmp)) == "T") {
          let cos_a1_3 = eval_low_neg_pi_0(pp, a1_case_th, a1_tm_2)
          let low_tm_2 = @kernel.rand(@kernel.rator(@kernel.concl(cos_a1_3)))
          let th0_7 = @kernel.inst_rule((@list.List([(b2_tm, @misc_vars.b2_var_real()), (low_tm_2, @misc_vars.low_var_real())])).concat(inst_tms_1), cos_case6())
          @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th_1, a1_case_th, neg_b_eq, ab_cmp, x_th, cos_a1_3]), th0_7)
        } else {
          let t555 = @lib.array_get(@atn_eval.pi_approx_array(), @lib.int64_to_int(pp))
          let (flag_b_pi_1, b_le_pi_1) = @arith_float.float_prove_le_interval(b1_tm_1)(t555)
          if flag_b_pi_1 {
            let th0_8 = @kernel.inst_rule(@list.List([(b1_tm_1, @misc_vars.b1_var_real()), (a1_tm_2, @misc_vars.a1_var_real()), (b2_tm, @misc_vars.b2_var_real())]), b1_interval_0_pi_2())
            let b1_int_3 = @lib.itlist(@misc_functions.my_prove_hyp, @list.List([b_le_pi_1, a1_0_th, neg_b_eq, ab_cmp]), th0_8)
            let cos_b1_3 = eval_low_0_pi(pp, b1_int_3, b1_tm_1)
            let low_tm_3 = @kernel.rand(@kernel.rator(@kernel.concl(cos_b1_3)))
            let th0_9 = @kernel.inst_rule((@list.List([(b2_tm, @misc_vars.b2_var_real()), (low_tm_3, @misc_vars.low_var_real())])).concat(inst_tms_1), cos_case7())
            @lib.itlist(@misc_functions.my_prove_hyp, @list.List([red_th_1, a1_case_th, neg_b_eq, ab_cmp, b_le_pi_1, x_th, cos_b1_3]), th0_9)
          } else {
            @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_case_neg1())
          }
        }
      }
    }
  } catch {
    Correction_failed::Correction_failed => {
      let t556 = @printer.string_of_term(b_tm)
      let _ = @lib.warn(true, (((("float_interval_cos: reduction failed (" + @printer.string_of_term(a_tm)) + ", ") + t556) + ")"))
      @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_case_neg1())
    }
    e => raise e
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
}
