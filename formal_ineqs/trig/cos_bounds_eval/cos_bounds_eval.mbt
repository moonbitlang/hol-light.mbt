// Translated from upstream Formal_ineqs/trig/cos_bounds_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/cos_bounds_eval.hl:35
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// th_rule
fn step_2() -> Unit raise {
  let t1 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  th_rule_c.set(fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t1(x2))
    })(@bool.spec_all(x3))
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
fn step_3() -> Unit raise {
  let t4 = @simp.pure_rewrite_rule(@list.List([@class.not_clauses(), @equal.gsym(@more_float.float1_eq()), @float_theory.float_neg()]))
  case_rule_c.set(fn(x5 : @kernel.Thm) -> @kernel.Thm raise {
    t4(th_rule(x5))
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
/// cos_high_trivial
fn step_4() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@transcendentals.cos_bounds()]))
  let t8 = (@term_syntax.parse_term("cos((x : Real)) <= real_of_num(1)"), t7)
  cos_high_trivial_c.set(case_rule((fn(x6 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x6.0, x6.1)
  })(t8)))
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
fn step_5() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([@transcendentals.cos_bounds()]))
  let t11 = (@term_syntax.parse_term("-real_of_num(1) <= cos((x : Real))"), t10)
  cos_low_trivial_c.set(case_rule((fn(x9 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x9.0, x9.1)
  })(t11)))
}

///|
let cos_low_trivial_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_low_trivial")

///|
/// `cos_low_trivial` (not in the signature of its module)
pub fn cos_low_trivial() -> @kernel.Thm {
  cos_low_trivial_c.get()
}

///|
/// bound_high_transformation
fn step_6() -> Unit raise {
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t25 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t24 = @simp.asm_rewrite_tac(@list.List([]))
  let t23 = @tactics.exists_tac(@term_syntax.parse_term("(m : Real) * (b : Real)"))
  let t22 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t21 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t20 = @tactics.match_mp_tac(@real.real_le_add2())
  let t19 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @tactics.exists_tac(@term_syntax.parse_term("(p1 : Real) - (x : Real) * (p2 : Real)"))
  let t16 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t15 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (n : Real)"))
  let t13 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t12), t13), t14), t15), t16), t17), t18), t19), t20), t21), t22), t23), t24), t25), t26)
  bound_high_transformation_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, ∀ p1 : Real, ∀ p2 : Real, ∀ a : Real, ∀ b : Real, ∀ m : Real, ∀ n : Real, ∀ r : Real, c <= p1 - x * p2 → interval_arith(p1, (real_of_num(0), a)) && interval_arith(b, (real_of_num(0), p2)) && interval_arith(m, (real_of_num(0), x)) && n <= m * b && a - n <= r → c <= r"), t27))
}

///|
let bound_high_transformation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_high_transformation")

///|
/// `bound_high_transformation` (not in the signature of its module)
pub fn bound_high_transformation() -> @kernel.Thm {
  bound_high_transformation_c.get()
}

///|
/// bound_low_transformation
fn step_7() -> Unit raise {
  let t42 = @simp.asm_rewrite_tac(@list.List([]))
  let t41 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t40 = @simp.asm_rewrite_tac(@list.List([]))
  let t39 = @tactics.exists_tac(@term_syntax.parse_term("(m : Real) * (b : Real)"))
  let t38 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t37 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t36 = @tactics.match_mp_tac(@real.real_le_add2())
  let t35 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t34 = @simp.asm_rewrite_tac(@list.List([]))
  let t33 = @tactics.exists_tac(@term_syntax.parse_term("(p1 : Real) - (x : Real) * (p2 : Real)"))
  let t32 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t31 = @simp.asm_rewrite_tac(@list.List([]))
  let t30 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (n : Real)"))
  let t29 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t28 = @tactics.repeat_tac(@tactics.strip_tac)
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t28), t29), t30), t31), t32), t33), t34), t35), t36), t37), t38), t39), t40), t41), t42)
  bound_low_transformation_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, ∀ p1 : Real, ∀ p2 : Real, ∀ a : Real, ∀ b : Real, ∀ m : Real, ∀ n : Real, ∀ r : Real, p1 - x * p2 <= c → interval_arith(a, (real_of_num(0), p1)) && interval_arith(p2, (real_of_num(0), b)) && interval_arith(x, (real_of_num(0), m)) && m * b <= n && r <= a - n → r <= c"), t43))
}

