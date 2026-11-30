// Translated from upstream Formal_ineqs/trig/sin_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/sin_eval.hl:35
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// th_rule
fn step_2() -> Unit raise {
  let t1 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  th_rule_c.set(fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1(x2))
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
/// cos_pi2_eq_sin
fn step_3() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([@transcendentals.sin_cos(), @calc_rat.real_arith(@term_syntax.parse_term("pi / real_of_num(2) - (x : Real) == -(x - pi / real_of_num(2))")), @transcendentals.cos_neg()]))
  cos_pi2_eq_sin_c.set(@tactics.prove(@term_syntax.parse_term("cos((x : Real) - pi / real_of_num(2)) == sin(x)"), t3))
}

///|
let cos_pi2_eq_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_pi2_eq_sin")

///|
/// `cos_pi2_eq_sin` (not in the signature of its module)
pub fn cos_pi2_eq_sin() -> @kernel.Thm {
  cos_pi2_eq_sin_c.get()
}

///|
/// sin_reduce_th
fn step_4() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([cos_pi2_eq_sin()]))
  let t6 = (@term_syntax.parse_term("interval_arith(cos((x : Real) - pi / real_of_num(2)), ((low : Real), (high : Real))) → interval_arith(sin(x), (low, high))"), t5)
  sin_reduce_th_c.set(th_rule((fn(x4 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4.0, x4.1)
  })(t6)))
}

///|
let sin_reduce_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_reduce_th")

///|
/// `sin_reduce_th` (not in the signature of its module)
pub fn sin_reduce_th() -> @kernel.Thm {
  sin_reduce_th_c.get()
}

///|
/// translate_interval_const
fn step_5() -> Unit raise {
  let t8 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t9 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && interval_arith((c : Real), ((lo : Real), (hi : Real))) && (a1 : Real) <= a - hi && b - lo <= (b1 : Real) → interval_arith(x - c, (a1, b1))"), t8)
  translate_interval_const_c.set(th_rule((fn(x7 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x7.0, x7.1)
  })(t9)))
}

///|
let translate_interval_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("translate_interval_const")

///|
/// `translate_interval_const` (not in the signature of its module)
pub fn translate_interval_const() -> @kernel.Thm {
  translate_interval_const_c.get()
}

///|
/// translate_pi2
fn step_6() -> Unit raise {
  let c_tm = @term_syntax.parse_term("pi / real_of_num(2)")
  translate_pi2_c.set(fn(x10 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let pp = x10
    fn(x11 : @kernel.Thm) -> @kernel.Thm raise {
      let x_th = x11
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, b_tm) = @kernel.dest_comb(bounds)
      let a_tm = @kernel.rand(ltm)
      let pi2_th = @lib.array_get(@atn_eval.pi2_approx_array(), @lib.int64_to_int(pp))
      let bounds_1 = @kernel.rand(@kernel.concl(pi2_th))
      let (ltm_1, hi_tm) = @kernel.dest_comb(bounds_1)
      let lo_tm = @kernel.rand(ltm_1)
      let a_sub_hi = @arith_float.float_sub_lo_v1(pp)(a_tm)(hi_tm)
      let b_sub_lo = @arith_float.float_sub_hi_v1(pp)(b_tm)(lo_tm)
      let a1_tm = @kernel.rand(@kernel.rator(@kernel.concl(a_sub_hi)))
      let b1_tm = @kernel.rand(@kernel.concl(b_sub_lo))
      let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (c_tm, @misc_vars.c_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (a1_tm, @misc_vars.a1_var_real()), (b1_tm, @misc_vars.b1_var_real())]), translate_interval_const())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([pi2_th, x_th, a_sub_hi, b_sub_lo]), th0)
    }
  })
}

///|
let translate_pi2_c : @lib.Cell[(Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("translate_pi2")

///|
/// `translate_pi2`
pub fn translate_pi2(x : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (translate_pi2_c.get())(x)
}

///|
/// `float_interval_sin`
pub fn float_interval_sin(x12 : Int64, x13 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x12
  let x_th = x13
  let (x_tm, _) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let x_pi2_th = translate_pi2(pp)(x_th)
  let cos_x_pi2 = @cos_eval.float_interval_cos(pp, x_pi2_th)
  let bounds = @kernel.rand(@kernel.concl(cos_x_pi2))
  let (ltm, high_tm) = @kernel.dest_comb(bounds)
  let low_tm = @kernel.rand(ltm)
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (low_tm, @misc_vars.low_var_real()), (high_tm, @misc_vars.high_var_real())]), sin_reduce_th())
  @misc_functions.my_prove_hyp(cos_x_pi2, th0)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
}
