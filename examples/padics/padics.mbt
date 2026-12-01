// Translated from upstream Examples/padics.ml; edit this file directly.

///|
let qnorm_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("qnorm_def")

///|
/// `qnorm_def`
pub fn qnorm_def() -> @kernel.Thm {
  qnorm_def_c.get()
}

///|
let qnorm_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_EQ_0")

///|
/// `QNORM_EQ_0`
pub fn qnorm_eq_0() -> @kernel.Thm {
  qnorm_eq_0_c.get()
}

///|
let qnorm_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_ABS")

///|
/// `QNORM_ABS`
pub fn qnorm_abs() -> @kernel.Thm {
  qnorm_abs_c.get()
}

///|
/// qnorm_def, QNORM_EQ_0, QNORM_ABS
fn step_1() -> Unit raise {
  let t71 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire(), @real.real_inv_eq_0(), @realax.real_of_num_eq()]))
  let t70 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) → abs((x : Real)) == a → !(x == real_of_num(0))")))
  let t69 = @simp.asm_simp_tac(@list.List([@realax.real_of_num_eq()]))
  let t66 = @drule.match_mp(@prime.prime_imp_nz())
  let t68 = @tactics.first_assum(fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s64 = @tactics.assume_tac(x63)
      fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s64(x65)
      }
    })(t66(x67))
  })
  let t62 = @simp.asm_simp_tac(@list.List([@real.real_abs_zero(), @realax.real_div(), @calc_int.real_mul_lzero(), @prime.index_eq_0()]))
  let t61 = @simp.rewrite_tac(@list.List([@real.real_div_eq_0(), @real.real_pow_eq_0()]))
  let t60 = @simp.asm_rewrite_tac(@list.List([]))
  let t59 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t53 = @term_syntax.parse_term("(n : Num)")
  let t54 = @term_syntax.parse_term("(m : Num)")
  let t55 = @term_syntax.parse_term("(x : Real)")
  let t56 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t55, t54, t53]))
  let t52 = @simp.asm_simp_tac(@list.List([@real.real_abs_div(), @calc_int.real_abs_num()]))
  let t51 = @simp.rewrite_tac(@list.List([@floor.rational_alt(), @theorems.left_imp_exists_thm()]))
  let t50 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(((if (q : Bool) { (y : Real) } else { real_of_num(0) }) == real_of_num(0)) == (!(p : Bool) || !q || (x : Real) == real_of_num(0))) == (q → (y == real_of_num(0)) == (!p || x == real_of_num(0)))"))]))
  let t49 = @simp.asm_simp_tac(@list.List([@floor.rational_abs_eq(), @real.real_abs_abs(), @floor.rational_closed()]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(p : Num) => (x : Real) => if rational(x) { (padic : (Num, Real) -> Real)(p, abs(x)) } else { real_of_num(0) }")), t49), t50), t51), t52), t56), t57), t58), t59), t60), @class.cond_cases_tac), t61), t62), t68), t69), t70), t71)
  let t48 = @simp.asm_simp_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.add_sym()]))(@prime.index_mul())]))
  let t44 = @term_syntax.parse_term("index((p : Num))")
  let t47 = @tactics.disch_then(fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s42 = @tactics.mp_tac(x41)
      fn(x43 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s42(x43)
      }
    })(((x45 : @kernel.Thm) => @equal.ap_term(t44, x45))(x46))
  })
  let t40 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp_add())]))
  let t39 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @calc_int.real_of_num_pow(), @realax.real_of_num_eq()]))
  let t38 = @simp.asm_simp_tac(@list.List([@real.real_pow_eq_0(), @realax.real_of_num_eq(), @calc_rat.real_field(@term_syntax.parse_term("!((y1 : Real) == real_of_num(0)) && !((y2 : Real) == real_of_num(0)) → ((x1 : Real) * inv(y1) == (x2 : Real) * inv(y2)) == (x1 * y2 == x2 * y1)"))]))
  let t35 = @drule.match_mp(@prime.prime_imp_nz())
  let t37 = @tactics.first_assum(fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s33 = @tactics.assume_tac(x32)
      fn(x34 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s33(x34)
      }
    })(t35(x36))
  })
  let t28 = @term_syntax.parse_term("(b2 : Num) == 0")
  let t29 = @term_syntax.parse_term("(b1 : Num) == 0")
  let t30 = @term_syntax.parse_term("(a2 : Num) == 0")
  let t31 = @tactics.map_every(fn(x24 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x24
    let t26 = @metis.asm_metis_tac(@list.List([@real.real_inv_eq_0(), @realarith.real_entire(), @realax.real_of_num_eq()]))
    let t27 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t26), @tactics.all_tac])
    @tactics.thenl(@class.asm_cases_tac(t), t27)
  }, @list.List([@term_syntax.parse_term("(a1 : Num) == 0"), t30, t29, t28]))
  let t23 = @simp.asm_rewrite_tac(@list.List([@realax.real_div()]))
  let t22 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t18 = @term_syntax.parse_term("(b2 : Num)")
  let t19 = @term_syntax.parse_term("(a2 : Num)")
  let t20 = @term_syntax.parse_term("(b1 : Num)")
  let t21 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a1 : Num)"), t20, t19, t18]))
  let t17 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t16 = @simp.gen_rewrite_tac(fn(x15 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x15
  }, @list.List([@equal.gsym(@sets.function_factors_left())]))
  let t14 = @tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv))
  let t13 = @simp.gen_rewrite_tac(fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x6 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s7 = @equal.binder_conv(x6)
      fn(x8 : @kernel.Term) -> @kernel.Thm raise {
        s7(x8)
      }
    })((fn(x9 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s10 = @equal.land_conv(x9)
      fn(x11 : @kernel.Term) -> @kernel.Thm raise {
        s10(x11)
      }
    })(x12))
  }, @list.List([@equal.gsym(@trivia.o_def())]))
  let t5 = @simp.gen_rewrite_tac(fn(x2 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s3 = @equal.binder_conv(x2)
    fn(x4 : @kernel.Term) -> @kernel.Thm raise {
      s3(x4)
    }
  }, @list.List([@equal.gsym(@class.fun_eq_thm())]))
  let t1 = @simp.rewrite_tac(@list.List([@pair.forall_unpair_thm()]))
  let t73 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.skolem_thm())])), @tactics.gen_tac), t1), t5), t13), t14), t16), t17), t21), t22), t23), t31), t37), t38), t39), t40), t47), t48), t72])
  let t74 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ padic : (Num, Real) -> Real, ∀ p : Num, ∀ m : Num, ∀ n : Num, padic(p, real_of_num(m) / real_of_num(n)) == (if !prime(p) || m == 0 || n == 0 { real_of_num(0) } else { pow(real_of_num(p), index(p, n)) / pow(real_of_num(p), index(p, m)) })"), @tactics.strip_assume_tac), t73)
  let qnorm_exists = @tactics.prove(@term_syntax.parse_term("∃ qnorm : (Num, Real) -> Real, (∀ p : Num, ∀ m : Num, ∀ n : Num, prime(p) && !(m == 0) && !(n == 0) → qnorm(p, real_of_num(m) / real_of_num(n)) == pow(real_of_num(p), index(p, n)) / pow(real_of_num(p), index(p, m))) && (∀ p : Num, ∀ x : Real, (qnorm(p, x) == real_of_num(0)) == (!prime(p) || !rational(x) || x == real_of_num(0))) && (∀ p : Num, ∀ x : Real, qnorm(p, abs(x)) == qnorm(p, x))"), t74)
  match @bool.conjuncts_rule(@nums.new_specification(@list.List(["qnorm"]))(qnorm_exists)) {
    More(qnorm_def, tail=More(qnorm_eq_0, tail=More(qnorm_abs, tail=Empty))) => {
      qnorm_def_c.set(qnorm_def)
      qnorm_eq_0_c.set(qnorm_eq_0)
      qnorm_abs_c.set(qnorm_abs)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:12:4")
  }
}

///|
/// qnorm
fn step_2() -> Unit raise {
  let t77 = @simp.asm_simp_tac(@list.List([qnorm_def()]))
  let t76 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t75 = @simp.asm_simp_tac(@list.List([@floor.rational_closed(), qnorm_eq_0(), @real.real_div_eq_0(), @realax.real_of_num_eq()]))
  let t78 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t75), t76), t77)
  qnorm_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, qnorm(p, real_of_num(m) / real_of_num(n)) == (if !prime(p) || m == 0 || n == 0 { real_of_num(0) } else { pow(real_of_num(p), index(p, n)) / pow(real_of_num(p), index(p, m)) })"), t78))
}

///|
let qnorm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("qnorm")

///|
/// `qnorm`
pub fn qnorm() -> @kernel.Thm {
  qnorm_c.get()
}

///|
/// QNORM_NEG
fn step_3() -> Unit raise {
  let t79 = @meson.meson_tac(@list.List([qnorm_abs(), @calc_int.real_abs_neg()]))
  qnorm_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, qnorm(p, -x) == qnorm(p, x)"), t79))
}

///|
let qnorm_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_NEG")

///|
/// `QNORM_NEG`
pub fn qnorm_neg() -> @kernel.Thm {
  qnorm_neg_c.get()
}

///|
/// QNORM_0
fn step_4() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([qnorm_eq_0()]))
  qnorm_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, qnorm(p, real_of_num(0)) == real_of_num(0)"), t80))
}

///|
let qnorm_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_0")

///|
/// `QNORM_0`
pub fn qnorm_0() -> @kernel.Thm {
  qnorm_0_c.get()
}

///|
/// QNORM_MUL
fn step_5() -> Unit raise {
  let t115 = @tactics.conv_tac(@calc_rat.real_field)
  let t114 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq())]))
  let t111 = @drule.match_mp(@prime.prime_imp_nz())
  let t113 = @tactics.first_assum(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s109 = @tactics.mp_tac(x108)
      fn(x110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s109(x110)
      }
    })(t111(x112))
  })
  let t107 = @simp.asm_simp_tac(@list.List([@prime.index_mul(), @real.real_pow_add()]))
  let t106 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_rzero()]))
  let t105 = @class.asm_cases_tac(@term_syntax.parse_term("(a2 : Num) == 0"))
  let t104 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_lzero()]))
  let t103 = @class.asm_cases_tac(@term_syntax.parse_term("(a1 : Num) == 0"))
  let t102 = @simp.asm_rewrite_tac(@list.List([qnorm(), @equal.gsym(@realax.real_div()), @arith.mult_eq_0()]))
  let t101 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_inv_mul()), @realax.real_of_num_mul()]))
  let t100 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a1 : Real) / (b1 : Real) * ((a2 : Real) / (b2 : Real)) == a1 * a2 * (inv(b1) * inv(b2))"))]))
  let t98 = @term_syntax.parse_term("(b2 : Num)")
  let t99 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a2 : Num)"), t98]))
  let t96 = @term_syntax.parse_term("(b1 : Num)")
  let t97 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a1 : Num)"), t96]))
  let t95 = @simp.simp_tac(@list.List([@floor.rational_alt(), @theorems.left_imp_exists_thm()]))
  let t93 = @term_syntax.parse_term("rational((x : Real))")
  let t94 = @tactics.map_every(fn(x90 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s91 = @tactics.undisch_tac(x90)
    fn(x92 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s91(x92)
    }
  }, @list.List([@term_syntax.parse_term("rational((y : Real))"), t93]))
  let t89 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t88 = @simp.once_rewrite_tac(@list.List([@equal.gsym(qnorm_abs())]))
  let t87 = @simp.asm_rewrite_tac(@list.List([]))
  let t84 = @term_syntax.parse_term("rational((y : Real))")
  let t85 = @term_syntax.parse_term("rational((x : Real))")
  let t86 = @tactics.map_every(fn(x81 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x81
    let t83 = @list.List([@tactics.all_tac, @metis.asm_metis_tac(@list.List([qnorm_eq_0(), @realarith.real_entire()]))])
    @tactics.thenl(@class.asm_cases_tac(t), t83)
  }, @list.List([@term_syntax.parse_term("prime((p : Num))"), t85, t84]))
  let t116 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t86), t87), t88), t89), t94), t95), t97), @tactics.strip_tac), t99), @tactics.strip_tac), t100), t101), t102), t103), t104), t105), t106), t107), t113), t114), t115)
  qnorm_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, ∀ y : Real, (rational(x * y) → rational(x) && rational(y)) → qnorm(p, x * y) == qnorm(p, x) * qnorm(p, y)"), t116))
}

///|
let qnorm_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_MUL")

///|
/// `QNORM_MUL`
pub fn qnorm_mul() -> @kernel.Thm {
  qnorm_mul_c.get()
}

///|
/// QNORM_1
fn step_6() -> Unit raise {
  let t121 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t120 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t119 = @simp.asm_simp_tac(@list.List([qnorm_eq_0(), @floor.rational_closed(), @equal.gsym(qnorm_mul())]))
  let t118 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && x * x == x → x == real_of_num(1)")))
  let t117 = @simp.asm_rewrite_tac(@list.List([qnorm_eq_0()]))
  let t122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t117), t118), t119), t120), t121)
  qnorm_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, qnorm(p, real_of_num(1)) == (if prime(p) { real_of_num(1) } else { real_of_num(0) })"), t122))
}

///|
let qnorm_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_1")

///|
/// `QNORM_1`
pub fn qnorm_1() -> @kernel.Thm {
  qnorm_1_c.get()
}

///|
/// QNORM_INV
fn step_7() -> Unit raise {
  let t129 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), qnorm_1()]))
  let t128 = @simp.asm_simp_tac(@list.List([@equal.gsym(qnorm_mul()), @floor.rational_closed()]))
  let t127 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("(x : Real) * (y : Real) == real_of_num(1) → x == inv(y)")))
  let t126 = @list.List([@tactics.all_tac, @metis.asm_metis_tac(@list.List([qnorm_eq_0(), @realax.real_inv_0()]))])
  let t125 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t124 = @simp.asm_rewrite_tac(@list.List([@realax.real_inv_0(), qnorm_0()]))
  let t123 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t130 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t123), t124), t125), t126), t127), t128), t129)
  qnorm_inv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, rational(x) → qnorm(p, inv(x)) == inv(qnorm(p, x))"), t130))
}

///|
let qnorm_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_INV")

///|
/// `QNORM_INV`
pub fn qnorm_inv() -> @kernel.Thm {
  qnorm_inv_c.get()
}

///|
/// QNORM_POS_LE
fn step_8() -> Unit raise {
  let t142 = @simp.asm_simp_tac(@list.List([qnorm_def(), @real.real_le_div(), @real.real_pow_le(), @realarith.real_pos()]))
  let t141 = @simp.simp_tac(@list.List([@real.real_div_eq_0(), @realax.real_of_num_eq()]))
  let t140 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_abs_zero())]))
  let t139 = @simp.simp_tac(@list.List([@floor.rational_alt(), @theorems.left_imp_exists_thm()]))
  let t137 = @term_syntax.parse_term("rational((x : Real))")
  let t138 = @tactics.map_every(fn(x134 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s135 = @tactics.undisch_tac(x134)
    fn(x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s135(x136)
    }
  }, @list.List([@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), t137]))
  let t133 = @simp.once_rewrite_tac(@list.List([@equal.gsym(qnorm_abs())]))
  let t132 = @simp.rewrite_tac(@list.List([qnorm_eq_0(), @class.de_morgan_thm()]))
  let t131 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(!((x : Real) == real_of_num(0)) → real_of_num(0) <= x) → real_of_num(0) <= x")))
  let t143 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t131), t132), @tactics.strip_tac), t133), t138), t139), t140), t141), t142)
  qnorm_pos_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, real_of_num(0) <= qnorm(p, x)"), t143))
}

///|
let qnorm_pos_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_POS_LE")

///|
/// `QNORM_POS_LE`
pub fn qnorm_pos_le() -> @kernel.Thm {
  qnorm_pos_le_c.get()
}

///|
/// QNORM_POS_LT
fn step_9() -> Unit raise {
  let t145 = @tactics.conv_tac(@class.taut)
  let t144 = @simp.rewrite_tac(@list.List([qnorm_pos_le(), qnorm_eq_0()]))
  let t146 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))])), t144), t145)
  qnorm_pos_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, (real_of_num(0) < qnorm(p, x)) == (prime(p) && rational(x) && !(x == real_of_num(0)))"), t146))
}

///|
let qnorm_pos_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_POS_LT")

///|
/// `QNORM_POS_LT`
pub fn qnorm_pos_lt() -> @kernel.Thm {
  qnorm_pos_lt_c.get()
}