///|
let bound_low_transformation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_low_transformation")

///|
/// `bound_low_transformation` (not in the signature of its module)
pub fn bound_low_transformation() -> @kernel.Thm {
  bound_low_transformation_c.get()
}

///|
/// `mk_cos_bound_tables`
pub fn mk_cos_bound_tables(x44 : @kernel.Thm) -> ((Int64) -> ((Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise) raise) raise {
  let cos_bound_th = x44
  let t48 = @simp.rewrite_rule(@list.List([@poly.alt_sum_eq_poly_f_even(), @realax.real_div()]))
  let t46 = @simp.rewrite_rule(@list.List([@poly.poly_f_even(), @poly.poly_f_odd(), @equal.gsym(@realarith.real_pow_2()), @real.real_pow_pow()]))
  let cos_bound = (fn(x47 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.spec_all(t46(x47))
  })(t48(cos_bound_th))
  let t49 = @equal.depth_conv(@equal.first_conv(@list.List([@calc_num.num_suc_conv, @calc_num.num_add_conv, @calc_num.num_mult_conv])))
  let reduce_rule : (@kernel.Thm) -> @kernel.Thm raise = (x50 : @kernel.Thm) => @equal.conv_rule(t49, x50)
  let find_poly_f : (@kernel.Term) -> @list.List[@kernel.Term] raise = fn(x55 : @kernel.Term) -> @list.List[@kernel.Term] raise {
    (fn(x51 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
      @lib.rev(x51)
    })(((x54 : @kernel.Term) => @basics.find_terms(fn(x52 : @kernel.Term) -> Bool raise {
      let tm = x52
      try {
        let t53 = @term_syntax.parse_term("poly_f")
        (@kernel.rator(@kernel.rator(tm)) == t53)
      } catch {
        Failure(_) => false
        e => raise e
      }
    }, x54))(x55))
  }
  fn(x56 : Int64) -> ((Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise) raise {
    let pp = x56
    fn(x57 : Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise {
      let n = x57
      let n_tm = @nums.mk_small_numeral(n)
      let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), cos_bound)
      let th1 = @equal.conv_rule(@calc_num.num_reduce_conv, th0)
      let poly_tms0 = find_poly_f(@kernel.concl(th1))
      let t58 = @equal.redepth_conv(@calc_num.num_conv)
      let ns_th = @lib.map(fn(x61 : @kernel.Term) -> @kernel.Thm raise {
        (fn(x60 : @kernel.Term) -> @kernel.Thm raise {
          (fn(x59 : @kernel.Term) -> @kernel.Thm raise {
            t58(@kernel.rand(x59))
          })(@kernel.rand(x60))
        })(@kernel.rator(x61))
      }, poly_tms0)
      let th2 = @simp.rewrite_rule(ns_th.concat(@list.List([@more_list.table_suc(), @more_list.table_0(), @lists.append()])))(th1)
      let bound_th = reduce_rule(th2)
      let poly_tms = find_poly_f(@kernel.concl(bound_th))
      let cs_tms = @lib.map(fn(x62 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x62))
      }, poly_tms)
      let cs_lists = @lib.map(@poly_eval.mk_poly_coeffs(pp), cs_tms)
      (bound_th, @lib.zip(cs_tms, cs_lists))
    }
  }
}

///|
/// `x_pow_over_fact`
pub fn x_pow_over_fact(x63 : Double, x64 : Int64) -> Double raise {
  let x = x63
  let k = x64
  if (k <= 0L) {
    1.0
  } else {
    let t65 = x_pow_over_fact(x, (k - 1L))
    ((x / Int64::to_double(k)) * t65)
  }
}