///|
/// QNORM_ULTRA
fn step_10() -> Unit raise {
  let t227 = @tactics.match_mp_tac(@prime.index_sub_min())
  let t226 = @simp.rewrite_tac(@list.List([@prime.index_add_min()]))
  let t225 = @simp.gen_rewrite_tac(fn(x224 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x218 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s219 = @equal.land_conv(x218)
      fn(x220 : @kernel.Term) -> @kernel.Thm raise {
        s219(x220)
      }
    })((fn(x221 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s222 = @equal.once_depth_conv(x221)
      fn(x223 : @kernel.Term) -> @kernel.Thm raise {
        s222(x223)
      }
    })(x224))
  }, @list.List([@arith.mult_sym()]))
  let t217 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((x : Num) <= (z : Num) || (y : Num) <= z) == (MIN(x, y) <= z)"))]))
  let t216 = @simp.asm_simp_tac(@list.List([@equal.gsym(@prime.index_mul())]))
  let t215 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((b1 : Num) + (b2 : Num) + (a1 : Num) <= b2 + (c : Num)) == (b1 + a1 <= c)"))]))
  let t214 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((b1 : Num) + (b2 : Num) + (a1 : Num) <= b1 + (c : Num)) == (b2 + a1 <= c)"))]))
  let t213 = @simp.asm_simp_tac(@list.List([@realax.real_of_num_le(), @prime.prime_imp_nz(), @arith.le_1(), @prime.index_mul()]))
  let t212 = @tactics.match_mp_tac(@meson.meson(@list.List([@real.real_pow_mono()]), @term_syntax.parse_term("real_of_num(1) <= (p : Real) && ((u : Num) <= (v : Num) || (x : Num) <= (y : Num)) → pow(p, u) <= pow(p, v) || pow(p, x) <= pow(p, y)")))
  let t211 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t210 = @simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq(), @real.real_of_num_lt(), @arith.le_1(), @real.real_pow_lt()]))
  let t209 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) == a * c / b"))]))
  let t208 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @arith.le_1(), @real.real_pow_lt()]))
  let t205 = @drule.match_mp(@prime.prime_imp_nz())
  let t207 = @tactics.first_assum(fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s203 = @tactics.assume_tac(x202)
      fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s203(x204)
      }
    })(t205(x206))
  })
  let t201 = @simp.asm_simp_tac(@list.List([@real.real_le_div(), @real.real_pow_le(), @realarith.real_pos()]))
  let t200 = @tactics.try_tac(@class.cond_cases_tac)
  let t199 = @simp.asm_rewrite_tac(@list.List([qnorm(), @arith.mult_eq_0(), @real.real_le_max(), @arith.add_eq_0()]))
  let t198 = @simp.simp_tac(@list.List([@real.real_of_num_sub()]))
  let t197 = @simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_of_num_add(), @realax.real_of_num_le()]))
  let t196 = @simp.asm_simp_tac(@list.List([@realax.real_of_num_eq(), @calc_rat.real_field(@term_syntax.parse_term("!((b1 : Real) == real_of_num(0)) && !((b2 : Real) == real_of_num(0)) → (a1 : Real) / b1 + (a2 : Real) / b2 == (a1 * b2 + a2 * b1) / (b1 * b2) && a1 / b1 - a2 / b2 == (a1 * b2 - a2 * b1) / (b1 * b2)"))]))
  let t195 = @simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq(), @real.real_of_num_lt(), @arith.le_1()]))
  let t194 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) * (c : Real) == a * c / b"))]))
  let t193 = @simp.asm_simp_tac(@list.List([@real.real_le_rdiv_eq(), @real.real_of_num_lt(), @arith.le_1()]))
  let t192 = @tactics.undisch_tac(@term_syntax.parse_term("abs((y : Real)) <= abs((x : Real))"))
  let t188 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((y : Real)) <= abs((x : Real)) → abs(x + y) == abs(x) + abs(y) || abs(x + y) == abs(x) - abs(y)")))
  let t189 = @tactics.disj_cases_then(fn(x185 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s186 = @tactics.subst1_tac(x185)
    fn(x187 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s186(x187)
    }
  })
  let t191 = @tactics.first_assum(fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t189(t188(x190))
  })
  let t184 = @simp.once_rewrite_tac(@list.List([@equal.gsym(qnorm_abs())]))
  let t183 = @tactics.repeat_tac(@tactics.disch_tac)
  let t182 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_eq()]))
  let t181 = @simp.asm_rewrite_tac(@list.List([@real.real_div_eq_0()]))
  let t180 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_abs_zero())]))
  let t178 = @term_syntax.parse_term("(b2 : Num)")
  let t179 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a2 : Num)"), t178]))
  let t176 = @term_syntax.parse_term("(b1 : Num)")
  let t177 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a1 : Num)"), t176]))
  let t175 = @simp.simp_tac(@list.List([@floor.rational_alt(), @theorems.left_imp_exists_thm()]))
  let t171 = @term_syntax.parse_term("rational((x : Real))")
  let t172 = @term_syntax.parse_term("rational((y : Real))")
  let t173 = @term_syntax.parse_term("!((y : Real) == real_of_num(0))")
  let t174 = @tactics.map_every(fn(x168 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s169 = @tactics.undisch_tac(x168)
    fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s169(x170)
    }
  }, @list.List([@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), t173, t172, t171]))
  let t166 = @tactics.repeat_tac(@tactics.strip_tac)
  let t167 = @list.List([@meson.meson_tac(@list.List([@realax.real_add_sym(), @calc_rat.real_arith(@term_syntax.parse_term("max((a : Real), (b : Real)) == max(b, a)"))])), t166])
  let t165 = @tactics.match_mp_tac(@meson.meson(@list.List([@realax.real_le_total()]), @term_syntax.parse_term("(∀ x : Real, ∀ y : Real, (P : (Real, Real) -> Bool)(x, y) → P(y, x)) && (∀ x : Real, ∀ y : Real, abs(y) <= abs(x) → P(x, y)) → (∀ x : Real, ∀ y : Real, P(x, y))")))
  let t163 = @term_syntax.parse_term("(x : Real)")
  let t164 = @tactics.map_every(fn(x161 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x161
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(y : Real)"), t163]))
  let t158 = @simp.asm_rewrite_tac(@list.List([qnorm_pos_le(), qnorm_eq_0()]))
  let t159 = @tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(0) && real_of_num(0) <= (y : Real) → x <= max(y, (z : Real))"))), t158)
  let t160 = @list.List([@tactics.repeat_tac(@tactics.pop_assum(fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s156 = @tactics.mp_tac(x155)
    fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s156(x157)
    }
  })), t159])
  let t154 = @simp.asm_rewrite_tac(@list.List([]))
  let t153 = @class.asm_cases_tac(@term_syntax.parse_term("rational((x : Real) + (y : Real))"))
  let t152 = @list.List([@tactics.all_tac, @metis.asm_metis_tac(@list.List([qnorm_eq_0(), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= max(x, x)"))]))])
  let t151 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t150 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_add_rid(), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= max(x, (y : Real))"))]))
  let t149 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t148 = @simp.asm_rewrite_tac(@list.List([@realax.real_add_lid(), @calc_rat.real_arith(@term_syntax.parse_term("(y : Real) <= max((x : Real), y)"))]))
  let t147 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t228 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t147), t148), t149), t150), t151), t152), t153), t154), t160), t164), t165), @tactics.conj_tac), t167), t174), t175), t177), @tactics.strip_tac), t179), @tactics.strip_tac), t180), t181), t182), t183), t184), t191), t192), t193), t194), t195), t196), t197), t198), @tactics.disch_tac), t199), t200), t201), t207), t208), t209), t210), t211), t212), t213), t214), t215), t216), t217), t225), t226), t227), @int.asm_arith_tac)
  qnorm_ultra_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, ∀ y : Real, (rational(x + y) → rational(x) && rational(y)) → qnorm(p, x + y) <= max(qnorm(p, x), qnorm(p, y))"), t228))
}

///|
let qnorm_ultra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_ULTRA")

///|
/// `QNORM_ULTRA`
pub fn qnorm_ultra() -> @kernel.Thm {
  qnorm_ultra_c.get()
}

///|
/// QNORM_TRIANGLE
fn step_11() -> Unit raise {
  let t240 = @simp.rewrite_tac(@list.List([qnorm_pos_le()]))
  let t239 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → max(x, y) <= x + y")))
  let t238 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@realax.real_le_trans()))
  let t235 = @drule.match_mp(qnorm_ultra())
  let t232 = @term_syntax.parse_term("(p : Num)")
  let t237 = @tactics.disch_then(fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s230 = @tactics.mp_tac(x229)
        fn(x231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s230(x231)
        }
      })(((x233 : @kernel.Thm) => @bool.spec(t232, x233))(x234))
    })(t235(x236))
  })
  let t241 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t237), t238), t239), t240)
  qnorm_triangle_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, ∀ y : Real, (rational(x + y) → rational(x) && rational(y)) → qnorm(p, x + y) <= qnorm(p, x) + qnorm(p, y)"), t241))
}

///|
let qnorm_triangle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QNORM_TRIANGLE")

///|
/// `QNORM_TRIANGLE`
pub fn qnorm_triangle() -> @kernel.Thm {
  qnorm_triangle_c.get()
}

///|
/// qadic_metric
fn step_12() -> Unit raise {
  qadic_metric_c.set(@pair.new_definition(@term_syntax.parse_term("(qadic_metric : (Num) -> Metric[Real])((p : Num)) == metric((rational, GABS((f : ((Real, Real)) -> Real) => ∀ x : Real, ∀ y : Real, GEQ(f((x, y)), qnorm(if prime(p) { p } else { 2 }, x - y)))))")))
}

///|
let qadic_metric_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("qadic_metric")

///|
/// `qadic_metric`
pub fn qadic_metric() -> @kernel.Thm {
  qadic_metric_c.get()
}

///|
/// QADIC_METRIC
fn step_13() -> Unit raise {
  let t256 = @simp.asm_simp_tac(@list.List([qnorm_triangle(), @floor.rational_closed()]))
  let t255 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (z : Real) == x - (y : Real) + (y - z)")))
  let t252 = @term_syntax.parse_term("(z : Real)")
  let t253 = @term_syntax.parse_term("(y : Real)")
  let t254 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t253, t252]))
  let t251 = @tactics.thenl(@tactics.conj_tac, @list.List([@meson.meson_tac(@list.List([qnorm_abs(), @real.real_abs_sub()])), @tactics.all_tac]))
  let t250 = @simp.asm_simp_tac(@list.List([qnorm_pos_le(), qnorm_eq_0(), @floor.rational_closed(), @realarith.real_sub_0(), @prime.prime_2(), @sets.in_()]))
  let t249 = @simp.rewrite_tac(@list.List([@metric.is_metric_space()]))
  let t248 = @tactics.disch_then(@tactics.match_mp_tac)
  let t247 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @pair.forall_pair_thm()]))
  let t246 = @simp.asm_rewrite_tac(@list.List([qadic_metric()]))
  let t245 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t243 = @term_syntax.parse_term("GABS((f : ((Real, Real)) -> Real) => ∀ x : Real, ∀ y : Real, GEQ(f((x, y)), qnorm(if prime((p : Num)) { p } else { 2 }, x - y)))")
  let t244 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("rational"), t243]), @metric.metric()))
  let t242 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t257 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.and_forall_thm()])), t242), t244), t245), t246), t247), t248), t249), t250), t251), t254), @tactics.strip_tac), t255), t256)
  qadic_metric_v1_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Num, mspace(qadic_metric(p)) == rational) && (∀ p : Num, ∀ x : Real, ∀ y : Real, mdist(qadic_metric(p), (x, y)) == (if prime(p) { qnorm(p, x - y) } else { qnorm(2, x - y) }))"), t257))
}

///|
let qadic_metric_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QADIC_METRIC")

///|
/// `QADIC_METRIC`
pub fn qadic_metric_v1() -> @kernel.Thm {
  qadic_metric_v1_c.get()
}

///|
/// QADIC_ULTRAMETRIC
fn step_14() -> Unit raise {
  let t264 = @simp.asm_simp_tac(@list.List([qnorm_ultra(), @floor.rational_closed()]))
  let t263 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (z : Real) == x - (y : Real) + (y - z)")))
  let t260 = @term_syntax.parse_term("(z : Real)")
  let t261 = @term_syntax.parse_term("(y : Real)")
  let t262 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t261, t260]))
  let t259 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t258 = @simp.asm_rewrite_tac(@list.List([qadic_metric_v1()]))
  let t265 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))), t258), t259), t262), @tactics.strip_tac), t263), t264)
  qadic_ultrametric_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, ∀ y : Real, ∀ z : Real, IN(x, mspace(qadic_metric(p))) && IN(y, mspace(qadic_metric(p))) && IN(z, mspace(qadic_metric(p))) → mdist(qadic_metric(p), (x, z)) <= max(mdist(qadic_metric(p), (x, y)), mdist(qadic_metric(p), (y, z)))"), t265))
}

///|
let qadic_ultrametric_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("QADIC_ULTRAMETRIC")

///|
/// `QADIC_ULTRAMETRIC`
pub fn qadic_ultrametric() -> @kernel.Thm {
  qadic_ultrametric_c.get()
}

///|
/// padic_tybij
fn step_15() -> Unit raise {
  let t266 = @simp.rewrite_tac(@list.List([]))
  let th = @tactics.prove(@term_syntax.parse_term("∃ x : Real, true"), t266)
  let t267 = @class.new_type_definition("padic", ("mk_padic", "dest_padic"), th)
  padic_tybij_c.set(@simp.rewrite_rule(@list.List([]))(t267))
}

///|
let padic_tybij_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_tybij")

///|
/// `padic_tybij`
pub fn padic_tybij() -> @kernel.Thm {
  padic_tybij_c.get()
}

///|
/// CARD_EQ_PADIC
fn step_16() -> Unit raise {
  let t273 = @meson.meson_tac(@list.List([padic_tybij()]))
  let t271 = @term_syntax.parse_term("mk_padic")
  let t272 = @tactics.map_every(fn(x268 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s269 = @tactics.exists_tac(x268)
    fn(x270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s269(x270)
    }
  }, @list.List([@term_syntax.parse_term("dest_padic"), t271]))
  let t274 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@card.eq_c_bijections(), @sets.in_univ()])), t272), t273)
  card_eq_padic_c.set(@tactics.prove(@term_syntax.parse_term("(op_eq_us_c : ((Padic) -> Bool, (Real) -> Bool) -> Bool)((UNIV : (Padic) -> Bool), (UNIV : (Real) -> Bool))"), t274))
}

///|
let card_eq_padic_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARD_EQ_PADIC")

///|
/// `CARD_EQ_PADIC`
pub fn card_eq_padic() -> @kernel.Thm {
  card_eq_padic_c.get()
}

///|
/// prational
fn step_17() -> Unit raise {
  let t280 = @tactics.match_accept_tac(card_eq_padic())
  let t279 = @simp.once_rewrite_tac(@list.List([@card.card_eq_sym()]))
  let t278 = @tactics.match_mp_tac(@card.card_eq_imp_le())
  let t277 = @simp.simp_tac(@list.List([@card.card_lt_num_real(), @card.card_lt_imp_le()]))
  let t275 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t276 = @tactics.trans_tac(@card.card_le_trans())(t275)
  let t281 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@card.card_le_eq_subset_univ()])), t276), t277), t278), t279), t280)
  let th = @tactics.prove(@term_syntax.parse_term("∃ s : (Padic) -> Bool, (op_eq_us_c : ((Padic) -> Bool, (Num) -> Bool) -> Bool)(s, (UNIV : (Num) -> Bool))"), t281)
  prational_c.set(@nums.new_specification(@list.List(["prational"]))(th))
}

///|
let prational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prational")

///|
/// `prational`
pub fn prational() -> @kernel.Thm {
  prational_c.get()
}

///|
let padic_of_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_of_rational")

///|
/// `padic_of_rational`
pub fn padic_of_rational() -> @kernel.Thm {
  padic_of_rational_c.get()
}

///|
let rational_of_padic_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("rational_of_padic")

///|
/// `rational_of_padic`
pub fn rational_of_padic() -> @kernel.Thm {
  rational_of_padic_c.get()
}

///|
/// padic_of_rational, rational_of_padic
fn step_18() -> Unit raise {
  let t283 = @meson.meson_tac(@list.List([@misc.card_eq_rational(), @card.card_eq_sym(), prational()]))
  let t282 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t284 = @tactics.then_tac(@tactics.trans_tac(@card.card_eq_trans())(t282), t283)
  let th = @tactics.prove(@term_syntax.parse_term("op_eq_us_c(prational, rational)"), t284)
  let t285 = @simp.rewrite_rule(@list.List([@card.eq_c_bijections(), @sets.in_univ()]))(th)
  let (padic_of_rational, rational_of_padic) = @bool.conj_pair(@nums.new_specification(@list.List(["rational_of_padic", "padic_of_rational"]))(t285))
  padic_of_rational_c.set(padic_of_rational)
  rational_of_padic_c.set(rational_of_padic)
}

///|
/// IMAGE_PADIC_OF_RATIONAL_RATIONAL
fn step_19() -> Unit raise {
  let t287 = @sets.set_tac(@list.List([]))
  let t286 = @tactics.mp_tac(rational_of_padic())
  let t288 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(padic_of_rational()), t286), t287)
  image_padic_of_rational_rational_c.set(@tactics.prove(@term_syntax.parse_term("IMAGE(padic_of_rational, rational) == prational"), t288))
}

///|
let image_padic_of_rational_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMAGE_PADIC_OF_RATIONAL_RATIONAL")

///|
/// `IMAGE_PADIC_OF_RATIONAL_RATIONAL`
pub fn image_padic_of_rational_rational() -> @kernel.Thm {
  image_padic_of_rational_rational_c.get()
}

///|
/// padic_metric
fn step_20() -> Unit raise {
  let t598 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t597 = @simp.asm_rewrite_tac(@list.List([]))
  let t592 = @term_syntax.parse_term("(y : Real)")
  let t593 = @list.List([@term_syntax.parse_term("(x : Real)"), t592])
  let t596 = @tactics.first_x_assum(fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s590 = @tactics.mp_tac(x589)
      fn(x591 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s590(x591)
      }
    })(((x594 : @kernel.Thm) => @bool.specl(t593, x594))(x595))
  })
  let t588 = @term_syntax.parse_term("(y : Real)")
  let t599 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t588])), @tactics.strip_tac), t596), @class.cond_cases_tac), t597), t598)
  let t587 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t586 = @simp.asm_rewrite_tac(@list.List([]))
  let t585 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) < (r : Real)"))
  let t584 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Real)"))
  let t583 = @simp.gen_rewrite_tac(fn(x582 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x582
  }, @list.List([@class.fun_eq_thm()]))
  let t581 = @simp.asm_rewrite_tac(@list.List([]))
  let t580 = @class.asm_cases_tac(@term_syntax.parse_term("IN((k : (Real) -> Real), (s : ((Real) -> Real) -> Bool))"))
  let t579 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : (Real) -> Real)"))
  let t578 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t577 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t576 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (m : (_) -> Bool)) → INTER(s, m) == s"))]))
  let t575 = @simp.rewrite_tac(@list.List([@sets.exists_in_image(), @metric.in_mball(), @metric.submetric_v1()]))
  let t574 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) == (q && p && r)"))]))
  let t573 = @simp.asm_rewrite_tac(@list.List([@metric.submetric_v1(), @metric.in_mball()]))
  let t570 = @simp.gen_rewrite_rule(fn(x567 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s568 = @equal.land_conv(x567)
    fn(x569 : @kernel.Term) -> @kernel.Thm raise {
      s568(x569)
    }
  }, @list.List([@metric.metric_derived_set_of()]))
  let t572 = @tactics.first_x_assum(fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s565 = @tactics.mp_tac(x564)
      fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s565(x566)
      }
    })(t570(x571))
  })
  let t563 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.ap_term_tac])
  let t562 = @tactics.subgoal_then(@term_syntax.parse_term("UNIV == IMAGE((g : ((Real) -> Real) -> Padic), (s : ((Real) -> Real) -> Bool))"), fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s560 = @tactics.subst1_tac(x559)
    fn(x561 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s560(x561)
    }
  })
  let t558 = @simp.asm_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(y : _) | IN(y, IMAGE((f : (_) -> _), (s : (_) -> Bool))) && (P : (_) -> Bool)(y)} == IMAGE(f, {(x : _) | IN(x, s) && P(f(x))})"))]))
  let t600 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.metric_derived_set_of()])), t558), t562), t563), t572), t573), t574), t575), t576), t577), @tactics.ap_thm_tac), @tactics.ap_term_tac), t578), t579), t580), t581), @tactics.ap_term_tac), t583), t584), t585), t586), @tactics.ap_term_tac), @tactics.abs_tac), t587)
  let t557 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t601 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.closure_of_v1(), @metric.topspace_mtopology()])), t557), t600, t599])
  let t556 = @tactics.repeat_tac(@tactics.conj_tac)
  let t555 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((q : Bool) → (p : Bool)) && q && (r : Bool) → p && q && r")))
  let t547 = @term_syntax.parse_term("prational")
  let t554 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x553 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(((x552 : @kernel.Thm) => @lib.check(fn(x551 : @kernel.Thm) -> Bool raise {
      (fn(x549 : @kernel.Term) -> Bool raise {
        ((x548 : @kernel.Term) => @basics.free_in(t547, x548))(x549)
      })((fn(x550 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x550)
      })(x551))
    }, x552))(x553))
  }))
  let t545 = @tactics.disch_then(fn(x543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x543
    @simp.simp_tac(@list.List([@equal.gsym(th)]))
  })
  let t542 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t541 = @tactics.undisch_tac(@term_syntax.parse_term("∀ x : Real, IN(x, rational) → (g : ((Real) -> Real) -> Padic)((f : (Real, Real) -> Real)(x)) == padic_of_rational(x)"))
  let t539 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t538 = @tactics.mp_tac(padic_of_rational())
  let t540 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(rational_of_padic()), t538), t539), @tactics.all_tac])
  let t537 = @tactics.subgoal_then(@term_syntax.parse_term("prational == IMAGE((g : ((Real) -> Real) -> Padic), IMAGE((f : (Real, Real) -> Real), rational))"), fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s535 = @tactics.subst1_tac(x534)
    fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s535(x536)
    }
  })
  let t533 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t531 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t530 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@metric.eventually_mono()))
  let t529 = @simp.rewrite_tac(@list.List([]))
  let t528 = @tactics.match_mp_tac(@theorems.mono_imp())
  let t527 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t526 = @simp.asm_rewrite_tac(@list.List([]))
  let t525 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s523 = @tactics.mp_tac(x522)
    fn(x524 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s523(x524)
    }
  }))
  let t521 = @tactics.x_gen_tac(@term_syntax.parse_term("(l : (Real) -> Real)"))
  let t520 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t519 = @simp.rewrite_tac(@list.List([@sets.exists_in_image(), @sets.in_inter()]))
  let t518 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t517 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t513 = @term_syntax.parse_term("o((h : (Padic, Real) -> Real), (x : (Num) -> Padic))")
  let t516 = @tactics.first_x_assum(fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x510 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s511 = @tactics.mp_tac(x510)
      fn(x512 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s511(x512)
      }
    })(((x514 : @kernel.Thm) => @bool.spec(t513, x514))(x515))
  })
  let t509 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (Num) -> Padic)"))
  let t508 = @tactics.disch_then(fn(x505 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s506 = ((x504 : @kernel.Thm) => @tactics.label_tac("*", x504))(x505)
    fn(x507 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s506(x507)
    }
  })
  let t503 = @simp.rewrite_tac(@list.List([@metric.submetric_v1(), @metric.cauchy_in()]))
  let t502 = @simp.rewrite_tac(@list.List([@metric.cauchy_in_submetric(), @metric.mcomplete(), @metric.limit_metric()]))
  let t500 = @simp.gen_rewrite_rule(fn(x499 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x499
  }, @list.List([@metric.mcomplete()]))
  let t532 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x496 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s497 = @tactics.mp_tac(x496)
      fn(x498 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s497(x498)
      }
    })(t500(x501))
  }), t502), t503), t508), t509), @tactics.strip_tac), t516), t517), @tactics.ants_tac), t518), t519), t520), t521), t525), t526), t527), @tactics.gen_tac), t528), t529), t530), t531), @tactics.all_tac])
  let t495 = @simp.rewrite_tac(@list.List([@sets.image_o(), @trivia.o_thm()]))
  let t492 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t493 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x491 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x485 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s486 = @equal.land_conv(x485)
      fn(x487 : @kernel.Term) -> @kernel.Thm raise {
        s486(x487)
      }
    })((fn(x488 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s489 = @equal.rand_conv(x488)
      fn(x490 : @kernel.Term) -> @kernel.Thm raise {
        s489(x490)
      }
    })(x491))
  }, @list.List([@class.fun_eq_thm()])), t492), @tactics.strip_tac)
  let t484 = @meson.asm_meson_tac(@list.List([@metric.mdist_sym()]))
  let t483 = @simp.asm_simp_tac(@list.List([@metric.mdist_pos_le(), @metric.mdist_0(), @metric.mdist_triangle()]))
  let t482 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.subset()])))
  let t481 = @simp.asm_simp_tac(@list.List([]))
  let t480 = @simp.rewrite_tac(@list.List([@sets.forall_in_image()]))
  let t494 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.is_metric_space(), @theorems.imp_conj(), @theorems.right_forall_imp_thm()])), t480), t481), t482), t483), t484), t493])
  let t479 = @simp.asm_rewrite_tac(@list.List([]))
  let t477 = @term_syntax.parse_term("GABS((f : ((Padic, Padic)) -> Real) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), mdist((m : Metric[(Real) -> Real]), ((h : (Padic, Real) -> Real)(x), h(y)))))")
  let t478 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("IMAGE((g : ((Real) -> Real) -> Padic), (s : ((Real) -> Real) -> Bool))"), t477]), @metric.metric()))
  let t476 = @tactics.exists_tac(@term_syntax.parse_term("(m' : Metric[Padic])"))
  let t475 = @simp.abbrev_tac(@term_syntax.parse_term("(m' : Metric[Padic]) == metric((IMAGE((g : ((Real) -> Real) -> Padic), (s : ((Real) -> Real) -> Bool)), GABS((f : ((Padic, Padic)) -> Real) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), mdist((m : Metric[(Real) -> Real]), ((h : (Padic, Real) -> Real)(x), h(y)))))))"))
  let t474 = @simp.asm_simp_tac(@list.List([@theorems.forall_and_thm(), @trivia.o_thm()]))
  let t472 = @term_syntax.parse_term("(h : (Padic, Real) -> Real)")
  let t473 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(g : ((Real) -> Real) -> Padic)"), t472]))
  let t470 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm(), @sets.forall_in_image(), @sets.in_univ()]))
  let t468 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t467 = @tactics.mp_tac(padic_of_rational())
  let t466 = @tactics.mp_tac(rational_of_padic())
  let t469 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.forall_in_image(), @trivia.o_thm()])), t466), t467), t468)
  let t462 = @meson.asm_meson_tac(@list.List([@card.card_eq_imp_le(), @card.card_eq_sym()]))
  let t461 = @simp.rewrite_tac(@list.List([@card.card_lt_num_real()]))
  let t459 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t460 = @tactics.trans_tac(@card.card_lte_trans())(t459)
  let t458 = @simp.simp_tac(@list.List([@misc.card_eq_rational(), @card.card_eq_imp_le()]))
  let t456 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t457 = @tactics.trans_tac(@card.card_let_trans())(t456)
  let t455 = @simp.rewrite_tac(@list.List([@card.card_le_image()]))
  let t453 = @term_syntax.parse_term("rational")
  let t454 = @tactics.trans_tac(@card.card_let_trans())(t453)
  let t463 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t454), t455), t457), t458), t460), t461), t462)
  let t449 = @simp.rewrite_tac(@list.List([prational()]))
  let t448 = @simp.once_rewrite_tac(@list.List([@card.card_eq_sym()]))
  let t447 = @simp.rewrite_tac(@list.List([@misc.card_eq_rational()]))
  let t446 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t450 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@card.card_eq_trans())(t446), t447), t448), t449)
  let t445 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t451 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@card.card_eq_image()), t445), t450])
  let t444 = @term_syntax.parse_term("rational")
  let t464 = @tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@card.card_eq_trans())(t444), @tactics.conj_tac), t451)
  let t443 = @simp.rewrite_tac(@list.List([card_eq_padic()]))
  let t442 = @simp.once_rewrite_tac(@list.List([@card.card_eq_sym()]))
  let t441 = @simp.asm_rewrite_tac(@list.List([]))
  let t440 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t465 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@card.card_eq_trans())(t440), t441), t442), t443), t464, t463])
  let t439 = @tactics.repeat_tac(@tactics.conj_tac)
  let t438 = @simp.asm_rewrite_tac(@list.List([@sets.subset_univ()]))
  let t471 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.card_diff_cong()), t438), t439), t465), t469])), t470])
  let t437 = @simp.asm_rewrite_tac(@list.List([@sets.in_univ(), @sets.subset_univ()]))
  let t431 = @term_syntax.parse_term("(UNIV : (Padic) -> Bool)")
  let t432 = @term_syntax.parse_term("prational")
  let t433 = @term_syntax.parse_term("(s : ((Real) -> Real) -> Bool)")
  let t434 = @term_syntax.parse_term("IMAGE((f : (Real, Real) -> Real), rational)")
  let t435 = @term_syntax.parse_term("o((f : (Real, Real) -> Real), rational_of_padic)")
  let t436 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(padic_of_rational, (f' : ((Real) -> Real) -> Real))"), t435, t434, t433, t432, t431]), @card.eq_c_bijections_extend()))
  let t427 = @term_syntax.parse_term("(f' : ((Real) -> Real) -> Real)")
  let t429 = @tactics.disch_then((x428 : @kernel.Thm) => @tactics.x_choose_tac(t427, x428))
  let t426 = @simp.asm_simp_tac(@list.List([qnorm_eq_0(), @prime.prime_2(), @floor.rational_closed()]))
  let t425 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t424 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t422 = @tactics.disch_then(fn(x419 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s420 = @tactics.subst1_tac(x419)
    fn(x421 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s420(x421)
    }
  })
  let t423 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t422])
  let t412 = @drule.part_match(fn(x411 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x411))
  }, @metric.mdist_refl())
  let t407 = @simp.asm_rewrite_tac(@list.List([]))
  let t402 = @term_syntax.parse_term("(y : Real)")
  let t403 = @list.List([@term_syntax.parse_term("(x : Real)"), t402])
  let t406 = @tactics.first_x_assum(fn(x405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s400 = @tactics.mp_tac(x399)
      fn(x401 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s400(x401)
      }
    })(((x404 : @kernel.Thm) => @bool.specl(t403, x404))(x405))
  })
  let t398 = @term_syntax.parse_term("(y : Real)")
  let t430 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t398])), @tactics.strip_tac), t406), t407), fn(x418 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x417 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x415 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x414 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x413 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s409 = @tactics.mp_tac(x408)
              fn(x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s409(x410)
              }
            })(t412(x413))
          })(@equal.lhand(x414))
        })(@equal.lhand(x415))
      })((fn(x416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x416.1
      })(x417))
    })(x418)(x418)
  }), @tactics.ants_tac), t423), t424), t425), @class.cond_cases_tac), t426), @calc_rat.real_arith_tac), t429])
  let t396 = @term_syntax.parse_term("rational")
  let t397 = @tactics.mp_tac(@bool.eq_imp_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real, Real) -> Real)"), t396]), @sets.injective_on_left_inverse())).0)
  let t390 = @simp.asm_simp_tac(@list.List([@metric.derived_set_of_mono(), @sets.subset_refl()]))
  let t389 = @term_syntax.parse_term("derived_set_of(mtopology(submetric((m : Metric[(Real) -> Real]), (s : ((Real) -> Real) -> Bool))), IMAGE((f : (Real, Real) -> Real), rational))")
  let t391 = @tactics.then_tac(@tactics.trans_tac(@sets.subset_trans())(t389), t390)
  let t388 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t387 = @simp.rewrite_tac(@list.List([@metric.closure_of_subtopology(), @metric.mtopology_submetric()]))
  let t381 = @drule.part_match(@equal.lhand, @metric.derived_set_of_subset_closure_of())
  let t392 = @list.List([@tactics.then_tac(@tactics.then_tac(fn(x386 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x383 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x382 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s379 = @tactics.mp_tac(x378)
            fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s379(x380)
            }
          })(t381(x382))
        })(@equal.lhand(x383))
      })((fn(x384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x384.1
      })(x385))
    })(x386)(x386)
  }, t387), t388), t391])
  let t377 = @tactics.match_mp_tac(@sets.subset_antisym())
  let t375 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t376 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.mp_tac(@floor.rational_num()), t375)])
  let t374 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())]))
  let t373 = @simp.asm_simp_tac(@list.List([@metric.completely_metrizable_space_mtopology()]))
  let t372 = @tactics.exists_tac(@term_syntax.parse_term("mtopology(submetric((m : Metric[(Real) -> Real]), (s : ((Real) -> Real) -> Bool)))"))
  let t393 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.card_ge_perfect_set()), t372), t373), t374), @tactics.conj_tac), t376), t377), @tactics.conj_tac), t392)
  let t370 = @simp.simp_tac(@list.List([@card.card_exp_le_real(), @card.card_le_refl(), @misc.countable_rational()]))
  let t369 = @sets.set_tac(@list.List([]))
  let t368 = @tactics.match_mp_tac(@card.card_le_subset())
  let t371 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@card.exp_c_v1(), @metric.funspace_v1(), @metric.real_euclidean_metric_v1()])), t368), t369), t370])
  let t366 = @term_syntax.parse_term("(op_caret_us_c : ((Real) -> Bool, (Real) -> Bool, (Real) -> Real) -> Bool)((UNIV : (Real) -> Bool), rational)")
  let t367 = @tactics.trans_tac(@card.card_le_trans())(t366)
  let t365 = @simp.expand_tac("m")
  let t364 = @simp.asm_simp_tac(@list.List([@card.card_le_subset()]))
  let t363 = @term_syntax.parse_term("mspace((m : Metric[(Real) -> Real]))")
  let t394 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@card.card_le_trans())(t363), t364), t365), t367), @tactics.conj_tac), t371), t393])
  let t395 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@card.card_le_antisym())])), @tactics.conj_tac), t394), @tactics.all_tac])
  let t362 = @tactics.subgoal_then(@term_syntax.parse_term("(op_eq_us_c : (((Real) -> Real) -> Bool, (Real) -> Bool) -> Bool)((s : ((Real) -> Real) -> Bool), (UNIV : (Real) -> Bool))"), fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s360 = @tactics.assume_tac(x359)
    fn(x361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s360(x361)
    }
  })
  let t355 = @simp.asm_simp_tac(@list.List([@prime.prime_imp_nz()]))
  let t354 = @simp.rewrite_tac(@list.List([@real.real_pow_eq_0(), @real.real_inv_eq_0(), @realax.real_of_num_eq()]))
  let t353 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow()), @real.real_inv_pow()]))
  let t352 = @simp.rewrite_tac(@list.List([@realax.real_div(), @arith.mult_clauses(), @realax.real_mul_lid()]))
  let t351 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((p : Num) <= 1) == !(2 <= p)"))]))
  let t350 = @simp.asm_simp_tac(@list.List([@prime.index_1(), @prime.index_exp(), @prime.index_refl(), @arith.exp()]))
  let t349 = @simp.asm_simp_tac(@list.List([@arith.exp_eq_0(), @prime.prime_imp_nz()]))
  let t348 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t347 = @simp.asm_rewrite_tac(@list.List([qnorm_abs(), qnorm(), @calc_int.real_of_num_pow()]))
  let t346 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == abs(x / real_of_num(1))"))]))
  let t345 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - (x + (y : Real))) == abs(y)"))]))
  let t344 = @simp.once_rewrite_tac(@list.List([@equal.gsym(qnorm_abs())]))
  let t343 = @simp.rewrite_tac(@list.List([@real.real_add_sub()]))
  let t342 = @simp.expand_tac("y")
  let t341 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t339 = @simp.asm_simp_tac(@list.List([]))
  let t337 = @equal.gsym(@metric.mdist_0())
  let t338 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(m : Metric[(Real) -> Real])"), t337))
  let t336 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.strip_tac])
  let t335 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) && (s : Bool)) == ((q && r) && (q && r → p && s))"))]))
  let t334 = @simp.rewrite_tac(@list.List([@sets.inter(), @sets.in_elim_thm()]))
  let t333 = @list.List([@meson.asm_meson_tac(@list.List([@floor.rational_closed()])), @tactics.disch_tac])
  let t332 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")))
  let t331 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t330 = @simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == (x : Real) + pow(real_of_num((p' : Num)), (n : Num))"))
  let t327 = @term_syntax.parse_term("(n : Num)")
  let t329 = @tactics.disch_then((x328 : @kernel.Thm) => @tactics.x_choose_tac(t327, x328))
  let t325 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t326 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_inv_lt_1()), t325), @int.asm_arith_tac), @tactics.all_tac])
  let t324 = @simp.asm_rewrite_tac(@list.List([]))
  let t322 = @term_syntax.parse_term("(r : Real)")
  let t323 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("inv(real_of_num((p' : Num)))"), t322]), @real.real_arch_pow_inv()))
  let t321 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_2(), @prime.prime_ge_2()])), @tactics.all_tac])
  let t320 = @tactics.subgoal_then(@term_syntax.parse_term("prime((p' : Num)) && 2 <= p'"), @tactics.strip_assume_tac)
  let t319 = @simp.abbrev_tac(@term_syntax.parse_term("(p' : Num) == (if prime((p : Num)) { p } else { 2 })"))
  let t318 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(if prime((p : Num)) { qnorm(p, (x : Real)) } else { qnorm((q : Num), x) }) == qnorm(if prime(p) { p } else { q }, x)"))])))
  let t317 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t316 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t314 = @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(r : Real)")), @tactics.disch_tac)
  let t315 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t314])
  let t313 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t312 = @simp.rewrite_tac(@list.List([@sets.exists_in_image(), @sets.in_elim_thm(), @metric.in_mball(), @metric.submetric_v1()]))
  let t311 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) == (q && p && r)"))]))
  let t310 = @simp.rewrite_tac(@list.List([@metric.metric_derived_set_of(), @sets.subset(), @sets.forall_in_image()]))
  let t309 = @simp.asm_simp_tac(@list.List([@metric.derived_set_of_mono()]))
  let t308 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((u : (_) -> Bool), (v : (_) -> Bool)) && SUBSET((t : (_) -> Bool), u) → SUBSET(INTER((s : (_) -> Bool), UNION(t, u)), v)")))
  let t307 = @simp.rewrite_tac(@list.List([@metric.closure_of_v1()]))
  let t305 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) → INTER(s, t) == t")), @sets.subset_refl()]))
  let t306 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.mtopology_submetric(), @metric.closure_of_subtopology()])), t305), @tactics.all_tac])
  let t304 = @term_syntax.parse_term("closure_of(mtopology(submetric((m : Metric[(Real) -> Real]), (s : ((Real) -> Real) -> Bool))), IMAGE((f : (Real, Real) -> Real), rational))")
  let t356 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.trans_tac(@sets.subset_trans())(t304), @tactics.conj_tac), t306), t307), t308), t309), t310), t311), t312), t313), @tactics.disch_tac), @tactics.conj_tac), t315), t316), t317), t318), t319), t320), t321), t323), t324), @tactics.ants_tac), t326), t329), t330), t331), t332), @tactics.conj_tac), t333), t334), t335), @tactics.conj_tac), t336), t338), t339), t341), t342), t343), t344), t345), t346), t347), t348), t349), t350), t351), t352), t353), t354), t355)
  let t303 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (m : (_) -> Bool)) → INTER(s, INTER(INTER(s, m), s)) == s"))]))
  let t302 = @simp.rewrite_tac(@list.List([@sets.inter_subset(), @metric.submetric_v1(), @metric.submetric_submetric()]))
  let t301 = @tactics.match_mp_tac(@metric.mcomplete_imp_closed_in())
  let t300 = @simp.rewrite_tac(@list.List([@metric.derived_set_subset_gen(), @metric.topspace_mtopology()]))
  let t299 = @simp.asm_simp_tac(@list.List([@metric.derived_set_of_mono()]))
  let t298 = @term_syntax.parse_term("derived_set_of(mtopology(submetric((m : Metric[(Real) -> Real]), (s : ((Real) -> Real) -> Bool))), s)")
  let t357 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@sets.subset_trans())(t298), t299), t300), t301), t302), t303), t356])
  let t358 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_antisym()), @tactics.conj_tac), t357), @tactics.all_tac])
  let t297 = @tactics.subgoal_then(@term_syntax.parse_term("derived_set_of(mtopology(submetric((m : Metric[(Real) -> Real]), (s : ((Real) -> Real) -> Bool))), IMAGE((f : (Real, Real) -> Real), rational)) == s"), fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s295 = @tactics.assume_tac(x294)
    fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s295(x296)
    }
  })
  let t293 = @simp.abbrev_tac(@term_syntax.parse_term("(m : Metric[(Real) -> Real]) == funspace(rational, real_euclidean_metric)"))
  let t291 = @term_syntax.parse_term("(f : (Real, Real) -> Real)")
  let t292 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s : ((Real) -> Real) -> Bool)"), t291]))
  let t290 = @simp.rewrite_tac(@list.List([qadic_metric_v1(), @theorems.left_imp_exists_thm()]))
  let t289 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("qadic_metric((p : Num))"), @metric.metric_completion_explicit()))
  let t602 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)")), t289), t290), t292), t293), @tactics.strip_tac), t297), t358), t362), t395), t397), @tactics.ants_tac), t430), t436), t437), @tactics.ants_tac), t471), t473), t474), @tactics.strip_tac), t475), t476), t478), t479), @tactics.ants_tac), t494), t495), @tactics.conj_tac), t532), @tactics.conj_tac), t533), t537), t540), t541), t542), t545), t554), t555), t556), t601)
  let padics_exist = @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∃ m : Metric[Padic], mcomplete(m) && mspace(m) == UNIV && closure_of(mtopology(m), prational) == UNIV && derived_set_of(mtopology(m), prational) == UNIV && (∀ x : Real, ∀ y : Real, rational(x) && rational(y) → mdist(m, (padic_of_rational(x), padic_of_rational(y))) == qnorm(if prime(p) { p } else { 2 }, x - y))"), t602)
  let t603 = @simp.rewrite_rule(@list.List([@class.skolem_thm()]))(padics_exist)
  padic_metric_c.set(@nums.new_specification(@list.List(["padic_metric"]))(t603))
}