///|
/// `n_of_p_cos`
pub fn n_of_p_cos(x66 : Double, x67 : Int64, x68 : (Int64) -> Bool raise) -> Int64 raise {
  let x = x66
  let pp = x67
  let cond = x68
  let t69 = Int64::to_double(((-(pp)) - 1L))
  let t = @lib.float_pow(Int64::to_double(@arith_num.arith_base()), t69)
  fn try_i(x70 : Int64) -> Int64 raise {
    let i = x70
    let _ = if (i > 50L) {
      raise Failure("n_of_p_cos: cannot find i")
    } else {
      ()
    }
    if cond(i) {
      let r = x_pow_over_fact(x, (2L * (i + 1L)))
      if (@lib.compare(r, t) <= 0) {
        i
      } else {
        try_i((i + 1L))
      }
    } else {
      try_i((i + 1L))
    }
  }
  try_i(0L)
}

///|
/// `mk_cos_upper`
pub fn mk_cos_upper(x71 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]), (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x71
  let n = n_of_p_cos((2.0 * @lib.float_atan(1.0)), pp, fn(x72 : Int64) -> Bool raise {
    let i = x72
    ((i & 1L) == 0L)
  })
  let t73 = (pp + 1L)
  let (bound_th0, css) = mk_cos_bound_tables(@sin_cos.cos_poly_upper_bound())(t73)(n)
  let (cs1, cs2) = @misc_functions.pair_of_list(css)
  let t74 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x76 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x75 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t74(x75))
    })(@bool.spec_all(x76))
  }
  let t77 = @drule.match_mp(bound_high_transformation())
  let bound_th = rule2(t77(bound_th0))
  (bound_th, cs1, cs2)
}

///|
/// `mk_cos_lower`
pub fn mk_cos_lower(x78 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]), (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x78
  let n = n_of_p_cos((2.0 * @lib.float_atan(1.0)), pp, fn(x79 : Int64) -> Bool raise {
    let i = x79
    ((i & 1L) == 1L)
  })
  let t80 = (pp + 1L)
  let (bound_th0, css) = mk_cos_bound_tables(@sin_cos.cos_poly_lower_bound())(t80)(n)
  let (cs1, cs2) = @misc_functions.pair_of_list(css)
  let t81 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x83 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x82 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t81(x82))
    })(@bool.spec_all(x83))
  }
  let t84 = @drule.match_mp(bound_low_transformation())
  let bound_th = rule2(t84(bound_th0))
  (bound_th, cs1, cs2)
}

///|
/// float_cos_high_raw
fn step_8() -> Unit raise {
  let cos_upper_table = @lib.array_init(21L, mk_cos_upper)
  float_cos_high_raw_c.set(fn(x85 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x85
    fn(x86 : @kernel.Term) -> @kernel.Thm raise {
      let x_tm = x86
      let (bound_th, cs1, cs2) = @lib.array_get(cos_upper_table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x_pow4_high = @poly_eval.eval_pow4_high(pp_1)(x_tm)
      let (x_pow2_low, x_pow4_low) = @poly_eval.eval_pow2_pow4_low(pp_1)(x_tm)
      let p1_high_th = @poly_eval.eval_high_poly_f_pos_pos(pp_1)(cs1)(x_pow4_high)
      let p2_low_th = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs2)(x_pow4_low)
      let a_tm = (fn(x87 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rand(x87))
      })((fn(x88 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x88)
      })(p1_high_th))
      let b_tm = (fn(x89 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x89))
      })((fn(x90 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x90)
      })(p2_low_th))
      let m_tm = (fn(x91 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x91))
      })((fn(x92 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x92)
      })(x_pow2_low))
      let n_le_mb_th = @arith_float.float_mul_lo_v1(pp_1)(m_tm)(b_tm)
      let n_tm = (fn(x93 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x93))
      })((fn(x94 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x94)
      })(n_le_mb_th))
      let an_le_r_th = @arith_float.float_sub_hi_v1(pp_1)(a_tm)(n_tm)
      let r_tm = @kernel.rand((fn(x95 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x95)
      })(an_le_r_th))
      let cmp_1 = @arith_float.float_le_v1(r_tm)(@more_float.one_float())
      if ((fn(x98 : @kernel.Term) -> String raise {
        (fn(x97 : @kernel.Term) -> String raise {
          (fn(x96 : (String, @kernel.HolType)) -> String raise {
            x96.0
          })(@kernel.dest_const(x97))
        })(@kernel.rand(x98))
      })((fn(x99 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x99)
      })(cmp_1)) == "F") {
        @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_high_trivial())
      } else {
        let th0 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (m_tm, @misc_vars.m_var_real()), (n_tm, @misc_vars.n_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real())]), bound_th)
        @lib.itlist(@misc_functions.my_prove_hyp, @list.List([p1_high_th, p2_low_th, x_pow2_low, n_le_mb_th, an_le_r_th]), th0)
      }
    }
  })
}

///|
let float_cos_high_raw_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_cos_high_raw")

///|
/// `float_cos_high_raw`
pub fn float_cos_high_raw(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_cos_high_raw_c.get())(x)
}

///|
/// float_cos_low_raw
fn step_9() -> Unit raise {
  let cos_lower_table = @lib.array_init(21L, mk_cos_lower)
  let neg_one_tm = @arith_float.mk_float((-1L))(0L)
  float_cos_low_raw_c.set(fn(x100 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x100
    fn(x101 : @kernel.Term) -> @kernel.Thm raise {
      let x_tm = x101
      let (bound_th, cs1, cs2) = @lib.array_get(cos_lower_table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let (x_pow2_high, x_pow4_high) = @poly_eval.eval_pow2_pow4_high(pp_1)(x_tm)
      let x_pow4_low = @poly_eval.eval_pow4_low(pp_1)(x_tm)
      let p1_low_th = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs1)(x_pow4_low)
      let p2_high_th = @poly_eval.eval_high_poly_f_pos_pos(pp_1)(cs2)(x_pow4_high)
      let a_tm = (fn(x102 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x102))
      })((fn(x103 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x103)
      })(p1_low_th))
      let b_tm = (fn(x104 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rand(x104))
      })((fn(x105 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x105)
      })(p2_high_th))
      let m_tm = (fn(x106 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rand(x106))
      })((fn(x107 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x107)
      })(x_pow2_high))
      let mb_le_n = @arith_float.float_mul_hi_v1(pp_1)(m_tm)(b_tm)
      let n_tm = @kernel.rand((fn(x108 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x108)
      })(mb_le_n))
      let r_le_an = @arith_float.float_sub_lo_v1(pp_1)(a_tm)(n_tm)
      let r_tm = (fn(x109 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x109))
      })((fn(x110 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x110)
      })(r_le_an))
      let cmp_1 = @arith_float.float_le_v1(neg_one_tm)(r_tm)
      if ((fn(x113 : @kernel.Term) -> String raise {
        (fn(x112 : @kernel.Term) -> String raise {
          (fn(x111 : (String, @kernel.HolType)) -> String raise {
            x111.0
          })(@kernel.dest_const(x112))
        })(@kernel.rand(x113))
      })((fn(x114 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x114)
      })(cmp_1)) == "F") {
        @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), cos_low_trivial())
      } else {
        let th0 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (m_tm, @misc_vars.m_var_real()), (n_tm, @misc_vars.n_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real())]), bound_th)
        @lib.itlist(@misc_functions.my_prove_hyp, @list.List([p1_low_th, p2_high_th, x_pow2_high, mb_le_n, r_le_an]), th0)
      }
    }
  })
}

///|
let float_cos_low_raw_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_cos_low_raw")

///|
/// `float_cos_low_raw`
pub fn float_cos_low_raw(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_cos_low_raw_c.get())(x)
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
}