///|
let padic_metric_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_metric")

///|
/// `padic_metric`
pub fn padic_metric() -> @kernel.Thm {
  padic_metric_c.get()
}

///|
/// MSPACE_PADIC_METRIC
fn step_21() -> Unit raise {
  let t604 = @simp.rewrite_tac(@list.List([padic_metric()]))
  mspace_padic_metric_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, mspace(padic_metric(p)) == UNIV"), t604))
}

///|
let mspace_padic_metric_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MSPACE_PADIC_METRIC")

///|
/// `MSPACE_PADIC_METRIC`
pub fn mspace_padic_metric() -> @kernel.Thm {
  mspace_padic_metric_c.get()
}

///|
/// MCOMPLETE_PADIC_METRIC
fn step_22() -> Unit raise {
  let t605 = @simp.rewrite_tac(@list.List([padic_metric()]))
  mcomplete_padic_metric_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, mcomplete(padic_metric(p))"), t605))
}

///|
let mcomplete_padic_metric_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MCOMPLETE_PADIC_METRIC")

///|
/// `MCOMPLETE_PADIC_METRIC`
pub fn mcomplete_padic_metric() -> @kernel.Thm {
  mcomplete_padic_metric_c.get()
}

///|
/// padic_topology
fn step_23() -> Unit raise {
  padic_topology_c.set(@pair.new_definition(@term_syntax.parse_term("(padic_topology : (Num) -> Topology[Padic])((p : Num)) == mtopology(padic_metric(p))")))
}

///|
let padic_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_topology")

///|
/// `padic_topology`
pub fn padic_topology() -> @kernel.Thm {
  padic_topology_c.get()
}

///|
/// TOPSPACE_PADIC_TOPOLOGY
fn step_24() -> Unit raise {
  let t606 = @simp.rewrite_tac(@list.List([padic_topology(), @metric.topspace_mtopology(), mspace_padic_metric()]))
  topspace_padic_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, topspace(padic_topology(p)) == UNIV"), t606))
}

///|
let topspace_padic_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TOPSPACE_PADIC_TOPOLOGY")

///|
/// `TOPSPACE_PADIC_TOPOLOGY`
pub fn topspace_padic_topology() -> @kernel.Thm {
  topspace_padic_topology_c.get()
}

///|
/// HAUSDORFF_SPACE_PADIC_TOPOLOGY
fn step_25() -> Unit raise {
  let t607 = @simp.rewrite_tac(@list.List([padic_topology(), @metric.hausdorff_space_mtopology()]))
  hausdorff_space_padic_topology_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, hausdorff_space(padic_topology(p))"), t607))
}

///|
let hausdorff_space_padic_topology_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAUSDORFF_SPACE_PADIC_TOPOLOGY")

///|
/// `HAUSDORFF_SPACE_PADIC_TOPOLOGY`
pub fn hausdorff_space_padic_topology() -> @kernel.Thm {
  hausdorff_space_padic_topology_c.get()
}

///|
/// CLOSURE_OF_PRATIONAL
fn step_26() -> Unit raise {
  let t608 = @simp.rewrite_tac(@list.List([padic_topology(), padic_metric()]))
  closure_of_prational_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, closure_of(padic_topology(p), prational) == UNIV"), t608))
}

///|
let closure_of_prational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSURE_OF_PRATIONAL")

///|
/// `CLOSURE_OF_PRATIONAL`
pub fn closure_of_prational() -> @kernel.Thm {
  closure_of_prational_c.get()
}

///|
/// DERIVED_SET_OF_PRATIONAL
fn step_27() -> Unit raise {
  let t609 = @simp.rewrite_tac(@list.List([padic_topology(), padic_metric()]))
  derived_set_of_prational_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, derived_set_of(padic_topology(p), prational) == UNIV"), t609))
}

///|
let derived_set_of_prational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERIVED_SET_OF_PRATIONAL")

///|
/// `DERIVED_SET_OF_PRATIONAL`
pub fn derived_set_of_prational() -> @kernel.Thm {
  derived_set_of_prational_c.get()
}

///|
/// pdist
fn step_28() -> Unit raise {
  pdist_c.set(@pair.new_definition(@term_syntax.parse_term("(pdist : (Num, (Padic, Padic)) -> Real)((p : Num)) == mdist(padic_metric(p))")))
}

///|
let pdist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pdist")

///|
/// `pdist`
pub fn pdist() -> @kernel.Thm {
  pdist_c.get()
}

///|
/// PDIST_GEN
fn step_29() -> Unit raise {
  let t610 = @meson.meson_tac(@list.List([]))
  let t611 = @tactics.then_tac(@simp.simp_tac(@list.List([pdist(), padic_metric()])), t610)
  pdist_gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ q : Real, ∀ r : Real, rational(q) && rational(r) → pdist(p, (padic_of_rational(q), padic_of_rational(r))) == (if prime(p) { qnorm(p, q - r) } else { qnorm(2, q - r) })"), t611))
}

///|
let pdist_gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_GEN")

///|
/// `PDIST_GEN`
pub fn pdist_gen() -> @kernel.Thm {
  pdist_gen_c.get()
}

///|
/// PDIST
fn step_30() -> Unit raise {
  let t612 = @simp.simp_tac(@list.List([pdist_gen()]))
  pdist_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ q : Real, ∀ r : Real, prime(p) && rational(q) && rational(r) → pdist(p, (padic_of_rational(q), padic_of_rational(r))) == qnorm(p, q - r)"), t612))
}

///|
let pdist_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST")

///|
/// `PDIST`
pub fn pdist_v1() -> @kernel.Thm {
  pdist_v1_c.get()
}

///|
/// PDIST_ALT
fn step_31() -> Unit raise {
  let t613 = @meson.meson_tac(@list.List([]))
  let t614 = @tactics.then_tac(@simp.simp_tac(@list.List([pdist_gen()])), t613)
  pdist_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ q : Real, ∀ r : Real, rational(q) && rational(r) → pdist(p, (padic_of_rational(q), padic_of_rational(r))) == qnorm(if prime(p) { p } else { 2 }, q - r)"), t614))
}

///|
let pdist_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_ALT")

///|
/// `PDIST_ALT`
pub fn pdist_alt() -> @kernel.Thm {
  pdist_alt_c.get()
}

///|
/// PDIST_POS_LE
fn step_32() -> Unit raise {
  let t615 = @simp.simp_tac(@list.List([pdist(), @metric.mdist_pos_le(), mspace_padic_metric(), @sets.in_univ()]))
  pdist_pos_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, real_of_num(0) <= pdist(p, (x, y))"), t615))
}

///|
let pdist_pos_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_POS_LE")

///|
/// `PDIST_POS_LE`
pub fn pdist_pos_le() -> @kernel.Thm {
  pdist_pos_le_c.get()
}

///|
/// PDIST_REFL
fn step_33() -> Unit raise {
  let t616 = @simp.simp_tac(@list.List([pdist(), @metric.mdist_refl(), mspace_padic_metric(), @sets.in_univ()]))
  pdist_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, pdist(p, (x, x)) == real_of_num(0)"), t616))
}

///|
let pdist_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_REFL")

///|
/// `PDIST_REFL`
pub fn pdist_refl() -> @kernel.Thm {
  pdist_refl_c.get()
}

///|
/// PDIST_SYM
fn step_34() -> Unit raise {
  let t617 = @simp.simp_tac(@list.List([pdist(), @metric.mdist_sym(), mspace_padic_metric(), @sets.in_univ()]))
  pdist_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, pdist(p, (x, y)) == pdist(p, (y, x))"), t617))
}

///|
let pdist_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_SYM")

///|
/// `PDIST_SYM`
pub fn pdist_sym() -> @kernel.Thm {
  pdist_sym_c.get()
}

///|
/// PDIST_EQ_0
fn step_35() -> Unit raise {
  let t618 = @simp.simp_tac(@list.List([pdist(), @metric.mdist_0(), mspace_padic_metric(), @sets.in_univ()]))
  pdist_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, (pdist(p, (x, y)) == real_of_num(0)) == (x == y)"), t618))
}

///|
let pdist_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_EQ_0")

///|
/// `PDIST_EQ_0`
pub fn pdist_eq_0() -> @kernel.Thm {
  pdist_eq_0_c.get()
}

///|
/// PDIST_TRIANGLE
fn step_36() -> Unit raise {
  let t619 = @simp.simp_tac(@list.List([pdist(), @metric.mdist_triangle(), mspace_padic_metric(), @sets.in_univ()]))
  pdist_triangle_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, ∀ z : Padic, pdist(p, (x, z)) <= pdist(p, (x, y)) + pdist(p, (y, z))"), t619))
}

///|
let pdist_triangle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_TRIANGLE")

///|
/// `PDIST_TRIANGLE`
pub fn pdist_triangle() -> @kernel.Thm {
  pdist_triangle_c.get()
}

///|
/// PDIST_ULTRA
fn step_37() -> Unit raise {
  let t620 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_elim_thm()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ p : (_, _, _), fn { (x, y, z) => real_of_num(0) <= (f : (_, _, _) -> Real)(x, y, z) }(p) == IN(f(FST(p), FST(SND(p)), SND(SND(p))), {(t : Real) | real_of_num(0) <= t})"), t620)
  let t657 = @meson.meson_tac(@list.List([@metric.continuous_map_fst(), @metric.continuous_map_snd()]))
  let t655 = @tactics.match_mp_tac(@metric.continuous_map_snd_of())
  let t656 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.match_mp_tac(@metric.continuous_map_fst_of()), t655))
  let t654 = @tactics.try_tac(@tactics.conj_tac)
  let t653 = @simp.rewrite_tac(@list.List([@metric.continuous_map_fst(), @metric.continuous_map_snd()]))
  let t652 = @simp.rewrite_tac(@list.List([@equal.gsym(padic_topology())]))
  let t651 = @tactics.match_mp_tac(@metric.continuous_map_mdist())
  let t650 = @simp.pure_rewrite_tac(@list.List([pdist()]))
  let t649 = @tactics.try_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.continuous_map_real_max()), @tactics.conj_tac))
  let t648 = @tactics.match_mp_tac(@metric.continuous_map_real_sub())
  let t646 = @equal.gsym(@realax.real_ge())
  let t647 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@metric.real_closed_in()), t646, @metric.real_closed_halfspace_ge()]))])
  let t645 = @tactics.exists_tac(@term_syntax.parse_term("euclideanreal"))
  let t644 = @tactics.match_mp_tac(@metric.closed_in_continuous_map_preimage())
  let t643 = @simp.pure_rewrite_tac(@list.List([lemma]))
  let t658 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@realarith.real_sub_le())])), t643), t644), t645), @tactics.conj_tac), t647), t648), @tactics.conj_tac), t649), t650), t651), t652), t653), t654), t656), t657)
  let t642 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t641 = @simp.asm_simp_tac(@list.List([@floor.rational_closed()]))
  let t635 = @drule.part_match(fn(x634 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x634))
  }, qnorm_ultra())
  let t630 = @simp.asm_rewrite_tac(@list.List([]))
  let t629 = @simp.asm_simp_tac(@list.List([pdist_gen()]))
  let t628 = @tactics.repeat_tac(@tactics.strip_tac)
  let t659 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), t628), t629), @class.cond_cases_tac), t630), fn(x640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x639 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x637 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x636 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s632 = @tactics.mp_tac(x631)
            fn(x633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s632(x633)
            }
          })(t635(x636))
        })(@kernel.rand(x637))
      })((fn(x638 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x638.1
      })(x639))
    })(x640)(x640)
  }), t641), t642), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t658])
  let t627 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm(), @theorems.imp_conj(), @sets.forall_in_image()]))
  let t626 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational())]))
  let t625 = @tactics.disch_then(@tactics.match_mp_tac)
  let t624 = @simp.rewrite_tac(@list.List([closure_of_prational(), @sets.in_univ()]))
  let t623 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_cross(), @metric.closure_of_cross()]))
  let t621 = @term_syntax.parse_term("CROSS(prational, CROSS(prational, prational))")
  let t622 = @term_syntax.parse_term("GABS((f : ((Padic, Padic, Padic)) -> Bool) => ∀ x : Padic, ∀ y : Padic, ∀ z : Padic, GEQ(f((x, y, z)), pdist((p : Num), (x, z)) <= max(pdist(p, (x, y)), pdist(p, (y, z)))))")
  let t660 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("prod_topology(padic_topology((p : Num)), prod_topology(padic_topology(p), padic_topology(p)))"), t622, t621]), @metric.forall_in_closure_of()))), t623), t624), t625), t626), t627), @tactics.conj_tac), t659)
  pdist_ultra_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, ∀ z : Padic, pdist(p, (x, z)) <= max(pdist(p, (x, y)), pdist(p, (y, z)))"), t660))
}

///|
let pdist_ultra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_ULTRA")

///|
/// `PDIST_ULTRA`
pub fn pdist_ultra() -> @kernel.Thm {
  pdist_ultra_c.get()
}

///|
let continuous_map_padic_addition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_PADIC_ADDITION")

///|
/// `CONTINUOUS_MAP_PADIC_ADDITION`
pub fn continuous_map_padic_addition() -> @kernel.Thm {
  continuous_map_padic_addition_c.get()
}

///|
let padic_add_of_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ADD_OF_RATIONAL")

///|
/// `PADIC_ADD_OF_RATIONAL`
pub fn padic_add_of_rational() -> @kernel.Thm {
  padic_add_of_rational_c.get()
}

///|
/// CONTINUOUS_MAP_PADIC_ADDITION, PADIC_ADD_OF_RATIONAL
fn step_38() -> Unit raise {
  let t705 = @simp.asm_simp_tac(@list.List([]))
  let t704 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (e : Real) && (b : Real) < e → (x : Real) <= max(a, b) → x < e")))
  let t703 = @simp.asm_simp_tac(@list.List([@floor.rational_closed()]))
  let t697 = @drule.part_match(fn(x696 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x696))
  }, qnorm_ultra())
  let t692 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + (y : Real) - ((x' : Real) + (y' : Real)) == x - x' + (y - y')"))]))
  let t691 = @tactics.repeat_tac(@tactics.strip_tac)
  let t690 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(MAX((M : Num), (N : Num)) <= (n : Num)) == (M <= n && N <= n)"))]))
  let t689 = @tactics.exists_tac(@term_syntax.parse_term("MAX((M : Num), (N : Num))"))
  let t688 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t687 = @tactics.x_gen_tac(@term_syntax.parse_term("(M : Num)"))
  let t686 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t682 = @term_syntax.parse_term("(e : Real)")
  let t685 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s680 = @tactics.mp_tac(x679)
      fn(x681 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s680(x681)
      }
    })(((x683 : @kernel.Thm) => @bool.spec(t682, x683))(x684))
  }))
  let t678 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t677 = @simp.asm_simp_tac(@list.List([@floor.rational_closed()]))
  let t676 = @tactics.repeat_tac(@tactics.gen_tac)
  let t675 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t674 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t673 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t670 = @term_syntax.parse_term("(p' : Num)")
  let t671 = @tactics.spec_tac(@term_syntax.parse_term("(p' : Num)"), t670)
  let t669 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_2()])), @tactics.all_tac])
  let t668 = @tactics.subgoal_then(@term_syntax.parse_term("prime((p' : Num))"), fn(x665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s666 = @tactics.mp_tac(x665)
    fn(x667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s666(x667)
    }
  })
  let t664 = @simp.abbrev_tac(@term_syntax.parse_term("(p' : Num) == (if prime((p : Num)) { p } else { 2 })"))
  let t663 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.cond_rand())]))
  let t662 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t661 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.cond_rator())]))
  let t706 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@metric.cauchy_in(), qadic_metric_v1()]))), t661), t662), t663), t664), t668), t669), t671), t673), t674), @tactics.disch_tac), t675), t676), @tactics.strip_tac), t677), t678), @tactics.disch_tac), t685), t686), t687), @tactics.disch_tac), t688), @tactics.disch_tac), t689), t690), t691), t692), fn(x702 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x701 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x699 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x698 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x693 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s694 = @tactics.mp_tac(x693)
            fn(x695 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s694(x695)
            }
          })(t697(x698))
        })(@equal.lhand(x699))
      })((fn(x700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x700.1
      })(x701))
    })(x702)(x702)
  }), t703), t704), t705)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, cauchy_in(qadic_metric(p), x) && cauchy_in(qadic_metric(p), y) → cauchy_in(qadic_metric(p), (n : Num) => x(n) + y(n))"), t706)
  let t741 = @simp.simp_tac(@list.List([@sets.in_()]))
  let t740 = @simp.simp_tac(@list.List([rational_of_padic()]))
  let t739 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational()), @sets.forall_in_image_2()]))
  let t738 = @simp.rewrite_tac(@list.List([@sets.in_cross()]))
  let t737 = @tactics.x_gen_tac(@term_syntax.parse_term("(plus : (Padic, Padic) -> Padic)"))
  let t736 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t742 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.exists_curry(), @pair.forall_pair_thm()])), t736), t737), t738), t739), t740), t741)
  let t735 = @simp.asm_simp_tac(@list.List([@sets.in_(), @floor.rational_closed()]))
  let t734 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t733 = @simp.asm_rewrite_tac(@list.List([@metric.cauchy_in(), qadic_metric_v1()]))
  let t730 = @term_syntax.parse_term("(y : (Num) -> Real)")
  let t731 = @term_syntax.parse_term("(x : (Num) -> Real)")
  let t732 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t731, t730]), lemma))
  let t729 = @simp.asm_simp_tac(@list.List([pdist_alt(), @floor.rational_closed()]))
  let t728 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t727 = @simp.asm_simp_tac(@list.List([rational_of_padic(), @equal.gsym(pdist())]))
  let t726 = @simp.rewrite_tac(@list.List([@metric.cauchy_in(), mspace_padic_metric(), @sets.in_univ()]))
  let t725 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : (Num) -> Real)"))
  let t724 = @simp.rewrite_tac(@list.List([@theorems.forall_unwind_thm2()]))
  let t723 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t722 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (Num) -> Real)"))
  let t721 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.forall_unwind_thm2()]))
  let t720 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t719 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm(), @theorems.left_imp_exists_thm()]))
  let t718 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.fun_eq_thm())]))
  let t717 = @simp.rewrite_tac(@list.List([@class.skolem_thm(), @theorems.right_forall_imp_thm(), @theorems.forall_and_thm()]))
  let t716 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational()), @sets.in_image()]))
  let t715 = @simp.rewrite_tac(@list.List([@metric.cauchy_in_submetric(), @class.taut(@term_syntax.parse_term("(((p : Bool) && (p' : Bool)) && (q : Bool) && (q' : Bool) → (r : Bool)) == (p → q → p' && q' → r)"))]))
  let t714 = @simp.rewrite_tac(@list.List([@metric.cauchy_in_prod_metric(), @trivia.o_def(), @class.eta_ax()]))
  let t743 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.cauchy_continuous_map(), @pair.forall_pair_fun_thm()])), t714), t715), t716), t717), t718), t719), t720), t721), t722), @tactics.disch_tac), t723), t724), t725), @tactics.disch_tac), t726), t727), t728), t729), t732), t733), t734), t735), t742])
  let t713 = @simp.rewrite_tac(@list.List([mcomplete_padic_metric(), @metric.submetric_prod_metric()]))
  let t712 = @simp.rewrite_tac(@list.List([@sets.cross_univ(), @metric.subtopology_univ()]))
  let t711 = @simp.rewrite_tac(@list.List([@equal.gsym(padic_topology()), closure_of_prational()]))
  let t710 = @simp.rewrite_tac(@list.List([@metric.mtopology_prod_metric(), @metric.closure_of_cross()]))
  let t707 = @term_syntax.parse_term("CROSS(prational, prational)")
  let t708 = @term_syntax.parse_term("GABS((f : ((Padic, Padic)) -> Padic) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), padic_of_rational(rational_of_padic(x) + rational_of_padic(y))))")
  let t709 = @term_syntax.parse_term("padic_metric((p : Num))")
  let t744 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("prod_metric(padic_metric((p : Num)), padic_metric(p))"), t709, t708, t707]), @metric.cauchy_continuous_map_extends_to_continuous_closure_of()))), t710), t711), t712), t713), @tactics.ants_tac), t743)
  let padic_addition_exists = @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∃ plus : (Padic, Padic) -> Padic, continuous_map((prod_topology(padic_topology(p), padic_topology(p)), padic_topology(p)), GABS((f : ((Padic, Padic)) -> Padic) => ∀ a : Padic, ∀ b : Padic, GEQ(f((a, b)), plus(a, b)))) && (∀ x : Real, ∀ y : Real, rational(x) && rational(y) → plus(padic_of_rational(x), padic_of_rational(y)) == padic_of_rational(x + y))"), t744)
  let t745 = @simp.rewrite_rule(@list.List([@class.skolem_thm()]))(padic_addition_exists)
  let th = @nums.new_specification(@list.List(["padic_add"]))(t745)
  let (continuous_map_padic_addition, padic_add_of_rational) = @bool.conj_pair(@simp.rewrite_rule(@list.List([@theorems.forall_and_thm()]))(th))
  continuous_map_padic_addition_c.set(continuous_map_padic_addition)
  padic_add_of_rational_c.set(padic_add_of_rational)
}

///|
let continuous_map_padic_multiplication_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_PADIC_MULTIPLICATION")

///|
/// `CONTINUOUS_MAP_PADIC_MULTIPLICATION`
pub fn continuous_map_padic_multiplication() -> @kernel.Thm {
  continuous_map_padic_multiplication_c.get()
}

///|
let padic_mul_of_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_MUL_OF_RATIONAL")

///|
/// `PADIC_MUL_OF_RATIONAL`
pub fn padic_mul_of_rational() -> @kernel.Thm {
  padic_mul_of_rational_c.get()
}

///|
/// CONTINUOUS_MAP_PADIC_MULTIPLICATION, PADIC_MUL_OF_RATIONAL
fn step_39() -> Unit raise {
  let t776 = @term_syntax.parse_term("(n : Num)")
  let t779 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x778 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s774 = @tactics.mp_tac(x773)
      fn(x775 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s774(x775)
      }
    })(((x777 : @kernel.Thm) => @bool.spec(t776, x777))(x778))
  }))
  let t772 = @simp.asm_simp_tac(@list.List([@floor.rational_closed(), qnorm_neg()]))
  let t766 = @drule.part_match(fn(x765 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x765))
  }, qnorm_triangle())
  let t761 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : (Num) -> Real)((n : Num)) == -((c : Real) - x(n)) + c")))
  let t760 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t759 = @simp.asm_simp_tac(@list.List([@realarith.real_let_add(), qnorm_pos_le()]))
  let t758 = @tactics.exists_tac(@term_syntax.parse_term("qnorm((p : Num), (c : Real)) + (b : Real)"))
  let t757 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t756 = @simp.asm_rewrite_tac(@list.List([@sets.in_univ(), @sets.in_elim_thm(), @theorems.forall_and_thm()]))
  let t754 = @term_syntax.parse_term("(b : Real)")
  let t755 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(c : Real)"), t754]))
  let t753 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm(), @sets.subset(), @sets.forall_in_gspec()]))
  let t752 = @simp.rewrite_tac(@list.List([@metric.mbounded_pos(), @metric.mcball(), qadic_metric_v1()]))
  let t749 = @drule.match_mp(@metric.cauchy_in_imp_mbounded())
  let t751 = @tactics.first_x_assum(fn(x750 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s747 = @tactics.mp_tac(x746)
      fn(x748 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s747(x748)
      }
    })(t749(x750))
  })
  let t780 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t751), t752), t753), t755), t756), t757), @tactics.strip_tac), t758), t759), t760), t761), fn(x771 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x770 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x768 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x767 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x762 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s763 = @tactics.mp_tac(x762)
            fn(x764 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s763(x764)
            }
          })(t766(x767))
        })(@equal.lhand(x768))
      })((fn(x769 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x769.1
      })(x770))
    })(x771)(x771)
  }), t772), t779), @calc_rat.real_arith_tac)
  let sublemma = @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : (Num) -> Real, prime(p) && cauchy_in(qadic_metric(p), x) → (∃ b : Real, real_of_num(0) < b && (∀ n : Num, qnorm(p, x(n)) <= b))"), t780)
  let t860 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_div_lmul(), @real.real_lt_imp_nz()])), @calc_rat.asm_real_arith_tac)
  let t859 = @simp.asm_simp_tac(@list.List([qnorm_pos_le(), @realarith.real_lt_imp_le()]))
  let t858 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t861 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_add2()), @tactics.conj_tac), t858), t859), t860])
  let t856 = @term_syntax.parse_term("(B : Real) * ((e : Real) / real_of_num(3) / B) + B * (e / real_of_num(3) / B)")
  let t857 = @tactics.trans_tac(@realarith.real_let_trans())(t856)
  let t855 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@realarith.real_let_trans()))
  let t854 = @simp.asm_simp_tac(@list.List([@floor.rational_closed(), qnorm_mul()]))
  let t848 = @drule.part_match(fn(x847 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x847))
  }, qnorm_triangle())
  let t843 = @tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : (Num) -> Real)((m : Num)) * (y : (Num) -> Real)(m) - x((n : Num)) * y(n) == x(m) * (y(m) - y(n)) + y(n) * (x(m) - x(n))")))
  let t842 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(MAX((M : Num), (N : Num)) <= (n : Num)) == (M <= n && N <= n)"))]))
  let t840 = @term_syntax.parse_term("(n : Num)")
  let t841 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t840]))
  let t839 = @tactics.exists_tac(@term_syntax.parse_term("MAX((M : Num), (N : Num))"))
  let t836 = @term_syntax.parse_term("(N : Num)")
  let t834 = @term_syntax.parse_term("(M : Num)")
  let t838 = @tactics.disch_then(@tactics.conjuncts_then2((x835 : @kernel.Thm) => @tactics.x_choose_tac(t834, x835), (x837 : @kernel.Thm) => @tactics.x_choose_tac(t836, x837)))
  let t833 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(3)"))]))
  let t829 = @term_syntax.parse_term("(e : Real) / real_of_num(3) / (B : Real)")
  let t832 = @tactics.first_x_assum(fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x826 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s827 = @tactics.mp_tac(x826)
      fn(x828 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s827(x828)
      }
    })(((x830 : @kernel.Thm) => @bool.spec(t829, x830))(x831))
  })
  let t825 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t824 = @simp.rewrite_tac(@list.List([@theorems.imp_imp(), @theorems.and_forall_thm()]))
  let t823 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.conjuncts_then2(fn(x817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s818 = @tactics.assume_tac(x817)
    fn(x819 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s818(x819)
    }
  }, fn(x820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s821 = @tactics.mp_tac(x820)
    fn(x822 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s821(x822)
    }
  })))
  let t816 = @simp.asm_simp_tac(@list.List([@metric.cauchy_in(), qadic_metric_v1(), @sets.in_(), @floor.rational_closed(), @theorems.imp_imp()]))
  let t814 = @tactics.first_x_assum(@tactics.conjuncts_then(fn(x811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s812 = @tactics.mp_tac(x811)
    fn(x813 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s812(x813)
    }
  }))
  let t810 = @simp.asm_rewrite_tac(@list.List([@real.real_lt_max(), @real.real_le_max()]))
  let t809 = @tactics.exists_tac(@term_syntax.parse_term("max((B : Real), (C : Real))"))
  let t808 = @tactics.x_gen_tac(@term_syntax.parse_term("(C : Real)"))
  let t807 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t806 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t805 = @tactics.disch_then(fn(x802 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x802
    let t804 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : (Num) -> Real)"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : (Num) -> Real)"), th)), t804)
  })
  let t815 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Num)"), sublemma)), t805), t806), t807), @tactics.strip_tac), t808), @tactics.strip_tac), t809), t810), t814])
  let t801 = @tactics.subgoal_then(@term_syntax.parse_term("∃ B : Real, real_of_num(0) < B && (∀ n : Num, qnorm((p : Num), (x : (Num) -> Real)(n)) <= B) && (∀ n : Num, qnorm(p, (y : (Num) -> Real)(n)) <= B)"), @tactics.strip_assume_tac)
  let t797 = @term_syntax.parse_term("(p : Num)")
  let t798 = @tactics.spec_tac(@term_syntax.parse_term("(p' : Num)"), t797)
  let t795 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t796 = @list.List([@meson.asm_meson_tac(@list.List([@prime.prime_2()])), t795])
  let t799 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("prime((p' : Num))"), fn(x791 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s792 = @tactics.mp_tac(x791)
    fn(x793 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s792(x793)
    }
  }), t796), t798)
  let t790 = @simp.asm_rewrite_tac(@list.List([@prime.prime_2()]))
  let t789 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t788 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t786 = @simp.rewrite_tac(@list.List([qadic_metric()]))
  let t800 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("p'"), t786), t788), t789), t790), t799])
  let t785 = @tactics.subgoal_then(@term_syntax.parse_term("qadic_metric((p : Num)) == qadic_metric((p' : Num))"), fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s783 = @tactics.subst1_tac(x782)
    fn(x784 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s783(x784)
    }
  })
  let t781 = @simp.abbrev_tac(@term_syntax.parse_term("(p' : Num) == (if prime((p : Num)) { p } else { 2 })"))
  let t862 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t781), t785), t800), @tactics.gen_tac), @tactics.disch_tac), @tactics.disch_tac), t801), t815), t816), t823), t824), @tactics.disch_tac), t825), @tactics.disch_tac), t832), t833), t838), t839), t841), t842), @tactics.strip_tac), t843), fn(x853 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x852 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x850 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x849 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x844 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s845 = @tactics.mp_tac(x844)
            fn(x846 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s845(x846)
            }
          })(t848(x849))
        })(@equal.lhand(x850))
      })((fn(x851 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x851.1
      })(x852))
    })(x853)(x853)
  }), t854), t855), t857), @tactics.conj_tac), t861)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, cauchy_in(qadic_metric(p), x) && cauchy_in(qadic_metric(p), y) → cauchy_in(qadic_metric(p), (n : Num) => x(n) * y(n))"), t862)
  let t897 = @simp.simp_tac(@list.List([@sets.in_()]))
  let t896 = @simp.simp_tac(@list.List([rational_of_padic()]))
  let t895 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational()), @sets.forall_in_image_2()]))
  let t894 = @simp.rewrite_tac(@list.List([@sets.in_cross()]))
  let t893 = @tactics.x_gen_tac(@term_syntax.parse_term("(plus : (Padic, Padic) -> Padic)"))
  let t892 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t898 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.exists_curry(), @pair.forall_pair_thm()])), t892), t893), t894), t895), t896), t897)
  let t891 = @simp.asm_simp_tac(@list.List([@sets.in_(), @floor.rational_closed()]))
  let t890 = @class.asm_cases_tac(@term_syntax.parse_term("prime((p : Num))"))
  let t889 = @simp.asm_rewrite_tac(@list.List([@metric.cauchy_in(), qadic_metric_v1()]))
  let t886 = @term_syntax.parse_term("(y : (Num) -> Real)")
  let t887 = @term_syntax.parse_term("(x : (Num) -> Real)")
  let t888 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t887, t886]), lemma))
  let t885 = @simp.asm_simp_tac(@list.List([pdist_alt(), @floor.rational_closed()]))
  let t884 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t883 = @simp.asm_simp_tac(@list.List([rational_of_padic(), @equal.gsym(pdist())]))
  let t882 = @simp.rewrite_tac(@list.List([@metric.cauchy_in(), mspace_padic_metric(), @sets.in_univ()]))
  let t881 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : (Num) -> Real)"))
  let t880 = @simp.rewrite_tac(@list.List([@theorems.forall_unwind_thm2()]))
  let t879 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t878 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (Num) -> Real)"))
  let t877 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.forall_unwind_thm2()]))
  let t876 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t875 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm(), @theorems.left_imp_exists_thm()]))
  let t874 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.fun_eq_thm())]))
  let t873 = @simp.rewrite_tac(@list.List([@class.skolem_thm(), @theorems.right_forall_imp_thm(), @theorems.forall_and_thm()]))
  let t872 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational()), @sets.in_image()]))
  let t871 = @simp.rewrite_tac(@list.List([@metric.cauchy_in_submetric(), @class.taut(@term_syntax.parse_term("(((p : Bool) && (p' : Bool)) && (q : Bool) && (q' : Bool) → (r : Bool)) == (p → q → p' && q' → r)"))]))
  let t870 = @simp.rewrite_tac(@list.List([@metric.cauchy_in_prod_metric(), @trivia.o_def(), @class.eta_ax()]))
  let t899 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.cauchy_continuous_map(), @pair.forall_pair_fun_thm()])), t870), t871), t872), t873), t874), t875), t876), t877), t878), @tactics.disch_tac), t879), t880), t881), @tactics.disch_tac), t882), t883), t884), t885), t888), t889), t890), t891), t898])
  let t869 = @simp.rewrite_tac(@list.List([mcomplete_padic_metric(), @metric.submetric_prod_metric()]))
  let t868 = @simp.rewrite_tac(@list.List([@sets.cross_univ(), @metric.subtopology_univ()]))
  let t867 = @simp.rewrite_tac(@list.List([@equal.gsym(padic_topology()), closure_of_prational()]))
  let t866 = @simp.rewrite_tac(@list.List([@metric.mtopology_prod_metric(), @metric.closure_of_cross()]))
  let t863 = @term_syntax.parse_term("CROSS(prational, prational)")
  let t864 = @term_syntax.parse_term("GABS((f : ((Padic, Padic)) -> Padic) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), padic_of_rational(rational_of_padic(x) * rational_of_padic(y))))")
  let t865 = @term_syntax.parse_term("padic_metric((p : Num))")
  let t900 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("prod_metric(padic_metric((p : Num)), padic_metric(p))"), t865, t864, t863]), @metric.cauchy_continuous_map_extends_to_continuous_closure_of()))), t866), t867), t868), t869), @tactics.ants_tac), t899)
  let padic_multiplication_exists = @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∃ plus : (Padic, Padic) -> Padic, continuous_map((prod_topology(padic_topology(p), padic_topology(p)), padic_topology(p)), GABS((f : ((Padic, Padic)) -> Padic) => ∀ a : Padic, ∀ b : Padic, GEQ(f((a, b)), plus(a, b)))) && (∀ x : Real, ∀ y : Real, rational(x) && rational(y) → plus(padic_of_rational(x), padic_of_rational(y)) == padic_of_rational(x * y))"), t900)
  let t901 = @simp.rewrite_rule(@list.List([@class.skolem_thm()]))(padic_multiplication_exists)
  let th_1 = @nums.new_specification(@list.List(["padic_mul"]))(t901)
  let (continuous_map_padic_multiplication, padic_mul_of_rational) = @bool.conj_pair(@simp.rewrite_rule(@list.List([@theorems.forall_and_thm()]))(th_1))
  continuous_map_padic_multiplication_c.set(continuous_map_padic_multiplication)
  padic_mul_of_rational_c.set(padic_mul_of_rational)
}

///|
/// padic_of_num
fn step_40() -> Unit raise {
  padic_of_num_c.set(@pair.new_definition(@term_syntax.parse_term("(padic_of_num : (Num) -> Padic)((n : Num)) == padic_of_rational(real_of_num(n))")))
}

///|
let padic_of_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_of_num")

///|
/// `padic_of_num`
pub fn padic_of_num() -> @kernel.Thm {
  padic_of_num_c.get()
}

///|
/// padic_neg
fn step_41() -> Unit raise {
  padic_neg_c.set(@pair.new_definition(@term_syntax.parse_term("(padic_neg : (Num, Padic) -> Padic)((p : Num), (x : Padic)) == padic_mul(p, padic_of_rational(-real_of_num(1)), x)")))
}

///|
let padic_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_neg")

///|
/// `padic_neg`
pub fn padic_neg() -> @kernel.Thm {
  padic_neg_c.get()
}

///|
/// padic_sub
fn step_42() -> Unit raise {
  padic_sub_c.set(@pair.new_definition(@term_syntax.parse_term("(padic_sub : (Num, Padic, Padic) -> Padic)((p : Num), (x : Padic), (y : Padic)) == padic_add(p, x, padic_neg(p, y))")))
}

///|
let padic_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_sub")

///|
/// `padic_sub`
pub fn padic_sub() -> @kernel.Thm {
  padic_sub_c.get()
}

///|
/// PADIC_NEG_OF_RATIONAL
fn step_43() -> Unit raise {
  let t902 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lneg(), @realax.real_mul_lid()]))
  let t903 = @tactics.then_tac(@simp.simp_tac(@list.List([padic_neg(), padic_mul_of_rational(), @floor.rational_closed()])), t902)
  padic_neg_of_rational_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, rational(x) → padic_neg(p, padic_of_rational(x)) == padic_of_rational(-x)"), t903))
}

///|
let padic_neg_of_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_NEG_OF_RATIONAL")

///|
/// `PADIC_NEG_OF_RATIONAL`
pub fn padic_neg_of_rational() -> @kernel.Thm {
  padic_neg_of_rational_c.get()
}

///|
/// PADIC_SUB_OF_RATIONAL
fn step_44() -> Unit raise {
  let t904 = @simp.simp_tac(@list.List([padic_sub(), padic_neg_of_rational(), padic_add_of_rational(), @floor.rational_closed(), @realax.real_sub()]))
  padic_sub_of_rational_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, ∀ y : Real, rational(x) && rational(y) → padic_sub(p, padic_of_rational(x), padic_of_rational(y)) == padic_of_rational(x - y)"), t904))
}

///|
let padic_sub_of_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_SUB_OF_RATIONAL")

///|
/// `PADIC_SUB_OF_RATIONAL`
pub fn padic_sub_of_rational() -> @kernel.Thm {
  padic_sub_of_rational_c.get()
}

///|
/// CONTINUOUS_MAP_PADIC_ADD
fn step_45() -> Unit raise {
  let t914 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t913 = @simp.rewrite_tac(@list.List([@metric.continuous_map_pairwise(), @trivia.o_def()]))
  let t912 = @simp.rewrite_tac(@list.List([continuous_map_padic_addition()]))
  let t911 = @tactics.exists_tac(@term_syntax.parse_term("prod_topology(padic_topology((p : Num)), padic_topology(p))"))
  let t910 = @tactics.match_mp_tac(@metric.continuous_map_compose())
  let t909 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @pair.forall_pair_thm()])), @tactics.all_tac])
  let t908 = @tactics.subgoal_then(@term_syntax.parse_term("((x : A) => padic_add((p : Num), (f : (A) -> Padic)(x), (g : (A) -> Padic)(x))) == o(GABS((f : ((Padic, Padic)) -> Padic) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), padic_add(p, x, y))), (a : A) => (f(a), g(a)))"), fn(x905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s906 = @tactics.subst1_tac(x905)
    fn(x907 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s906(x907)
    }
  })
  let t915 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t908), t909), t910), t911), t912), t913), t914)
  continuous_map_padic_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ top : Topology[A], ∀ f : (A) -> Padic, ∀ g : (A) -> Padic, continuous_map((top, padic_topology(p)), f) && continuous_map((top, padic_topology(p)), g) → continuous_map((top, padic_topology(p)), (x : A) => padic_add(p, f(x), g(x)))"), t915))
}

///|
let continuous_map_padic_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_PADIC_ADD")

///|
/// `CONTINUOUS_MAP_PADIC_ADD`
pub fn continuous_map_padic_add() -> @kernel.Thm {
  continuous_map_padic_add_c.get()
}

///|
/// CONTINUOUS_MAP_PADIC_MUL
fn step_46() -> Unit raise {
  let t925 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t924 = @simp.rewrite_tac(@list.List([@metric.continuous_map_pairwise(), @trivia.o_def()]))
  let t923 = @simp.rewrite_tac(@list.List([continuous_map_padic_multiplication()]))
  let t922 = @tactics.exists_tac(@term_syntax.parse_term("prod_topology(padic_topology((p : Num)), padic_topology(p))"))
  let t921 = @tactics.match_mp_tac(@metric.continuous_map_compose())
  let t920 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @pair.forall_pair_thm()])), @tactics.all_tac])
  let t919 = @tactics.subgoal_then(@term_syntax.parse_term("((x : A) => padic_mul((p : Num), (f : (A) -> Padic)(x), (g : (A) -> Padic)(x))) == o(GABS((f : ((Padic, Padic)) -> Padic) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), padic_mul(p, x, y))), (a : A) => (f(a), g(a)))"), fn(x916 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s917 = @tactics.subst1_tac(x916)
    fn(x918 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s917(x918)
    }
  })
  let t926 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t919), t920), t921), t922), t923), t924), t925)
  continuous_map_padic_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ top : Topology[A], ∀ f : (A) -> Padic, ∀ g : (A) -> Padic, continuous_map((top, padic_topology(p)), f) && continuous_map((top, padic_topology(p)), g) → continuous_map((top, padic_topology(p)), (x : A) => padic_mul(p, f(x), g(x)))"), t926))
}

///|
let continuous_map_padic_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_PADIC_MUL")

///|
/// `CONTINUOUS_MAP_PADIC_MUL`
pub fn continuous_map_padic_mul() -> @kernel.Thm {
  continuous_map_padic_mul_c.get()
}

///|
/// CONTINUOUS_MAP_PADIC_NEG
fn step_47() -> Unit raise {
  let t927 = @simp.simp_tac(@list.List([padic_neg(), continuous_map_padic_mul(), @metric.continuous_map_const(), topspace_padic_topology(), @sets.in_univ()]))
  continuous_map_padic_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ top : Topology[A], ∀ f : (A) -> Padic, continuous_map((top, padic_topology(p)), f) → continuous_map((top, padic_topology(p)), (x : A) => padic_neg(p, f(x)))"), t927))
}

///|
let continuous_map_padic_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_PADIC_NEG")

///|
/// `CONTINUOUS_MAP_PADIC_NEG`
pub fn continuous_map_padic_neg() -> @kernel.Thm {
  continuous_map_padic_neg_c.get()
}

///|
/// CONTINUOUS_MAP_PADIC_SUB
fn step_48() -> Unit raise {
  let t928 = @simp.simp_tac(@list.List([padic_sub(), continuous_map_padic_add(), continuous_map_padic_neg()]))
  continuous_map_padic_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ top : Topology[A], ∀ f : (A) -> Padic, ∀ g : (A) -> Padic, continuous_map((top, padic_topology(p)), f) && continuous_map((top, padic_topology(p)), g) → continuous_map((top, padic_topology(p)), (x : A) => padic_sub(p, f(x), g(x)))"), t928))
}

///|
let continuous_map_padic_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONTINUOUS_MAP_PADIC_SUB")

///|
/// `CONTINUOUS_MAP_PADIC_SUB`
pub fn continuous_map_padic_sub() -> @kernel.Thm {
  continuous_map_padic_sub_c.get()
}

///|
/// FORALL_IN_PADIC_CLOSURE_OF
fn step_49() -> Unit raise {
  let t931 = @simp.asm_rewrite_tac(@list.List([hausdorff_space_padic_topology()]))
  let t930 = @tactics.exists_tac(@term_syntax.parse_term("padic_topology((p : Num))"))
  let t929 = @tactics.match_mp_tac(@metric.forall_in_closure_of_eq())
  let t932 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t929), t930), t931)
  forall_in_padic_closure_of_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ top : Topology[A], ∀ s : (A) -> Bool, ∀ f : (A) -> Padic, ∀ g : (A) -> Padic, (continuous_map((top, padic_topology(p)), f) && continuous_map((top, padic_topology(p)), g)) && (∀ x : A, IN(x, s) → f(x) == g(x)) → (∀ x : A, IN(x, closure_of(top, s)) → f(x) == g(x))"), t932))
}

///|
let forall_in_padic_closure_of_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL_IN_PADIC_CLOSURE_OF")

///|
/// `FORALL_IN_PADIC_CLOSURE_OF`
pub fn forall_in_padic_closure_of() -> @kernel.Thm {
  forall_in_padic_closure_of_c.get()
}

///|
/// SIMPLE_PADIC_ARITH_TAC
fn step_50() -> Unit raise {
  let t955 = @tactics.conv_tac(@calc_rat.real_ring)
  let t954 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t952 = @tactics.repeat_tac(@tactics.gen_tac)
  let t951 = @simp.simp_tac(@list.List([padic_of_num(), padic_add_of_rational(), padic_sub_of_rational(), padic_neg_of_rational(), padic_mul_of_rational(), @floor.rational_closed()]))
  let t950 = @simp.rewrite_tac(@list.List([@sets.in_(), @theorems.right_imp_forall_thm(), @theorems.imp_imp(), @equal.gsym(@theorems.conj_assoc())]))
  let t949 = @simp.rewrite_tac(@list.List([@sets.forall_in_image()]))
  let t948 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational())]))
  let t947 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t956 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_cross(), @equal.gsym(@theorems.conj_assoc())])), t947), t948), t949), t950), t951), t952), t954), @tactics.ap_term_tac), t955)
  let t946 = @simp.rewrite_tac(@list.List([topspace_padic_topology(), @sets.in_univ()]))
  let t945 = @simp.rewrite_tac(@list.List([@metric.continuous_map_fst(), @metric.continuous_map_snd(), @metric.continuous_map_id(), @metric.continuous_map_const()]))
  let t944 = @tactics.repeat_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x943 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x943
  }, @list.List([@metric.continuous_map_of_fst(), @metric.continuous_map_of_snd()])), @tactics.disj2_tac))
  let t942 = @tactics.match_mp_tac(continuous_map_padic_neg())
  let t941 = @tactics.then_tac(@tactics.match_mp_tac(continuous_map_padic_mul()), @tactics.conj_tac)
  let t940 = @tactics.then_tac(@tactics.match_mp_tac(continuous_map_padic_sub()), @tactics.conj_tac)
  let t957 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.match_mp_tac(continuous_map_padic_add()), @tactics.conj_tac), t940), t941), t942))), t944), t945), t946), t956])
  let t939 = @tactics.exists_tac(@term_syntax.parse_term("(p : Num)"))
  let t938 = @tactics.match_mp_tac(forall_in_padic_closure_of())
  let t937 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.closure_of_cross())]))
  let t936 = @simp.rewrite_tac(@list.List([@equal.gsym(closure_of_prational())]))
  let t935 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.cross_univ())]))
  let t934 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x)) == (∀ x : _, IN(x, UNIV) → P(x))"))]))
  let t933 = @simp.rewrite_tac(@list.List([@pair.forall_unpair_thm()]))
  simple_padic_arith_tac_c.set(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.try_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))), t933), t934), t935), t936), t937), t938), t939), @tactics.conj_tac), t957))
}

///|
let simple_padic_arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("SIMPLE_PADIC_ARITH_TAC")

///|
/// `SIMPLE_PADIC_ARITH_TAC`
pub fn simple_padic_arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (simple_padic_arith_tac_c.get())(x)
}

///|
/// PADIC_ADD_SYM
fn step_51() -> Unit raise {
  padic_add_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, padic_add(p, x, y) == padic_add(p, y, x)"), simple_padic_arith_tac))
}

///|
let padic_add_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ADD_SYM")

///|
/// `PADIC_ADD_SYM`
pub fn padic_add_sym() -> @kernel.Thm {
  padic_add_sym_c.get()
}

///|
/// PADIC_ADD_ASSOC
fn step_52() -> Unit raise {
  padic_add_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, ∀ z : Padic, padic_add(p, x, padic_add(p, y, z)) == padic_add(p, padic_add(p, x, y), z)"), simple_padic_arith_tac))
}

///|
let padic_add_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ADD_ASSOC")

///|
/// `PADIC_ADD_ASSOC`
pub fn padic_add_assoc() -> @kernel.Thm {
  padic_add_assoc_c.get()
}

///|
/// PADIC_ADD_LID
fn step_53() -> Unit raise {
  padic_add_lid_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, padic_add(p, padic_of_num(0), x) == x"), simple_padic_arith_tac))
}

///|
let padic_add_lid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ADD_LID")

///|
/// `PADIC_ADD_LID`
pub fn padic_add_lid() -> @kernel.Thm {
  padic_add_lid_c.get()
}

///|
/// PADIC_ADD_LINV
fn step_54() -> Unit raise {
  padic_add_linv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, padic_add(p, padic_neg(p, x), x) == padic_of_num(0)"), simple_padic_arith_tac))
}

///|
let padic_add_linv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ADD_LINV")

///|
/// `PADIC_ADD_LINV`
pub fn padic_add_linv() -> @kernel.Thm {
  padic_add_linv_c.get()
}

///|
/// PADIC_MUL_SYM
fn step_55() -> Unit raise {
  padic_mul_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, padic_mul(p, x, y) == padic_mul(p, y, x)"), simple_padic_arith_tac))
}

///|
let padic_mul_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_MUL_SYM")

///|
/// `PADIC_MUL_SYM`
pub fn padic_mul_sym() -> @kernel.Thm {
  padic_mul_sym_c.get()
}

///|
/// PADIC_MUL_ASSOC
fn step_56() -> Unit raise {
  padic_mul_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, ∀ z : Padic, padic_mul(p, x, padic_mul(p, y, z)) == padic_mul(p, padic_mul(p, x, y), z)"), simple_padic_arith_tac))
}

///|
let padic_mul_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_MUL_ASSOC")

///|
/// `PADIC_MUL_ASSOC`
pub fn padic_mul_assoc() -> @kernel.Thm {
  padic_mul_assoc_c.get()
}

///|
/// PADIC_MUL_LID
fn step_57() -> Unit raise {
  padic_mul_lid_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, padic_mul(p, padic_of_num(1), x) == x"), simple_padic_arith_tac))
}

///|
let padic_mul_lid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_MUL_LID")

///|
/// `PADIC_MUL_LID`
pub fn padic_mul_lid() -> @kernel.Thm {
  padic_mul_lid_c.get()
}

///|
/// PADIC_ADD_LDISTRIB
fn step_58() -> Unit raise {
  padic_add_ldistrib_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, ∀ z : Padic, padic_mul(p, x, padic_add(p, y, z)) == padic_add(p, padic_mul(p, x, y), padic_mul(p, x, z))"), simple_padic_arith_tac))
}

///|
let padic_add_ldistrib_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ADD_LDISTRIB")

///|
/// `PADIC_ADD_LDISTRIB`
pub fn padic_add_ldistrib() -> @kernel.Thm {
  padic_add_ldistrib_c.get()
}

///|
/// pnorm
fn step_59() -> Unit raise {
  pnorm_c.set(@pair.new_definition(@term_syntax.parse_term("(pnorm : (Num, Padic) -> Real)((p : Num), (x : Padic)) == pdist(p, (padic_of_num(0), x))")))
}

///|
let pnorm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pnorm")

///|
/// `pnorm`
pub fn pnorm() -> @kernel.Thm {
  pnorm_c.get()
}

///|
/// PDIST_PNORM
fn step_60() -> Unit raise {
  let t975 = @simp.rewrite_tac(@list.List([@real.real_sub_lzero(), qnorm_neg()]))
  let t974 = @simp.simp_tac(@list.List([@sets.in_(), padic_metric(), padic_of_num(), @floor.rational_closed(), padic_sub_of_rational()]))
  let t973 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational()), @sets.forall_in_image_2()]))
  let t976 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_cross(), pdist()])), t973), t974), t975)
  let t972 = @simp.rewrite_tac(@list.List([@metric.continuous_map_fst(), @metric.continuous_map_snd()]))
  let t971 = @tactics.match_mp_tac(continuous_map_padic_sub())
  let t970 = @simp.rewrite_tac(@list.List([@metric.continuous_map_const(), topspace_padic_topology(), @sets.in_univ()]))
  let t969 = @simp.rewrite_tac(@list.List([@metric.continuous_map_pairwise(), @trivia.o_def()]))
  let t968 = @simp.rewrite_tac(@list.List([@equal.gsym(padic_topology()), @metric.continuous_map_id()]))
  let t967 = @tactics.match_mp_tac(@metric.continuous_map_mdist_alt())
  let t977 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @simp.rewrite_tac(@list.List([pdist()]))), t967), t968), t969), t970), t971), t972), t976])
  let t966 = @simp.rewrite_tac(@list.List([@metric.hausdorff_space_euclideanreal(), @theorems.conj_assoc()]))
  let t965 = @tactics.exists_tac(@term_syntax.parse_term("euclideanreal"))
  let t964 = @tactics.match_mp_tac(@metric.forall_in_closure_of_eq())
  let t963 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.closure_of_cross())]))
  let t962 = @simp.rewrite_tac(@list.List([@equal.gsym(closure_of_prational())]))
  let t961 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.cross_univ())]))
  let t960 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x)) == (∀ x : _, IN(x, UNIV) → P(x))"))]))
  let t959 = @simp.rewrite_tac(@list.List([@pair.forall_unpair_thm()]))
  let t958 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t978 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([pnorm()])), t958), t959), t960), t961), t962), t963), t964), t965), t966), @tactics.conj_tac), t977)
  pdist_pnorm_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, pdist(p, (x, y)) == pnorm(p, padic_sub(p, x, y))"), t978))
}

///|
let pdist_pnorm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PDIST_PNORM")

///|
/// `PDIST_PNORM`
pub fn pdist_pnorm() -> @kernel.Thm {
  pdist_pnorm_c.get()
}

///|
/// PNORM_0
fn step_61() -> Unit raise {
  let t979 = @simp.rewrite_tac(@list.List([pnorm(), pdist_refl()]))
  pnorm_0_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, pnorm(p, padic_of_num(0)) == real_of_num(0)"), t979))
}

///|
let pnorm_0_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_0")

///|
/// `PNORM_0`
pub fn pnorm_0_v1() -> @kernel.Thm {
  pnorm_0_v1_c.get()
}

///|
/// PNORM_RATIONAL
fn step_62() -> Unit raise {
  let t981 = @simp.rewrite_tac(@list.List([@real.real_sub_lzero(), qnorm_neg()]))
  let t980 = @simp.simp_tac(@list.List([padic_metric(), @floor.rational_closed()]))
  let t982 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([pnorm(), pdist(), padic_of_num()])), t980), t981)
  pnorm_rational_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Real, rational(x) → pnorm(p, padic_of_rational(x)) == qnorm(if prime(p) { p } else { 2 }, x)"), t982))
}

///|
let pnorm_rational_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_RATIONAL")

///|
/// `PNORM_RATIONAL`
pub fn pnorm_rational() -> @kernel.Thm {
  pnorm_rational_c.get()
}

///|
/// PNORM_1
fn step_63() -> Unit raise {
  let t984 = @meson.meson_tac(@list.List([@prime.prime_2()]))
  let t983 = @simp.rewrite_tac(@list.List([qnorm_1()]))
  let t985 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([pnorm_rational(), padic_of_num(), @floor.rational_closed()])), t983), t984)
  pnorm_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, pnorm(p, padic_of_num(1)) == real_of_num(1)"), t985))
}

///|
let pnorm_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_1")

///|
/// `PNORM_1`
pub fn pnorm_1() -> @kernel.Thm {
  pnorm_1_c.get()
}

///|
/// PNORM_NEG
fn step_64() -> Unit raise {
  let t991 = @term_syntax.parse_term("(x : Padic)")
  let t992 = @tactics.spec_tac(@term_syntax.parse_term("(x : Padic)"), t991)
  let t990 = @simp.rewrite_tac(@list.List([pdist_pnorm()]))
  let t989 = @simp.gen_rewrite_tac(fn(x986 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s987 = @equal.rand_conv(x986)
    fn(x988 : @kernel.Term) -> @kernel.Thm raise {
      s987(x988)
    }
  }, @list.List([pnorm()]))
  let t993 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t989), t990), @tactics.ap_term_tac), t992), simple_padic_arith_tac)
  pnorm_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, pnorm(p, padic_neg(p, x)) == pnorm(p, x)"), t993))
}

///|
let pnorm_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_NEG")

///|
/// `PNORM_NEG`
pub fn pnorm_neg() -> @kernel.Thm {
  pnorm_neg_c.get()
}

///|
/// PNORM_POS_LE
fn step_65() -> Unit raise {
  let t994 = @simp.rewrite_tac(@list.List([pnorm(), pdist_pos_le()]))
  pnorm_pos_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, real_of_num(0) <= pnorm(p, x)"), t994))
}

///|
let pnorm_pos_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_POS_LE")

///|
/// `PNORM_POS_LE`
pub fn pnorm_pos_le() -> @kernel.Thm {
  pnorm_pos_le_c.get()
}

///|
/// PNORM_0
fn step_66() -> Unit raise {
  let t995 = @simp.rewrite_tac(@list.List([pnorm(), pdist_refl()]))
  pnorm_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : _, pnorm(p, padic_of_num(0)) == real_of_num(0)"), t995))
}

///|
let pnorm_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_0")

///|
/// `PNORM_0`
pub fn pnorm_0() -> @kernel.Thm {
  pnorm_0_c.get()
}

///|
/// PNORM_EQ_0
fn step_67() -> Unit raise {
  let t996 = @meson.meson_tac(@list.List([]))
  let t997 = @tactics.then_tac(@simp.rewrite_tac(@list.List([pnorm(), pdist_eq_0()])), t996)
  pnorm_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, (pnorm(p, x) == real_of_num(0)) == (x == padic_of_num(0))"), t997))
}

///|
let pnorm_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_EQ_0")

///|
/// `PNORM_EQ_0`
pub fn pnorm_eq_0() -> @kernel.Thm {
  pnorm_eq_0_c.get()
}

///|
/// PNORM_POS_LT
fn step_68() -> Unit raise {
  let t998 = @simp.rewrite_tac(@list.List([pnorm_pos_le(), pnorm_eq_0()]))
  let t999 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))])), t998)
  pnorm_pos_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, (real_of_num(0) < pnorm(p, x)) == !(x == padic_of_num(0))"), t999))
}

///|
let pnorm_pos_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_POS_LT")

///|
/// `PNORM_POS_LT`
pub fn pnorm_pos_lt() -> @kernel.Thm {
  pnorm_pos_lt_c.get()
}

///|
/// PNORM_ULTRA
fn step_69() -> Unit raise {
  let t1019 = @simp.rewrite_tac(@list.List([pdist_sym()]))
  let t1015 = @term_syntax.parse_term("padic_neg((p : Num), (y : Padic))")
  let t1016 = @term_syntax.parse_term("padic_of_num(0)")
  let t1017 = @term_syntax.parse_term("(x : Padic)")
  let t1018 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Num)"), t1017, t1016, t1015]), pdist_ultra()))
  let t1014 = @simp.rewrite_tac(@list.List([pnorm()]))
  let t1013 = @simp.gen_rewrite_tac(fn(x1012 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1006 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1007 = @equal.rand_conv(x1006)
      fn(x1008 : @kernel.Term) -> @kernel.Thm raise {
        s1007(x1008)
      }
    })((fn(x1009 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1010 = @equal.rand_conv(x1009)
      fn(x1011 : @kernel.Term) -> @kernel.Thm raise {
        s1010(x1011)
      }
    })(x1012))
  }, @list.List([@equal.gsym(pnorm_neg())]))
  let t1020 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(pdist_pnorm())])), t1013), t1014), t1018), t1019)
  let t1004 = @term_syntax.parse_term("(x : Padic)")
  let t1005 = @tactics.map_every(fn(x1002 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x1002
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(y : Padic)"), t1004]))
  let t1021 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_eq_imp_le()), @tactics.ap_term_tac), t1005), simple_padic_arith_tac), t1020])
  let t1000 = @term_syntax.parse_term("pnorm((p : Num), padic_sub(p, (x : Padic), padic_neg(p, (y : Padic))))")
  let t1001 = @tactics.trans_tac(@realax.real_le_trans())(t1000)
  let t1022 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1001), @tactics.conj_tac), t1021)
  pnorm_ultra_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, pnorm(p, padic_add(p, x, y)) <= max(pnorm(p, x), pnorm(p, y))"), t1022))
}

///|
let pnorm_ultra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_ULTRA")

///|
/// `PNORM_ULTRA`
pub fn pnorm_ultra() -> @kernel.Thm {
  pnorm_ultra_c.get()
}

///|
/// PNORM_TRIANGLE
fn step_70() -> Unit raise {
  let t1024 = @simp.rewrite_tac(@list.List([pnorm_ultra(), pnorm_pos_le()]))
  let t1023 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= max((y : Real), (z : Real)) && real_of_num(0) <= y && real_of_num(0) <= z → x <= y + z")))
  let t1025 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1023), t1024)
  pnorm_triangle_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, pnorm(p, padic_add(p, x, y)) <= pnorm(p, x) + pnorm(p, y)"), t1025))
}

///|
let pnorm_triangle_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_TRIANGLE")

///|
/// `PNORM_TRIANGLE`
pub fn pnorm_triangle() -> @kernel.Thm {
  pnorm_triangle_c.get()
}

///|
/// PNORM_MUL
fn step_71() -> Unit raise {
  let t1045 = @simp.simp_tac(@list.List([qnorm_mul()]))
  let t1044 = @simp.rewrite_tac(@list.List([@real.real_sub_lzero(), qnorm_neg()]))
  let t1043 = @simp.simp_tac(@list.List([@sets.in_(), padic_metric(), padic_of_num(), @floor.rational_closed(), padic_mul_of_rational()]))
  let t1042 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational()), @sets.forall_in_image_2()]))
  let t1046 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_cross(), pdist()])), t1042), t1043), t1044), t1045)
  let t1041 = @simp.rewrite_tac(@list.List([@metric.continuous_map_fst(), @metric.continuous_map_snd(), @class.eta_ax()]))
  let t1040 = @tactics.try_tac(@tactics.match_mp_tac(continuous_map_padic_mul()))
  let t1039 = @simp.rewrite_tac(@list.List([@metric.continuous_map_const(), topspace_padic_topology(), @sets.in_univ()]))
  let t1038 = @simp.rewrite_tac(@list.List([@equal.gsym(padic_topology()), @metric.continuous_map_id()]))
  let t1037 = @simp.rewrite_tac(@list.List([@metric.continuous_map_pairwise(), @trivia.o_def()]))
  let t1036 = @tactics.match_mp_tac(@metric.continuous_map_mdist_alt())
  let t1035 = @tactics.try_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.continuous_map_real_mul()), @tactics.conj_tac))
  let t1047 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @simp.rewrite_tac(@list.List([pdist()]))), t1035), t1036), t1037), t1038), t1039), t1040), t1041), t1046])
  let t1034 = @simp.rewrite_tac(@list.List([@metric.hausdorff_space_euclideanreal(), @theorems.conj_assoc()]))
  let t1033 = @tactics.exists_tac(@term_syntax.parse_term("euclideanreal"))
  let t1032 = @tactics.match_mp_tac(@metric.forall_in_closure_of_eq())
  let t1031 = @simp.rewrite_tac(@list.List([@equal.gsym(@metric.closure_of_cross())]))
  let t1030 = @simp.rewrite_tac(@list.List([@equal.gsym(closure_of_prational())]))
  let t1029 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.cross_univ())]))
  let t1028 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x)) == (∀ x : _, IN(x, UNIV) → P(x))"))]))
  let t1027 = @simp.rewrite_tac(@list.List([@pair.forall_unpair_thm()]))
  let t1026 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t1048 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([pnorm()])), t1026), t1027), t1028), t1029), t1030), t1031), t1032), t1033), t1034), @tactics.conj_tac), t1047)
  pnorm_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, pnorm(p, padic_mul(p, x, y)) == pnorm(p, x) * pnorm(p, y)"), t1048))
}

///|
let pnorm_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_MUL")

///|
/// `PNORM_MUL`
pub fn pnorm_mul() -> @kernel.Thm {
  pnorm_mul_c.get()
}

///|
/// PADIC_ENTIRE
fn step_72() -> Unit raise {
  let t1049 = @simp.rewrite_tac(@list.List([@equal.gsym(pnorm_eq_0()), pnorm_mul(), @realarith.real_entire()]))
  padic_entire_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, ∀ y : Padic, (padic_mul(p, x, y) == padic_of_num(0)) == (x == padic_of_num(0) || y == padic_of_num(0))"), t1049))
}

///|
let padic_entire_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_ENTIRE")

///|
/// `PADIC_ENTIRE`
pub fn padic_entire() -> @kernel.Thm {
  padic_entire_c.get()
}

///|
/// padic_inv
fn step_73() -> Unit raise {
  padic_inv_c.set(@pair.new_definition(@term_syntax.parse_term("(padic_inv : (Num, Padic) -> Padic)((p : Num), (x : Padic)) == (if x == padic_of_num(0) { padic_of_num(0) } else { select((y : Padic) => padic_mul(p, x, y) == padic_of_num(1)) })")))
}

///|
let padic_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("padic_inv")

///|
/// `padic_inv`
pub fn padic_inv() -> @kernel.Thm {
  padic_inv_c.get()
}

///|
/// PADIC_INV_0
fn step_74() -> Unit raise {
  let t1050 = @simp.rewrite_tac(@list.List([padic_inv()]))
  padic_inv_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, padic_inv(p, padic_of_num(0)) == padic_of_num(0)"), t1050))
}

///|
let padic_inv_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_INV_0")

///|
/// `PADIC_INV_0`
pub fn padic_inv_0() -> @kernel.Thm {
  padic_inv_0_c.get()
}

///|
/// PADIC_MUL_RINV
fn step_75() -> Unit raise {
  let t1206 = @simp.simp_tac(@list.List([@real.real_mul_rinv(), padic_of_num()]))
  let t1205 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1202 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@metric.eventually_mono()))
  let t1204 = @tactics.first_x_assum(fn(x1203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1202(x1203))
  })
  let t1201 = @simp.asm_simp_tac(@list.List([@sets.in_univ(), padic_mul_of_rational(), @floor.rational_closed()]))
  let t1200 = @simp.rewrite_tac(@list.List([@trivia.o_def(), @equal.gsym(padic_topology()), topspace_padic_topology()]))
  let t1207 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.limit_eventually()), t1200), t1201), t1204), t1205), t1206)
  let t1199 = @simp.asm_rewrite_tac(@list.List([@metric.limit_pairwise(), @trivia.o_def()]))
  let t1198 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@trivia.o_def(), @equal.gsym(padic_topology())])))
  let t1197 = @simp.simp_tac(@list.List([continuous_map_padic_multiplication(), @equal.gsym(padic_topology())]))
  let t1196 = @tactics.exists_tac(@term_syntax.parse_term("prod_topology(padic_topology((p : Num)), padic_topology(p))"))
  let t1195 = @tactics.match_mp_tac(@metric.continuous_map_limit())
  let t1194 = @list.List([@simp.rewrite_tac(@list.List([])), @tactics.all_tac])
  let t1208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("padic_mul((p : Num), (x : Padic), (y : Padic)) == GABS((f : ((Padic, Padic)) -> Padic) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), padic_mul(p, x, y)), (x, y))"), fn(x1191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1192 = @tactics.subst1_tac(x1191)
    fn(x1193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1192(x1193)
    }
  }), t1194), t1195), t1196), t1197), t1198), t1199), t1207])
  let t1190 = @simp.rewrite_tac(@list.List([@metric.trivial_limit_sequentially()]))
  let t1189 = @tactics.exists_tac(@term_syntax.parse_term("o(GABS((f : ((Padic, Padic)) -> Padic) => ∀ x : Padic, ∀ y : Padic, GEQ(f((x, y)), padic_mul((p : Num), x, y))), (n : Num) => (padic_of_rational((q : (Num) -> Real)(n)), padic_of_rational(inv(q(n)))))"))
  let t1188 = @tactics.exists_tac(@term_syntax.parse_term("padic_metric((p : Num))"))
  let t1187 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @metric.limit_metric_unique()))
  let t1186 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Padic)"))
  let t1209 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), t1186), @tactics.disch_tac), t1187), t1188), t1189), t1190), @tactics.conj_tac), t1208)
  let t1185 = @simp.asm_simp_tac(@list.List([@real.real_le_mul2(), @realarith.real_lt_imp_le()]))
  let t1184 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_mul_assoc()), @realarith.real_pow_2(), @real.real_le_lmul_eq()]))
  let t1183 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@realarith.real_lte_trans()))
  let t1182 = @simp.asm_simp_tac(@list.List([padic_sub_of_rational()]))
  let t1181 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(pdist()), pdist_pnorm()]))
  let t1176 = @term_syntax.parse_term("(n : Num)")
  let t1177 = @list.List([@term_syntax.parse_term("(m : Num)"), t1176])
  let t1180 = @tactics.first_x_assum(fn(x1179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1174 = @tactics.mp_tac(x1173)
      fn(x1175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1174(x1175)
      }
    })(((x1178 : @kernel.Thm) => @bool.specl(t1177, x1178))(x1179))
  })
  let t1171 = @equal.gsym(padic_neg_of_rational())
  let t1172 = @simp.asm_simp_tac(@list.List([@equal.gsym(pnorm_rational()), pnorm_neg(), @floor.rational_closed(), t1171]))
  let t1170 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1168 = @simp.asm_simp_tac(@list.List([@real.real_lt_ldiv_eq()]))
  let t1167 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, (e : Real) <= x → real_of_num(0) < x"), fn(x1164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1165 = @tactics.mp_tac(x1164)
    fn(x1166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1165(x1166)
    }
  })
  let t1163 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t1162 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t1161 = @simp.asm_simp_tac(@list.List([@equal.gsym(pnorm_rational())]))
  let t1160 = @simp.asm_simp_tac(@list.List([pnorm_rational(), @floor.rational_closed(), qnorm_inv()]))
  let t1159 = @simp.rewrite_tac(@list.List([pnorm_mul()]))
  let t1158 = @simp.asm_simp_tac(@list.List([@equal.gsym(padic_mul_of_rational()), @floor.rational_closed()]))
  let t1157 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && !((y : Real) == real_of_num(0)) → inv(x) - inv(y) == -(x - y) * (inv(x) * inv(y))"))]))
  let t1156 = @simp.asm_simp_tac(@list.List([padic_sub_of_rational(), @floor.rational_closed()]))
  let t1155 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @equal.gsym(pdist()), pdist_pnorm()]))
  let t1154 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(MAX((M : Num), (N : Num)) <= (n : Num)) == (M <= n && N <= n)"))]))
  let t1152 = @term_syntax.parse_term("(n : Num)")
  let t1153 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t1152]))
  let t1151 = @tactics.exists_tac(@term_syntax.parse_term("MAX((M : Num), (N : Num))"))
  let t1150 = @tactics.x_gen_tac(@term_syntax.parse_term("(M : Num)"))
  let t1149 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t1146 = @simp.gen_rewrite_rule(fn(x1145 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1145
  }, @list.List([@metric.eventually_sequentially()]))
  let t1148 = @tactics.first_x_assum(fn(x1147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1143 = @tactics.mp_tac(x1142)
      fn(x1144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1143(x1144)
      }
    })(t1146(x1147))
  })
  let t1139 = @term_syntax.parse_term("(N : Num)")
  let t1141 = @tactics.disch_then((x1140 : @kernel.Thm) => @tactics.x_choose_tac(t1139, x1140))
  let t1138 = @simp.asm_simp_tac(@list.List([@real.real_lt_mul(), @real.real_pow_lt()]))
  let t1134 = @term_syntax.parse_term("(d : Real) * pow((e : Real), 2)")
  let t1137 = @tactics.disch_then(fn(x1136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1132 = @tactics.mp_tac(x1131)
      fn(x1133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1132(x1133)
      }
    })(((x1135 : @kernel.Thm) => @bool.spec(t1134, x1135))(x1136))
  })
  let t1130 = @simp.rewrite_tac(@list.List([@metric.cauchy_in(), mspace_padic_metric(), @sets.in_univ()]))
  let t1127 = @simp.rewrite_rule(@list.List([padic_topology()]))
  let t1125 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@metric.convergent_imp_cauchy_in()))
  let t1129 = @tactics.first_assum(fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1123 = @tactics.mp_tac(x1122)
        fn(x1124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1123(x1124)
        }
      })(t1125(x1126))
    })(t1127(x1128))
  })
  let t1121 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Real)"))
  let t1210 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.cauchy_in(), mspace_padic_metric(), @sets.in_univ()])), t1121), @tactics.disch_tac), t1129), t1130), t1137), t1138), t1141), t1148), t1149), t1150), @tactics.disch_tac), t1151), t1153), t1154), @tactics.strip_tac), t1155), t1156), t1157), t1158), t1159), t1160), t1161), t1162), t1163), t1167), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1168), t1170), t1172), t1180), t1181), t1182), t1183), t1184), t1185), t1209])
  let t1117 = @term_syntax.parse_term("o(padic_of_rational, o(inv, (q : (Num) -> Real)))")
  let t1120 = @tactics.disch_then(fn(x1119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1115 = @tactics.mp_tac(x1114)
      fn(x1116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1115(x1116)
      }
    })(((x1118 : @kernel.Thm) => @bool.spec(t1117, x1118))(x1119))
  })
  let t1113 = @simp.rewrite_tac(@list.List([@metric.mcomplete()]))
  let t1112 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Num)"), mcomplete_padic_metric()))
  let t1110 = @simp.asm_rewrite_tac(@list.List([]))
  let t1108 = @equal.gsym(pnorm())
  let t1109 = @simp.rewrite_tac(@list.List([mspace_padic_metric(), @sets.in_univ(), @equal.gsym(pdist()), t1108]))
  let t1107 = @tactics.match_mp_tac(@metric.metric_arith(@term_syntax.parse_term("mdist((m : Metric[Padic]), ((z : Padic), (x : Padic))) / real_of_num(2) == (e : Real) && IN(z, mspace(m)) && IN(x, mspace(m)) → IN((q : Padic), mspace(m)) && mdist(m, (q, x)) < e / real_of_num(2) → e <= mdist(m, (z, q))")))
  let t1106 = @simp.asm_rewrite_tac(@list.List([@real.real_not_le(), pnorm(), pdist()]))
  let t1105 = @simp.simp_tac(@list.List([@equal.gsym(padic_of_num()), pnorm_0()]))
  let t1104 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((q : Bool) → !(r : Bool)) && ((p : Bool) → r) → p → !q && r")))
  let t1103 = @simp.rewrite_tac(@list.List([]))
  let t1102 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1101 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@metric.eventually_mono()))
  let t1100 = @simp.asm_rewrite_tac(@list.List([@misc.real_half()]))
  let t1095 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t1099 = @tactics.disch_then(fn(x1098 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1097 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1092 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1093 = @tactics.mp_tac(x1092)
        fn(x1094 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1093(x1094)
        }
      })(((x1096 : @kernel.Thm) => @bool.spec(t1095, x1096))(x1097))
    })(@bool.conjunct2(x1098))
  })
  let t1090 = @simp.rewrite_rule(@list.List([padic_topology()]))
  let t1088 = @simp.gen_rewrite_rule(fn(x1087 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1087
  }, @list.List([@metric.limit_metric()]))
  let t1111 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x1091 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1089 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1084 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1085 = @tactics.mp_tac(x1084)
        fn(x1086 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1085(x1086)
        }
      })(t1088(x1089))
    })(t1090(x1091))
  }), t1099), t1100), t1101), t1102), t1103), t1104), t1105), t1106), t1107), t1109), t1110), @tactics.all_tac])
  let t1083 = @tactics.subgoal_then(@term_syntax.parse_term("eventually((n : Num) => !((q : (Num) -> Real)(n) == real_of_num(0)) && (e : Real) <= pnorm((p : Num), padic_of_rational(q(n))), sequentially)"), fn(x1080 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1081 = @tactics.assume_tac(x1080)
    fn(x1082 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1081(x1082)
    }
  })
  let t1078 = @simp.asm_rewrite_tac(@list.List([]))
  let t1077 = @simp.rewrite_tac(@list.List([@misc.real_half(), pnorm_pos_lt()]))
  let t1079 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("e"), t1077), t1078), @tactics.all_tac])
  let t1076 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (e : Real)"), fn(x1073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1074 = @tactics.assume_tac(x1073)
    fn(x1075 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1074(x1075)
    }
  })
  let t1072 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == pnorm((p : Num), (x : Padic)) / real_of_num(2)"))
  let t1071 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num) -> Real)"))(@tactics.strip_assume_tac))
  let t1070 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.unwind_thm2(), @sets.in_()]))
  let t1069 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t1068 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t1067 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.fun_eq_thm())]))
  let t1066 = @simp.rewrite_tac(@list.List([@class.skolem_thm(), @theorems.forall_and_thm()]))
  let t1065 = @simp.rewrite_tac(@list.List([@sets.in_image()]))
  let t1061 = @term_syntax.parse_term("(x : Padic)")
  let t1064 = @tactics.disch_then(fn(x1063 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1058 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1059 = @tactics.mp_tac(x1058)
      fn(x1060 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1059(x1060)
      }
    })(((x1062 : @kernel.Thm) => @bool.spec(t1061, x1062))(x1063))
  })
  let t1057 = @simp.rewrite_tac(@list.List([@equal.gsym(image_padic_of_rational_rational())]))
  let t1056 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_univ(), @sets.in_elim_thm()]))
  let t1055 = @simp.rewrite_tac(@list.List([closure_of_prational(), mspace_padic_metric(), @equal.gsym(padic_topology()), @sets.inter_univ(), @sets.in_univ()]))
  let t1053 = @term_syntax.parse_term("prational")
  let t1054 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("padic_metric((p : Num))"), t1053]), @metric.closure_of_sequentially()))
  let t1052 = @tactics.conv_tac(@class.select_conv)
  let t1051 = @simp.asm_rewrite_tac(@list.List([padic_inv()]))
  let t1211 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1051), t1052), t1054), t1055), t1056), t1057), t1064), t1065), t1066), t1067), t1068), t1069), t1070), t1071), t1072), t1076), t1079), t1083), t1111), t1112), t1113), t1120), @tactics.ants_tac), t1210)
  padic_mul_rinv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, !(x == padic_of_num(0)) → padic_mul(p, x, padic_inv(p, x)) == padic_of_num(1)"), t1211))
}

///|
let padic_mul_rinv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_MUL_RINV")

///|
/// `PADIC_MUL_RINV`
pub fn padic_mul_rinv() -> @kernel.Thm {
  padic_mul_rinv_c.get()
}

///|
/// PADIC_MUL_LINV
fn step_76() -> Unit raise {
  let t1212 = @simp.rewrite_tac(@list.List([padic_mul_rinv()]))
  let t1213 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([padic_mul_sym()])), t1212)
  padic_mul_linv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, !(x == padic_of_num(0)) → padic_mul(p, padic_inv(p, x), x) == padic_of_num(1)"), t1213))
}

///|
let padic_mul_linv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PADIC_MUL_LINV")

///|
/// `PADIC_MUL_LINV`
pub fn padic_mul_linv() -> @kernel.Thm {
  padic_mul_linv_c.get()
}

///|
/// PNORM_INV
fn step_77() -> Unit raise {
  let t1217 = @simp.asm_simp_tac(@list.List([@equal.gsym(pnorm_mul()), padic_mul_linv(), pnorm_1()]))
  let t1216 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("(x : Real) * (y : Real) == real_of_num(1) → x == inv(y)")))
  let t1215 = @simp.asm_rewrite_tac(@list.List([@realax.real_inv_0(), padic_inv_0(), pnorm_0()]))
  let t1214 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Padic) == padic_of_num(0)"))
  let t1218 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1214), t1215), t1216), t1217)
  pnorm_inv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ x : Padic, pnorm(p, padic_inv(p, x)) == inv(pnorm(p, x))"), t1218))
}

///|
let pnorm_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PNORM_INV")

///|
/// `PNORM_INV`
pub fn pnorm_inv() -> @kernel.Thm {
  pnorm_inv_c.get()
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
}
